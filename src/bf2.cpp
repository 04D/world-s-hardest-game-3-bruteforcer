// bf2.cpp — World's Hardest Game 2 bruteforcer, see bf2.hpp
//
// Frame model (TAS mod playback, onPlayerEnterFrame and the clip scripts; frame t = t-th recorded input):
//   start of frame t: checkpoint chain and finish test on the position after frame t-1
//   dead: fade (_alpha -= 4, 24 frames), then respawn (keys back, doors to frame 1, coins reset by type)
//   alive: quality <- input, move 3 px, 8 sequential wall pushes, enemies step to state t, 9-point enemy test
//   then the coin / key clip scripts on the new position (coins need moveReady, keys do not)
// Walls: hitTest(x, y, true) with the frame's quality and the current geometry. Enemies: the edges of the last drawn
// frame (state t-1) gated by the current box (TA, see whg2.cpp), also on a quality-switch frame.
//
// Speed (exact unless noted): stationary enemies tested once per cell and treated as walls by the lower bound;
// moving enemies cached per (phase of their slot's cycle, cell); simplified doors except L32 (a wall until its key,
// then gone; keys before coins), with every route replayed against the real door animation and an exact-door
// search when it fails; implied coins dropped; tour bounds (exact <= 18 coins, groups, a spread sample); ties keep
// the state holding more coins; failed bounded searches raise the bound; nodes expanded and inserted on a thread
// pool (16 fixed shards, so the result does not depend on the thread count).
#include "bf2.hpp"
#include <cstdio>
#include <deque>
#include <functional>
#include <map>
#include <cmath>
#include <algorithm>
#include <set>
#include <fstream>
#include <numeric>
#include <mutex>
#include <thread>
#include <condition_variable>
#include <memory>

namespace whg {
void (*g_poolThreadInit)() = nullptr;

namespace {

const int NX = 236, NY = 170, MG = 8, GX = NX + 2 * MG, GY = NY + 2 * MG;
const size_t SLOT = (size_t)GX * GY;
const int FADE = 24;
const int INF = 1 << 29;
inline int cid(int i, int j) { return (i + MG) * GY + (j + MG); }
inline int ci_(int id) { return id / GY - MG; }
inline int cj_(int id) { return id % GY - MG; }
inline bool playerCell(int i, int j) { return i >= -3 && i < NX + 3 && j >= -3 && j < NY + 3; }
inline bool gridCell(int i, int j) { return i >= -MG && i < NX + MG && j >= -MG && j < NY + MG; }

inline int dframe(uint32_t d, int i) { return (int)((d >> (5 * i)) & 31); }
inline uint32_t setDframe(uint32_t d, int i, int f) { return (d & ~(31u << (5 * i))) | ((uint32_t)f << (5 * i)); }

// stage x (ActionScript double) -> whole twips, as hitTest(x, y, true) converts it
inline long twOf(double v) { return (long)std::trunc(v * 20.0); }

struct Lat2 {
    const Level2 *L = nullptr;
    long sx = 0, sy = 0;
    double hw = 9.25, hh = 9.25;           // player._width / 2, _height / 2
    int ndoor = 0, quals = 3;
    std::vector<uint8_t> wb[2];            // static wall bits per probe type (8 wall probes)
    std::vector<uint8_t> dNear;            // doors that can affect the wall check from this cell
    std::vector<int> pushS[2];             // push result with every door gone (or out of reach)
    std::vector<Mask> coinAt;
    std::vector<uint8_t> keyAt, finAt;
    std::vector<uint32_t> chkAt;
    // (door, frame, quality, type) -> bit per cell (-1 unknown), filled lazily; shared by the search threads
    struct DoorCache {
        std::mutex mx;
        std::vector<std::atomic<int8_t *>> ptr = std::vector<std::atomic<int8_t *>>(5 * 32 * 2 * 8);
        std::vector<std::unique_ptr<int8_t[]>> mem;
        int8_t *get(int key) {
            int8_t *p = ptr[key].load(std::memory_order_acquire);
            if (p) return p;
            std::lock_guard<std::mutex> g(mx);
            p = ptr[key].load(std::memory_order_relaxed);
            if (!p) { mem.emplace_back(new int8_t[SLOT]); p = mem.back().get(); std::fill(p, p + SLOT, (int8_t)-1); ptr[key].store(p, std::memory_order_release); }
            return p;
        }
    };
    std::shared_ptr<DoorCache> dbits = std::make_shared<DoorCache>();
    std::function<bool(int, int)> blocked;  // (quality, cell): a stationary enemy kills there on every frame
    bool simple = false;                    // simplified doors: closed (frame 1) or gone (26), no opening animation
    long X(int i) const { return 60L * i + sx; }
    long Y(int j) const { return 60L * j + sy; }

    // the 8 wall probes of wallCheck: x, y in twips
    void probeTw(int i, int j, int type, long &tx, long &ty) const {
        double x = (double)X(i) / 20.0, y = (double)Y(j) / 20.0;
        double s = (type < 4) ? 3.0 : 4.5;
        switch (type & 3) {
            case 0: tx = twOf((x + hw) - s); ty = twOf(y); break;
            case 1: tx = twOf((x - hw) + s); ty = twOf(y); break;
            case 2: tx = twOf(x); ty = twOf((y - hh) + s); break;
            default: tx = twOf(x); ty = twOf((y + hh) - s); break;
        }
    }
    bool staticBit(int q, int i, int j, int type) const {
        long tx, ty; probeTw(i, j, type, tx, ty);
        return L->staticHitPx(q, L->probeX(q, tx), L->probeY(q, ty));
    }
    bool doorBit(int q, int d, int f, int i, int j, int type) const {
        int key = ((d * 32 + f) * 2 + q) * 8 + type;
        int8_t *v = dbits->get(key);
        int8_t b = __atomic_load_n(&v[cid(i, j)], __ATOMIC_RELAXED);
        if (b < 0) {
            long tx, ty; probeTw(i, j, type, tx, ty);
            Quality save = g_q; useQuality(q);
            b = L->doorHitPx(q, d, f, L->probeX(q, tx), L->probeY(q, ty));
            g_q = save;
            __atomic_store_n(&v[cid(i, j)], b, __ATOMIC_RELAXED);
        }
        return b != 0;
    }
    // wallCheck from cell (i, j) with door frames `doors` (frame 26 = gone); -1 if it leaves the grid
    int push(int q, int i, int j, uint32_t doors, uint8_t act) const {
        int c0 = cid(i, j);
        if (!(dNear[c0] & act)) return pushS[q][c0];
        auto bitAt = [&](int x, int y, int type) {
            if (!gridCell(x, y)) return false;
            if ((wb[q][cid(x, y)] >> type) & 1) return true;
            for (int d = 0; d < ndoor; d++)
                if (((act >> d) & 1) && (dNear[cid(x, y)] >> d & 1) && doorBit(q, d, dframe(doors, d), x, y, type)) return true;
            return false;
        };
        int x = i, y = j;
        if (bitAt(x, y, 0)) x -= 1;
        if (bitAt(x, y, 1)) x += 1;
        if (bitAt(x, y, 2)) y += 1;
        if (bitAt(x, y, 3)) y -= 1;
        if (bitAt(x, y, 4)) x -= 1;
        if (bitAt(x, y, 5)) x += 1;
        if (bitAt(x, y, 6)) y += 1;
        if (bitAt(x, y, 7)) y -= 1;
        return playerCell(x, y) ? cid(x, y) : -1;
    }
    uint8_t active(uint32_t doors) const {
        uint8_t a = 0;
        for (int d = 0; d < ndoor; d++) if (dframe(doors, d) < 26) a |= 1 << d;
        return a;
    }

    void build(const Level2 &lv, long ax, long ay, int quals_) {
        L = &lv; quals = quals_;
        sx = ((ax % 60) + 60) % 60; sy = ((ay % 60) + 60) % 60;
        hw = (double)(lv.playerRel.x1 - lv.playerRel.x0) / 20.0 / 2.0;
        hh = (double)(lv.playerRel.y1 - lv.playerRel.y0) / 20.0 / 2.0;
        ndoor = (int)lv.doors.size();
        if (ndoor > 5) throw std::runtime_error("more than 5 doors");
        for (int q = 0; q < 2; q++) {
            wb[q].assign(SLOT, 0);
            Quality save = g_q; useQuality(q);
            for (int i = -MG; i < NX + MG; i++)
                for (int j = -MG; j < NY + MG; j++) {
                    uint8_t b = 0;
                    for (int t = 0; t < 8; t++) if (staticBit(q, i, j, t)) b |= 1 << t;
                    wb[q][cid(i, j)] = b;
                }
            g_q = save;
        }
        dNear.assign(SLOT, 0);
        for (int d = 0; d < ndoor; d++) {
            Box b = lv.doorBox(d);
            long m = (long)std::ceil(std::max(hw, hh) * 20.0) + 5 * 60;
            for (int i = -MG; i < NX + MG; i++)
                for (int j = -MG; j < NY + MG; j++)
                    if (X(i) >= b.x0 - m && X(i) <= b.x1 + m && Y(j) >= b.y0 - m && Y(j) <= b.y1 + m) dNear[cid(i, j)] |= 1 << d;
        }
        for (int q = 0; q < 2; q++) {
            pushS[q].assign(SLOT, -1);
            for (int i = -3; i < NX + 3; i++)
                for (int j = -3; j < NY + 3; j++) {
                    int x = i, y = j;
                    auto B = [&](int a, int c, int t) { return gridCell(a, c) && ((wb[q][cid(a, c)] >> t) & 1); };
                    if (B(x, y, 0)) x -= 1;
                    if (B(x, y, 1)) x += 1;
                    if (B(x, y, 2)) y += 1;
                    if (B(x, y, 3)) y -= 1;
                    if (B(x, y, 4)) x -= 1;
                    if (B(x, y, 5)) x += 1;
                    if (B(x, y, 6)) y += 1;
                    if (B(x, y, 7)) y -= 1;
                    if (playerCell(x, y)) pushS[q][cid(i, j)] = cid(x, y);
                }
        }
        auto ov = [&](const Box &b, long px, long py) {
            return px + lv.playerRel.x0 <= b.x1 && b.x0 <= px + lv.playerRel.x1 &&
                   py + lv.playerRel.y0 <= b.y1 && b.y0 <= py + lv.playerRel.y1;
        };
        coinAt.assign(SLOT, 0); keyAt.assign(SLOT, 0); finAt.assign(SLOT, 0); chkAt.assign(SLOT, 0);
        for (int i = -3; i < NX + 3; i++)
            for (int j = -3; j < NY + 3; j++) {
                long px = X(i), py = Y(j); int id = cid(i, j);
                Mask m = 0;
                for (size_t c = 0; c < lv.coins.size(); c++) if (ov(lv.coins[c], px, py)) m |= bit((int)c);
                coinAt[id] = m;
                uint8_t k = 0;
                for (size_t c = 0; c < lv.keys.size(); c++) if (lv.keyDoor[c] >= 0 && ov(lv.keys[c], px, py)) k |= 1 << lv.keyDoor[c];
                keyAt[id] = k;
                uint32_t ck = 0;
                for (size_t c = 0; c < lv.checks.size() && c < 32; c++) if (ov(lv.checks[c], px, py)) ck |= 1u << c;
                chkAt[id] = ck;
                finAt[id] = (ck >> lv.finish) & 1;
            }
    }

    // ---- lower bounds (no enemies, any allowed quality, any door state)
    mutable std::vector<std::vector<int>> pred;
    void buildPred() const {
        pred.assign(SLOT, {});
        std::vector<uint32_t> dstates;
        if (ndoor) {
            if (!simple) for (int f = 1; f <= 26; f++) { uint32_t s = 0; for (int d = 0; d < ndoor; d++) s = setDframe(s, d, f); dstates.push_back(s); }
            for (int m = 0; m < (1 << ndoor); m++) { uint32_t s = 0; for (int d = 0; d < ndoor; d++) s = setDframe(s, d, (m >> d & 1) ? 26 : 1); dstates.push_back(s); }
        }
        for (int i = -3; i < NX + 3; i++)
            for (int j = -3; j < NY + 3; j++) {
                int u = cid(i, j);
                std::vector<int> res;
                for (int k = 0; k < 9; k++) {
                    int a = i + DXS[k], b = j + DYS[k];
                    if (!playerCell(a, b)) continue;
                    for (int q = 0; q < 2; q++) {
                        if (!((quals >> q) & 1)) continue;
                        // landing on a cell a stationary enemy covers is a death: not a walking step
                        auto ok = [&](int p) { return p >= 0 && !(blocked && blocked(q, p)); };
                        int p = pushS[q][cid(a, b)];
                        if (ok(p)) res.push_back(p);
                        if (dNear[cid(a, b)])
                            for (uint32_t s : dstates) { int p2 = push(q, a, b, s, active(s)); if (ok(p2)) res.push_back(p2); }
                    }
                }
                std::sort(res.begin(), res.end()); res.erase(std::unique(res.begin(), res.end()), res.end());
                for (int p : res) pred[p].push_back(u);
            }
    }
    std::vector<int> distTo(const std::function<bool(int)> &goal) const {
        if (pred.empty()) buildPred();
        std::vector<int> d(SLOT, INF);
        std::deque<int> q;
        for (int i = -3; i < NX + 3; i++)
            for (int j = -3; j < NY + 3; j++)
                if (goal(cid(i, j))) { d[cid(i, j)] = 0; q.push_back(cid(i, j)); }
        while (!q.empty()) {
            int u = q.front(); q.pop_front();
            for (int v : pred[u]) if (d[v] == INF) { d[v] = d[u] + 1; q.push_back(v); }
        }
        return d;
    }
};

// tour lower bound over "targets" (coins, or groups of coins): tail[S][c] = cheapest way, standing on target c with
// the targets in S done, to finish the rest and reach the finish; legs are minimum distances between target cells
struct Tour {
    int n = 0; uint32_t full = 0; std::vector<int> tail;
    void build(const std::vector<std::vector<int>> &dcc, const std::vector<int> &dfin) {   // dcc[a][b]: a's cells -> b
        n = (int)dfin.size(); full = (1u << n) - 1;
        tail.assign((size_t)(full + 1) * n, INF);
        for (int S = (int)full; S >= 0; S--)
            for (int c = 0; c < n; c++) {
                if (!((S >> c) & 1)) continue;
                int best = INF;
                if ((uint32_t)S == full) best = dfin[c];
                else
                    for (int b = 0; b < n; b++)
                        if (!((S >> b) & 1)) best = std::min(best, dcc[c][b] + tail[(size_t)(S | (1 << b)) * n + b]);
                tail[(size_t)S * n + c] = std::min(best, INF);
            }
    }
    // with done set S, dr[c] = distance from the cell to target c
    int from(uint32_t S, const int *dr) const {
        int b = INF;
        for (int c = 0; c < n; c++)
            if (!((S >> c) & 1)) b = std::min(b, dr[c] + tail[(size_t)(S | (1u << c)) * n + c]);
        return std::min(b, INF);
    }
};

// walking lower bound (no moving enemies; stationary enemies are walls): distance to the finish, to every missing
// tracked coin, an exact tour when few coins, a tour over coin groups when many
struct LB2 {
    int nc = 0, need = 0; bool superset = true, useTail = false;
    Mask full = 0;
    std::vector<int> dFin, dcf;
    std::vector<std::vector<int>> dCoin;
    std::vector<int> dT, gT;                      // per cell: distance to every coin / every group (one cache line)
    Tour tour;                                    // exact, one target per coin (nc <= 18)
    std::vector<Mask> gmask; std::vector<std::vector<int>> dGrp; Tour gtour;   // coin groups (nc > 18)
    std::vector<int> rep; Tour rtour;            // nc > 18: exact tour over 18 well spread coins (a subset must be visited too)
    static std::vector<std::vector<int>> legs(const Lat2 &g, const std::vector<std::function<bool(int)>> &in,
                                              const std::vector<std::vector<int>> &dist) {
        int n = (int)in.size();
        std::vector<std::vector<int>> d(n, std::vector<int>(n, INF));
        for (int a = 0; a < n; a++)
            for (int i = -3; i < NX + 3; i++)
                for (int j = -3; j < NY + 3; j++) {
                    int id = cid(i, j);
                    if (!in[a](id)) continue;
                    for (int b = 0; b < n; b++) d[a][b] = std::min(d[a][b], dist[b][id]);
                }
        (void)g;
        return d;
    }
    void build(const Lat2 &g, int nc_, int need_) {
        nc = nc_; need = need_; superset = (need == nc);
        full = nc >= 128 ? ~(Mask)0 : (bit(nc) - 1);
        dFin = g.distTo([&](int id) { return g.finAt[id] != 0; });
        dCoin.assign(nc, {});
        for (int c = 0; c < nc; c++) dCoin[c] = g.distTo([&](int id) { return (int)(g.coinAt[id] >> c) & 1; });
        dcf.assign(nc, INF);
        for (int c = 0; c < nc; c++)
            for (size_t id = 0; id < SLOT; id++)
                if ((int)(g.coinAt[id] >> c) & 1) dcf[c] = std::min(dcf[c], dFin[id]);
        // coin centres (cells), for spreading samples
        std::vector<double> cx(nc, 0), cy(nc, 0);
        for (int c = 0; c < nc; c++) {
            double n = 0;
            for (int i = -3; i < NX + 3; i++) for (int j = -3; j < NY + 3; j++)
                if ((int)(g.coinAt[cid(i, j)] >> c) & 1) { cx[c] += i; cy[c] += j; n++; }
            if (n) { cx[c] /= n; cy[c] /= n; }
        }
        // a tour over a well spread subset is also a bound, and often a better one: coins close together let the
        // set tour hop across touch regions, which a sample of distant coins does not
        const int repN = !superset || nc < 5 ? 0 : std::min(18, getenv("WHG_REP") ? atoi(getenv("WHG_REP")) : std::max(4, (nc + 1) / 2));
        if (repN > 0) {
            {   // representative coins: farthest-point sample of 18
            const int RN = repN;
            rep.assign(1, 0);
            while ((int)rep.size() < RN) {
                int best = -1; double bd = -1;
                for (int c = 0; c < nc; c++) {
                    double d = 1e18;
                    for (int k : rep) d = std::min(d, std::hypot(cx[c] - cx[k], cy[c] - cy[k]));
                    if (d > bd) { bd = d; best = c; }
                }
                rep.push_back(best);
            }
            std::vector<std::vector<int>> dcc(RN, std::vector<int>(RN, INF)); std::vector<int> rf(RN);
            for (int a = 0; a < RN; a++) {
                rf[a] = dcf[rep[a]];
                for (size_t id = 0; id < SLOT; id++)
                    if ((int)(g.coinAt[id] >> rep[a]) & 1)
                        for (int b = 0; b < RN; b++) dcc[a][b] = std::min(dcc[a][b], dCoin[rep[b]][id]);
            }
            rtour.build(dcc, rf);
        }
        }
        useTail = superset && nc > 0 && nc <= 18;
        if (useTail) {
            std::vector<std::function<bool(int)>> in;
            for (int c = 0; c < nc; c++) in.push_back([&g, c](int id) { return (int)(g.coinAt[id] >> c) & 1; });
            tour.build(legs(g, in, dCoin), dcf);
        } else if (superset && nc > 18) {
            // groups: farthest-point clustering of the coins (by their cells' centre), 16 groups
            const int G = 16;
            std::vector<int> ctr{0};
            while ((int)ctr.size() < G) {
                int best = -1; double bd = -1;
                for (int c = 0; c < nc; c++) {
                    double d = 1e18;
                    for (int k : ctr) d = std::min(d, std::hypot(cx[c] - cx[k], cy[c] - cy[k]));
                    if (d > bd) { bd = d; best = c; }
                }
                ctr.push_back(best);
            }
            gmask.assign(G, 0);
            for (int c = 0; c < nc; c++) {
                int bk = 0; double bd = 1e18;
                for (int k = 0; k < G; k++) { double d = std::hypot(cx[c] - cx[ctr[k]], cy[c] - cy[ctr[k]]); if (d < bd) { bd = d; bk = k; } }
                gmask[bk] |= bit(c);
            }
            dGrp.assign(G, {});
            std::vector<std::function<bool(int)>> in; std::vector<int> gfin(G, INF);
            for (int k = 0; k < G; k++) {
                Mask gm = gmask[k];
                dGrp[k] = g.distTo([&g, gm](int id) { return (g.coinAt[id] & gm) != 0; });
                in.push_back([&g, gm](int id) { return (g.coinAt[id] & gm) != 0; });
                for (size_t id = 0; id < SLOT; id++) if (g.coinAt[id] & gm) gfin[k] = std::min(gfin[k], dFin[id]);
            }
            gtour.build(legs(g, in, dGrp), gfin);
            gT.assign(SLOT * G, INF);
            for (size_t id = 0; id < SLOT; id++) for (int k = 0; k < G; k++) gT[id * G + k] = dGrp[k][id];
        }
        dT.assign(SLOT * std::max(nc, 1), INF);
        for (size_t id = 0; id < SLOT; id++) for (int c = 0; c < nc; c++) dT[id * nc + c] = dCoin[c][id];
    }
    int walk(int id, Mask m) const {
        const int pc = popcnt(m);
        if (pc > need) return INF;
        if (pc >= need && (!superset || m == full)) return dFin[id];
        const int *dr = &dT[(size_t)id * nc];
        int lb = dFin[id];
        if (useTail) lb = tour.from((uint32_t)(m & full), dr);
        else {
        if (superset) { for (int c = 0; c < nc; c++) if (!((int)(m >> c) & 1)) lb = std::max(lb, std::min(INF, dr[c] + dcf[c])); }
        else { int b = INF; for (int c = 0; c < nc; c++) if (!((int)(m >> c) & 1)) b = std::min(b, dr[c]); lb = std::max(lb, b); }
        if (!gmask.empty()) {
            uint32_t S = 0;
            for (size_t k = 0; k < gmask.size(); k++) if ((m & gmask[k]) == gmask[k]) S |= 1u << k;
            lb = std::max(lb, gtour.from(S, &gT[(size_t)id * gmask.size()]));
        }
        }
        if (!rep.empty()) {
            const int RN = (int)rep.size();
            uint32_t S = 0;
            for (int r = 0; r < RN; r++) if ((int)(m >> rep[r]) & 1) S |= 1u << r;
            if (S == rtour.full) return std::min(lb, INF);      // every sampled coin held: nothing more from the sample
            int b = INF;
            for (int r = 0; r < RN; r++)
                if (!((S >> r) & 1)) b = std::min(b, dr[rep[r]] + rtour.tail[(size_t)(S | (1u << r)) * RN + r]);
            lb = std::max(lb, std::min(b, INF));
        }
        return std::min(lb, INF);
    }
};

// simplified doors: every key must be taken (its door then disappears) before any coin counts; lower bound = tour
// through the missing keys, then the coin tour from the last key
struct KeyLB {
    int nk = 0; std::vector<int> door;            // key target k opens door door[k]
    std::vector<std::vector<int>> dKey, dkk;      // distance to key k; key a's cells -> key b
    std::vector<std::vector<int>> cells;          // cells touching key k
    void build(const Lat2 &g, const std::vector<int> &doorsWithKey) {
        door = doorsWithKey; nk = (int)door.size();
        dKey.assign(nk, {}); cells.assign(nk, {});
        for (int k = 0; k < nk; k++) {
            int d = door[k];
            dKey[k] = g.distTo([&g, d](int id) { return (g.keyAt[id] >> d) & 1; });
            for (int i = -3; i < NX + 3; i++) for (int j = -3; j < NY + 3; j++) if ((g.keyAt[cid(i, j)] >> d) & 1) cells[k].push_back(cid(i, j));
        }
        dkk.assign(nk, std::vector<int>(nk, INF));
        for (int a = 0; a < nk; a++) for (int c : cells[a]) for (int b = 0; b < nk; b++) dkk[a][b] = std::min(dkk[a][b], dKey[b][c]);
    }
    mutable std::map<std::pair<uint32_t, Mask>, std::vector<int>> costMemo;   // entries are never removed: stable
    mutable std::shared_ptr<std::mutex> memoMx = std::make_shared<std::mutex>();
    // costs for the usual mask (keys come first, so the mask is the start mask until every key is taken): a table
    Mask preM = 0; std::vector<std::vector<int>> pre;
    void prepare(Mask m0, const LB2 &lb) {
        pre.assign((size_t)1 << nk, {});
        for (uint32_t miss = 1; miss < (1u << nk); miss++) pre[miss] = costs(miss, m0, lb);
        preM = m0;
    }
    const std::vector<int> &costs(uint32_t miss, Mask m, const LB2 &lb) const {
        if (m == preM && miss < pre.size() && !pre[miss].empty()) return pre[miss];
        std::lock_guard<std::mutex> guard(*memoMx);
        auto key = std::make_pair(miss, m);
        auto it = costMemo.find(key);
        if (it == costMemo.end()) {
            std::vector<int> kwv(nk, INF);
            for (int k = 0; k < nk; k++) if ((miss >> k) & 1) for (int c : cells[k]) kwv[k] = std::min(kwv[k], lb.walk(c, m));
            // rest(S, k): standing on key k (just taken), keys S still to take after it
            std::function<int(uint32_t, int)> rest = [&](uint32_t S, int k) -> int {
                if (!S) return kwv[k];
                int b = INF;
                for (int j = 0; j < nk; j++) if ((S >> j) & 1) b = std::min(b, std::min(INF, dkk[k][j] + rest(S & ~(1u << j), j)));
                return b;
            };
            std::vector<int> c(nk, INF);
            for (int k = 0; k < nk; k++) if ((miss >> k) & 1) c[k] = std::min(INF, rest(miss & ~(1u << k), k));
            it = costMemo.emplace(key, c).first;
        }
        return it->second;
    }
    // open: door bits already gone
    int bound(int id, uint32_t open, Mask m, const LB2 &lb) const {
        uint32_t miss = 0;
        for (int k = 0; k < nk; k++) if (!((open >> door[k]) & 1)) miss |= 1u << k;
        if (!miss) return lb.walk(id, m);
        const std::vector<int> &c = costs(miss, m, lb);
        int best = INF;
        for (int k = 0; k < nk; k++) if ((miss >> k) & 1) best = std::min(best, std::min(INF, dKey[k][id] + c[k]));
        return best;
    }
};

// enemies split by how they repeat: stationary ones (same shape and matrix on every frame), and the rest grouped by
// the cycle of their timeline slot (container frame, child frame), which is short even when the whole layer's cycle
// is long. Hits are exact per instance, so the frame's hit is the OR over groups, each cached per (phase, cell).
struct EGroups {
    struct Grp {
        int t0 = 0, P = 1; bool cached = true; std::set<std::string> keys;
        std::map<int, EnemyFrame> fr[2];
        std::vector<std::vector<uint64_t>> kn, val;     // per (phase * 2 + q) * NL + lattice
        int phase(int t) const { return t <= t0 + P ? t : t0 + 1 + (t - t0 - 1) % P; }
    };
    std::vector<Grp> g;          // g[0]: stationary
    const Level2 *L = nullptr; int NL = 0;
    long nStat = 0;
    void build(const Level2 &lv, int NL_, int cap = 3000) {
        L = &lv; NL = NL_;
        g.assign(1, Grp{});
        std::vector<std::pair<std::string, std::pair<int, DevM>>> i0;
        lv.enemyInstances(1, lv.enemyState(0), i0);
        if (i0.empty()) return;
        if (!lv.enemyChar || lv.D->isShape(lv.enemyChar)) { for (auto &x : i0) g[0].keys.insert(x.first); return; }
        // cycle of each container depth's slot (cf, child frame)
        const Sprite &cont = lv.D->sprites.at(lv.enemyChar);
        std::set<int> depths;
        for (auto &f : cont.frames) for (auto &o : f) depths.insert(o.depth);
        std::map<int, std::pair<int, int>> cyc;          // depth -> (t0, P); P = 0: not found within the limit
        std::map<int, std::map<std::string, int>> seen;   // slot state: container frame, child frame, nested sprites' frames
        for (int t = 0; t <= 20000 && cyc.size() < depths.size(); t++) {
            auto s = lv.enemyState(t);
            for (int d : depths) {
                if (cyc.count(d)) continue;
                auto it = s.child.find(d);
                std::string k = std::to_string(s.cf) + "," + std::to_string(it == s.child.end() ? 0 : it->second);
                std::string pre = std::to_string(d) + "/";
                for (auto dit = s.deep.lower_bound(pre); dit != s.deep.end() && dit->first.compare(0, pre.size(), pre) == 0; ++dit)
                    k += ";" + dit->first + "=" + std::to_string(dit->second);
                auto sv = seen[d].find(k);
                if (sv != seen[d].end()) cyc[d] = {sv->second, t - sv->second};
                else seen[d][k] = t;
            }
        }
        // instances over the longest cached cycle, both qualities: stationary keys and the key -> depth map
        int tMax = 1;
        for (auto &c : cyc) if (c.second.second && c.second.first + c.second.second <= cap) tMax = std::max(tMax, c.second.first + c.second.second);
        std::map<std::string, bool> stat; std::map<std::string, std::pair<int, DevM>> first[2];
        for (int t = 0; t <= tMax; t++)
            for (int q = 0; q < 2; q++) {
                std::vector<std::pair<std::string, std::pair<int, DevM>>> cur;
                lv.enemyInstances(q, lv.enemyState(t), cur);
                std::set<std::string> here;
                for (auto &c : cur) {
                    here.insert(c.first);
                    auto it = first[q].find(c.first);
                    if (it == first[q].end()) {
                        first[q][c.first] = c.second;
                        if (t != 0) stat[c.first] = false; else if (!stat.count(c.first)) stat[c.first] = true;
                        continue;
                    }
                    const DevM &a = it->second.second, &b = c.second.second;
                    if (it->second.first != c.second.first || a.A != b.A || a.B != b.B || a.C != b.C || a.D != b.D || a.TX != b.TX || a.TY != b.TY) stat[c.first] = false;
                }
                for (auto &x : stat) if (!here.count(x.first)) x.second = false;
            }
        std::map<std::pair<int, int>, int> gi;
        for (auto &x : stat) {
            int d = std::atoi(x.first.c_str());
            auto c = cyc.count(d) ? cyc[d] : std::make_pair(0, 0);
            bool cacheable = c.second > 0 && c.first + c.second <= cap;
            if (x.second && cacheable) { g[0].keys.insert(x.first); nStat++; continue; }
            std::pair<int, int> k = cacheable ? c : std::make_pair(-1, -1);
            if (!gi.count(k)) { gi[k] = (int)g.size(); g.push_back(Grp{}); g.back().t0 = c.first; g.back().P = c.second; g.back().cached = cacheable; }
            g[gi[k]].keys.insert(x.first);
        }
        for (auto &G : g) if (G.cached) { size_t n = (size_t)(G.t0 + G.P + 1) * 2 * NL; G.kn.resize(n); G.val.resize(n); }
        g[0].t0 = 0; g[0].P = 1;
    }
    static EnemyFrame filter(const EnemyFrame &f, const std::set<std::string> &keys) {
        EnemyFrame r;
        for (size_t i = 0; i < f.inst.size(); i++) if (keys.count(f.key[i])) { r.inst.push_back(f.inst[i]); r.key.push_back(f.key[i]); }
        return r;
    }
    const EnemyFrame &frame(Grp &G, int ph, int q) const {
        auto it = G.fr[q].find(ph);
        if (it != G.fr[q].end()) return it->second;
        return G.fr[q][ph] = filter(L->enemyFrame(q, ph), G.keys);
    }
};

// a small pool: run(n, f) calls f(0..n-1) on the pool threads and the caller, and returns when all are done
struct Pool {
    int T = 1; std::vector<std::thread> th;
    std::mutex m; std::condition_variable cv, done;
    const std::function<void(int)> *job = nullptr; int njobs = 0; std::atomic<int> next{0};
    int active = 0; long gen = 0; bool stop = false;
    explicit Pool(int t) : T(std::max(1, t)) {
        for (int i = 1; i < T; i++) th.emplace_back([this] {
            if (g_poolThreadInit) g_poolThreadInit();
            long seen = 0;
            for (;;) {
                std::unique_lock<std::mutex> lk(m);
                cv.wait(lk, [&] { return stop || gen != seen; });
                if (stop) return;
                seen = gen;
                lk.unlock();
                work();
                lk.lock();
                if (--active == 0) done.notify_one();
            }
        });
    }
    ~Pool() { { std::lock_guard<std::mutex> g(m); stop = true; } cv.notify_all(); for (auto &x : th) x.join(); }
    void work() { for (;;) { int i = next++; if (i >= njobs) break; (*job)(i); } }
    void run(int n, const std::function<void(int)> &f) {
        if (T <= 1 || n <= 1) { for (int i = 0; i < n; i++) f(i); return; }
        { std::lock_guard<std::mutex> g(m); job = &f; njobs = n; next = 0; active = T - 1; gen++; }
        cv.notify_all();
        work();
        std::unique_lock<std::mutex> lk(m);
        done.wait(lk, [&] { return active == 0; });
    }
};

const char *mvName(int k, int q) {
    static const char *H[10] = {"RD", "R", "RU", "D", "-", "U", "LD", "L", "LU", "*"};
    static const char *Lw[10] = {"rd", "r", "ru", "d", "_", "u", "ld", "l", "lu", "*"};
    return q ? H[k] : Lw[k];
}

}  // namespace

// everything that depends only on the level and the options, not on the coins tracked: shared by the searches of one
// runBf2Auto (lattices with their wall tables and predecessor graphs, enemy groups with their hit caches)
struct Bf2Prep {
    const Level2 *L = nullptr;
    int nchk = 0, quals = 3, ndoor = 0; bool simple = false;
    std::vector<std::pair<int, uint32_t>> rules;
    std::vector<std::vector<int>> reach;
    std::vector<Lat2> lat; std::vector<int> latChk, chkLat;
    std::vector<std::vector<Mask>> coinAtAll;
    EGroups E; int uncached = -1;
    double hwx = 9.25, hhy = 9.25;
    // ---- enemy-aware distances (see runBf2): per lattice, the cells reachable from a checkpoint, their predecessors,
    // and for each target (coin index, or -1 for the finish) the fewest frames from (cell, enemy phase) to it
    struct Dyn {
        bool tried = false, ok = false, checkGain = false;
        int T0 = 0, Pt = 1, NT = 1;                       // phase(t) = t up to T0 + Pt, then cycles over T0+1 .. T0+Pt
        std::vector<std::vector<int>> loc, cells;          // per lattice: SLOT -> local index (-1), local -> cell
        std::vector<std::vector<std::vector<std::pair<int, uint8_t>>>> pred;   // per lattice, per local v: (u, qualities)
        std::vector<std::vector<uint8_t>> alive;           // per lattice: [tau * N + v] bit q set: alive on arriving at v
        std::map<int, std::vector<std::vector<uint16_t>>> tab;   // target -> per lattice [v * NT + tau]
        int phase(int t) const { return t < NT ? t : T0 + 1 + (t - T0 - 1) % Pt; }
        int next(int tau) const { return tau + 1 < NT ? tau + 1 : T0 + 1; }
    } dyn;
    int NL() const { return (int)lat.size(); }
    int step(int cur, uint32_t touch) const {
        for (auto &r : rules) if (((touch >> r.first) & 1) && ((r.second >> cur) & 1)) return r.first;
        return cur;
    }
    int settle(int cur, uint32_t touch) const {   // repeated while the player stands still (death fade)
        for (int n = 0; n < FADE + 1; n++) { int c2 = step(cur, touch); if (c2 == cur) break; cur = c2; }
        return cur;
    }
    int chkCell(int c) const {
        const Lat2 &g = lat[chkLat[c]];
        return cid((int)((L->checkPos[c].first - g.sx) / 60), (int)((L->checkPos[c].second - g.sy) / 60));
    }
    bool probeHit(const EnemyFrame &F, int k, int id, int q) const {
        if (F.inst.empty()) return false;
        const Lat2 &g = lat[k];
        double x = (double)g.X(ci_(id)) / 20.0, y = (double)g.Y(cj_(id)) / 20.0;
        const double xs[9] = {x, x + hwx, x - hwx, x, x, x + hwx, x - hwx, x + hwx, x - hwx};
        const double ys[9] = {y, y, y, y - hhy, y + hhy, y + hhy, y + hhy, y - hhy, y - hhy};
        bool h = false;
        Quality save = g_q; g_q = qualityModel(q);
        for (int n = 0; n < 9 && !h; n++) h = Level::enemiesHit(F, L->probeX(q, twOf(xs[n])), L->probeY(q, twOf(ys[n])));
        g_q = save;
        return h;
    }
    bool grpHit(EGroups::Grp &G, int ph, int k, int id, int q) {
        size_t ix = ((size_t)ph * 2 + q) * lat.size() + k;
        auto &kn = G.kn[ix], &vl = G.val[ix];
        if (kn.empty()) { kn.assign((SLOT + 63) / 64, 0); vl.assign((SLOT + 63) / 64, 0); }
        uint64_t b = 1ull << (id & 63); size_t w = (size_t)id >> 6;
        if (kn[w] & b) return (vl[w] & b) != 0;
        bool h = probeHit(E.frame(G, ph, q), k, id, q);
        kn[w] |= b; if (h) vl[w] |= b;
        return h;
    }
    void build(const Level2 &lv, const Opts2 &o) {
        L = &lv;
        nchk = (int)lv.checks.size();
        if (nchk < 1) throw std::runtime_error("level has no checkpoints");
        quals = o.quals & 3 ? (o.quals & 3) : 3;
        ndoor = (int)lv.doors.size();
        // simplified doors (default except L32): a door is a wall until its key is taken, then gone at once
        simple = ndoor > 0 && (o.doorMode == 1 || (o.doorMode < 0 && !lv.D->wantsExactDoors(lv.L)));
        // checkpoint chain (if / else if in the player's script): first rule whose checkpoint is touched and whose
        // `from` set holds the current checkpoint
        auto cr = lv.D->checkRules.find(lv.L);
        if (cr != lv.D->checkRules.end())
            for (auto &r : cr->second) {
                uint32_t fm = 0;
                for (auto &f : r.second) fm |= 1u << (std::stoi(f.substr(5)) - 1);
                rules.push_back({std::stoi(r.first.substr(5)) - 1, fm});
            }
        // which checkpoints a respawn can use, from each current checkpoint
        reach.assign(nchk, {});
        for (int c = 0; c < nchk; c++) {
            std::vector<int> seen(nchk, 0); std::vector<int> st{c}; seen[c] = 1;
            while (!st.empty()) { int u = st.back(); st.pop_back(); for (auto &r : rules) if (((r.second >> u) & 1) && !seen[r.first]) { seen[r.first] = 1; st.push_back(r.first); } }
            for (int v = 0; v < nchk; v++) if (seen[v]) reach[c].push_back(o.respawnCheck1 ? 0 : v);
            std::sort(reach[c].begin(), reach[c].end()); reach[c].erase(std::unique(reach[c].begin(), reach[c].end()), reach[c].end());
        }
        // lattices: one per 3 px alignment among the start and the respawn points
        chkLat.assign(nchk, -1);
        auto alignOf = [](long v) { return ((v % 60) + 60) % 60; };
        auto latFor = [&](int c) {
            for (size_t k = 0; k < latChk.size(); k++)
                if (alignOf(lv.checkPos[latChk[k]].first) == alignOf(lv.checkPos[c].first) &&
                    alignOf(lv.checkPos[latChk[k]].second) == alignOf(lv.checkPos[c].second)) return (int)k;
            lat.emplace_back(); latChk.push_back(c);
            lat.back().build(lv, lv.checkPos[c].first, lv.checkPos[c].second, quals);
            lat.back().simple = simple;
            return (int)lat.size() - 1;
        };
        lat.reserve(nchk + 1);
        chkLat[0] = latFor(0);
        if (o.deaths) for (int c = 0; c < nchk; c++) for (int r : reach[c]) if (chkLat[r] < 0) chkLat[r] = latFor(r);
        coinAtAll.resize(lat.size());
        for (size_t k = 0; k < lat.size(); k++) coinAtAll[k] = lat[k].coinAt;
        // enemies: stationary / cyclic groups, cached per (phase, quality, lattice, cell)
        E.build(lv, (int)lat.size());
        for (size_t gi = 0; gi < E.g.size(); gi++) if (!E.g[gi].cached && !E.g[gi].keys.empty()) uncached = (int)gi;
        hwx = lat[0].hw; hhy = lat[0].hh;
        // a cell a stationary enemy covers is a death on every frame: a wall for the lower bounds
        if (!E.g[0].keys.empty())
            for (size_t k = 0; k < lat.size(); k++) lat[k].blocked = [this, k](int q, int id) { return grpHit(E.g[0], 1, (int)k, id, q); };
    }
};

Bf2Result runBf2(Bf2Prep &P, int need, const Opts2 &o, const std::atomic<bool> *cancel, const std::vector<int> *active) {
    Bf2Result R;
    const Level2 &L = *P.L;
    const int nchk = P.nchk, quals = P.quals, ndoor = P.ndoor;
    const bool simple = P.simple;
    R.simpleDoors = simple;
    auto &lat = P.lat; const auto &reach = P.reach; const auto &chkLat = P.chkLat;
    auto step = [&](int cur, uint32_t touch) { return P.step(cur, touch); };
    auto settle = [&](int cur, uint32_t touch) { return P.settle(cur, touch); };
    const int NL = P.NL();
    auto chkCell = [&](int c) { return P.chkCell(c); };
    // coins tracked
    const int ncAll = (int)L.coins.size();
    const auto &coinAtAll = P.coinAtAll;
    for (int k = 0; k < NL; k++) lat[k].coinAt = coinAtAll[k];
    std::vector<int> keep;
    if (o.nocoins) need = 0;
    else if (active && need == ncAll) keep = *active;
    else for (int c = 0; c < ncAll; c++) keep.push_back(c);
    // implied coins: if every cell touching coin a also touches coin b (on every lattice), collecting a collects b,
    // so b needs no bit of its own (with deaths, only between coins that reset the same way)
    if (!o.nocoins && need == ncAll && keep.size() > 1) {
        const int n = (int)keep.size();
        std::vector<std::vector<std::pair<int, int>>> cells(n);
        for (int k = 0; k < NL; k++)
            for (size_t id = 0; id < SLOT; id++)
                if (coinAtAll[k][id])
                    for (int a = 0; a < n; a++) if ((int)(coinAtAll[k][id] >> keep[a]) & 1) cells[a].push_back({k, (int)id});
        auto sub = [&](int a, int b) {
            if (cells[a].empty() || (o.deaths && L.coinType[keep[a]] != L.coinType[keep[b]])) return false;
            for (auto &c : cells[a]) if (!((int)(coinAtAll[c.first][c.second] >> keep[b]) & 1)) return false;
            return true;
        };
        std::vector<int> k2;
        for (int b = 0; b < n; b++) {
            bool drop = false;
            for (int a = 0; a < n && !drop; a++) if (a != b && sub(a, b) && (!sub(b, a) || a < b)) drop = true;
            if (drop) R.implied++; else k2.push_back(keep[b]);
        }
        keep = k2;
    }
    if ((int)keep.size() != ncAll) {
        for (int k = 0; k < NL; k++)
            for (size_t id = 0; id < SLOT; id++) {
                Mask m = 0;
                for (size_t q = 0; q < keep.size(); q++) if ((int)(coinAtAll[k][id] >> keep[q]) & 1) m |= bit((int)q);
                lat[k].coinAt[id] = m;
            }
        if (!o.nocoins) need = (int)keep.size();
    }
    const int nc = (int)keep.size();
    R.coinsSearched = nc; R.coinsTotal = ncAll; R.searched = keep;
    Mask keepN = 0, keepS = 0;        // tracked coins never reset / kept while check2 is the checkpoint
    for (int q = 0; q < nc; q++) {
        char t = L.coinType.at(keep[q]);
        if (t == 'N') keepN |= bit(q);
        if (t == 'S') keepS |= bit(q);
    }
    Mask allN = 0, allS = 0;
    for (int c = 0; c < ncAll; c++) { if (L.coinType[c] == 'N') allN |= bit(c); if (L.coinType[c] == 'S') allS |= bit(c); }
    const bool superset = (need == nc);
    const Mask allCoins = ncAll >= 128 ? ~(Mask)0 : bit(ncAll) - 1;
    const bool allTracked = o.nocoins || nc == ncAll || !superset;

    // ---- enemies (groups and caches in P)
    auto &E = P.E;
    R.statEnemies = (int)E.nStat;
    const int uncached = P.uncached;
    EnemyFrame efU[2];
    auto probeHit = [&](const EnemyFrame &F, int k, int id, int q) { return P.probeHit(F, k, id, q); };
    auto grpHit = [&](EGroups::Grp &G, int ph, int k, int id, int q) { return P.grpHit(G, ph, k, id, q); };
    std::vector<std::vector<int8_t>> hit(NL * 2);       // uncached enemies, this frame
    std::vector<std::vector<int>> hitT(NL * 2);
    for (auto &v : hit) v.assign(SLOT, 0);
    for (auto &v : hitT) v.assign(SLOT, -2);   // uncached: frame * 2 + hit
    int tNow = 0;
    // TA on every frame: edges of the last drawn frame (state t-1), built at this frame's quality, gated by the current
    // box. A quality switch (key event, or the mod's end-of-frame setCurrentKeysToRecorded) lands before the render, so
    // the switch frame is TA at the new quality too (87 of 87 switch frames measured with key-event toggles).
    auto deadAt = [&](int k, int id, int q, int t) {
        for (size_t gi = 0; gi < E.g.size(); gi++) {
            auto &G = E.g[gi];
            if (G.keys.empty()) continue;
            if (G.cached) { if (grpHit(G, G.phase(t), k, id, q)) return true; continue; }
            if (t != tNow) { if (probeHit(EGroups::filter(L.enemyFrame(q, t), G.keys), k, id, q)) return true; continue; }
            int slot = k * 2 + q;
            int v = hitT[slot][id];
            if ((v >> 1) != tNow) { v = tNow * 2 + (probeHit(efU[q], k, id, q) ? 1 : 0); hitT[slot][id] = v; }
            if (v & 1) return true;
        }
        return false;
    };
    // this frame's cache rows (stationary group first), so the per-move test is a few bit operations
    struct GPh { int ph; const EnemyFrame *fr[2]; std::vector<uint64_t *> kn, vl; };
    std::vector<GPh> curG;
    auto setFrame = [&](int t) {
        curG.clear();
        for (auto &G : E.g) {
            if (G.keys.empty() || !G.cached) continue;
            GPh x; x.ph = G.phase(t); x.kn.assign(2 * NL, nullptr); x.vl.assign(2 * NL, nullptr);
            for (int q = 0; q < 2; q++) {
                x.fr[q] = ((quals >> q) & 1) ? &E.frame(G, x.ph, q) : nullptr;
                for (int k = 0; k < NL; k++) {
                    size_t ix = ((size_t)x.ph * 2 + q) * NL + k;
                    if (G.kn[ix].empty()) { G.kn[ix].assign((SLOT + 63) / 64, 0); G.val[ix].assign((SLOT + 63) / 64, 0); }
                    x.kn[q * NL + k] = G.kn[ix].data(); x.vl[q * NL + k] = G.val[ix].data();
                }
            }
            curG.push_back(std::move(x));
        }
    };
    // (thread-safe: value bit published before the known bit)
    auto dead = [&](int k, int id, int q) -> bool {
        const size_t w = (size_t)id >> 6; const uint64_t b = 1ull << (id & 63);
        for (auto &x : curG) {
            uint64_t *kn = x.kn[q * NL + k], *vl = x.vl[q * NL + k];
            if (__atomic_load_n(&kn[w], __ATOMIC_ACQUIRE) & b) { if (__atomic_load_n(&vl[w], __ATOMIC_RELAXED) & b) return true; continue; }
            bool h = P.probeHit(*x.fr[q], k, id, q);
            if (h) __atomic_fetch_or(&vl[w], b, __ATOMIC_RELAXED);
            __atomic_fetch_or(&kn[w], b, __ATOMIC_RELEASE);
            if (h) return true;
        }
        if (uncached >= 0) {
            int slot = k * 2 + q;
            int v = __atomic_load_n(&hitT[slot][id], __ATOMIC_RELAXED);
            if ((v >> 1) != tNow) { v = tNow * 2 + (probeHit(efU[q], k, id, q) ? 1 : 0); __atomic_store_n(&hitT[slot][id], v, __ATOMIC_RELAXED); }
            if (v & 1) return true;
        }
        return false;
    };

    // ---- lower bounds
    std::vector<LB2> lb(NL);
    for (int k = 0; k < NL; k++) lb[k].build(lat[k], nc, need);
    std::vector<int> keyedDoors; uint32_t keyedMask = 0;
    for (size_t c = 0; c < L.keys.size(); c++)
        if (L.keyDoor[c] >= 0 && !((keyedMask >> L.keyDoor[c]) & 1)) { keyedMask |= 1u << L.keyDoor[c]; keyedDoors.push_back(L.keyDoor[c]); }
    std::vector<KeyLB> klb(NL);
    if (simple) for (int k = 0; k < NL; k++) klb[k].build(lat[k], keyedDoors);
    auto openOf = [&](uint32_t doors) { uint32_t m = 0; for (int d = 0; d < ndoor; d++) if (dframe(doors, d) >= 26) m |= 1u << d; return m; };
    auto keysDone = [&](uint32_t doors) { return (openOf(doors) & keyedMask) == keyedMask; };
    uint32_t doors0 = 0;
    for (int d = 0; d < ndoor; d++) doors0 = setDframe(doors0, d, 1);
    auto lbNode = [&](int k, int id, Mask m, uint32_t doors) {
        return simple ? klb[k].bound(id, openOf(doors), m, lb[k]) : lb[k].walk(id, m);
    };
    // ---- respawn bound. A route that dies last respawns at some checkpoint r (centre of r, its lattice) and finishes
    // alive from there: frames >= (first touch of r) + FADE + walk(r). The first touch of r is either walked, or walked
    // to another checkpoint c, died there (FADE) and walked on from c's centre: D(r) = min over c of base(c) + M[c][r]
    // with base(c) = distance to touch c (0 for the current one) and M the cheapest chain of such respawns between
    // checkpoints. (The respawn point must be the current checkpoint, so it has to be touched first.)
    const bool chkDeath = o.deaths && !o.respawnCheck1 && nchk > 1;
    std::vector<std::vector<std::vector<int>>> dChk;           // [lattice][checkpoint][cell]: distance to touch it
    std::vector<std::vector<int>> Mc;                          // [c][r]: from touching c to touching r via respawns
    if (chkDeath) {
        dChk.assign(NL, std::vector<std::vector<int>>(nchk));
        for (int k = 0; k < NL; k++)
            for (int c = 0; c < nchk; c++) dChk[k][c] = lat[k].distTo([&lat, k, c](int id) { return (lat[k].chkAt[id] >> c) & 1; });
        Mc.assign(nchk, std::vector<int>(nchk, INF));
        for (int c = 0; c < nchk; c++) {
            Mc[c][c] = 0;
            if (chkLat[c] < 0) continue;
            for (int r = 0; r < nchk; r++) if (r != c) Mc[c][r] = std::min(INF, FADE + dChk[chkLat[c]][r][chkCell(c)]);
        }
        for (int m = 0; m < nchk; m++)
            for (int c = 0; c < nchk; c++) for (int r = 0; r < nchk; r++) Mc[c][r] = std::min(Mc[c][r], std::min(INF, Mc[c][m] + Mc[m][r]));
    }
    // C(r, kept coins) = FADE + alive bound from r's centre; memoised
    // (kept coins: a small per-thread cache, tagged with this search's number so nothing stale is read)
    std::vector<int> cNoKeep(nchk, INF), minNoKeep(nchk, INF);
    if (o.deaths) for (int r = 0; r < nchk; r++) if (chkLat[r] >= 0) cNoKeep[r] = std::min(INF, FADE + lbNode(chkLat[r], chkCell(r), 0, doors0));
    for (int c = 0; c < nchk; c++) for (int r : reach[c]) minNoKeep[c] = std::min(minNoKeep[c], cNoKeep[r]);
    static std::atomic<uint64_t> searchNo{0};
    const uint64_t gen = ++searchNo;
    struct CEnt { uint64_t gen; Mask mk; int r, v; };
    auto cached = [&](int key, Mask mk, auto &&f) {
        thread_local std::vector<CEnt> tab(4096, CEnt{0, 0, 0, 0});
        uint64_t h = (uint64_t)mk * 0x9E3779B97F4A7C15ull ^ (uint64_t)(mk >> 64) * 0xC2B2AE3D27D4EB4Full ^ (uint64_t)key * 0x165667B19E3779F9ull;
        CEnt &e = tab[(h >> 20) & 4095];
        if (e.gen == gen && e.r == key && e.mk == mk) return e.v;
        int v = f();
        e = CEnt{gen, mk, key, v};
        return v;
    };
    auto Cr = [&](int r, Mask mk) {
        if (!mk) return cNoKeep[r];
        return cached(r, mk, [&] { return std::min(INF, FADE + lbNode(chkLat[r], chkCell(r), mk, doors0)); });
    };
    auto minC = [&](int cur, Mask mk) {
        if (!mk) return minNoKeep[cur];
        return cached(1000 + cur, mk, [&] { int v = INF; for (int r : reach[cur]) v = std::min(v, Cr(r, mk)); return v; });
    };
    auto LBf = [&](int k, int id, Mask m, int cur, uint32_t doors) {
        int v = lbNode(k, id, m, doors);
        if (!o.deaths) return v;
        const Mask mk = m & (keepN | keepS);
        const int c0 = minC(cur, mk);
        if (v <= 1 + c0) return v;                     // no respawn can beat walking
        if (!chkDeath) return std::min(v, std::min(INF, 1 + c0));
        const auto &R = reach[cur];
        for (int r : R) {
            int D = INF;
            for (int c : R) {
                int base = c == cur ? 0 : dChk[k][c][id];
                if (base < INF && Mc[c][r] < INF) D = std::min(D, base + Mc[c][r]);
            }
            if (D < INF) v = std::min(v, std::max(1, D) + Cr(r, mk));
        }
        return v;
    };

    // ---- enemy-aware bound. The walking bound above ignores enemies; on levels where the route spends most of its time
    // waiting for gaps (2.1 L25: bound 163, route 350) the search then explores far too much. Here, for each target
    // (an untaken tracked coin, the finish) and each (cell, enemy phase), the fewest frames to reach it moving like
    // the player and never touching an enemy (any allowed quality, any door state), computed backwards over the
    // enemies' cycle. With deaths allowed it is capped by dying at once and walking from the best checkpoint. The bound
    // is the largest of: frames to the finish, and for each untaken coin, frames to it plus its walk to the finish.
    auto &Dy = P.dyn;
    static const int dynEnv = getenv("WHG_DYN") ? atoi(getenv("WHG_DYN")) : 1;
    if (!Dy.tried && dynEnv && uncached < 0) {
        Dy.tried = true;
        int T0 = 0; long Pt = 1;
        for (auto &G : E.g) if (!G.keys.empty()) { T0 = std::max(T0, G.t0); Pt = std::lcm(Pt, (long)G.P); }
        const int NT = T0 + (int)Pt + 1;
        // reachable cells (from every checkpoint), per lattice
        std::vector<std::vector<std::vector<std::pair<int, uint8_t>>>> succ(NL);
        long nodes = 0;
        Dy.loc.assign(NL, {}); Dy.cells.assign(NL, {});
        std::vector<uint32_t> dstates{0};
        if (ndoor) {
            dstates.clear();
            for (int f = 1; f <= 26; f++) { uint32_t st = 0; for (int d = 0; d < ndoor; d++) st = setDframe(st, d, f); dstates.push_back(st); }
            for (int m = 0; m < (1 << ndoor); m++) { uint32_t st = 0; for (int d = 0; d < ndoor; d++) st = setDframe(st, d, (m >> d & 1) ? 26 : 1); dstates.push_back(st); }
        }
        for (int k = 0; k < NL; k++) {
            const Lat2 &g = lat[k];
            auto &loc = Dy.loc[k]; auto &cells = Dy.cells[k];
            loc.assign(SLOT, -1);
            std::deque<int> qu;
            for (int c = 0; c < nchk; c++) if (chkLat[c] == k) { int id = chkCell(c); if (loc[id] < 0) { loc[id] = (int)cells.size(); cells.push_back(id); qu.push_back(id); } }
            std::vector<std::vector<std::pair<int, uint8_t>>> sc;
            while (!qu.empty()) {
                int u = qu.front(); qu.pop_front();
                std::vector<std::pair<int, uint8_t>> out;
                int i = ci_(u), j = cj_(u);
                for (int mv = 0; mv < 9; mv++) {
                    int a = i + DXS[mv], b = j + DYS[mv];
                    if (!playerCell(a, b)) continue;
                    for (int q = 0; q < 2; q++) {
                        if (!((quals >> q) & 1)) continue;
                        for (uint32_t ds : dstates) {
                            int p = g.push(q, a, b, ds, g.active(ds));
                            if (p < 0) continue;
                            bool f = false;
                            for (auto &x : out) if (x.first == p) { x.second |= (uint8_t)(1 << q); f = true; }
                            if (!f) out.push_back({p, (uint8_t)(1 << q)});
                        }
                    }
                }
                for (auto &x : out) if (loc[x.first] < 0) { loc[x.first] = (int)cells.size(); cells.push_back(x.first); qu.push_back(x.first); }
                if ((int)sc.size() <= loc[u]) sc.resize(loc[u] + 1);
                sc[loc[u]] = out;
            }
            sc.resize(cells.size());
            succ[k] = std::move(sc);
            nodes += (long)cells.size() * NT;
        }
        // memory: alive bytes + one uint16 table per target (at most every coin and the finish)
        const double mb = (double)nodes * (1 + 2.0 * (ncAll + 1)) / 1e6;
        // only where it can pay: a small enough time-expanded grid (building it costs a hit test per cell, phase and
        // quality), and below, only if the enemies really lengthen the way to the finish
        static const long dynMax = getenv("WHG_DYNMAX") ? atol(getenv("WHG_DYNMAX")) : 4000000;
        if (Pt <= 4000 && mb <= 1200 && nodes <= dynMax) {
            Dy.T0 = T0; Dy.Pt = (int)Pt; Dy.NT = NT;
            Dy.pred.assign(NL, {}); Dy.alive.assign(NL, {});
            for (int k = 0; k < NL; k++) {
                const int N = (int)Dy.cells[k].size();
                auto &pr = Dy.pred[k]; pr.assign(N, {});
                for (int u = 0; u < N; u++) for (auto &x : succ[k][u]) pr[Dy.loc[k][x.first]].push_back({u, x.second});
                auto &al = Dy.alive[k]; al.assign((size_t)N * NT, 0);
                for (int tau = 1; tau < NT; tau++)
                    for (int v = 0; v < N; v++) {
                        uint8_t m = 0;
                        for (int q = 0; q < 2; q++) {
                            if (!((quals >> q) & 1)) continue;
                            bool hitq = false;
                            for (auto &G : E.g) {
                                if (G.keys.empty()) continue;
                                if (grpHit(G, G.phase(tau), k, Dy.cells[k][v], q)) { hitq = true; break; }
                            }
                            if (!hitq) m |= (uint8_t)(1 << q);
                        }
                        al[(size_t)tau * N + v] = m;
                    }
            }
            Dy.ok = true;
            Dy.checkGain = true;
            if (!o.quiet) std::fprintf(stderr, "  enemy-aware bound: %ld cells x %d phases\n", nodes / NT, NT);
        }
    }
    // table for one target: c >= 0 coin c (all-coin index), -1 the finish (reaching it while dying counts)
    auto dynTab = [&](int c) -> const std::vector<std::vector<uint16_t>> & {
        auto it = Dy.tab.find(c);
        if (it != Dy.tab.end()) return it->second;
        auto &T = Dy.tab[c];
        T.assign(NL, {});
        const int NT = Dy.NT;
        for (int k = 0; k < NL; k++) {
            const int N = (int)Dy.cells[k].size();
            auto &d = T[k]; d.assign((size_t)N * NT, 0xFFFF);
            std::vector<int> qu; qu.reserve((size_t)N * NT);
            for (int v = 0; v < N; v++) {
                int id = Dy.cells[k][v];
                bool goal = c < 0 ? lat[k].finAt[id] != 0 : (int)(coinAtAll[k][id] >> c) & 1;
                if (goal) for (int tau = 0; tau < NT; tau++) { d[(size_t)v * NT + tau] = 0; qu.push_back(v * NT + tau); }
            }
            const auto &al = Dy.alive[k]; const auto &pr = Dy.pred[k];
            for (size_t h = 0; h < qu.size(); h++) {
                int v = qu[h] / NT, tau = qu[h] % NT;
                uint16_t dv = d[(size_t)v * NT + tau];
                if (dv >= 0xFFFE) continue;
                // arriving at v on frame tau: from tau - 1, and from the last phase when tau starts the cycle again
                int pt[2] = {tau - 1, tau == Dy.T0 + 1 && Dy.Pt > 0 ? NT - 1 : -1};
                uint8_t am = al[(size_t)tau * N + v];
                bool goalV = dv == 0;
                for (int z = 0; z < 2; z++) {
                    int t0 = pt[z];
                    if (t0 < 0 || (z == 1 && t0 == tau - 1)) continue;
                    for (auto &x : pr[v]) {
                        if (!(x.second & am) && !(c < 0 && goalV)) continue;
                        uint16_t &du = d[(size_t)x.first * NT + t0];
                        if (du == 0xFFFF) { du = (uint16_t)(dv + 1); qu.push_back(x.first * NT + t0); }
                    }
                }
            }
        }
        return T;
    };
    // with deaths: the first death of a route comes k >= 1 frames from now, and the player then stands on a checkpoint
    // FADE frames later. W[tau] = min over k of k + FADE + (best checkpoint distance at that frame's phase), with the
    // checkpoint distances themselves allowing deaths (iterated to a fixed point). Every distance is capped by W.
    auto dynCap = [&](const std::vector<std::vector<uint16_t>> &T, uint32_t allowR) {
        const int NT = Dy.NT;
        std::vector<int> W(NT, INF);
        if (!o.deaths) return W;
        auto adv = [&](int tau, int n) { while (n-- > 0) tau = Dy.next(tau); return tau; };
        for (int it = 0; it < 8; it++) {
            std::vector<int> Cr(NT, INF);       // best checkpoint distance (deaths allowed) when standing there at phase x
            for (int r = 0; r < nchk; r++) {
                if (!((allowR >> r) & 1)) continue;
                int k = chkLat[r]; if (k < 0) continue;
                int v = Dy.loc[k][chkCell(r)]; if (v < 0) continue;
                for (int x = 0; x < NT; x++) {
                    int dv = T[k][(size_t)v * NT + x]; int d = dv == 0xFFFF ? INF : dv;
                    Cr[x] = std::min(Cr[x], std::min(d, W[x]));
                }
            }
            std::vector<int> W2(NT, INF);
            auto direct = [&](int tau) { int c = Cr[adv(tau, 1 + FADE)]; return c >= INF ? INF : 1 + FADE + c; };
            // ring (T0+1 .. NT-1): two passes backwards; then the chain T0 .. 0
            for (int pass = 0; pass < 2; pass++)
                for (int tau = NT - 1; tau > Dy.T0; tau--) {
                    int nx = Dy.next(tau);
                    W2[tau] = std::min(direct(tau), W2[nx] >= INF ? INF : 1 + W2[nx]);
                }
            for (int tau = Dy.T0; tau >= 0; tau--) {
                int nx = Dy.next(tau);
                W2[tau] = std::min(direct(tau), W2[nx] >= INF ? INF : 1 + W2[nx]);
            }
            if (W2 == W) break;
            W = W2;
        }
        return W;
    };
    if (Dy.ok && Dy.checkGain) {
        // keep it only if the enemies make the way from the start to the finish at least 15% longer than walking
        Dy.checkGain = false;
        static const double dynGain = getenv("WHG_DYNGAIN") ? atof(getenv("WHG_DYNGAIN")) : 1.15;
        const int k0 = chkLat[0], v0 = Dy.loc[k0][chkCell(0)];
        int raw = v0 < 0 ? 0 : (int)dynTab(-1)[k0][(size_t)v0 * Dy.NT];
        int st = lb[k0].dFin[chkCell(0)];
        if (raw == 0xFFFF || st >= INF || st <= 0 || raw < dynGain * st) {
            Dy.ok = false; Dy.tab.clear(); Dy.alive.clear(); Dy.pred.clear(); Dy.loc.clear(); Dy.cells.clear();
        } else if (!o.quiet) std::fprintf(stderr, "  enemy-aware bound on: start to finish %d frames, %d walking\n", raw, st);
    }
    const bool useDyn = Dy.ok && !simple;
    std::vector<const std::vector<std::vector<uint16_t>> *> dT;   // [0] finish, [1 + q] tracked coin q
    // caps per current checkpoint: the respawn point must be a checkpoint the state can still make its own (reach);
    // for the finish target not the finish checkpoint itself (standing there means it was reached already)
    std::vector<std::vector<std::vector<int>>> dCap;   // [z][cur][tau]
    if (useDyn) {
        std::vector<uint32_t> allow(nchk, 0);
        for (int c = 0; c < nchk; c++) for (int r : reach[c]) allow[c] |= 1u << r;
        auto caps = [&](const std::vector<std::vector<uint16_t>> &T, bool fin) {
            std::vector<std::vector<int>> v(nchk);
            std::map<uint32_t, std::vector<int>> memo;
            for (int c = 0; c < nchk; c++) {
                uint32_t a = allow[c] & (fin ? ~(1u << L.finish) : ~0u);
                auto it = memo.find(a);
                if (it == memo.end()) it = memo.emplace(a, dynCap(T, a)).first;
                v[c] = it->second;
            }
            return v;
        };
        dT.push_back(&dynTab(-1)); dCap.push_back(caps(*dT[0], true));
        if (superset) for (int q = 0; q < nc; q++) { dT.push_back(&dynTab(keep[q])); dCap.push_back(caps(*dT.back(), false)); }
    }
    if (useDyn && getenv("WHG_DYNDBG")) {
        int v = Dy.loc[chkLat[0]][chkCell(0)];
        std::fprintf(stderr, "  dyn: finish from start raw %d cap %d static %d | T0 %d Pt %d cells %zu\n", (int)(*dT[0])[chkLat[0]][(size_t)v * Dy.NT], dCap[0][0][0], lb[chkLat[0]].dFin[chkCell(0)], Dy.T0, Dy.Pt, Dy.cells[0].size());
    }
    auto dynLB = [&](int k, int id, Mask m, int cur, int t) {
        if (!useDyn) return 0;
        int v = Dy.loc[k][id]; if (v < 0) return 0;
        const int tau = Dy.phase(t); const size_t ix = (size_t)v * Dy.NT + tau;
        auto val = [&](int z) { int x = (*dT[z])[k][ix]; return std::min(x == 0xFFFF ? INF : x, dCap[z][cur][tau]); };
        int b = val(0);
        if (superset && nc > 0 && (m & lb[k].full) != lb[k].full) {
            // first leg with enemies, the rest of the tour without: dd[q] = frames to coin q from here, now
            int dd[128];
            for (int q = 0; q < nc; q++) {
                if ((int)(m >> q) & 1) { dd[q] = 0; continue; }
                int x = val(1 + q); dd[q] = x;
                b = std::max(b, x >= INF ? INF : x + lb[k].dcf[q]);
            }
            static const int dynTour = getenv("WHG_DYNTOUR") ? atoi(getenv("WHG_DYNTOUR")) : 0;
            if (dynTour && lb[k].useTail) b = std::max(b, lb[k].tour.from((uint32_t)(m & lb[k].full), dd));
            if (dynTour && !lb[k].rep.empty()) {
                const auto &rp = lb[k].rep; const int RN = (int)rp.size(); const auto &rt = lb[k].rtour;
                uint32_t S = 0;
                for (int r = 0; r < RN; r++) if ((int)(m >> rp[r]) & 1) S |= 1u << r;
                if (S != rt.full) {
                    int bb = INF;
                    for (int r = 0; r < RN; r++)
                        if (!((S >> r) & 1) && dd[rp[r]] < INF) bb = std::min(bb, dd[rp[r]] + rt.tail[(size_t)(S | (1u << r)) * RN + r]);
                    b = std::max(b, std::min(bb, INF));
                }
            }
        }
        return std::min(b, INF);
    };

    // all: every coin held, tracked or not (only a tie-break: of two equal states, keep the one holding more coins)
    struct Node { int lat, id; uint32_t doors; Mask mask; int ref; uint8_t cur; bool alive; Mask all; };
    struct Link { int pl, pr, id; uint32_t doors; uint8_t lat, mv, q, cur; };   // doors: frames used by this frame's wall check
    std::vector<std::vector<Link>> link;
    std::map<int, std::vector<std::pair<Node, Link>>> pending;
    const int K0 = chkLat[0], s0 = chkCell(0);
    std::vector<Node> cur;
    const Mask mask0 = simple && !keysDone(doors0) ? 0 : lat[K0].coinAt[s0];
    if (simple) for (int k = 0; k < NL; k++) klb[k].prepare(mask0, lb[k]);
    cur.push_back({K0, s0, doors0, mask0, 0, 0, true, simple && !keysDone(doors0) ? (Mask)0 : coinAtAll[K0][s0]});
    link.push_back({{-1, -1, s0, doors0, (uint8_t)K0, 4, 1, 0}});
    R.lb0 = std::max(LBf(K0, s0, mask0, 0, doors0), dynLB(K0, s0, mask0, 0, 0));
    if (const char *rf = getenv("WHG_CHECKROUTE")) {
        // debug: bound along a known route (recording, no deaths): f + bound must not exceed its length
        std::ifstream f(rf); std::string tok; std::vector<std::pair<long, long>> ps;
        while (f >> tok) {
            std::vector<std::string> p; std::string c; for (char ch : tok) { if (ch == ',') { p.push_back(c); c.clear(); } else c += ch; } p.push_back(c);
            if (p.size() >= 6) ps.push_back({std::lround(std::atof(p[4].c_str()) * 20), std::lround(std::atof(p[5].c_str()) * 20)});
        }
        const Lat2 &g = lat[K0]; Mask m = mask0; int total = (int)ps.size(), bad = 0, cur = 0; uint32_t ds = doors0;
        for (int fr = 0; fr < total; fr++) {
            int id = cid((int)((ps[fr].first - g.sx) / 60), (int)((ps[fr].second - g.sy) / 60));
            if (fr > 0)
                for (int d = 0; d < ndoor; d++) {
                    int f = dframe(ds, d);
                    if (f > 1) ds = setDframe(ds, d, std::min(26, f + 1));
                    else if ((g.keyAt[id] >> d) & 1) ds = setDframe(ds, d, simple ? 26 : 2);
                }
            if (!simple || keysDone(ds)) m |= g.coinAt[id];
            cur = step(cur, g.chkAt[id]);
            int v = LBf(K0, id, m, cur, ds), w = lbNode(K0, id, m, ds);
            if (fr + v > total && bad++ < 5) std::fprintf(stderr, "  BOUND VIOLATION frame %d: bound %d (walk %d) > %d left, %d coins held\n", fr, v, w, total - fr, popcnt(m));
        }
        std::fprintf(stderr, "  checked route of %d frames: %d violations (nc %d)\n", total, bad, nc);
    }
    if (getenv("WHG_LBDBG")) {
        std::fprintf(stderr, "  lb0 %d: walk %d (nc %d need %d useTail %d groups %zu)", R.lb0, lbNode(K0, s0, mask0, doors0), nc, need, (int)lb[K0].useTail, lb[K0].gmask.size());
        for (int c = 0; c < nc; c++) std::fprintf(stderr, " c%d:%d+%d", keep[c], lb[K0].dCoin[c][s0], lb[K0].dcf[c]);
        std::fprintf(stderr, "\n");
        if (nc <= 8 && nc > 0) {
            std::vector<std::function<bool(int)>> in;
            const Lat2 &g = lat[K0];
            for (int c = 0; c < nc; c++) in.push_back([&g, c](int id) { return (int)(g.coinAt[id] >> c) & 1; });
            auto d = LB2::legs(g, in, lb[K0].dCoin);
            std::vector<int> p(nc); for (int i = 0; i < nc; i++) p[i] = i;
            int best = INF; std::vector<int> bp;
            do {
                int v = lb[K0].dCoin[p[0]][s0];
                for (int i = 1; i < nc; i++) v += d[p[i - 1]][p[i]];
                v += lb[K0].dcf[p[nc - 1]];
                if (v < best) { best = v; bp = p; }
            } while (std::next_permutation(p.begin(), p.end()));
            std::fprintf(stderr, "  brute tour %d:", best);
            for (int i = 0; i < nc; i++) std::fprintf(stderr, " %d", keep[bp[i]]);
            for (int i = 1; i < nc; i++) std::fprintf(stderr, " [%d]", d[bp[i - 1]][bp[i]]);
            std::fprintf(stderr, "\n");
        }
    }
    std::vector<int> head((size_t)NL * nchk * SLOT, -1);
    // per cell an antichain of masks (per door state): one pass rejects a dominated newcomer or unlinks the states it
    // dominates (with an antichain both cannot happen). The chain entries (mask, doors, next) sit in one array.
    struct NE { Mask m; uint32_t d; int nx; };
    struct Store { std::vector<Node> nodes; std::vector<NE> ne; std::vector<Link> lk; std::vector<int> touched, fin;
        void clear() { nodes.clear(); ne.clear(); lk.clear(); touched.clear(); fin.clear(); } };
    auto insertIn = [&](Store &S, const Node &nd, const Link &l) -> int {
        size_t key = ((size_t)nd.lat * nchk + nd.cur) * SLOT + nd.id;
        const bool had = head[key] >= 0;
        for (int q = head[key], prev = -1; q >= 0;) {
            NE &e = S.ne[q];
            const int nx = e.nx;
            if (e.d == nd.doors) {
                if (superset ? ((e.m & nd.mask) == nd.mask) : (e.m == nd.mask)) {
                    if (e.m == nd.mask && popcnt(nd.all) > popcnt(S.nodes[q].all)) { S.nodes[q].all = nd.all; S.lk[S.nodes[q].ref] = l; }
                    return -1;
                }
                if (superset && (nd.mask & e.m) == e.m) {
                    S.nodes[q].alive = false;
                    if (prev < 0) head[key] = nx; else S.ne[prev].nx = nx;
                    q = nx;
                    continue;
                }
            }
            prev = q; q = nx;
        }
        if (!had) S.touched.push_back((int)key);
        Node n2 = nd; n2.ref = (int)S.lk.size(); n2.alive = true;
        S.nodes.push_back(n2); S.ne.push_back(NE{nd.mask, nd.doors, head[key]});
        head[key] = (int)S.nodes.size() - 1;
        S.lk.push_back(l);
        return (int)S.nodes.size() - 1;
    };
    Store G;                                   // this frame's states (after the shards are merged)
    auto insert = [&](const Node &nd, const Link &l) { return insertIn(G, nd, l); };
    // doors on the next frame: a playing door advances, a key touched now starts its door (simplified: gone at once)
    auto nextDoors = [&](uint32_t doors, uint8_t keyAt, bool simp) {
        uint32_t nd = doors;
        for (int d = 0; d < ndoor; d++) {
            int f = dframe(doors, d);
            if (f > 1) nd = setDframe(nd, d, std::min(26, f + 1));
            else if ((keyAt >> d) & 1) nd = setDframe(nd, d, simp ? 26 : 2);
        }
        return nd;
    };
    std::vector<int> &finishers = G.fin;      // nodes finishing on this frame
    // children go to one of NS shards by cell, each shard keeps its own states (a cell's states are all in one shard),
    // so shards insert in parallel; the shard count is fixed, so the result does not depend on the thread count
    const int NS = 16;
    struct Cand { Node n; Link l; bool fin; };
    struct Out { std::vector<Cand> cand[16]; std::vector<std::pair<Node, Link>> deaths; bool fdo = false; int minF = INF; int deN = -1; Link deL{}; long hist[64] = {}; };
    Pool pool(o.threads);
    const int batchChunks = std::max(4, pool.T * 4);
    std::vector<Out> outs(batchChunks);
    std::vector<Store> sh(NS);
    auto shardOf = [&](const Node &n) { return (int)(((((size_t)n.lat * nchk + n.cur) * SLOT + n.id) >> 6) % NS); };   // runs of 64 cells
    // a route from its last step back through the links; lastDies: the last step is a death on the finish (deathend)
    auto makeFrom = [&](int layer, Link last, Bf2Result &X, std::vector<std::pair<int, int>> &lc, bool lastDies) {
            std::vector<std::pair<int, Link>> steps;
            steps.push_back({layer, last});
            int ref = last.pr; layer = last.pl;
            while (layer > 0) { Link l = link[layer][ref]; steps.push_back({layer, l}); layer = l.pl; ref = l.pr; }
            std::reverse(steps.begin(), steps.end());
            auto posOf = [&](int k, int id) { return std::make_pair(lat[k].X(ci_(id)), lat[k].Y(cj_(id))); };
            Mask fm = coinAtAll[K0][s0];
            lc.assign(1, {K0, s0});          // lattice and cell per frame
            X.pos.push_back(posOf(K0, s0)); X.coins.push_back(popcnt(fm)); X.masks.push_back(fm); X.doors.push_back(doors0);
            for (int c = 0; c < ncAll; c++) if ((int)(fm >> c) & 1) X.order.push_back(c);
            std::string in;
            for (auto &st : steps) {
                const Link &l = st.second;
                if (l.mv == 9) {
                    std::pair<long, long> dp = X.pos.back(); auto dlc = lc.back();
                    int cAtDeath = X.coins.back();
                    while ((int)X.pos.size() <= st.first) {
                        bool last = (int)X.pos.size() == st.first;
                        X.moves.push_back(9); X.qual.push_back(1);
                        X.pos.push_back(last ? posOf(l.lat, l.id) : dp);
                        lc.push_back(last ? std::make_pair((int)l.lat, l.id) : dlc);
                        if (last) fm &= (allN | (l.cur == 1 ? allS : 0));
                        X.coins.push_back(last ? popcnt(fm) : cAtDeath);
                        X.masks.push_back(fm);
                        X.doors.push_back(doors0);
                        if (!in.empty()) in += ' ';
                        in += '*';
                    }
                    X.deaths++;
                    continue;
                }
                X.moves.push_back(l.mv); X.qual.push_back(l.q);
                if (!l.q) X.lowFrames++;
                X.pos.push_back(posOf(l.lat, l.id)); lc.push_back({l.lat, l.id});
                X.doors.push_back(l.doors);
                // the death frame itself collects nothing (the next layer's link is the respawn)
                bool deathStep = false;
                if (&st != &steps.back()) { auto nx = (&st)[1]; deathStep = nx.second.mv == 9; }
                else deathStep = lastDies;
                if (!deathStep) {
                    Mask cm = coinAtAll[l.lat][l.id] & ~fm;
                    for (int c = 0; c < ncAll; c++) if ((int)(cm >> c) & 1) X.order.push_back(c);
                    fm |= cm;
                }
                X.coins.push_back(popcnt(fm));
                X.masks.push_back(fm);
                if (!in.empty()) in += ' ';
                in += mvName(l.mv, l.q);
            }
            X.inputs = in;
            X.held = fm;
            };
    auto verify = [&](Bf2Result &X, const std::vector<std::pair<int, int>> &lc, bool lastDies) {
            // simplified doors: replay the route with the game's door animation (doors open over 25 frames); the route
            // stands only if every position and every death matches
            if (simple) {
                std::vector<uint32_t> ex{doors0};
                uint32_t dx = doors0; int k = K0, id = s0;
                X.doorCheck = 1;
                for (size_t f = 0; f < X.moves.size(); f++) {
                    int mv = X.moves[f];
                    if (mv == 9) {
                        bool last = f + 1 == X.moves.size() || X.moves[f + 1] != 9;
                        if (last) { dx = doors0; k = lc[f + 1].first; id = lc[f + 1].second; }
                        ex.push_back(doors0);
                        continue;
                    }
                    const Lat2 &g = lat[k]; int q = X.qual[f];
                    int p = g.push(q, ci_(id) + DXS[mv], cj_(id) + DYS[mv], dx, g.active(dx));
                    bool dies = p >= 0 && deadAt(k, p, q, (int)f + 1);
                    bool expect = f + 1 < X.moves.size() ? X.moves[f + 1] == 9 : lastDies;
                    if (p != lc[f + 1].second || k != lc[f + 1].first || dies != expect) { X.doorCheck = -((int)f + 1); break; }
                    ex.push_back(dx);
                    dx = nextDoors(dx, g.keyAt[p], false);
                    id = p;
                }
                if (X.doorCheck > 0) X.doors = ex;
            }
            };
    auto csvOf = [&](Bf2Result &R) {
            // TAS mod recording: frame f holds the keys applied by move f+1 and the position before it
            std::string csv;
            for (int f = 0; f < (int)R.moves.size(); f++) {
                int mv = R.moves[f];
                int dx = mv == 9 ? 0 : DXS[mv], dy = mv == 9 ? 0 : DYS[mv];
                char b[160];
                auto num = [](long tw) { char s[32]; if (tw % 20 == 0) std::snprintf(s, 32, "%ld", tw / 20); else std::snprintf(s, 32, "%g", tw / 20.0); return std::string(s); };
                std::snprintf(b, sizeof b, "%s,%s,%s,%s,%s,%s,%d", dy < 0 ? "true" : "false", dy > 0 ? "true" : "false",
                              dx < 0 ? "true" : "false", dx > 0 ? "true" : "false",
                              num(R.pos[f].first).c_str(), num(R.pos[f].second).c_str(), R.qual[f]);
                if (!csv.empty()) csv += ' ';
                csv += b;
            }
            R.csv = csv;
    };
    // deathend: the first frame a state reaches the finish with every coin while an enemy hits it (the finish test of
    // the next frame comes before the death), kept as its own route
    int deFrame = -1; Link deLink{};
    auto attachDE = [&](Bf2Result &out, int before) {
        if (deFrame < 0 || deFrame >= before) return;
        Bf2Result X = R; X.frame = deFrame; X.deathEnd.reset();
        std::vector<std::pair<int, int>> lc;
        makeFrom(deFrame, deLink, X, lc, true);
        if (simple) verify(X, lc, true);
        csvOf(X);
        out.deathEnd = std::make_shared<Bf2Result>(std::move(X));
    };
    for (int t = 1; t <= o.maxT; t++) {
        if (cancel && cancel->load()) { R.cancelled = true; return R; }
        tNow = t;
        setFrame(t);
        if (uncached >= 0)
            for (int q = 0; q < 2; q++) if ((quals >> q) & 1) efU[q] = EGroups::filter(L.enemyFrame(q, t), E.g[uncached].keys);
        G.clear();
        for (auto &x : sh) x.clear();
        // expand the nodes in chunks on the pool, then insert the children in node order (same result for any
        // number of threads)
        std::vector<std::pair<Node, Link>> deaths;
        const int nCur = (int)cur.size();
        const int CH = 512, nChunk = (nCur + CH - 1) / CH;
        for (int c0 = 0; c0 < nChunk; c0 += batchChunks) {
            const int c1 = std::min(nChunk, c0 + batchChunks);
            pool.run(c1 - c0, [&, c0](int ci) {
                Out &out = outs[ci];
                for (auto &v : out.cand) v.clear();
                out.deaths.clear(); out.fdo = false; out.minF = INF; out.deN = -1;
                const int n0 = (c0 + ci) * CH, n1 = std::min(nCur, n0 + CH);
                for (int n = n0; n < n1; n++) {
                    const Node &a = cur[n];
                    if (!a.alive) continue;
                    const Lat2 &g = lat[a.lat];
                    const uint8_t act = g.active(a.doors);
                    int ai = ci_(a.id), aj = cj_(a.id);
                    for (int k = 0; k < 9; k++) {
                        int bi = ai + DXS[k], bj = aj + DYS[k];
                        if (!playerCell(bi, bj)) continue;
                        int seenP[2] = {-2, -2}; bool seenD[2] = {false, false};
                        for (int qi = 1; qi >= 0; qi--) {           // HIGH first: LOW only where it gives something new
                            if (!((quals >> qi) & 1)) continue;
                            int p = g.push(qi, bi, bj, a.doors, act);
                            if (p < 0) continue;
                            bool die = dead(a.lat, p, qi);
                            bool dup = false;
                            for (int z = 0; z < 2; z++) if (seenP[z] == p && seenD[z] == die) dup = true;
                            if (dup) continue;
                            seenP[qi] = p; seenD[qi] = die;
                            Link l{t - 1, a.ref, p, a.doors, (uint8_t)a.lat, (uint8_t)k, (uint8_t)qi, a.cur};
                            if (die) {
                                // finish is tested at the start of the next frame, before the fade
                                if (g.finAt[p] && popcnt(a.mask) == need) {
                                    out.fdo = true;
                                    // a deathend needs every coin, untracked ones too
                                    if (out.deN < 0 && (allTracked || (a.all & allCoins) == allCoins)) { out.deN = n; out.deL = l; }
                                }
                                if (!o.deaths) continue;
                                int c2 = settle(a.cur, g.chkAt[p]);
                                l.cur = (uint8_t)c2;
                                int rc = o.respawnCheck1 ? 0 : c2;
                                int rk = chkLat[rc], rcell = chkCell(rc);
                                Mask km = a.mask & (keepN | (c2 == 1 ? keepS : 0));
                                int lbr = LBf(rk, rcell, km, c2, doors0);
                                if (lbr >= INF) continue;
                                if (o.target && t + FADE + lbr > o.target) { out.minF = std::min(out.minF, t + FADE + lbr); continue; }
                                out.deaths.push_back({Node{rk, rcell, doors0, km, 0, (uint8_t)c2, true, a.all & (allN | (c2 == 1 ? allS : 0))}, l});
                                continue;
                            }
                            uint32_t nd = nextDoors(a.doors, g.keyAt[p], simple);
                            const bool coinsOn = !simple || keysDone(nd);   // simplified doors: keys first
                            Mask cm = coinsOn ? g.coinAt[p] : (Mask)0;
                            Mask m = a.mask | cm;
                            if (popcnt(m) > need) continue;
                            int c2 = step(a.cur, g.chkAt[p]);
                            l.cur = (uint8_t)c2;
                            bool fin = g.finAt[p] && popcnt(m) == need;
                            if (fin) out.fdo = true;
                            int lbv = LBf(a.lat, p, m, c2, nd);
                            if (useDyn && lbv < INF) lbv = std::max(lbv, dynLB(a.lat, p, m, c2, t));
                            if (lbv >= INF) continue;
                            if (o.target && t + lbv > o.target) { out.minF = std::min(out.minF, t + lbv); int dl = t + lbv - o.target; out.hist[dl < 63 ? dl : 63]++; continue; }
                            Node cn{a.lat, p, nd, m, 0, (uint8_t)c2, true, a.all | (coinsOn ? coinAtAll[a.lat][p] : (Mask)0)};
                            out.cand[shardOf(cn)].push_back({cn, l, fin});
                        }
                    }
                }
            });
            pool.run(NS, [&, c0, c1](int s) {
                for (int ci = 0; ci < c1 - c0; ci++)
                    for (auto &c : outs[ci].cand[s]) {
                        int qn = insertIn(sh[s], c.n, c.l);
                        if (c.fin && qn >= 0) sh[s].fin.push_back(qn);
                    }
            });
            for (int ci = 0; ci < c1 - c0; ci++) {
                Out &out = outs[ci];
                if (out.fdo && (R.frameDeathOK < 0 || R.frameDeathOK > t)) R.frameDeathOK = t;
                R.nextBound = std::min(R.nextBound, out.minF);
                for (int z = 0; z < 64; z++) { R.pruneHist[z] += out.hist[z]; out.hist[z] = 0; }
                if (deFrame < 0 && out.deN >= 0) { deFrame = t; deLink = out.deL; }
                for (auto &d : out.deaths) deaths.push_back(d);
            }
        }
        // merge the shards (local indices -> frame indices)
        for (int s = 0; s < NS; s++) {
            Store &S = sh[s];
            const int off = (int)G.nodes.size(), lkOff = (int)G.lk.size();
            for (auto &n : S.nodes) { G.nodes.push_back(n); G.nodes.back().ref += lkOff; }
            for (auto &e : S.ne) G.ne.push_back(NE{e.m, e.d, e.nx >= 0 ? e.nx + off : -1});
            G.lk.insert(G.lk.end(), S.lk.begin(), S.lk.end());
            for (int key : S.touched) { head[key] += off; G.touched.push_back(key); }
            for (int f : S.fin) G.fin.push_back(f + off);
        }
        for (auto &d : deaths) {
            G.lk.push_back(d.second);
            Link rl{t, (int)G.lk.size() - 1, d.first.id, d.first.doors, (uint8_t)d.first.lat, 9, 1, d.first.cur};
            auto &pv = pending[t + FADE];
            bool dup = false;
            for (auto &x : pv)
                if (x.first.lat == d.first.lat && x.first.id == d.first.id && x.first.cur == d.first.cur &&
                    (x.first.mask & d.first.mask) == d.first.mask) { dup = true; break; }
            if (!dup) pv.push_back({d.first, rl});
        }
        auto it = pending.find(t);
        if (it != pending.end()) {
            for (auto &x : it->second) insert(x.first, x.second);
            pending.erase(it);
        }
        for (int p : G.touched) head[p] = -1;
        link.push_back(G.lk);
        auto &nxt = G.nodes;
        long alive = 0;
        for (auto &x : nxt) alive += x.alive;
        R.states += alive;
        if (!o.quiet && t % 100 == 0) std::fprintf(stderr, "  t=%d states=%ld\n", t, alive);
        if (!finishers.empty()) {
            R.frame = t;
            // several routes may finish on this frame: prefer one that survives the real doors, then the most coins
            // (untracked coins included, which can save a round of coin tracking)
            Bf2Result B; int bestScore = -1, tried = 0;
            for (int fn : finishers) {
                if (!nxt[fn].alive) continue;
                if (++tried > 3000) break;
                Bf2Result X = R; std::vector<std::pair<int, int>> lc;
                makeFrom(t, link[t][nxt[fn].ref], X, lc, false);
                if (simple) verify(X, lc, false);
                int score = 2 * popcnt(X.held) + (!simple || X.doorCheck > 0 ? 1000 : 0);
                if (score > bestScore) { bestScore = score; B = std::move(X); }
                if (popcnt(B.held) == ncAll && (!simple || B.doorCheck > 0)) break;
            }
            csvOf(B);
            attachDE(B, t);
            return B;
        }
        if (alive == 0 && pending.empty()) { attachDE(R, INF); return R; }
        cur.clear();
        for (auto &x : nxt) if (x.alive) cur.push_back(x);
    }
    attachDE(R, INF);
    return R;
}

Bf2Result runBf2Auto(const SwfData &D, int level, const Level2 &L, const Opts2 &o, const std::atomic<bool> *cancel) {
    Bf2Prep P; P.build(L, o);
    if (!o.quiet) {
        std::fprintf(stderr, "  lattices %d, doors %s, enemies:", P.NL(), P.ndoor ? (P.simple ? "simplified" : "exact") : "none");
        for (auto &G : P.E.g) if (!G.keys.empty()) std::fprintf(stderr, " [%zu %s]", G.keys.size(), !G.cached ? "uncached" : G.P == 1 && &G == &P.E.g[0] ? "stationary" : ("cycle " + std::to_string(G.P) + (G.t0 ? "+" + std::to_string(G.t0) : "")).c_str());
        std::fprintf(stderr, "\n");
    }
    auto runBf2 = [&P](const Level2 &, int need, const Opts2 &oo, const std::atomic<bool> *c, const std::vector<int> *act) {
        return whg::runBf2(P, need, oo, c, act);
    };
    int need = D.coinsFor(level);
    int nall = (int)L.coins.size();
    // coins tracked: all when few; else start with none and add every coin a found route misses
    std::vector<int> active;
    static const int trackAll = getenv("WHG_TRACKALL") ? atoi(getenv("WHG_TRACKALL")) : 16;
    if (nall <= trackAll) for (int c = 0; c < nall; c++) active.push_back(c);
    int base = 0;
    for (;;) {
        Bf2Result B;
        if (o.target) B = runBf2(L, need, o, cancel, &active);
        else {
            Opts2 o1 = o; o1.target = 1; o1.quiet = true;
            Bf2Result P = runBf2(L, need, o1, cancel, &active);
            if (P.cancelled) return P;
            if (P.lb0 >= (1 << 28)) return P;
            base = std::max(base, P.lb0);
            if (!o.quiet) std::fprintf(stderr, "  %zu coins tracked: lower bound %d\n", active.size(), P.lb0);
            // targets just above the best known bound; a failed search raises the bound to the smallest frame count it
            // had to prune (nothing finishes earlier), so the successful search runs with little slack
            static const std::vector<int> ladder = [] {
                std::vector<int> v;
                if (const char *e = getenv("WHG_LADDER")) { std::string s = e, c; for (char ch : s + ",") { if (ch == ',') { if (!c.empty()) v.push_back(atoi(c.c_str())); c.clear(); } else c += ch; } }
                if (v.empty()) v = {0, 2, 5, 10, 20, 40, 80, 160, 320, 640};
                v.push_back(-1);
                return v;
            }();
            // default: the next target lets in about as many cut states as the failed search expanded (the cut states'
            // overshoot is counted per frame), so each search roughly doubles the last: few repeats of the early frames
            static const double grow = getenv("WHG_GROW") ? atof(getenv("WHG_GROW")) : 0.0;
            if (grow > 0) {
                int target = base, lastStep = 1;
                for (int pass = 0; pass < 40; pass++) {
                    Opts2 o2 = o; o2.target = target;
                    if (pass == 39) { o2.target = 0; o2.maxT = std::max(o.maxT, base + 600); }
                    B = runBf2(L, need, o2, cancel, &active);
                    if (getenv("WHG_PASSDBG")) std::fprintf(stderr, "    pass target %d -> frame %d nextBound %d states %ld\n", o2.target, B.frame, B.nextBound, B.states);
                    if (B.frame >= 0 || B.cancelled || o2.target == 0) break;
                    if (B.nextBound >= (1 << 28)) break;          // nothing was pruned: no route at all
                    if (getenv("WHG_PASSDBG")) { long c = 0; std::fprintf(stderr, "      cut:"); for (int z = 1; z < 64; z++) { c += B.pruneHist[z]; if (z % 8 == 0 || z == 63) std::fprintf(stderr, " <=%d:%ld", z, c); } std::fprintf(stderr, "\n"); }
                    long cum = 0; int d = 0;
                    const double want = grow * (double)std::max(1L, B.states);
                    for (int z = 1; z < 64 && !d; z++) { cum += B.pruneHist[z]; if (cum >= want) d = z; }
                    if (!d) d = std::min(1000, std::max(64, 2 * lastStep));
                    lastStep = d;
                    target = std::max(B.nextBound, target + d);
                    base = std::max(base, B.nextBound);
                }
            } else
            for (int slack : ladder) {
                Opts2 o2 = o; o2.target = slack < 0 ? 0 : base + slack;
                if (slack < 0) o2.maxT = std::max(o.maxT, base + 600);
                B = runBf2(L, need, o2, cancel, &active);
                if (getenv("WHG_PASSDBG")) std::fprintf(stderr, "    pass target %d -> frame %d nextBound %d states %ld\n", o2.target, B.frame, B.nextBound, B.states);
                if (B.frame >= 0 || B.cancelled) break;
                if (B.nextBound >= (1 << 28)) break;          // nothing was pruned: no route at all
                base = std::max(base, B.nextBound);
            }
        }
        if (B.simpleDoors && B.frame >= 0 && B.doorCheck < 0 && !B.cancelled) {
            // the simplified-door route does not survive the real door animation: search again with exact doors
            if (!o.quiet) std::fprintf(stderr, "  simplified-door route %d fails at frame %d with the real doors; exact doors\n", B.frame, -B.doorCheck);
            Opts2 oe = o; oe.doorMode = 0;
            Bf2Result X = runBf2Auto(D, level, L, oe, cancel);
            X.doorCheck = B.doorCheck;
            return X;
        }
        if (B.frame < 0 || B.cancelled || o.nocoins || need != nall) return B;
        if ((int)active.size() == nall) return B;
        std::vector<int> missed;
        for (int c = 0; c < nall; c++) if (!((int)(B.held >> c) & 1)) missed.push_back(c);
        if (missed.empty()) return B;
        // add the missed coins farthest from the route first, a few at a time: every search is a valid lower
        // bound, and a route that happens to collect the untracked coins ends the loop
        std::vector<std::pair<long, int>> far;
        for (int c : missed) {
            const Box &bx = L.coins[c];
            long cx = (bx.x0 + bx.x1) / 2, cy = (bx.y0 + bx.y1) / 2, best = 1L << 30;
            for (auto &p : B.pos) best = std::min(best, std::max(std::labs(p.first - cx), std::labs(p.second - cy)));
            far.push_back({-best, c});
        }
        std::sort(far.begin(), far.end());
        static const int addEnv = getenv("WHG_ADDN") ? atoi(getenv("WHG_ADDN")) : 4;
        // adaptive (WHG_ADDN=-1): half of the missed coins per round, at least 4
        int addN = addEnv >= 0 ? addEnv : std::max(4, ((int)missed.size() + 1) / 2);
        for (int k = 0; k < (int)far.size() && k < addN; k++)
            if (std::find(active.begin(), active.end(), far[k].second) == active.end()) active.push_back(far[k].second);
        if (!o.quiet) std::fprintf(stderr, "  route %d misses %zu coins (bound %d, %ld states); tracking %zu\n", B.frame, missed.size(), B.lb0, B.states, active.size() + 0);
        std::sort(active.begin(), active.end());
        base = std::max(base, B.frame);
    }
}

}  // namespace whg

namespace whg {
// Replay a recording (frames of dx, dy, quality) with the bruteforcer's model; one line per frame on stdout.
// ta: enemies with last-drawn edges (TA) instead of fresh edges; noEnemies: ignore enemy deaths.
// Returns the finish frame, or -(frame) of the first death, or 0.
int simulate2(const Level2 &L, const std::vector<std::array<int, 3>> &in, const std::vector<std::pair<long, long>> *expect,
              bool ta, bool noEnemies, bool verbose) {
    Lat2 g; g.build(L, L.checkPos[0].first, L.checkPos[0].second, 3);
    int ci = (int)((L.checkPos[0].first - g.sx) / 60), cj = (int)((L.checkPos[0].second - g.sy) / 60);
    uint32_t doors = 0;
    for (size_t d = 0; d < L.doors.size(); d++) doors = setDframe(doors, (int)d, 1);
    double hwx = g.hw, hhy = g.hh;
    Mask held = g.coinAt[cid(ci, cj)];
    int firstDeath = 0;
    for (size_t t = 1; t <= in.size(); t++) {
        int q = in[t - 1][2];
        long X0 = g.X(ci), Y0 = g.Y(cj);
        if (expect && t - 1 < expect->size() && ((*expect)[t - 1].first != X0 || (*expect)[t - 1].second != Y0) && !((*expect)[t - 1].first == 0 && (*expect)[t - 1].second == 0))
            std::printf("MISMATCH before frame %zu: model (%g, %g) recording (%g, %g)\n", t, X0 / 20.0, Y0 / 20.0,
                        (*expect)[t - 1].first / 20.0, (*expect)[t - 1].second / 20.0);
        int bi = ci + in[t - 1][0], bj = cj + in[t - 1][1];
        int p = g.push(q, bi, bj, doors, g.active(doors));
        ci = ci_(p); cj = cj_(p);
        EnemyFrame ef = ta ? L.enemyFrame(q, (int)t) : L.enemyFrameFresh(q, (int)t);   // TA also on a switch frame (measured)
        double x = (double)g.X(ci) / 20.0, y = (double)g.Y(cj) / 20.0;
        const double xs[9] = {x, x + hwx, x - hwx, x, x, x + hwx, x - hwx, x + hwx, x - hwx};
        const double ys[9] = {y, y, y, y - hhy, y + hhy, y + hhy, y + hhy, y - hhy, y - hhy};
        Quality save = g_q; g_q = qualityModel(q);
        int hitN = -1;
        for (int n = 0; n < 9 && hitN < 0; n++) if (Level::enemiesHit(ef, L.probeX(q, twOf(xs[n])), L.probeY(q, twOf(ys[n])))) hitN = n;
        g_q = save;
        const Mask heldBefore = held;
        if (hitN < 0) held |= g.coinAt[p];   // coins need moveReady: a death frame collects nothing
        uint32_t nd = doors;
        for (size_t d = 0; d < L.doors.size(); d++) {
            int f = dframe(doors, (int)d);
            if (f > 1) nd = setDframe(nd, (int)d, std::min(26, f + 1));
            else if ((g.keyAt[p] >> d) & 1) nd = setDframe(nd, (int)d, 2);
        }
        doors = nd;
        if (verbose || hitN >= 0)
            std::printf("%zu q%d (%g, %g) coins %d%s%s\n", t, q, x, y, popcnt(held), hitN >= 0 ? " DEATH probe " : "", hitN >= 0 ? std::to_string(hitN).c_str() : "");
        if (hitN >= 0 && !noEnemies) {
            // deathend: the next frame's finish test runs before the fade and does not look at the death
            if (g.finAt[p] && popcnt(heldBefore) == (int)L.coins.size()) { std::printf("FINISH at frame %zu (deathend: an enemy hits on the finishing frame)\n", t); return (int)t; }
            if (!firstDeath) firstDeath = (int)t;
            return -(int)t;
        }
        if (g.finAt[p] && popcnt(held) == (int)L.coins.size()) { std::printf("FINISH at frame %zu\n", t); return (int)t; }
    }
    return 0;
}
}  // namespace whg
