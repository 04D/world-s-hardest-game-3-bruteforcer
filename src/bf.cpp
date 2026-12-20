// bf.cpp — corrected bruteforcer and SWF replica
#include "bf.hpp"
#include <cstdio>
#include <deque>
#include <functional>
#include <map>

namespace whg {



// ---------------------------------------------------------------- resolutions
static int hdOf(int H) { return (int)std::floor(1.375 * H + 0.625); }
static Res resH(int H) { return {hdOf(H) + 1, H, std::to_string(H) + "h"}; }
static Res resHD(int H) { return {hdOf(H), H, std::to_string(H) + "hd"}; }
static Res resW(int W) { return {W, (int)std::ceil(W / 1.375) + 2, std::to_string(W) + "w"}; }
// World's Hardest Game 2 (700x500 stage): <H>h = first width past the stretch range at both qualities (bars left
// and right), <H>hd = a width stretched at HIGH (hidden), <W>w = first height past the stretch range (bars top and bottom)
static bool stretched(int W, int H, int aa, int SW, int SH) {
    float kx = (float)W / (float)SW; double d = (double)kx * SH - H;
    return (long)W * SH != (long)H * SW && d > -1.0 / aa && d < 2.0 / aa;
}
static Res res2H(int H) { int W = (int)std::floor(1.4 * H); while (W * 5 <= H * 7 || stretched(W, H, 1, 14000, 10000)) W++; return {W, H, std::to_string(H) + "h"}; }
static Res res2HD(int H) {
    // heights that are a multiple of 5 (exact 7:5 width) have no hidden width at HIGH
    for (int W = (int)std::floor(1.4 * H) - 2; W <= (int)std::ceil(1.4 * H) + 2; W++)
        if (stretched(W, H, 4, 14000, 10000)) return {W, H, std::to_string(H) + "hd"};
    throw std::runtime_error(std::to_string(H) + "hd: no window width is hidden at HIGH for this height (heights that are multiples of 5 have none)");
}
// <H>hdl: every width that is stretched (hidden) at LOW or HIGH for this height; the HIGH one is always among them
static std::vector<Res> res2HDL(int H) {
    std::vector<Res> v;
    for (int W = (int)std::floor(1.4 * H) - 4; W <= (int)std::ceil(1.4 * H) + 4; W++)
        if (stretched(W, H, 1, 14000, 10000))
            v.push_back({W, H, std::to_string(H) + (stretched(W, H, 4, 14000, 10000) ? "hd" : "hdl")});   // hd: hidden at both, hdl: LOW only
    return v;
}
static Res res2W(int W) { int H = (int)std::floor(W / 1.4); while (W * 5 >= H * 7 || stretched(W, H, 1, 14000, 10000)) H++; return {W, H, std::to_string(W) + "w"}; }
int g_resGame = 1;
std::vector<Res> parseRes(const std::string &s) {
    std::vector<Res> out;
    size_t x = s.find('x');
    if (x != std::string::npos && isdigit((unsigned char)s[0]) && s.find('-') == std::string::npos) {
        int W = std::stoi(s.substr(0, x)), H = std::stoi(s.substr(x + 1));
        out.push_back({W, H, std::to_string(W) + "x" + std::to_string(H)});
        return out;
    }
    std::string body = s, suf;
    int step = 1;
    size_t sl = body.find('/');
    if (sl != std::string::npos) { step = std::stoi(body.substr(sl + 1)); body = body.substr(0, sl); }
    if (body.size() > 3 && body.compare(body.size() - 3, 3, "hdl") == 0) { suf = "hdl"; body.resize(body.size() - 3); }
    else if (body.size() > 2 && body.compare(body.size() - 2, 2, "hd") == 0) { suf = "hd"; body.resize(body.size() - 2); }
    else if (!body.empty() && (body.back() == 'h' || body.back() == 'w')) { suf = body.substr(body.size() - 1); body.pop_back(); }
    else throw std::runtime_error("bad resolution: " + s);
    int a, b;
    size_t d = body.find('-');
    if (d == std::string::npos) a = b = std::stoi(body);
    else { a = std::stoi(body.substr(0, d)); b = std::stoi(body.substr(d + 1)); }
    for (int v = a; v <= b; v += step) {
        if (g_resGame == 2) {
            if (suf == "hdl") { auto r = res2HDL(v); out.insert(out.end(), r.begin(), r.end()); }
            else if (suf == "h") out.push_back(res2H(v));
            else if (suf == "hd") {   // in a range, heights without a hidden width are skipped
                try { out.push_back(res2HD(v)); } catch (std::exception &) { if (a == b) throw; }
            }
            else out.push_back(res2W(v));
        } else if (suf == "hdl") throw std::runtime_error("hdl (all hidden widths at LOW and HIGH) is for World's Hardest Game 2; use hd for WHG1");
        else if (suf == "h") out.push_back(resH(v));
        else if (suf == "hd") out.push_back(resHD(v));
        else out.push_back(resW(v));
    }
    return out;
}
// index into the SWF's targetTimes table (onPlayerEnterFrame)
int swfResIndex(int W, int H) {
    int hd = (int)(H * 11.0 / 8.0 + 0.7);
    if (W > hd) return (int)(H / 8.0 * 7.0 - 350.1);
    if (W < hd) return (int)(W / 11.0 * 10.0 + 79.05);
    return H + 1005;
}

// ---------------------------------------------------------------- lattice
// Positions reachable from check1 lie on a 3 px (60 twip) lattice.  Cell (i, j) <-> stage twips
// (60 i + sx, 60 j + sy) with sx = check1.x mod 60, exactly as the SWF's shiftX/shiftY.
static const int NX = 184, NY = 134, MG = 6, GX = NX + 2 * MG, GY = NY + 2 * MG;
const int DXS[9] = {1, 1, 1, 0, 0, 0, -1, -1, -1};   // helpArrayLol order
const int DYS[9] = {1, 0, -1, 1, 0, -1, 1, 0, -1};
static inline int cid(int i, int j) { return (i + MG) * GY + (j + MG); }
static inline int ci_(int id) { return id / GY - MG; }
static inline int cj_(int id) { return id % GY - MG; }

struct Lattice {
    const Level *lv;
    long sx, sy; int si, sj;
    std::vector<uint8_t> col;        // walls.hitTest(x, y, true) at the lattice point
    std::vector<int> push;           // cell after doWallCollision, -1 if unusable
    std::vector<Mask> coinAt;        // coins whose bounding box overlaps the player's at this cell
    std::vector<uint8_t> finAt;      // final checkpoint overlaps the player
    int ncoin = 0, need = 0;
    long X(int i) const { return 60L * i + sx; }
    long Y(int j) const { return 60L * j + sy; }
    static bool playerCell(int i, int j) { return i >= -3 && i < NX + 3 && j >= -3 && j < NY + 3; }

    std::vector<uint32_t> chkAt;     // checkpoints (bit i = check i+1) overlapping the player
    std::vector<int> depth;          // 0 = centre not in a wall; else lattice steps from the nearest such cell
    // lattice through stage point (ax, ay) twips; `goal` is the box that ends the level
    void build(const Level &L, long ax, long ay, const Box &goal) {
        lv = &L;
        sx = ((ax % 60) + 60) % 60; sy = ((ay % 60) + 60) % 60;
        si = (int)((ax - sx) / 60); sj = (int)((ay - sy) / 60);
        if (L.playerRel.x1 - L.playerRel.x0 != 360 || L.playerRel.y1 - L.playerRel.y0 != 360)
            throw std::runtime_error("player is not 18x18 px; lattice assumptions do not hold");
        col.assign(GX * GY, 0);
        for (int i = -MG; i < NX + MG; i++)
            for (int j = -MG; j < NY + MG; j++) col[cid(i, j)] = L.wallsHitTw(X(i), Y(j));
        push.assign(GX * GY, -1);
        for (int i = -3; i < NX + 3; i++)
            for (int j = -3; j < NY + 3; j++) {
                int x = i, y = j;                       // r = _width/2 - speed = 6 px = 2 cells
                if (col[cid(x + 2, y)]) x -= 1;
                if (col[cid(x - 2, y)]) x += 1;
                if (col[cid(x, y - 2)]) y += 1;
                if (col[cid(x, y + 2)]) y -= 1;
                if (playerCell(x, y)) push[cid(i, j)] = cid(x, y);
            }
        ncoin = (int)L.coins.size();
        coinAt.assign(GX * GY, 0); finAt.assign(GX * GY, 0); chkAt.assign(GX * GY, 0);
        auto ov = [&](const Box &b, long px, long py) {
            return px + L.playerRel.x0 <= b.x1 && b.x0 <= px + L.playerRel.x1 &&
                   py + L.playerRel.y0 <= b.y1 && b.y0 <= py + L.playerRel.y1;
        };
        for (int i = -3; i < NX + 3; i++)
            for (int j = -3; j < NY + 3; j++) {
                long px = X(i), py = Y(j);
                Mask m = 0;
                for (int c = 0; c < ncoin; c++) if (ov(L.coins[c], px, py)) m |= bit(c);
                coinAt[cid(i, j)] = m;
                finAt[cid(i, j)] = ov(goal, px, py);
                uint32_t k = 0;
                for (size_t c = 0; c < L.checks.size() && c < 32; c++) if (ov(L.checks[c], px, py)) k |= 1u << c;
                chkAt[cid(i, j)] = k;
            }
        depth.assign(GX * GY, 1 << 20);
        std::deque<int> q;
        for (int i = -MG; i < NX + MG; i++)
            for (int j = -MG; j < NY + MG; j++)
                if (!col[cid(i, j)]) { depth[cid(i, j)] = 0; q.push_back(cid(i, j)); }
        while (!q.empty()) {
            int u = q.front(); q.pop_front();
            for (int k = 0; k < 9; k++) {
                int a = ci_(u) + DXS[k], b = cj_(u) + DYS[k];
                if (a < -MG || a >= NX + MG || b < -MG || b >= NY + MG) continue;
                int v = cid(a, b);
                if (depth[v] > depth[u] + 1) { depth[v] = depth[u] + 1; q.push_back(v); }
            }
        }
    }
    // reverse BFS (no enemies) to a set of cells; INF = unreachable
    std::vector<int> distTo(const std::function<bool(int)> &goal) const {
        const int INF = 1 << 29;
        std::vector<int> d(GX * GY, INF);
        if (pred.size() != (size_t)GX * GY) {
            pred.assign(GX * GY, {});
            for (int i = -3; i < NX + 3; i++)
                for (int j = -3; j < NY + 3; j++)
                    for (int k = 0; k < 9; k++) {
                        int a = i + DXS[k], b = j + DYS[k];
                        if (!playerCell(a, b)) continue;
                        int p = push[cid(a, b)];
                        if (p >= 0) pred[p].push_back(cid(i, j));
                    }
        }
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
    mutable std::vector<std::vector<int>> pred;
};

// enemy collision for one step: playerTouchingEnemies(x, y, 9) = centre and +-9 px (3 cells)
struct DeathCache {
    const Lattice *g; EnemyFrame ef; std::vector<int8_t> h;
    void set(const Level &L, const Lattice &G, int t) { g = &G; ef = L.enemyFrame(t); h.assign(GX * GY, -1); }
    bool pt(int i, int j) {
        int8_t &v = h[cid(i, j)];
        if (v < 0) v = Level::enemiesHit(ef, g->lv->probeX(g->X(i)), g->lv->probeY(g->Y(j)));
        return v;
    }
    bool dead(int id) {
        int i = ci_(id), j = cj_(id);
        return pt(i, j) || pt(i + 3, j) || pt(i - 3, j) || pt(i, j - 3) || pt(i, j + 3);
    }
};

const char *moveName(int k) {
    static const char *n[10] = {"RD", "R", "RU", "D", "-", "U", "LD", "L", "LU", "*"};
    return n[k];
}


// ---------------------------------------------------------------- corrected search

// Lower bounds for one lattice (no enemies): reverse breadth-first distances to the goal and to each
// tracked coin, and an exact shortest tour over the remaining coins when there are few enough.
struct LBData {
    const Lattice *G = nullptr;
    int nc = 0, need = 0; bool superset = true, useTail = false;
    Mask full = 0; uint32_t fullS = 0;
    std::vector<int> dFin, dcf, tail;
    std::vector<std::vector<int>> dCoin;
    static constexpr int INF = 1 << 29;
    void build(const Lattice &g, int nc_, int need_) {
        G = &g; nc = nc_; need = need_; superset = (need == nc);
        full = nc >= 128 ? ~(Mask)0 : (bit(nc) - 1);
        fullS = nc <= 22 ? ((1u << nc) - 1) : 0;
        dFin = g.distTo([&](int id) { return g.finAt[id] != 0; });
        dCoin.assign(nc, {});
        for (int c = 0; c < nc; c++) dCoin[c] = g.distTo([&](int id) { return (int)(g.coinAt[id] >> c) & 1; });
        useTail = superset && nc > 0 && nc <= 22;
        if (useTail) {
            std::vector<std::vector<int>> dcc(nc, std::vector<int>(nc + 1, INF));
            for (int a = 0; a < nc; a++)
                for (int id = 0; id < GX * GY; id++)
                    if ((int)(g.coinAt[id] >> a) & 1) {
                        for (int b = 0; b < nc; b++) dcc[a][b] = std::min(dcc[a][b], dCoin[b][id]);
                        dcc[a][nc] = std::min(dcc[a][nc], dFin[id]);
                    }
            tail.assign((size_t)(fullS + 1) * nc, INF);
            for (int S = (int)fullS; S >= 0; S--)
                for (int c = 0; c < nc; c++) {
                    if (!((S >> c) & 1)) continue;
                    int best = INF;
                    if ((uint32_t)S == fullS) best = dcc[c][nc];
                    else
                        for (int b = 0; b < nc; b++)
                            if (!((S >> b) & 1)) best = std::min(best, dcc[c][b] + tail[(size_t)(S | (1 << b)) * nc + b]);
                    tail[(size_t)S * nc + c] = std::min(best, INF);
                }
        }
        dcf.assign(nc, INF);
        for (int c = 0; c < nc; c++)
            for (int id = 0; id < GX * GY; id++)
                if ((int)(g.coinAt[id] >> c) & 1) dcf[c] = std::min(dcf[c], dFin[id]);
    }
    int walk(int id, Mask m) const {
        if (popcnt(m) > need) return INF;
        if (popcnt(m) >= need && (!superset || m == full)) return dFin[id];
        if (!useTail) {
            int lb = dFin[id];
            if (superset) { for (int c = 0; c < nc; c++) if (!((int)(m >> c) & 1)) lb = std::max(lb, dCoin[c][id] + dcf[c]); }
            else { int b = INF; for (int c = 0; c < nc; c++) if (!((int)(m >> c) & 1)) b = std::min(b, dCoin[c][id]); lb = std::max(lb, b); }
            return std::min(lb, INF);
        }
        int b = INF;
        for (int c = 0; c < nc; c++)
            if (!((int)(m >> c) & 1)) b = std::min(b, dCoin[c][id] + tail[(size_t)((uint32_t)m | (1u << c)) * nc + c]);
        return b;
    }
};

static const int FADE = 24;      // death fade: _alpha -= 4 per frame; stored as 1/256 steps it loses 11/256 each time, so it is <= 0 after 24 frames (measured in the projector)

BfResult runBf(const Level &L, int need, const Opts &o, const std::atomic<bool> *cancel, const std::vector<int> *active) {
    BfResult R;
    const int INF = LBData::INF;
    const int nchk = (int)L.checks.size();
    if (nchk < 2) throw std::runtime_error("level has fewer than 2 checkpoints");
    // start, goal, and where a death respawns.  Normal: check1 -> last checkpoint, respawn at the current
    // checkpoint (check1, or an intermediate one touched later).  Backwards: last checkpoint -> check1,
    // respawn always at the last checkpoint (as whg1_level_bruteforce_backwards).
    const int startChk = o.backwards ? nchk - 1 : 0;
    const Box goal = o.backwards ? L.checks[0] : L.checks[nchk - 1];
    std::vector<int> respawnable;
    if (o.backwards) respawnable.push_back(nchk - 1);
    else for (int c = 0; c < nchk - 1; c++) respawnable.push_back(c);
    // one lattice per distinct 3 px alignment among the start and the respawn checkpoints
    std::vector<Lattice> lat; std::vector<int> chkLat(nchk, -1);
    auto alignOf = [](long v) { return ((v % 60) + 60) % 60; };
    std::vector<int> latChk;   // checkpoint the lattice was built through
    auto latFor = [&](int c) {
        for (size_t k = 0; k < latChk.size(); k++)
            if (alignOf(L.checkPos[latChk[k]].first) == alignOf(L.checkPos[c].first) &&
                alignOf(L.checkPos[latChk[k]].second) == alignOf(L.checkPos[c].second)) return (int)k;
        lat.emplace_back(); latChk.push_back(c);
        lat.back().build(L, L.checkPos[c].first, L.checkPos[c].second, goal);
        return (int)lat.size() - 1;
    };
    lat.reserve(nchk);
    chkLat[startChk] = latFor(startChk);
    if (o.deaths) for (int c : respawnable) chkLat[c] = latFor(c);
    const int NL = (int)lat.size();
    auto chkCell = [&](int c) {
        const Lattice &g = lat[chkLat[c]];
        return cid((int)((L.checkPos[c].first - g.sx) / 60), (int)((L.checkPos[c].second - g.sy) / 60));
    };
    // coins: the search tracks `keep` (all, an `active` subset, or none for --nocoins)
    const int ncAll = lat[0].ncoin;
    std::vector<std::vector<Mask>> coinAtAll(NL);
    for (int k = 0; k < NL; k++) coinAtAll[k] = lat[k].coinAt;
    std::vector<int> keep;
    if (o.nocoins) need = 0;
    else if (active && need == ncAll) keep = *active;
    else for (int c = 0; c < ncAll; c++) keep.push_back(c);
    if ((int)keep.size() != ncAll) {
        for (int k = 0; k < NL; k++)
            for (int id = 0; id < GX * GY; id++) {
                Mask m = 0;
                for (size_t q = 0; q < keep.size(); q++) if ((int)(coinAtAll[k][id] >> keep[q]) & 1) m |= bit((int)q);
                lat[k].coinAt[id] = m;
            }
        if (!o.nocoins) need = (int)keep.size();
    }
    const int nc = (int)keep.size();
    R.coinsSearched = nc; R.coinsTotal = ncAll; R.searched = keep;
    const bool superset = (need == nc);
    std::vector<LBData> lb(NL);
    for (int k = 0; k < NL; k++) lb[k].build(lat[k], nc, need);
    // after a death: at least 1 frame to die, the fade, then walking from a respawn point with no coins
    std::vector<int> deathLB(nchk, INF);
    if (o.deaths)
        for (int c = 0; c < nchk; c++)
            for (int r : respawnable)
                if (r >= c || o.backwards) deathLB[c] = std::min(deathLB[c], 1 + FADE + lb[chkLat[r]].walk(chkCell(r), 0));
    auto LBf = [&](int k, int id, Mask m, int cur) { return std::min(lb[k].walk(id, m), deathLB[cur]); };
    // checkpoint update (doCheckpoints): first intermediate checkpoint touched with a higher number
    auto updCur = [&](int k, int id, int cur) {
        if (o.backwards) return cur;
        uint32_t t = lat[k].chkAt[id];
        for (int c = 1; c < nchk - 1; c++) if (((t >> c) & 1) && cur < c) return c;
        return cur;
    };

    struct Node { int lat, id, cur; Mask mask; int ref; bool alive; };
    struct Link { int pl, pr; int id; uint8_t lat, mv, cur; };   // parent layer/ref, cell, move (9 = respawn)
    std::vector<std::vector<Link>> link;
    std::map<int, std::vector<std::pair<Node, Link>>> pending;   // respawns due at a frame
    const int K0 = chkLat[startChk];
    const int s0 = chkCell(startChk);
    std::vector<Node> cur, nxt;
    cur.push_back({K0, s0, startChk, lat[K0].coinAt[s0], 0, true});
    link.push_back({{-1, -1, s0, (uint8_t)K0, 4, (uint8_t)startChk}});
    R.lb0 = LBf(K0, s0, cur[0].mask, startChk);
    const size_t SLOT = (size_t)GX * GY;
    std::vector<int> head((size_t)NL * nchk * SLOT, -1), touched, nextIn;
    std::vector<std::vector<int8_t>> hit(NL);
    EnemyFrame ef;
    auto ptHit = [&](int k, int i, int j) {
        int8_t &v = hit[k][cid(i, j)];
        if (v < 0) v = Level::enemiesHit(ef, L.probeX(lat[k].X(i)), L.probeY(lat[k].Y(j)));
        return v != 0;
    };
    auto dead = [&](int k, int id) {
        int i = ci_(id), j = cj_(id);
        return ptHit(k, i, j) || ptHit(k, i + 3, j) || ptHit(k, i - 3, j) || ptHit(k, i, j - 3) || ptHit(k, i, j + 3);
    };
    std::vector<Link> lk;
    // insert into the layer being built, with dominance on the coin set
    auto insert = [&](const Node &nd, const Link &l) -> int {
        size_t key = ((size_t)nd.lat * nchk + nd.cur) * SLOT + nd.id;
        for (int q = head[key]; q >= 0; q = nextIn[q]) {
            if (!nxt[q].alive) continue;
            Mask e = nxt[q].mask;
            if (superset ? ((e & nd.mask) == nd.mask) : (e == nd.mask)) return -1;
        }
        if (superset)
            for (int q = head[key]; q >= 0; q = nextIn[q])
                if (nxt[q].alive && (nd.mask & nxt[q].mask) == nxt[q].mask) nxt[q].alive = false;
        if (head[key] < 0) touched.push_back((int)key);
        Node n2 = nd; n2.ref = (int)lk.size(); n2.alive = true;
        nxt.push_back(n2); nextIn.push_back(head[key]); head[key] = (int)nxt.size() - 1;
        lk.push_back(l);
        return (int)nxt.size() - 1;
    };
    int finishNode = -1;
    for (int t = 1; t <= o.maxT; t++) {
        if (cancel && cancel->load()) { R.cancelled = true; return R; }
        ef = L.enemyFrame(t);
        for (int k = 0; k < NL; k++) hit[k].assign(SLOT, -1);
        nxt.clear(); nextIn.clear(); lk.clear();
        std::vector<std::pair<Node, Link>> deaths;
        for (int n = 0; n < (int)cur.size(); n++) {
            const Node &a = cur[n];
            if (!a.alive) continue;
            const Lattice &g = lat[a.lat];
            int ai = ci_(a.id), aj = cj_(a.id);
            for (int k = 0; k < 9; k++) {
                int bi = ai + DXS[k], bj = aj + DYS[k];
                if (!Lattice::playerCell(bi, bj)) continue;
                int p = g.push[cid(bi, bj)];
                if (p < 0) continue;
                if (o.backwards && g.depth[p] > g.depth[a.id]) continue;   // may not go further into a wall
                Mask m = a.mask | g.coinAt[p];
                if (popcnt(m) > need) continue;
                int c2 = updCur(a.lat, p, a.cur);
                bool fin = g.finAt[p] && popcnt(m) == need;
                bool die = dead(a.lat, p);
                if (fin && R.frameDeathOK < 0) R.frameDeathOK = t;
                Link l{t - 1, a.ref, p, (uint8_t)a.lat, (uint8_t)k, (uint8_t)c2};
                if (die) {
                    if (o.deaths) {
                        // the fade, then the respawn tick places the player on the current checkpoint
                        int rk = chkLat[c2]; int rc = chkCell(c2);
                        int lbr = LBf(rk, rc, 0, c2);
                        if (lbr < INF && !(o.target && t + FADE + lbr > o.target))
                            deaths.push_back({Node{rk, rc, c2, (Mask)0, 0, true}, l});
                    }
                    continue;
                }
                int lbv = LBf(a.lat, p, m, c2);
                if (lbv >= INF) continue;
                if (o.target && t + lbv > o.target) continue;
                int q = insert(Node{a.lat, p, c2, m, 0, true}, l);
                if (fin && q >= 0 && finishNode < 0) finishNode = q;
            }
        }
        // deaths this frame: keep the death step in this layer (not expandable), respawn after the fade
        for (auto &d : deaths) {
            lk.push_back(d.second);
            Link rl{t, (int)lk.size() - 1, d.first.id, (uint8_t)d.first.lat, 9, (uint8_t)d.first.cur};
            auto &pv = pending[t + FADE];
            bool dup = false;
            for (auto &x : pv) if (x.first.lat == d.first.lat && x.first.id == d.first.id && x.first.cur == d.first.cur) { dup = true; break; }
            if (!dup) pv.push_back({d.first, rl});
        }
        // respawns that happen on this frame join the layer (no checks at the checkpoint itself)
        auto it = pending.find(t);
        if (it != pending.end()) {
            for (auto &x : it->second) insert(x.first, x.second);
            pending.erase(it);
        }
        for (int p : touched) head[p] = -1;
        touched.clear();
        link.push_back(lk);
        long alive = 0;
        for (auto &x : nxt) alive += x.alive;
        R.states += alive;
        if (finishNode >= 0) {
            R.frame = t;
            // walk the links back to the start
            std::vector<std::pair<int, Link>> steps;   // (layer, link)
            int layer = t, ref = nxt[finishNode].ref;
            while (layer > 0) { Link l = link[layer][ref]; steps.push_back({layer, l}); layer = l.pl; ref = l.pr; }
            std::reverse(steps.begin(), steps.end());
            auto posOf = [&](int k, int id) { return std::make_pair(lat[k].X(ci_(id)), lat[k].Y(cj_(id))); };
            Mask fm = coinAtAll[K0][s0];
            R.pos.push_back(posOf(K0, s0)); R.masks.push_back(fm);
            std::vector<int> order; Mask seen = 0;
            for (int c = 0; c < nc; c++) if ((int)(lat[K0].coinAt[s0] >> c) & 1) { order.push_back(keep[c]); seen |= bit(c); }
            std::string in;
            for (auto &st : steps) {
                const Link &l = st.second;
                if (l.mv == 9) {          // fade frames, then the respawn
                    std::pair<long, long> dp = R.pos.back();
                    while ((int)R.pos.size() <= st.first) {
                        R.moves.push_back(9); R.pos.push_back(dp);
                        R.masks.push_back((int)R.pos.size() - 1 == st.first ? (Mask)0 : fm);
                        if (!in.empty()) in += ' ';
                        in += '*';
                    }
                    fm = 0; seen = 0; R.deaths++;
                    continue;
                }
                R.moves.push_back(l.mv);
                R.pos.push_back(posOf(l.lat, l.id));
                fm |= coinAtAll[l.lat][l.id];
                R.masks.push_back(fm);
                Mask cm = lat[l.lat].coinAt[l.id];
                for (int c = 0; c < nc; c++)
                    if (((int)(cm >> c) & 1) && !((int)(seen >> c) & 1)) { order.push_back(keep[c]); seen |= bit(c); }
                if (!in.empty()) in += ' ';
                in += moveName(l.mv);
            }
            R.inputs = in;
            std::string os;
            for (int c : order) os += (os.empty() ? "" : ",") + std::to_string(c);
            R.orders.push_back(os);
            return R;
        }
        if (alive == 0 && pending.empty()) return R;
        cur.clear();
        for (auto &x : nxt) if (x.alive) cur.push_back(x);
    }
    return R;
}

// ---------------------------------------------------------------- SWF replica

SwfResult runSwf(const SwfData &D, const Level &L, int level, const Opts &o) {
    SwfResult R;
    int need = (D.swfCoins.empty() ? D.coins : D.swfCoins).at(level - 1);
    int ncPrep = (level == 9) ? 2 : need;          // coins[8] = 2 during preparation
    // shiftX = check1._X % 3 ; lattice x = i*3 + shiftX
    double cx = L.startX / 20.0, cy = L.startY / 20.0;
    double shX = std::fmod(cx, 3.0), shY = std::fmod(cy, 3.0);
    auto TX = [&](int i, double off) { return (long)std::trunc(((double)i * 3 + shX + off) * 20.0); };
    auto TY = [&](int j, double off) { return (long)std::trunc(((double)j * 3 + shY + off) * 20.0); };
    std::vector<std::vector<int>> wc(184, std::vector<int>(134));
    for (int i = 0; i < 184; i++) for (int j = 0; j < 134; j++) wc[i][j] = L.wallsHitTw(TX(i, 0), TY(j, 0));
    std::vector<std::vector<bool>> valid(184, std::vector<bool>(134, true));
    for (int i = 2; i < 182; i++) for (int j = 2; j < 132; j++)
        if (wc[i + 2][j] + wc[i - 2][j] + wc[i][j + 2] + wc[i][j - 2] > 1) valid[i][j] = false;
    std::vector<std::vector<std::pair<int, int>>> wp(184, std::vector<std::pair<int, int>>(134, {-1, -1}));
    for (int i = 2; i < 182; i++) for (int j = 2; j < 132; j++) {
        int x = i, y = j;   // out-of-range reads are undefined (falsy) in AS2
        auto W = [&](int a, int b) { return a >= 0 && a < 184 && b >= 0 && b < 134 && wc[a][b]; };
        if (W(x + 2, y)) x -= 1;
        if (W(x - 2, y)) x += 1;
        if (W(x, y - 2)) y += 1;
        if (W(x, y + 2)) y -= 1;
        wp[i][j] = {x, y};
    }
    auto in = [](int i, int j) { return i >= 0 && i < 184 && j >= 0 && j < 134; };
    // timeToObject
    std::vector<std::vector<std::vector<int>>> tto;
    for (int u = 0; u <= ncPrep; u++) {
        Box b = (u != ncPrep) ? L.coins.at(u) : L.checks.back();
        auto bh = [&](long x, long y) { return b.x0 <= x && x <= b.x1 && b.y0 <= y && y <= b.y1; };  // hitTest(x,y,false)
        std::vector<std::vector<int>> t(184, std::vector<int>(134, 1000));
        std::vector<int> q;
        for (int i = 0; i < 184; i++) for (int j = 0; j < 134; j++) {
            if (!valid[i][j]) continue;
            long x0 = TX(i, -9), x1 = TX(i, 9), y0 = TY(j, -9), y1 = TY(j, 9);
            if (bh(x0, y0) || bh(x1, y0) || bh(x0, y1) || bh(x1, y1)) { t[i][j] = 0; q.push_back(i); q.push_back(j); }
        }
        for (size_t h = 0; h < q.size(); h += 2) {
            int pi = q[h], pj = q[h + 1], ct = t[pi][pj] + 1;
            for (int k = 0; k < 9; k++) {
                int ni = pi + DXS[k], nj = pj + DYS[k];
                if (!in(ni, nj) || wp[ni][nj].first != pi || wp[ni][nj].second != pj) continue;
                for (int m = 0; m < 9; m++) {
                    int a = ni + DXS[m], c = nj + DYS[m];
                    if (in(a, c) && t[a][c] == 1000 && valid[a][c]) { t[a][c] = ct; q.push_back(a); q.push_back(c); }
                }
            }
        }
        tto.push_back(std::move(t));
    }
    std::vector<std::vector<int>> dbo(ncPrep + 1, std::vector<int>(ncPrep + 1));
    for (int i = 0; i <= ncPrep; i++) for (int j = 0; j <= ncPrep; j++) {
        int mn = 1000;
        for (int k = 0; k < 184; k++) for (int l = 0; l < 134; l++)
            if (tto[i][k][l] == 0 && tto[j][k][l] < mn) mn = tto[j][k][l];
        dbo[i][j] = mn;
    }
    // targetTime: initBruteforce sets bruteforceTimes[L-1], then the resize handler sets targetTimes[resIndex]
    R.resIndex = swfResIndex(L.root.W, L.root.H);
    int target = D.bfTimes.at(level - 1);
    if (!D.targetTimes.empty() && R.resIndex >= 0 && R.resIndex < (int)D.targetTimes.size()) target = D.targetTimes[R.resIndex];
    if (o.target) target = o.target;
    R.target = target;
    const auto &orders = D.orders.at(level);
    int si = (int)(cx / 3), sj = (int)(cy / 3);
    // enemy hit at lattice point (i*3+shiftX, j*3+shiftY) +- 9 px
    for (size_t oi = 0; oi < orders.size(); oi++) {
        const auto &ordd = orders[oi];
        bool bad = false;
        std::vector<int> ord;
        for (double v : ordd) { if (v != std::floor(v) || v < 0 || v > ncPrep) bad = true; ord.push_back((int)v); }
        if (bad) continue;    // e.g. [[0.1]]: timeToObject[0.1] is undefined, every position is culled
        int len = (int)ord.size();
        std::map<std::pair<int, int>, int> reached;   // (x,y) -> coin progress
        reached[{si, sj}] = 0;
        for (int t = 1;; t++) {
            EnemyFrame ef = L.enemyFrame(t);
            auto ehit = [&](int i, int j, double ox, double oy) {
                return Level::enemiesHit(ef, L.probeX(TX(i, ox)), L.probeY(TY(j, oy)));
            };
            std::map<std::pair<int, int>, int> nx;
            for (auto &kv : reached) {
                int px = kv.first.first, py = kv.first.second, pc = kv.second;
                for (int k = 0; k < 9; k++) {
                    int a = px + DXS[k], b = py + DYS[k];
                    if (!in(a, b) || wp[a][b].first < 0) continue;
                    int X = wp[a][b].first, Y = wp[a][b].second, c = pc;
                    while (c < len - 1 && tto[ord[c]][X][Y] == 0) c++;
                    auto it = nx.find({X, Y});
                    if (it == nx.end() || c > it->second) nx[{X, Y}] = c;
                }
            }
            bool empty = nx.empty(), finishedNow = false;
            std::map<std::pair<int, int>, int> keep;
            for (auto &kv : nx) {
                int px = kv.first.first, py = kv.first.second, pc = kv.second;
                int ttf = tto[ord[pc]][px][py];
                for (int i = pc; i < len - 1; i++) ttf += dbo[ord[i]][ord[i + 1]];
                if (ttf + t > target) continue;
                if (ehit(px, py, 0, 0) || ehit(px, py, 9, 0) || ehit(px, py, -9, 0) || ehit(px, py, 0, -9) || ehit(px, py, 0, 9)) continue;
                if (ttf == 0) finishedNow = true;
                keep[kv.first] = pc;
            }
            if (finishedNow) {
                if (t < R.minFrame) R.minFrame = t;
                if (t < target) R.ordersBelow.push_back((int)oi);
                break;
            }
            reached.swap(keep);
            if (empty || (t > target && reached.empty())) break;
            if (t > o.maxT) break;
        }
    }
    return R;
}


BfResult runBfAuto(const SwfData &D, int level, const Level &L, const Opts &o, const std::atomic<bool> *cancel) {
    int need = D.coins.at(level - 1);
    int nall = (int)L.coins.size();
    // coins tracked first: the level's COINSET, else the ones the bruteforcer SWF kept (c0..); any coin a
    // found route misses is added back and the search repeated
    std::vector<int> active;
    auto cs = D.coinSets.find(level);
    if (need == nall && cs != D.coinSets.end()) {
        for (int c : cs->second) if (c >= 0 && c < nall) active.push_back(c);
    } else {
        int start = nall;
        if (!D.swfCoins.empty() && need == nall) start = std::min(nall, D.swfCoins.at(level - 1));
        for (int c = 0; c < start; c++) active.push_back(c);
    }
    // first frame bound: the SWF's tables where they apply, else the lower bound at the start
    int base = 0;
    if (!o.nocoins && !o.backwards && !D.bfTimes.empty()) {
        base = D.bfTimes.at(level - 1);
        if (level == 26 && !D.targetTimes.empty()) {
            int ri = swfResIndex(L.root.W, L.root.H);
            if (ri >= 0 && ri < (int)D.targetTimes.size()) base = std::max(base, D.targetTimes[ri]);
        }
    }
    if (!o.nocoins && o.backwards) {   // the backwards bruteforcer's time, else the forwards one as a first guess
        if (!D.bwTimes.empty() && D.bwTimes.at(level - 1) < 1000) base = D.bwTimes.at(level - 1);
        else if (!D.bfTimes.empty()) base = D.bfTimes.at(level - 1);
    }
    for (;;) {
        BfResult B;
        if (o.target) B = runBf(L, need, o, cancel, &active);
        else {
            if (base == 0) {           // lower bound from the start position: a search with bound 1 stops at once
                Opts o1 = o; o1.target = 1;
                BfResult P = runBf(L, need, o1, cancel, &active);
                if (P.lb0 >= (1 << 28)) return P;      // goal unreachable
                base = P.lb0;
            }
            // growing frame bounds: a bound only removes states that cannot finish by it, so the first route
            // found is still optimal; it keeps many-coin levels from carrying every coin subset everywhere
            for (int slack : {5, 30, 150, 600, -1}) {
                Opts o2 = o; o2.target = slack < 0 ? 0 : base + slack;
                if (slack < 0) o2.maxT = std::max(o.maxT, base + 600);
                B = runBf(L, need, o2, cancel, &active);
                if (B.frame >= 0 || B.cancelled) break;
            }
        }
        if (B.frame < 0 || B.cancelled || o.nocoins || need != nall) return B;
        Mask got = B.masks.back();
        std::vector<int> missed;
        for (int c = 0; c < nall; c++) if (!((int)(got >> c) & 1)) missed.push_back(c);
        if (missed.empty()) return B;
        active.insert(active.end(), missed.begin(), missed.end());
        std::sort(active.begin(), active.end());
    }
}

}  // namespace whg
