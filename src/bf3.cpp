// bf3.cpp — Two-stage World's Hardest Game 3 planner and frame-exact bruteforcer
#include "bf3.hpp"
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <deque>
#include <map>
#include <queue>
#include <set>
#include <sstream>
#include <unordered_set>
#include <utility>

namespace whg {

static const char *MOVE_NAMES[9] = {"-", "U", "D", "L", "R", "UR", "UL", "DR", "DL"};

static bool hitBoxB(const Box &a, const Box &b) {
    return a.x0 <= b.x1 && a.x1 >= b.x0 && a.y0 <= b.y1 && a.y1 >= b.y0;
}

static Box playerBox3(const Level3 &L, int px, int py) {
    long Tx = (long)px * 20, Ty = (long)py * 20;
    return {L.playerRel.x0 + Tx, L.playerRel.x1 + Tx, L.playerRel.y0 + Ty, L.playerRel.y1 + Ty};
}

// ---------------------------------------------------------------- Room-level wall BFS
struct RoomReach {
    struct KeyHit { int keyIdx; int dist; int px, py; };
    struct CoinHit { int globalIdx; int localIdx; int dist; int px, py; };
    struct ExitHit { int nextRoom; int dist; int nx, ny; int viaCheck; };
    struct FinHit { int dist; int checkIdx; int px, py; };
    std::vector<KeyHit> keys;
    std::vector<CoinHit> coins;
    std::vector<ExitHit> exits;
    std::vector<FinHit> finishes;
};

// BFS inside a single room with given keyMask and allCoins, ignoring enemies
static RoomReach exploreRoom(const Level3 &L, int roomIdx, int sx, int sy, uint32_t keyMask, bool allCoins) {
    // Compute local door mask for memoization
    uint32_t localMask = allCoins ? (1u << 31) : 0u;
    for (size_t di = 0; di < L.rooms[roomIdx].doors.size(); di++) {
        int ki = L.rooms[roomIdx].doors[di].keyIdx;
        if (ki >= 0 && ((keyMask >> ki) & 1u)) localMask |= (1u << di);
    }
    static thread_local const Level3 *cacheL = nullptr;
    static thread_local std::map<std::tuple<int, uint32_t, int, int>, RoomReach> cache;
    if (cacheL != &L) { cache.clear(); cacheL = &L; }
    auto ckey = std::make_tuple(roomIdx, localMask, sx, sy);
    auto cit = cache.find(ckey);
    if (cit != cache.end()) return cit->second;

    RoomReach res;
    const Room3 &R = L.rooms[roomIdx];
    uint8_t wt[24][36];
    L.buildWallTiles(roomIdx, keyMask, allCoins, wt);

    // Visited grid: px in [0..900], py in [0..600] (clamped)
    const int W = 901, H = 601;
    static thread_local std::vector<uint8_t> vis;
    vis.assign(W * H, 0);
    struct Node { int px, py, dist; bool jTR, jTL, jBR, jBL; };
    std::deque<Node> q;
    auto mark = [&](int x, int y) -> bool {
        if (x < 0 || x >= W || y < 0 || y >= H) return false;
        if (vis[y * W + x]) return false;
        vis[y * W + x] = 1;
        return true;
    };
    mark(sx, sy);
    q.push_back({sx, sy, 0, false, false, false, false});

    uint32_t seenKeys = 0;
    std::vector<uint8_t> seenCoins(R.coins.size(), 0);
    int seenExits = 0; // bit 0..3: L, R, T, B; bits 4+: entrances
    std::vector<uint8_t> seenFin(R.checks.size(), 0);

    while (!q.empty()) {
        Node cur = q.front();
        q.pop_front();
        Box pb = playerBox3(L, cur.px, cur.py);

        // Check keys
        for (const auto &ky : R.keys) {
            if (!((keyMask >> ky.keyIdx) & 1u) && !((seenKeys >> ky.keyIdx) & 1u)) {
                if (hitBoxB(ky.hit, pb)) {
                    seenKeys |= (1u << ky.keyIdx);
                    res.keys.push_back({ky.keyIdx, cur.dist, cur.px, cur.py});
                }
            }
        }
        // Check coins. Their reachable positions let Stage 1 choose *when* to collect a room.
        for (size_t ci = 0; ci < R.coins.size(); ci++) {
            if (!seenCoins[ci] && hitBoxB(R.coins[ci].hit, pb)) {
                seenCoins[ci] = 1;
                res.coins.push_back({R.coins[ci].globalIdx, (int)ci, cur.dist, cur.px, cur.py});
            }
        }
        // Check finish
        if (roomIdx == L.finishRoom && allCoins && !seenFin[L.finishCheck]) {
            if (hitBoxB(pb, R.checks[L.finishCheck])) {
                seenFin[L.finishCheck] = 1;
                res.finishes.push_back({cur.dist, L.finishCheck, cur.px, cur.py});
            }
        }
        if (L.finishRoom2 >= 0 && roomIdx == L.finishRoom2 && !seenFin[L.finishCheck2]) {
            if (hitBoxB(pb, R.checks[L.finishCheck2])) {
                seenFin[L.finishCheck2] = 1;
                res.finishes.push_back({cur.dist, L.finishCheck2, cur.px, cur.py});
            }
        }

        // Check room exits (only expand from inside; don't expand past exit)
        int loc = 0;
        if (cur.px < 24) loc = 1;
        else if (cur.px > 877) loc = 2;
        else if (cur.py < 61) loc = 3;
        else if (cur.py > 539) loc = 4;

        if (loc != 0) {
            bool usedEnt = false;
            for (int ei = 0; ei < (int)L.entrances.size(); ei++) {
                const auto &e = L.entrances[ei];
                if (e.fromRoom == roomIdx && hitBoxB(pb, R.checks[e.fromCheck])) {
                    usedEnt = true;
                    if (!(seenExits & (1 << (4 + ei)))) {
                        seenExits |= (1 << (4 + ei));
                        int nx = cur.px, ny = cur.py;
                        if (loc == 3) ny = 539;
                        else if (loc == 4) ny = 61;
                        else if (loc == 1) nx = 877;
                        else if (loc == 2) nx = 24;
                        res.exits.push_back({e.toRoom, cur.dist, nx, ny, e.toCheck});
                    }
                }
            }
            if (!usedEnt && !(seenExits & (1 << (loc - 1)))) {
                seenExits |= (1 << (loc - 1));
                int nr = R.row, nc = R.colNum, nx = cur.px, ny = cur.py;
                if (loc == 3) { nr--; ny = 539; }
                else if (loc == 4) { nr++; ny = 61; }
                else if (loc == 1) { nc--; nx = 877; }
                else if (loc == 2) { nc++; nx = 24; }
                int nextRoom = L.findRoom(nc, nr);
                if (nextRoom >= 0) {
                    res.exits.push_back({nextRoom, cur.dist, nx, ny, -1});
                }
            }
            continue;
        }

        for (int inp = 1; inp <= 8; inp++) {
            int nx = cur.px, ny = cur.py;
            bool jTR = cur.jTR, jTL = cur.jTL, jBR = cur.jBR, jBL = cur.jBL;
            movePlayer3(wt, inp, nx, ny, jTR, jTL, jBR, jBL);
            if (mark(nx, ny)) {
                q.push_back({nx, ny, cur.dist + 1, jTR, jTL, jBR, jBL});
            }
        }
    }
    cache[ckey] = res;
    return res;
}

// Optimistic lower-bound extra cost for collecting every reachable coin in a room.
// Coin pickup happens along movement; Stage 2 does the exact routing. Returning 0
// keeps Stage 1 admissible (never overestimates) instead of using pixel-distance
// units that massively inflate the bound.
static int estimateRoomCoinCost(const RoomReach & /*rr*/, int /*sx*/, int /*sy*/) {
    return 0;
}

// ---------------------------------------------------------------- Stage 1: Macro-Graph Planner
std::vector<MacroPlan3> planLevel3(const Level3 &L, int maxPlans) {
    uint32_t needCoinRooms = 0;
    for (size_t i = 0; i < L.rooms.size(); i++) {
        if (!L.rooms[i].coins.empty()) needCoinRooms |= (1u << i);
    }

    struct MState {
        int dist;
        int room, px, py;
        uint32_t keyMask;
        uint32_t coinRooms;           // rooms whose coins are committed to be collected
        std::vector<int> keyOrder;
        std::vector<int> roomTrace;
        std::vector<uint8_t> collectFlags; // aligned with roomTrace
        bool operator>(const MState &o) const { return dist > o.dist; }
    };

    std::priority_queue<MState, std::vector<MState>, std::greater<MState>> pq;
    int sx = L.rooms[L.startRoom].spawns[0].first;
    int sy = L.rooms[L.startRoom].spawns[0].second;
    pq.push({0, L.startRoom, sx, sy, 0, 0u, {}, {L.startRoom}, {0}});

    std::set<std::tuple<int, int, int, uint32_t, uint32_t>> vis;
    std::vector<MacroPlan3> plans;
    std::set<std::pair<std::vector<int>, uint32_t>> seenPlans;

    int expansions = 0;
    while (!pq.empty() && (int)plans.size() < maxPlans && expansions < 30000) {
        MState cur = pq.top();
        pq.pop();
        expansions++;

        auto vkey = std::make_tuple(cur.room, cur.px / 25, cur.py / 25, cur.keyMask, cur.coinRooms);
        if (vis.count(vkey)) continue;
        vis.insert(vkey);

        bool allCoins = (cur.coinRooms == needCoinRooms);
        RoomReach rr = exploreRoom(L, cur.room, cur.px, cur.py, cur.keyMask, allCoins);

        for (const auto &f : rr.finishes) {
            // Key order plus coin-room mask identifies the dependency choices that matter.
            if (!seenPlans.insert(std::make_pair(cur.keyOrder, cur.coinRooms)).second) continue;

            MacroPlan3 mp;
            mp.lbFrames = cur.dist + f.dist;
            mp.keyOrder = cur.keyOrder;
            mp.roomTrace = cur.roomTrace;
            mp.collectCoins = cur.collectFlags;
            mp.branchCount = std::max(0, (int)mp.roomTrace.size() - 1);

            std::set<std::string> uniqueRooms;
            for (int rm : mp.roomTrace) {
                const Room3 &R = L.rooms[rm];
                uniqueRooms.insert(R.col + std::to_string(R.row));
            }
            mp.revisitCount = mp.branchCount - std::max(0, (int)uniqueRooms.size() - 1);
            // Branch count and backtracking are ranked alongside wall distance so Stage 2
            // tries promising routes first instead of blindly taking the shortest trace.
            mp.score = mp.lbFrames + 70.0 * mp.branchCount + 140.0 * mp.revisitCount;

            std::ostringstream os;
            os << "lb=" << mp.lbFrames << "f score=" << (int)mp.score
               << " branches=" << mp.branchCount << " revisits=" << mp.revisitCount << " keys=[";
            for (size_t i = 0; i < mp.keyOrder.size(); i++) {
                if (i) os << ",";
                os << "k" << mp.keyOrder[i];
            }
            os << "] rooms=";
            for (size_t i = 0; i < mp.roomTrace.size(); i++) {
                if (i) os << "->";
                const Room3 &R = L.rooms[mp.roomTrace[i]];
                os << R.col << R.row;
                if (i < mp.collectCoins.size() && mp.collectCoins[i]) os << "(coins)";
            }

            // Explicit room-to-room bruteforce jobs.
            // Format: L<level>:<FROM>:<TO>:<visit#> (visit# distinguishes backtracks).
            mp.jobs.clear();
            std::map<std::string, int> seenJob;
            for (size_t i = 0; i + 1 < mp.roomTrace.size(); i++) {
                const Room3 &a = L.rooms[mp.roomTrace[i]];
                const Room3 &b = L.rooms[mp.roomTrace[i + 1]];
                std::string base = "L" + std::to_string(L.L) + ":" + a.col + std::to_string(a.row) +
                                   ":" + b.col + std::to_string(b.row);
                int n = ++seenJob[base];
                mp.jobs.push_back(base + ":" + std::to_string(n));
            }
            if (!mp.roomTrace.empty()) {
                const Room3 &fin = L.rooms[mp.roomTrace.back()];
                std::string base = "L" + std::to_string(L.L) + ":" + fin.col + std::to_string(fin.row) + ":FINISH";
                int n = ++seenJob[base];
                mp.jobs.push_back(base + ":" + std::to_string(n));
            }
            os << " jobs=" << mp.jobs.size();
            mp.summary = os.str();
            plans.push_back(std::move(mp));
        }

        // Transition: collect this room's coins now. Deferring this choice is what allows
        // macro plans to backtrack for coins without pretending every entry collects them.
        const Room3 &curRoom = L.rooms[cur.room];
        bool roomHasCoins = !curRoom.coins.empty();
        bool roomCoinsDone = (cur.coinRooms >> cur.room) & 1u;
        if (roomHasCoins && !roomCoinsDone && rr.coins.size() == curRoom.coins.size()) {
            MState nxt = cur;
            nxt.dist = cur.dist + estimateRoomCoinCost(rr, cur.px, cur.py);
            uint32_t ncr = cur.coinRooms | (1u << cur.room);
            // Last coin collected away from the golden door plays the 70f remote cutscene.
            if (cur.coinRooms != needCoinRooms && ncr == needCoinRooms && cur.room != L.finishRoom)
                nxt.dist += 70;
            nxt.coinRooms = ncr;
            if (!nxt.collectFlags.empty()) nxt.collectFlags.back() = 1;
            pq.push(std::move(nxt));
        }

        // Transition: pick up a key in current room
        for (const auto &kh : rr.keys) {
            uint32_t nkm = cur.keyMask | (1u << kh.keyIdx);
            int cut = (L.keyDefs[kh.keyIdx].doorRoom != cur.room) ? 70 : 0;
            MState nxt = cur;
            nxt.dist = cur.dist + kh.dist + cut;
            nxt.px = kh.px;
            nxt.py = kh.py;
            nxt.keyMask = nkm;
            nxt.keyOrder.push_back(kh.keyIdx);
            pq.push(std::move(nxt));
        }

        // Transition: exit to adjacent room (coins are not implicitly collected)
        for (const auto &ex : rr.exits) {
            MState nxt = cur;
            nxt.dist = cur.dist + ex.dist;
            nxt.room = ex.nextRoom;
            nxt.px = ex.nx;
            nxt.py = ex.ny;
            if (nxt.roomTrace.empty() || nxt.roomTrace.back() != ex.nextRoom) {
                nxt.roomTrace.push_back(ex.nextRoom);
                nxt.collectFlags.push_back(0);
            }
            pq.push(std::move(nxt));
        }
    }

    std::sort(plans.begin(), plans.end(), [](const MacroPlan3 &a, const MacroPlan3 &b) {
        if (a.score != b.score) return a.score < b.score;
        return a.lbFrames < b.lbFrames;
    });
    return plans;
}

// ---------------------------------------------------------------- Stage 2: Frame-Exact Bruteforcer
static uint64_t hashState3(const State3 &s) {
    uint64_t h = 14695981039346656037ULL;
    auto mix = [&](uint64_t v) { h ^= v; h *= 1099511628211ULL; };
    mix(s.room);
    mix(s.px);
    mix(s.py);
    mix((s.jTR ? 1 : 0) | (s.jTL ? 2 : 0) | (s.jBR ? 4 : 0) | (s.jBL ? 8 : 0));
    mix(s.curCheckRoom);
    mix(s.curCheckIdx);
    mix(s.keysCollected);
    mix(s.keysBanked);
    mix(s.moveReady ? 1 : 0);
    mix(s.justGotItem ? 1 : 0);
    mix(s.justDied ? 1 : 0);
    mix(s.justSwitchedMapWithCheck ? 1 : 0);
    mix(s.doorCutTimer);
    mix(s.invincibleLeft);
    mix(s.preCutLeft);
    mix(s.deathFade);
    mix(s.enemyFrame);
    mix(s.coinCount);
    mix(s.bankedCoinCount);
    for (int i = 0; i < 13; i++) { mix(s.coinsCollected[i]); mix(s.coinsBanked[i]); }
    return h;
}

// Grid-distance field to a target, used by Stage 2's beam heuristic so detours around
// walls are ranked correctly (plain Manhattan distance gets stuck at B2's center walls).
static std::vector<int> buildWallDistField(const Level3 &L, int room, uint32_t keyMask,
                                           bool allCoins,
                                           const std::vector<std::pair<int, int>> &targets) {
    const int W = 901, H = 601;
    const int INF = 1 << 28;
    std::vector<int> dist((size_t)W * H, INF);
    if (targets.empty()) return dist;

    uint8_t wt[24][36];
    L.buildWallTiles(room, keyMask, allCoins, wt);
    auto blocked = [&](int x, int y) -> bool {
        int c = std::min(35, std::max(0, x / 25));
        int r = std::min(23, std::max(0, y / 25));
        return wt[r][c] != 0;
    };

    std::deque<std::pair<int, int>> q;
    for (const auto &t : targets) {
        int x = std::min(900, std::max(0, t.first));
        int y = std::min(600, std::max(0, t.second));
        size_t id = (size_t)y * W + x;
        if (dist[id] != 0) { dist[id] = 0; q.push_back({x, y}); }
    }
    // 4-way expansion avoids diagonal corner-cutting through wall tiles.
    static const int DX[4] = {1, -1, 0, 0};
    static const int DY[4] = {0, 0, 1, -1};
    while (!q.empty()) {
        auto cur = q.front();
        q.pop_front();
        int nd = dist[(size_t)cur.second * W + cur.first] + 1;
        for (int k = 0; k < 4; k++) {
            int nx = cur.first + DX[k], ny = cur.second + DY[k];
            if (nx < 0 || nx >= W || ny < 0 || ny >= H) continue;
            if (blocked(nx, ny)) continue;
            size_t id = (size_t)ny * W + nx;
            if (dist[id] <= nd) continue;
            dist[id] = nd;
            q.push_back({nx, ny});
        }
    }
    return dist;
}

static Bf3Result runPlan3(const Level3 &L, const MacroPlan3 &plan, const Opts3 &o, int q, const std::atomic<bool> *cancel) {
    Bf3Result res;
    res.lb0 = plan.lbFrames;

    struct Segment {
        int room;
        int nextRoom; // -1 if finish
        bool collectCoins;
        uint32_t keysInRoom; // keys to collect in this room visit
        std::string job;
    };

    // Expand the macro trace into explicit room-to-room jobs. Coin visits and key
    // pickups are assigned to the exact room visit chosen by Stage 1.
    std::vector<Segment> segs;
    uint32_t keysCollectedSoFar = 0;
    for (size_t i = 0; i < plan.roomTrace.size(); i++) {
        int rm = plan.roomTrace[i];
        int nxt = (i + 1 < plan.roomTrace.size()) ? plan.roomTrace[i + 1] : -1;
        bool plannedCoinVisit = (i < plan.collectCoins.size()) && plan.collectCoins[i];
        bool fallbackCoinVisit = plan.collectCoins.empty() && !L.rooms[rm].coins.empty();
        bool doCoins = !o.nocoins && !L.rooms[rm].coins.empty() && (plannedCoinVisit || fallbackCoinVisit);

        uint32_t kHere = 0;
        for (const auto &ky : L.rooms[rm].keys) {
            if (!((keysCollectedSoFar >> ky.keyIdx) & 1u)) {
                for (int pk : plan.keyOrder) {
                    if (pk == ky.keyIdx) {
                        kHere |= (1u << ky.keyIdx);
                        keysCollectedSoFar |= (1u << ky.keyIdx);
                        break;
                    }
                }
            }
        }
        std::string job = (i < plan.jobs.size()) ? plan.jobs[i] : std::string();
        segs.push_back({rm, nxt, doCoins, kHere, job});
    }

    State3 cur;
    initState3(L, cur);
    int totalFrames = 0;
    std::vector<int> allMoves;
    std::ostringstream roomPathSs;

    for (size_t si = 0; si < segs.size(); si++) {
        const Segment &seg = segs[si];
        if (si) roomPathSs << " -> ";
        roomPathSs << L.rooms[seg.room].col << L.rooms[seg.room].row;

        const Room3 &R = L.rooms[seg.room];
        bool isLastSeg = (seg.nextRoom < 0);

        // Use the key/coin state that will exist when the objective is complete, so
        // wall-distance points through doors that this job is supposed to open.
        uint32_t finalKeys = cur.keysCollected | seg.keysInRoom;
        int uncollectedRoomCoins = 0;
        for (const auto &co : R.coins) {
            if (seg.collectCoins && !cur.hasCoin(co.globalIdx)) uncollectedRoomCoins++;
        }
        bool finalAllCoins = (cur.coinCount + uncollectedRoomCoins >= L.totalCoins);

        RoomReach finalReach = exploreRoom(L, seg.room, cur.px, cur.py, finalKeys, finalAllCoins);
        std::vector<std::pair<int, int>> targets;
        if (isLastSeg) {
            const Box &fb = L.rooms[L.finishRoom].checks[L.finishCheck];
            targets.push_back({(fb.x0 + fb.x1) / 40, (fb.y0 + fb.y1) / 40});
        } else {
            // RoomReach stores post-transition coordinates (the arrival point in the
            // next room). The distance field lives in the current room, so map them
            // back to the boundary side the player must actually walk to.
            for (const auto &ex : finalReach.exits) {
                if (ex.nextRoom != seg.nextRoom) continue;
                int tx = ex.nx, ty = ex.ny;
                if (tx == 24) tx = 877;        // arrived from the right edge
                else if (tx == 877) tx = 24;  // arrived from the left edge
                if (ty == 61) ty = 539;        // arrived from the bottom edge
                else if (ty == 539) ty = 61;  // arrived from the top edge
                targets.push_back({tx, ty});
            }
        }
        std::vector<int> wallDist = buildWallDistField(L, seg.room, finalKeys, finalAllCoins, targets);

        // In WHG3 coins sit in pockets separated by walls. One grid-distance field per
        // coin gives the beam a reachable target; fall back to Manhattan for unusually
        // coin-heavy rooms to avoid excessive memory use.
        std::vector<std::vector<int>> coinDist;
        if (seg.collectCoins && R.coins.size() <= 32) {
            coinDist.reserve(R.coins.size());
            for (const auto &co : R.coins) {
                int cx = (co.hit.x0 + co.hit.x1) / 40;
                int cy = (co.hit.y0 + co.hit.y1) / 40;
                coinDist.push_back(buildWallDistField(L, seg.room, finalKeys, finalAllCoins, {{cx, cy}}));
            }
        }

        auto fieldAt = [](const std::vector<int> &f, int x, int y) -> double {
            x = std::min(900, std::max(0, x));
            y = std::min(600, std::max(0, y));
            int d = f[(size_t)y * 901 + x];
            return (d >= (1 << 28)) ? 2000.0 : (double)std::min(d, 2000);
        };

        auto goalDone = [&](const State3 &s) -> bool {
            if ((s.keysCollected & seg.keysInRoom) != seg.keysInRoom) return false;
            if (seg.collectCoins) {
                for (const auto &co : R.coins)
                    if (!s.hasCoin(co.globalIdx)) return false;
            }
            return true;
        };

        auto segHeuristic = [&](const State3 &s) -> double {
            double h = 0.0;
            double bestLocal = 1e9;

            int remCoins = 0;
            if (seg.collectCoins) {
                for (size_t ci = 0; ci < R.coins.size(); ci++) {
                    const auto &co = R.coins[ci];
                    if (s.hasCoin(co.globalIdx)) continue;
                    remCoins++;
                    int cx = (co.hit.x0 + co.hit.x1) / 40;
                    int cy = (co.hit.y0 + co.hit.y1) / 40;
                    double d = (ci < coinDist.size())
                        ? fieldAt(coinDist[ci], s.px, s.py)
                        : (double)(std::abs(s.px - cx) + std::abs(s.py - cy));
                    bestLocal = std::min(bestLocal, d);
                }
            }

            int remKeys = 0;
            for (const auto &ky : R.keys) {
                if (!((seg.keysInRoom >> ky.keyIdx) & 1u)) continue;
                if ((s.keysCollected >> ky.keyIdx) & 1u) continue;
                remKeys++;
                int kx = (ky.hit.x0 + ky.hit.x1) / 40;
                int kyPos = (ky.hit.y0 + ky.hit.y1) / 40;
                // Use Manhattan for keys (open corridors); wall field is for exits/coins.
                bestLocal = std::min(bestLocal, (double)(std::abs(s.px - kx) + std::abs(s.py - kyPos)));
            }

            h += remCoins * 200.0;
            h += remKeys * 1000.0;

            if (bestLocal >= 1e8) bestLocal = fieldAt(wallDist, s.px, s.py);
            if (s.invincibleLeft > 0) h += 5.0;
            return h + bestLocal * 0.5;
        };

        struct Node {
            State3 s;
            int tid;
            int deaths;
            double score;
        };
        struct Trace { int parent; int move; };
        std::vector<Trace> trace;
        std::vector<Node> prev;
        trace.push_back({-1, 0});
        prev.push_back({cur, 0, 0, segHeuristic(cur)});

        std::unordered_set<uint64_t> sseen;
        sseen.insert(hashState3(cur));

        int winT = -1, winTid = -1;
        State3 winState = cur;
        int winDeaths = 0;
        // A coin-heavy room can need more than 1500 exact frames; keep a per-job cap
        // but make it large enough for the largest room in WHG3.
        int segMaxT = std::min(o.maxT - totalFrames, 4000);
        if (segMaxT <= 0) segMaxT = 1500;

        for (int t = 1; t <= segMaxT; t++) {
            if (cancel && cancel->load()) return res;
            if (prev.empty()) break;
            std::vector<Node> next;
            next.reserve(std::min<size_t>(prev.size() * 9, 65536));

            auto addNode = [&](const State3 &st, int parentTid, int mv, int deaths) -> int {
                int id = (int)trace.size();
                trace.push_back({parentTid, mv});
                Node nd;
                nd.s = st;
                nd.tid = id;
                nd.deaths = deaths;
                nd.score = segHeuristic(st);
                next.push_back(std::move(nd));
                return id;
            };

            for (int pi = 0; pi < (int)prev.size(); pi++) {
                const Node &pn = prev[pi];
                bool frozenAtStart = !pn.s.moveReady && pn.s.deathFade == 0 && pn.s.doorCutTimer > 0;
                int maxInp = frozenAtStart ? 0 : 8;
                for (int inp = 0; inp <= maxInp; inp++) {
                    State3 ns = pn.s;
                    stepState3(L, ns, inp, q, true);

                    int deaths = pn.deaths + ((ns.justDied && !pn.s.justDied) ? 1 : 0);
                    if (!o.allowDeaths && (ns.deathFade > 0 || ns.justDied)) continue;

                    bool done = goalDone(ns);
                    if (done) {
                        if (isLastSeg && ns.won) {
                            winT = t;
                            winTid = addNode(ns, pn.tid, inp, deaths);
                            winState = ns;
                            winDeaths = deaths;
                            goto seg_done;
                        }
                        if (!isLastSeg && ns.room == seg.nextRoom) {
                            winT = t;
                            winTid = addNode(ns, pn.tid, inp, deaths);
                            winState = ns;
                            winDeaths = deaths;
                            goto seg_done;
                        }
                    }
                    // A transition to any other room is outside this explicit job.
                    if (ns.room != seg.room) continue;

                    uint64_t h = hashState3(ns);
                    if (sseen.insert(h).second) addNode(ns, pn.tid, inp, deaths);
                }
            }

            if (o.beamWidth > 0 && (int)next.size() > o.beamWidth) {
                std::vector<int> order(next.size());
                for (size_t i = 0; i < next.size(); i++) order[i] = (int)i;
                std::sort(order.begin(), order.end(), [&](int a, int b) { return next[a].score < next[b].score; });

                std::vector<Node> kept;
                kept.reserve(o.beamWidth);
                std::vector<char> used(next.size(), 0);

                // For coin rooms, keep the best candidate per exact local coin-mask + required-key mask.
                // This avoids "union has all coins but no single state does" beam collapse.
                if (seg.collectCoins && R.coins.size() <= 20) {
                    std::unordered_map<uint64_t, int> seenMask;
                    seenMask.reserve(order.size() * 2);
                    for (int idx : order) {
                        uint64_t cm = 0;
                        for (size_t ci = 0; ci < R.coins.size() && ci < 64; ci++)
                            if (next[idx].s.hasCoin(R.coins[ci].globalIdx)) cm |= (1ULL << ci);
                        uint32_t km = next[idx].s.keysCollected & seg.keysInRoom;
                        uint64_t key = (cm << 16) ^ (uint64_t)km;
                        if (!seenMask.emplace(key, 1).second) continue;
                        used[idx] = 1;
                        kept.push_back(next[idx]);
                        if ((int)kept.size() >= o.beamWidth) break;
                    }
                } else {
                    // Fallback: preserve diversity across objective progress buckets.
                    std::vector<int> bucketCount((size_t)(R.coins.size() + 2) * 4, 0);
                    auto bucketId = [&](const Node &n) -> size_t {
                        int cc = 0;
                        if (seg.collectCoins) {
                            for (const auto &co : R.coins) if (n.s.hasCoin(co.globalIdx)) cc++;
                        }
                        int km = 0;
                        for (const auto &ky : R.keys)
                            if (((seg.keysInRoom >> ky.keyIdx) & 1u) && ((n.s.keysCollected >> ky.keyIdx) & 1u)) km++;
                        return (size_t)cc * 4u + (size_t)std::min(km, 3);
                    };
                    int perBucket = std::max(8, o.beamWidth / std::max(8, (int)bucketCount.size() / 2));
                    for (int idx : order) {
                        size_t b = bucketId(next[idx]);
                        if (b >= bucketCount.size()) b = bucketCount.size() - 1;
                        if (bucketCount[b] >= perBucket) continue;
                        bucketCount[b]++;
                        used[idx] = 1;
                        kept.push_back(next[idx]);
                        if ((int)kept.size() >= o.beamWidth) break;
                    }
                }

                // Fill remaining slots by global score.
                for (int idx : order) {
                    if ((int)kept.size() >= o.beamWidth) break;
                    if (used[idx]) continue;
                    kept.push_back(next[idx]);
                }
                next.swap(kept);
            }
            res.states += (long)next.size();
            prev = std::move(next);
        }

    seg_done:
        if (winT < 0) {
            if (!o.quiet) {
                int minX = 1 << 30, maxX = -1, minY = 1 << 30, maxY = -1;
                int bestKeys = 0, unionCoins = 0, maxCoins = 0;
                for (const auto &sn : prev) {
                    minX = std::min(minX, sn.s.px); maxX = std::max(maxX, sn.s.px);
                    minY = std::min(minY, sn.s.py); maxY = std::max(maxY, sn.s.py);
                    bestKeys = std::max(bestKeys, (int)sn.s.keysCollected);
                    int cnt = 0;
                    for (const auto &co : R.coins) {
                        if (sn.s.hasCoin(co.globalIdx)) cnt++;
                    }
                    maxCoins = std::max(maxCoins, cnt);
                    unionCoins = std::max(unionCoins, cnt);
                }
                // Union across the frontier, not per-state counts.
                uint64_t coinBits[13] = {};
                for (const auto &sn : prev)
                    for (int w = 0; w < 13; w++) coinBits[w] |= sn.s.coinsCollected[w];
                unionCoins = 0;
                for (const auto &co : R.coins) if ((coinBits[co.globalIdx >> 6] >> (co.globalIdx & 63)) & 1ULL) unionCoins++;
                std::printf("  [seg %zu %s%d] failed within %d frames (frontier x=%d..%d y=%d..%d coins=%d(max %d) keys=%u/%u)\n",
                            si, R.col.c_str(), R.row, segMaxT, minX, maxX, minY, maxY,
                            unionCoins, maxCoins, bestKeys, seg.keysInRoom);
            }
            return res;
        }

        std::vector<int> segMoves;
        segMoves.reserve(winT);
        for (int id = winTid; id > 0 && id < (int)trace.size(); id = trace[id].parent)
            segMoves.push_back(trace[id].move);
        std::reverse(segMoves.begin(), segMoves.end());
        allMoves.insert(allMoves.end(), segMoves.begin(), segMoves.end());
        totalFrames += winT;
        res.deaths = winDeaths;
        cur = winState;
        if (!seg.job.empty()) res.jobs.push_back(seg.job);
        if (!o.quiet) {
            std::printf("  [%s] %s%d -> %s: %df (total %df, states=%ld)\n",
                        seg.job.empty() ? "segment" : seg.job.c_str(),
                        R.col.c_str(), R.row,
                        isLastSeg ? "FINISH" : (L.rooms[seg.nextRoom].col + std::to_string(L.rooms[seg.nextRoom].row)).c_str(),
                        winT, totalFrames, res.states);
            std::fflush(stdout);
        }
    }

    res.frame = totalFrames;
    res.moves = std::move(allMoves);
    res.roomPath = roomPathSs.str();
    std::ostringstream is;
    for (size_t i = 0; i < res.moves.size(); i++) {
        if (i) is << " ";
        is << MOVE_NAMES[res.moves[i]];
    }
    res.inputs = is.str();
    return res;
}
Bf3Result runBf3(const Level3 &L, const Opts3 &o, int q, const std::atomic<bool> *cancel) {
    Bf3Result res;
    auto plans = planLevel3(L, 16);
    if (plans.empty()) return res;
    res.lb0 = plans.front().lbFrames;

    int start = 0, end = 1;
    if (o.planIdx >= 0) {
        if (o.planIdx >= (int)plans.size()) return res;
        start = o.planIdx;
        end = o.planIdx + 1;
    } else if (o.exhaustive) {
        end = (int)plans.size();
    } else {
        // Auto mode only bruteforces the best-ranked branch candidates.
        end = std::min((int)plans.size(), std::max(1, o.maxCandidatePlans));
    }

    if (!o.quiet && end - start > 1)
        std::printf("Stage 2: trying %d macro plans (best lb=%df)\n", end - start, res.lb0);

    for (int pi = start; pi < end; pi++) {
        if (cancel && cancel->load()) break;
        if (!o.quiet && end - start > 1)
            std::printf("  plan %d: %s\n", pi, plans[pi].summary.c_str());
        Bf3Result got = runPlan3(L, plans[pi], o, q, cancel);
        long cumulativeStates = res.states + got.states;
        if (got.frame >= 0 && (res.frame < 0 || got.frame < res.frame)) {
            res = std::move(got);
        }
        res.states = cumulativeStates;
    }
    return res;
}

} // namespace whg
