// bf3.cpp — Two-stage World's Hardest Game 3 planner and frame-exact bruteforcer
#include "bf3.hpp"
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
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
    const Room3 &R = L.rooms[roomIdx];
    // Only keys that this room can collect or that open its doors change the result.
    uint32_t relevantKeys = 0;
    for (const auto &k : R.keys) relevantKeys |= (1u << k.keyIdx);
    for (const auto &d : R.doors)
        if (d.keyIdx >= 0) relevantKeys |= (1u << d.keyIdx);
    uint32_t relevant = keyMask & relevantKeys;
    static thread_local const Level3 *cacheL = nullptr;
    static thread_local std::map<std::tuple<int, uint32_t, bool, int, int>, RoomReach> cache;
    if (cacheL != &L) { cache.clear(); cacheL = &L; }
    auto ckey = std::make_tuple(roomIdx, relevant, allCoins, sx, sy);
    auto cit = cache.find(ckey);
    if (cit != cache.end()) return cit->second;

    RoomReach res;
    uint8_t wt[24][36];
    L.buildWallTiles(roomIdx, keyMask, allCoins, wt);

    // Visited grid: px in [0..900], py in [0..600] (clamped)
    const int W = 901, H = 601;
    static thread_local std::vector<uint8_t> vis;
    static thread_local std::vector<int> parent;
    vis.assign(W * H, 0);
    parent.assign(W * H, -1);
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
                    if (std::getenv("WHG3_TRACE") && roomIdx == 5 && ky.keyIdx == 7) {
                        std::printf("  k7 path (keyMask=%u):", keyMask);
                        for (int p = cur.py * W + cur.px; p >= 0; p = parent[p])
                            std::printf(" (%d,%d)", p % W, p / W);
                        std::printf("\n");
                    }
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
        if (roomIdx == L.finishRoom && allCoins && L.finishCheck >= 0 &&
            L.finishCheck < (int)R.checks.size() && !seenFin[L.finishCheck]) {
            if (hitBoxB(pb, R.checks[L.finishCheck])) {
                seenFin[L.finishCheck] = 1;
                res.finishes.push_back({cur.dist, L.finishCheck, cur.px, cur.py});
            }
        }
        if (L.finishRoom2 >= 0 && roomIdx == L.finishRoom2 && L.finishCheck2 >= 0 &&
            L.finishCheck2 < (int)R.checks.size() && !seenFin[L.finishCheck2]) {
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
                parent[ny * W + nx] = cur.py * W + cur.px;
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
std::vector<MacroPlan3> planLevel3(const Level3 &L, int maxPlans, bool nocoins, int maxExpansions) {
    uint32_t needCoinRooms = 0;
    if (!nocoins) {
        for (size_t i = 0; i < L.rooms.size(); i++) {
            if (!L.rooms[i].coins.empty()) needCoinRooms |= (1u << i);
        }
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

    // Greedy best-first ordering. The raw wall-distance Dijkstra spreads its
    // expansions evenly over key/coin combinations; on L5 (16 rooms, 795 coins,
    // 24 keys) it never reaches the finish. Weighting each uncollected coin room
    // far above any travel distance makes the search finish coin rooms first.
    struct MacroCmp {
        uint32_t needCoinRooms;
        int finishCol, finishRow;
        const Level3 *L;
        int h(const MState &s) const {
            int rem = __builtin_popcount(needCoinRooms & ~s.coinRooms);
            const Room3 &R = L->rooms[s.room];
            int grid = std::abs(R.colNum - finishCol) + std::abs(R.row - finishRow);
            return rem * 1000 + grid * 50;
        }
        bool operator()(const MState &a, const MState &b) const {
            return a.dist + h(a) > b.dist + h(b);
        }
    };
    const Room3 &finRoom = L.rooms[L.finishRoom];
    std::priority_queue<MState, std::vector<MState>, MacroCmp> pq(
        MacroCmp{needCoinRooms, finRoom.colNum, finRoom.row, &L});
    int sx = L.rooms[L.startRoom].spawns[0].first;
    int sy = L.rooms[L.startRoom].spawns[0].second;
    pq.push({0, L.startRoom, sx, sy, 0, 0u, {}, {L.startRoom}, {0}});

    std::set<std::tuple<int, int, int, uint32_t, uint32_t>> vis;
    std::vector<MacroPlan3> plans;
    std::set<std::tuple<std::vector<int>, uint32_t, std::vector<int>>> seenPlans;

    int expansions = 0;
    int expLimit = maxExpansions > 0 ? maxExpansions : (L.totalKeys > 15 ? 500000 : 30000);
    while (!pq.empty() && (int)plans.size() < maxPlans && expansions < expLimit) {
        MState cur = pq.top();
        pq.pop();
        expansions++;

        auto vkey = std::make_tuple(cur.room, cur.px / 25, cur.py / 25, cur.keyMask, cur.coinRooms);
        if (vis.count(vkey)) continue;
        vis.insert(vkey);

        bool allCoins = (cur.coinRooms == needCoinRooms);
        RoomReach rr = exploreRoom(L, cur.room, cur.px, cur.py, cur.keyMask, allCoins);
        if (std::getenv("WHG3_TRACE")) {
            std::printf("  trace room %s%d keyMask=%u keys=", L.rooms[cur.room].col.c_str(),
                        L.rooms[cur.room].row, cur.keyMask);
            for (const auto &k : rr.keys)
                std::printf("k%d@(%d,%d)d%d,", k.keyIdx, k.px, k.py, k.dist);
            std::printf(" coins=%zu\n", rr.coins.size());
        }

        for (const auto &f : rr.finishes) {
            // Key order plus coin-room mask identifies the dependency choices that matter.
            if (!seenPlans.insert(std::make_tuple(cur.keyOrder, cur.coinRooms, cur.roomTrace)).second) continue;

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
        if (!nocoins && roomHasCoins && !roomCoinsDone && rr.coins.size() == curRoom.coins.size()) {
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

        // Transition: collect every key currently reachable in this room. Picking keys up
        // is never harmful, so branching on individual keys only explodes the state space
        // (L3/L5 have 24-26 keys). The max reach distance is an admissible lower bound.
        if (!rr.keys.empty()) {
            uint32_t addKeys = 0;
            int keyCost = 0, cutTotal = 0;
            int lastPx = cur.px, lastPy = cur.py;
            for (const auto &kh : rr.keys) {
                addKeys |= (1u << kh.keyIdx);
                keyCost = std::max(keyCost, kh.dist);
                if (L.keyDefs[kh.keyIdx].doorRoom != cur.room) cutTotal += 70;
                lastPx = kh.px;
                lastPy = kh.py;
            }
            MState nxt = cur;
            nxt.dist = cur.dist + keyCost + cutTotal;
            nxt.px = lastPx;
            nxt.py = lastPy;
            nxt.keyMask |= addKeys;
            for (const auto &kh : rr.keys) nxt.keyOrder.push_back(kh.keyIdx);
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

// Cells an enemy covers on every sampled frame. These act as walls for the guidance
// field only: the exact step still decides whether a particular frame is safe.
static const uint8_t *permanentEnemyMask(const Level3 &L, int room, int q) {
    static thread_local const Level3 *cacheL = nullptr;
    static thread_local std::map<std::pair<int, int>, std::array<uint8_t, 24 * 36>> cache;
    if (cacheL != &L) { cache.clear(); cacheL = &L; }
    auto key = std::make_pair(room, q);
    auto it = cache.find(key);
    if (it != cache.end()) return it->second.data();

    std::array<uint8_t, 24 * 36> mask{};
    const Room3 &R = L.rooms[room];
    if (R.enemyChar) {
        const int PHASES = 24;
        for (int r = 0; r < 24; r++) {
            for (int c = 0; c < 36; c++) {
                if (R.baseTiles[r][c]) continue;
                int px = c * 25 + 12, py = r * 25 + 12;
                bool always = true;
                for (int i = 0; i < PHASES && always; i++)
                    if (!L.enemyHit(room, q, 1 + i * 30, px, py)) always = false;
                if (always) mask[r * 36 + c] = 1;
            }
        }
    }
    return cache.emplace(key, mask).first->second.data();
}

// Grid-distance field to a target, used by Stage 2's beam heuristic so detours around
// walls are ranked correctly (plain Manhattan distance gets stuck at B2's center walls).
// extraBlocked marks cells an enemy covers on every sampled frame: the enemy-blind field
// would otherwise send the beam straight through a stationary enemy and stall there.
static std::vector<int> buildWallDistField(const Level3 &L, int room, uint32_t keyMask,
                                           bool allCoins,
                                           const std::vector<std::pair<int, int>> &targets,
                                           const uint8_t *extraBlocked = nullptr) {
    const int W = 901, H = 601;
    const int INF = 1 << 28;
    std::vector<int> dist((size_t)W * H, INF);
    if (targets.empty()) return dist;

    uint8_t wt[24][36];
    L.buildWallTiles(room, keyMask, allCoins, wt);
    auto blocked = [&](int x, int y) -> bool {
        int c = std::min(35, std::max(0, x / 25));
        int r = std::min(23, std::max(0, y / 25));
        if (wt[r][c] != 0) return true;
        return extraBlocked && extraBlocked[r * 36 + c] != 0;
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
    if (getenv("WHG3_BFS_TRACE") && !targets.empty()) {
        int cnt = 0;
        for (int d : dist) if (d < INF) cnt++;
        std::printf("  bfs room=%d keys=%u all=%d t=(%d,%d) reach=%d start=%d\n",
                    room, keyMask, (int)allCoins, targets[0].first, targets[0].second,
                    cnt, dist[(size_t)300 * W + 125]);
        if (room == 0 && keyMask == 0 && targets[0].first == 137 && targets[0].second == 462) {
            for (int r = 0; r < 24; r++) {
                std::printf("    ");
                for (int c = 0; c < 36; c++) std::putchar(wt[r][c] ? '#' : '.');
                std::putchar('\n');
            }
            std::vector<uint8_t> seen((size_t)W * H, 0);
            std::deque<std::pair<int, int>> cq;
            seen[(size_t)300 * W + 125] = 1;
            cq.push_back({125, 300});
            int creach = 0;
            while (!cq.empty()) {
                auto cc = cq.front(); cq.pop_front(); creach++;
                for (int k = 0; k < 4; k++) {
                    int nx = cc.first + DX[k], ny = cc.second + DY[k];
                    if (nx < 0 || nx >= W || ny < 0 || ny >= H) continue;
                    if (blocked(nx, ny)) continue;
                    size_t id = (size_t)ny * W + nx;
                    if (seen[id]) continue;
                    seen[id] = 1;
                    cq.push_back({nx, ny});
                }
            }
            std::printf("  start component reach=%d\n", creach);
            for (int r = 0; r < 24; r++) {
                std::printf("    ");
                for (int c = 0; c < 36; c++) {
                    bool any = false;
                    for (int yy = r * 25; yy < (r + 1) * 25 && !any; yy++)
                        for (int xx = c * 25; xx < (c + 1) * 25 && !any; xx++)
                            if (seen[(size_t)yy * W + xx]) any = true;
                    std::putchar(wt[r][c] ? '#' : (any ? 'o' : '.'));
                }
                std::putchar('\n');
            }
        }
        std::fflush(stdout);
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
                bool wanted = false;
                for (int pk : plan.keyOrder) {
                    if (pk == ky.keyIdx) { wanted = true; break; }
                }
                if (wanted || o.animKeys || o.animRoom == rm) {
                    kHere |= (1u << ky.keyIdx);
                    keysCollectedSoFar |= (1u << ky.keyIdx);
                }
            }
        }
        std::string job = (i < plan.jobs.size()) ? plan.jobs[i] : std::string();
        segs.push_back({rm, nxt, doCoins, kHere, job});
    }

    State3 cur;
    if (o.hasStartState) cur = o.startState;
    if (o.enemyFrameOverride >= 0) cur.enemyFrame = o.enemyFrameOverride;
    else initState3(L, cur);
    nudgeArrival(L, cur);
    int totalFrames = 0;
    std::vector<int> allMoves;
    std::ostringstream roomPathSs;

    int endJob = (int)segs.size();
    if (o.maxJobs > 0) endJob = std::min(endJob, o.startJob + o.maxJobs);
    for (int si = o.startJob; si < endJob; si++) {
        const Segment &seg = segs[si];
        if (si) roomPathSs << " -> ";
        roomPathSs << L.rooms[seg.room].col << L.rooms[seg.room].row;

        const Room3 &R = L.rooms[seg.room];
        std::printf("  [seg] %s%d -> %s pos=(%d,%d) keysInRoom=%u curKeys=%u collectCoins=%d roomCoins=%zu roomKeys=%zu roomDoors=%zu\n",
                    R.col.c_str(), R.row,
                    seg.nextRoom >= 0 ? (L.rooms[seg.nextRoom].col + std::to_string(L.rooms[seg.nextRoom].row)).c_str() : "FINISH",
                    cur.px, cur.py, seg.keysInRoom, cur.keysCollected, (int)seg.collectCoins, R.coins.size(), R.keys.size(), R.doors.size());
        std::fflush(stdout);
        bool isLastSeg = (seg.nextRoom < 0);

        // Use the key/coin state that will exist when the objective is complete, so
        // wall-distance points through doors that this job is supposed to open.
        uint32_t finalKeys = cur.keysCollected | seg.keysInRoom;
        int uncollectedRoomCoins = 0;
        for (const auto &co : R.coins) {
            if (seg.collectCoins && !cur.hasCoin(co.globalIdx)) uncollectedRoomCoins++;
        }
        bool finalAllCoins = o.nocoins || (cur.coinCount + uncollectedRoomCoins >= L.totalCoins);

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
        if (getenv("WHG3_FIELD_TRACE")) {
            std::printf("  targets %s%d from (%d,%d):", R.col.c_str(), R.row, cur.px, cur.py);
            for (const auto &t : targets) std::printf(" (%d,%d)", t.first, t.second);
            std::printf("\n");
        }
        const uint8_t *permEnemy = permanentEnemyMask(L, seg.room, q);

        auto fieldAt = [](const std::vector<int> &f, int x, int y) -> double {
            x = std::min(900, std::max(0, x));
            y = std::min(600, std::max(0, y));
            int d = f[(size_t)y * 901 + x];
            return (d >= (1 << 28)) ? 2000.0 : (double)std::min(d, 2000);
        };

        // Guide with the walls that exist now. A field built with the keys this job will
        // collect can point through a door that is still closed (e.g. the key sits behind
        // its own door), which parks the beam at the door forever. Only when the target is
        // unreachable with the current keys do we optimistically open the job's doors.
        bool curAllCoins = o.nocoins || (cur.coinCount >= L.totalCoins);
        auto makeField = [&](const std::vector<std::pair<int, int>> &tg,
                             uint32_t primaryKeys, bool primaryAllCoins,
                             bool usePermEnemy = true) {
            // Key/coin/exit hit boxes often sit inside a wall tile (keys in alcoves,
            // exits on the room border). A field seeded on that tile cannot expand, so
            // seed every target on the nearest open tiles around it instead.
            auto expand = [&](const std::vector<std::pair<int, int>> &tgs,
                              uint32_t keys, bool allCoins) {
                uint8_t wt[24][36];
                L.buildWallTiles(seg.room, keys, allCoins, wt);
                auto isBlocked = [&](int x, int y) {
                    int c = std::min(35, std::max(0, x / 25));
                    int r = std::min(23, std::max(0, y / 25));
                    return wt[r][c] != 0;
                };
                std::vector<std::pair<int, int>> out;
                for (const auto &t : tgs) {
                    if (!isBlocked(t.first, t.second)) {
                        out.push_back(t);
                        continue;
                    }
                    bool any = false;
                    for (int rad = 0; rad <= 100 && !any; rad++)
                        for (int dx = -rad; dx <= rad && !any; dx++)
                            for (int dy = -rad; dy <= rad && !any; dy++) {
                                if (std::max(std::abs(dx), std::abs(dy)) != rad) continue;
                                int x = t.first + dx, y = t.second + dy;
                                if (isBlocked(x, y)) continue;
                                out.push_back({x, y});
                                any = true;
                            }
                    if (!any) out.push_back(t);
                }
                return out;
            };
            auto bestOf = [&](const std::vector<int> &f,
                              const std::vector<std::pair<int, int>> &tgs) {
                double best = 1e18;
                for (const auto &t : tgs) best = std::min(best, fieldAt(f, t.first, t.second));
                return best;
            };
            auto tryField = [&](uint32_t keys, bool allCoins, const uint8_t *extra,
                                std::vector<std::pair<int, int>> &ex) {
                ex = expand(tg, keys, allCoins);
                return buildWallDistField(L, seg.room, keys, allCoins, ex, extra);
            };
            auto usable = [&](const std::vector<int> &f,
                              const std::vector<std::pair<int, int>> &tgs) {
                // A field that cannot see the player's current position gives the beam
                // no gradient at all, even though the target itself is reachable from
                // the target. Treat that as a failed attempt and retry without the
                // permanent-enemy mask.
                return bestOf(f, tgs) < 2000.0 && fieldAt(f, cur.px, cur.py) < 2000.0;
            };
            const uint8_t *enemyMask = usePermEnemy ? permEnemy : nullptr;
            std::vector<std::pair<int, int>> ex;
            std::vector<int> f = tryField(primaryKeys, primaryAllCoins, enemyMask, ex);
            if (!usable(f, ex)) f = tryField(primaryKeys, primaryAllCoins, nullptr, ex);
            if (!usable(f, ex)) f = tryField(finalKeys, finalAllCoins, enemyMask, ex);
            if (!usable(f, ex)) f = tryField(finalKeys, finalAllCoins, nullptr, ex);
            return f;
        };

        // The exit field may open the doors this job collects keys for: by the time the
        // player leaves, those doors really are open. Key/coin fields must use the keys
        // held now, or they point through a door that is still closed.
        // The exit field is only a fallback gradient; a permanent-enemy mask can cut
        // the room into pieces and leave the exit unreachable. Use walls only.
        std::vector<int> wallDist = makeField(targets, finalKeys, finalAllCoins, false);
        if (getenv("WHG3_FIELD_TRACE")) {
            std::printf("  field %s%d: targets=%zu pocket=%.0f row6=%.0f main=%.0f bottom=%.0f left=%.0f\n",
                        R.col.c_str(), R.row, targets.size(),
                        fieldAt(wallDist, 812, 169), fieldAt(wallDist, 700, 169),
                        fieldAt(wallDist, 500, 300), fieldAt(wallDist, 125, 530),
                        fieldAt(wallDist, 300, 400));
            std::fflush(stdout);
        }

        // In WHG3 coins sit in pockets separated by walls. One grid-distance field per
        // coin gives the beam a reachable target; fall back to Manhattan for unusually
        // coin-heavy rooms to avoid excessive memory use.
        std::vector<std::vector<int>> coinDist;
        std::vector<int> coinField; // one multi-source field for coin-heavy rooms
        std::vector<int> coinFieldNE; // same, ignoring the permanent-enemy mask
        if (seg.collectCoins && R.coins.size() <= 128) {
            coinDist.reserve(R.coins.size());
            for (const auto &co : R.coins) {
                int cx = (co.hit.x0 + co.hit.x1) / 40;
                int cy = (co.hit.y0 + co.hit.y1) / 40;
                // Coins may sit behind a door opened by a key this same job collects;
                // the beam picks keys first, so guide with the keys held at job end.
                coinDist.push_back(makeField({{cx, cy}}, finalKeys, finalAllCoins));
                if (getenv("WHG3_FIELD_TRACE") &&
                    fieldAt(coinDist.back(), cur.px, cur.py) >= 2000.0)
                    std::printf("  coin %d at (%d,%d) unreachable from start\n",
                                co.globalIdx, cx, cy);
            }
            std::vector<std::pair<int, int>> tgAll;
            for (const auto &co : R.coins) {
                if (cur.hasCoin(co.globalIdx)) continue;
                tgAll.push_back({(co.hit.x0 + co.hit.x1) / 40, (co.hit.y0 + co.hit.y1) / 40});
            }
            if (!tgAll.empty()) coinFieldNE = makeField(tgAll, finalKeys, finalAllCoins, false);
        } else if (seg.collectCoins) {
            std::vector<std::pair<int, int>> tg;
            tg.reserve(R.coins.size());
            for (const auto &co : R.coins) {
                if (cur.hasCoin(co.globalIdx)) continue;
                tg.push_back({(co.hit.x0 + co.hit.x1) / 40, (co.hit.y0 + co.hit.y1) / 40});
            }
            if (!tg.empty()) {
                coinField = makeField(tg, finalKeys, finalAllCoins);
                coinFieldNE = makeField(tg, finalKeys, finalAllCoins, false);
            }
        }

        // Key targets also need a wall-distance field. Manhattan distance points straight
        // through a closed door; the field follows the corridor the player can actually use.
        std::vector<std::vector<int>> keyDistNE(R.keys.size());
        std::vector<std::vector<int>> keyDist(R.keys.size());
        std::unordered_map<int, int> keyPos;
        for (int i = 0; i < (int)plan.keyOrder.size(); i++) keyPos[plan.keyOrder[i]] = i;
        for (size_t ki = 0; ki < R.keys.size(); ki++) {
            const auto &ky = R.keys[ki];
            if (!((seg.keysInRoom >> ky.keyIdx) & 1u)) continue;
            int kx = (ky.hit.x0 + ky.hit.x1) / 40;
            int kyPos = (ky.hit.y0 + ky.hit.y1) / 40;
            // A key field may only assume the segment keys the plan collects before it.
            // Assuming a later key opens its door early and leaves the gradient stalled
            // at a door that is still closed.
            uint32_t kmask = cur.keysCollected;
            for (const auto &other : R.keys) {
                if (other.keyIdx == ky.keyIdx) continue;
                if (!((seg.keysInRoom >> other.keyIdx) & 1u)) continue;
                auto it = keyPos.find(other.keyIdx);
                auto jt = keyPos.find(ky.keyIdx);
                if (it != keyPos.end() && jt != keyPos.end() && it->second < jt->second)
                    kmask |= (1u << other.keyIdx);
            }
            keyDist[ki] = makeField({{kx, kyPos}}, kmask, curAllCoins);
            keyDistNE[ki] = makeField({{kx, kyPos}}, kmask, curAllCoins, false);
            if (getenv("WHG3_FIELD_TRACE"))
                std::printf("  key %d at (%d,%d) field(start)=%.0f field(center)=%.0f\n",
                            ky.keyIdx, kx, kyPos, fieldAt(keyDist[ki], 125, 300),
                            fieldAt(keyDist[ki], kx, kyPos));
        }

        // Entering a room through a plain edge leaves the respawn checkpoint in the
        // previous room. Touch this room's checkpoint first so a death does not send the
        // beam back through the room-change prune.
        bool needCheck = !isLastSeg && !R.checks.empty() && cur.curCheckRoom != seg.room;
        std::vector<int> checkDist;
        if (needCheck) {
            // Aim at the checkpoint nearest the next key: that is the one the key
            // cutscene's movable invincible frames can reach.
            int bestCi = 0;
            double bestD = 1e18;
            int kx = 450, ky2 = 300;
            for (const auto &ky : R.keys) {
                if (!((seg.keysInRoom >> ky.keyIdx) & 1u)) continue;
                if ((cur.keysCollected >> ky.keyIdx) & 1u) continue;
                kx = (ky.hit.x0 + ky.hit.x1) / 40;
                ky2 = (ky.hit.y0 + ky.hit.y1) / 40;
                break;
            }
            for (size_t ci = 0; ci < R.checks.size(); ci++) {
                const Box &cb = R.checks[ci];
                int ccx = (cb.x0 + cb.x1) / 40, ccy = (cb.y0 + cb.y1) / 40;
                double d = std::abs(ccx - kx) + std::abs(ccy - ky2);
                if (d < bestD) { bestD = d; bestCi = (int)ci; }
            }
            const Box &cb = R.checks[bestCi];
            int ccx = (cb.x0 + cb.x1) / 40, ccy = (cb.y0 + cb.y1) / 40;
            checkDist = makeField({{ccx, ccy}}, cur.keysCollected, curAllCoins, false);
        }

        auto goalDone = [&](const State3 &s) -> bool {
            if (needCheck && s.curCheckRoom != seg.room) return false;
            if ((s.keysCollected & seg.keysInRoom) != seg.keysInRoom) return false;
            if (seg.collectCoins) {
                for (const auto &co : R.coins)
                    if (!s.hasCoin(co.globalIdx)) return false;
            }
            return true;
        };

        auto segHeuristic = [&](const State3 &s) -> double {
            double h = 0.0;
            double bestCoin = 1e9, bestKey = 1e9;

            int remCoins = 0;
            int nextOrderCoin = -1;
            bool orderApplies = false;
            if (seg.collectCoins && !o.coinOrder.empty()) {
                for (int gi : o.coinOrder)
                    if (!s.hasCoin(gi)) { nextOrderCoin = gi; break; }
                if (nextOrderCoin >= 0)
                    for (const auto &co : R.coins)
                        if (co.globalIdx == nextOrderCoin) { orderApplies = true; break; }
            }
            if (seg.collectCoins) {
                for (size_t ci = 0; ci < R.coins.size(); ci++) {
                    const auto &co = R.coins[ci];
                    if (s.hasCoin(co.globalIdx)) continue;
                    remCoins++;
                    if (orderApplies && co.globalIdx != nextOrderCoin) continue;
                    int cx = (co.hit.x0 + co.hit.x1) / 40;
                    int cy = (co.hit.y0 + co.hit.y1) / 40;
                    double d;
                    if (s.invincibleLeft > 0 && !coinFieldNE.empty()) d = fieldAt(coinFieldNE, s.px, s.py);
                    else if (ci < coinDist.size()) d = fieldAt(coinDist[ci], s.px, s.py);
                    else if (!coinField.empty()) d = fieldAt(coinField, s.px, s.py);
                    else d = (double)(std::abs(s.px - cx) + std::abs(s.py - cy));
                    bestCoin = std::min(bestCoin, d);
                }
            }

            int remKeys = 0;
            int nextKeyKi = -1, nextKeyPos = 1000000;
            for (size_t ki = 0; ki < R.keys.size(); ki++) {
                const auto &ky = R.keys[ki];
                if (!((seg.keysInRoom >> ky.keyIdx) & 1u)) continue;
                if ((s.keysCollected >> ky.keyIdx) & 1u) continue;
                remKeys++;
                auto it = keyPos.find(ky.keyIdx);
                int pos = (it != keyPos.end()) ? it->second : 1000000;
                if (pos < nextKeyPos) { nextKeyPos = pos; nextKeyKi = (int)ki; }
            }
            // Follow the plan's key order. A key's field may assume the keys the plan
            // collects earlier, but not a later key, so only the next key has a valid
            // gradient.
            if (nextKeyKi >= 0) {
                const auto &ky = R.keys[nextKeyKi];
                int kx = (ky.hit.x0 + ky.hit.x1) / 40;
                int kyPos = (ky.hit.y0 + ky.hit.y1) / 40;
                if (s.invincibleLeft > 0 && nextKeyKi < (int)keyDistNE.size() && !keyDistNE[nextKeyKi].empty())
                    bestKey = fieldAt(keyDistNE[nextKeyKi], s.px, s.py);
                else
                    bestKey = (nextKeyKi < (int)keyDist.size() && !keyDist[nextKeyKi].empty())
                        ? fieldAt(keyDist[nextKeyKi], s.px, s.py)
                        : (double)(std::abs(s.px - kx) + std::abs(s.py - kyPos));
            }

            // After the key is picked up, aim at the checkpoint nearest it: the key
            // cutscene's movable invincible frames are the window that reaches it.
            if (needCheck && s.curCheckRoom != seg.room && remKeys == 0) {
                double d = checkDist.empty() ? 1e9 : fieldAt(checkDist, s.px, s.py);
                if (d < 2000.0) return 3000.0 + d;
            }

            // One uncollected objective must outweigh any exit distance, otherwise the
            // beam parks an 8/9-coin state next to the last coin and never leaves.
            h += remCoins * 1000.0;
            h += remKeys * 2000.0;

            // Keys are prerequisites: follow a reachable key before chasing coins. Coin
            // fields use the job's final keys, so chasing a coin through a door whose key
            // is still uncollected stalls the beam at the closed door.
            double bestLocal;
            if (remKeys > 0 && bestKey < 2000.0) bestLocal = bestKey;
            else if (remCoins > 0) bestLocal = bestCoin;
            else bestLocal = 1e9;

            if (bestLocal >= 2000.0) bestLocal = fieldAt(wallDist, s.px, s.py);
            if (s.invincibleLeft > 0) h += 5.0;
            // Time spent frozen or respawning is real cost. Without it the beam fills with
            // dying states that happen to sit close to a coin and never makes progress.
            if (s.deathFade > 0) h += (double)s.deathFade;
            if (s.doorCutTimer > 0) h += (double)s.doorCutTimer;
            if (s.preCutLeft > 0) h += (double)s.preCutLeft;
            return h + bestLocal * 0.5;
        };

        struct Node {
            State3 s;
            int tid;
            double score;
        };
        struct Trace { int parent; int move; };
        std::vector<Trace> trace;
        std::vector<Node> prev;
        trace.push_back({-1, 0});
        prev.push_back({cur, 0, segHeuristic(cur)});

        std::unordered_set<uint64_t> sseen;
        sseen.insert(hashState3(cur));

        int winT = -1, winTid = -1;
        State3 winState = cur;
        int winDeaths = 0;
        // A job may use the whole remaining budget: the caller's --max bounds the
        // route, and a room with a long enemy cycle can legitimately need many frames.
        int segMaxT = o.maxT - totalFrames;
        if (segMaxT <= 0) {
            if (!o.quiet)
                std::printf("  [seg %zu %s%d] no frames left (total %d of --max %d)\n",
                            si, R.col.c_str(), R.row, totalFrames, o.maxT);
            return res;
        }

        for (int t = 1; t <= segMaxT; t++) {
            if (cancel && cancel->load()) return res;
            if (prev.empty()) break;
            // Dedup only within a frame. The hash includes enemyFrame, which changes every
            // frame, so keeping this across frames just accumulates millions of dead keys.
            sseen.clear();
            std::vector<Node> next;
            next.reserve(std::min<size_t>(prev.size() * 9, 65536));

            auto addNode = [&](const State3 &st, int parentTid, int mv) -> int {
                int id = (int)trace.size();
                trace.push_back({parentTid, mv});
                Node nd;
                nd.s = st;
                nd.tid = id;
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
                    stepState3(L, ns, inp, q, true, o.nocoins);

                    if (!o.allowDeaths && (ns.deathFade > 0 || ns.justDied)) continue;

                    bool done = goalDone(ns);
                    if (done) {
                        if (isLastSeg && ns.won) {
                            winT = t;
                            winTid = addNode(ns, pn.tid, inp);
                            winState = ns;
                            winDeaths = ns.deaths;
                            goto seg_done;
                        }
                        if (!isLastSeg && ns.room == seg.nextRoom) {
                            winT = t;
                            winTid = addNode(ns, pn.tid, inp);
                            winState = ns;
                            winDeaths = ns.deaths;
                            goto seg_done;
                        }
                    }
                    // A transition to any other room is outside this explicit job.
                    if (ns.room != seg.room) continue;

                    uint64_t h = hashState3(ns);
                    if (sseen.insert(h).second) addNode(ns, pn.tid, inp);
                }
            }

            if (o.beamWidth > 0 && (int)next.size() > o.beamWidth) {
                std::vector<int> order(next.size());
                for (size_t i = 0; i < next.size(); i++) order[i] = (int)i;
                std::sort(order.begin(), order.end(), [&](int a, int b) { return next[a].score < next[b].score; });

                std::vector<Node> kept;
                kept.reserve(o.beamWidth);
                std::vector<char> used(next.size(), 0);
                auto keep = [&](int idx) {
                    if (used[idx]) return;
                    used[idx] = 1;
                    kept.push_back(next[idx]);
                };

                // For coin rooms, keep the best candidate per exact local coin-mask + required-key mask.
                // This avoids "union has all coins but no single state does" beam collapse.
                if (seg.collectCoins && R.coins.size() <= 20) {
                    std::unordered_map<uint64_t, int> seenMask;
                    seenMask.reserve(order.size() * 2);
                    // A room with many coins has more masks than beam slots. Reserve at most
                    // half the beam for mask diversity and leave room for spatial progress.
                    const int maskCap = std::max(32, o.beamWidth / 2);
                    for (int idx : order) {
                        if ((int)kept.size() >= maskCap) break;
                        uint64_t cm = 0;
                        for (size_t ci = 0; ci < R.coins.size() && ci < 64; ci++)
                            if (next[idx].s.hasCoin(R.coins[ci].globalIdx)) cm |= (1ULL << ci);
                        uint32_t km = next[idx].s.keysCollected & seg.keysInRoom;
                        uint64_t key = (cm << 16) ^ (uint64_t)km;
                        if (!seenMask.emplace(key, 1).second) continue;
                        keep(idx);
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
                        keep(idx);
                        if ((int)kept.size() >= o.beamWidth) break;
                    }
                }

                // Enemy-blind distance heuristics make the beam collapse onto the straight
                // line to the goal; a stationary enemy then blocks it forever. Reserve a slot
                // for the best state in every coarse cell so detours around enemies survive.
                const int CELL = 25;
                std::unordered_map<uint64_t, char> seenCell;
                seenCell.reserve(next.size());
                for (int idx : order) {
                    if ((int)kept.size() >= o.beamWidth) break;
                    // Keep several enemy phases per cell. A single best state per cell
                    // discards the "wait for the patrol" lines and the beam then walks
                    // straight into the same enemy forever.
                    uint64_t cell = ((uint64_t)(next[idx].s.px / CELL) << 32) ^
                                    (uint32_t)(next[idx].s.py / CELL);
                    uint64_t key = (cell << 6) ^ (uint64_t)(next[idx].s.enemyFrame & 63);
                    if (!seenCell.emplace(key, 1).second) continue;
                    keep(idx);
                }

                // Fill remaining slots by global score, capping how many states one cell
                // may contribute so a single hotspot cannot crowd out the rest of the room.
                const int cellCap = std::max(16, o.beamWidth / 64);
                std::unordered_map<uint64_t, int> cellCount;
                cellCount.reserve(seenCell.size() * 2);
                for (int idx : order) {
                    if ((int)kept.size() >= o.beamWidth) break;
                    if (used[idx]) continue;
                    uint64_t cell = ((uint64_t)(next[idx].s.px / CELL) << 32) ^
                                    (uint32_t)(next[idx].s.py / CELL);
                    if (++cellCount[cell] > cellCap) continue;
                    keep(idx);
                }
                // Last resort: ignore the cap if the beam is still not full.
                for (int idx : order) {
                    if ((int)kept.size() >= o.beamWidth) break;
                    keep(idx);
                }
                next.swap(kept);
            }

            // Keep only the ancestor paths of the surviving beam. Without this the
            // trace vector grows by every expanded node for the whole segment.
            {
                std::vector<uint8_t> needed(trace.size(), 0);
                for (const auto &n : next) {
                    for (int id = n.tid; id >= 0 && !needed[id]; id = trace[id].parent)
                        needed[id] = 1;
                }
                std::vector<Trace> compact;
                compact.reserve(trace.size());
                std::vector<int> remap(trace.size(), -1);
                for (size_t id = 0; id < trace.size(); id++) {
                    if (!needed[id]) continue;
                    int p = trace[id].parent;
                    remap[id] = (int)compact.size();
                    compact.push_back({p >= 0 ? remap[p] : -1, trace[id].move});
                }
                for (auto &n : next) n.tid = remap[n.tid];
                trace.swap(compact);
            }
            res.states += (long)next.size();
            if (getenv("WHG3_BEAM_TRACE") && t % 50 == 0) {
                double bestScore = 1e18; const State3 *bs = nullptr; int maxC = 0;
                for (const auto &n : next) {
                    if (n.score < bestScore) { bestScore = n.score; bs = &n.s; }
                    int cc = 0; for (const auto &co : R.coins) if (n.s.hasCoin(co.globalIdx)) cc++;
                    maxC = std::max(maxC, cc);
                }
                if (bs) {
                    double d20 = coinDist.empty() ? -1 : fieldAt(coinDist[0], bs->px, bs->py);
                    double dExit = fieldAt(wallDist, bs->px, bs->py);
                    int brem = 0;
                    double bcoin = 1e9;
                    for (size_t ci = 0; ci < R.coins.size(); ci++) {
                        if (!bs->hasCoin(R.coins[ci].globalIdx)) {
                            brem++;
                            double d = (ci < coinDist.size()) ? fieldAt(coinDist[ci], bs->px, bs->py)
                                      : (!coinField.empty() ? fieldAt(coinField, bs->px, bs->py) : 0.0);
                            bcoin = std::min(bcoin, d);
                        }
                    }
                    std::printf("    t=%d prev=%zu next=%zu best=%.1f at (%d,%d) room=%d keys=%u maxC=%d remC=%d bcoin=%.0f distCoin0=%.0f dExit=%.0f\n",
                                t, prev.size(), next.size(), bestScore, bs->px, bs->py, bs->room,
                                bs->keysCollected, maxC, brem, bcoin, d20, dExit);
                }
            }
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
        if (!o.stateOut.empty()) {
            FILE *sf = std::fopen(o.stateOut.c_str(), "wb");
            if (sf) {
                std::fwrite(&cur, sizeof(cur), 1, sf);
                std::fclose(sf);
            }
        }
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
// Replay the concatenated per-segment inputs from the level start. Each segment was
// searched from the exact state the previous one ended in, so this must win; it is the
// end-to-end check that the job composition is sound.
static bool verifyRoute3(const Level3 &L, const std::vector<int> &moves, int q,
                         bool allowDeaths, bool openGoldDoor, int &deaths) {
    State3 s;
    initState3(L, s);
    bool trace = getenv("WHG3_EVENT_TRACE") != nullptr;
    for (size_t fi = 0; fi < moves.size(); fi++) {
        State3 before = s;
        stepState3(L, s, moves[fi], q, true, openGoldDoor);
        if (trace) {
            std::printf("FRAME %zu move=%s room=%d bpx=%d bpy=%d px=%d py=%d coins=%d keys=%u check=%d:%d deaths=%d won=%d\n",
                        fi, MOVE_NAMES[moves[fi]], s.room, before.px, before.py, s.px, s.py,
                        s.coinCount, s.keysCollected, s.curCheckRoom, s.curCheckIdx, s.deaths,
                        (int)s.won);
            for (int w = 0; w < 13; w++) {
                uint64_t diff = s.coinsCollected[w] & ~before.coinsCollected[w];
                while (diff) {
                    int b = __builtin_ctzll(diff);
                    int gi = w * 64 + b;
                    int local = -1;
                    for (size_t ci = 0; ci < L.rooms[before.room].coins.size(); ci++)
                        if (L.rooms[before.room].coins[ci].globalIdx == gi) local = (int)ci;
                    std::printf("  EVENT coin id=%d global=%d\n", local, gi);
                    diff &= diff - 1;
                }
            }
            uint32_t kdiff = s.keysCollected & ~before.keysCollected;
            while (kdiff) {
                int b = __builtin_ctz(kdiff);
                std::printf("  EVENT key id=%d\n", b);
                kdiff &= kdiff - 1;
            }
            if (s.curCheckRoom != before.curCheckRoom || s.curCheckIdx != before.curCheckIdx)
                std::printf("  EVENT checkpoint room=%d idx=%d\n", s.curCheckRoom, s.curCheckIdx);
            if (s.deaths > before.deaths) std::printf("  EVENT death\n");
            if (s.room != before.room) std::printf("  EVENT roomchange %d->%d\n", before.room, s.room);
            if (s.won) std::printf("  EVENT wonLevel\n");
        }
        if (!allowDeaths && s.deaths > 0) break;
        if (s.won) break;
    }
    deaths = s.deaths;
    return s.won && (allowDeaths || s.deaths == 0);
}

Bf3Result runBf3(const Level3 &L, const Opts3 &o, int q, const std::atomic<bool> *cancel) {
    Bf3Result res;
    auto plans = planLevel3(L, 16, o.nocoins, o.exhaustive ? 2000000 : 0);
    if (o.swapA >= 0 && o.swapB >= 0) {
        for (auto &pl : plans) {
            int ia = -1, ib = -1;
            for (size_t i = 0; i < pl.roomTrace.size(); i++) {
                if (ia < 0 && pl.roomTrace[i] == o.swapA) ia = (int)i;
                if (ib < 0 && pl.roomTrace[i] == o.swapB) ib = (int)i;
            }
            if (ia < 0 || ib < 0) continue;
            std::swap(pl.roomTrace[ia], pl.roomTrace[ib]);
            if (ia < (int)pl.collectCoins.size() && ib < (int)pl.collectCoins.size())
                std::swap(pl.collectCoins[ia], pl.collectCoins[ib]);
        }
    }
    if (o.customRoute) {
        MacroPlan3 mp;
        mp.roomTrace = {0, 1, 2, 1, 4, 1, 3, 1, 2};
        mp.collectCoins = {1, 0, 0, 0, 1, 1, 1, 0, 0};
        mp.keyOrder = {0, 1, 2, 3, 4};
        mp.branchCount = 8;
        mp.summary = "custom A2(coins)->B2->C2->B2->B3(coins)->B2(coins)->B1(coins)->B2->C2";
        plans.clear();
        plans.push_back(mp);
    }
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
    if (res.frame >= 0) {
        int replayDeaths = 0;
        if (o.hasStartState || o.startJob > 0 || o.maxJobs > 0) {
            // Partial runs start mid-plan and cannot be replayed from the level start.
            res.verified = false;
        } else {
            res.verified = verifyRoute3(L, res.moves, q, o.allowDeaths, o.nocoins, replayDeaths);
        }
        res.replayDeaths = replayDeaths;
        bool partial = o.hasStartState || o.startJob > 0 || o.maxJobs > 0;
        if (!o.quiet && !res.verified && !partial)
            std::printf("warning: route replay did not finish (%d frames, %d deaths, won=0)\n",
                        res.frame, replayDeaths);
        else if (!o.quiet && replayDeaths != res.deaths)
            std::printf("note: search counted %d deaths, replay counted %d\n", res.deaths, replayDeaths);
        if (!partial) res.deaths = replayDeaths;
    }
    return res;
}

} // namespace whg
