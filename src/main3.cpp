// main3.cpp — Standalone World's Hardest Game 3 two-stage bruteforcer CLI
#include "whg3.hpp"
#include "bf3.hpp"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using namespace whg;

static void usage() {
    std::fprintf(stderr,
        "usage: whg3bf plan <whg3_data.dat> <level>\n"
        "       whg3bf bf   <whg3_data.dat> <level> [WxH] [--max N] [--beam N] [--plan N]\n"
        "                                       [--candidates N] [--exhaustive] [--no-deaths]\n"
        "                                       [--nocoins] [--quality low|high] [--path] [--quiet]\n"
        "                                       [--start-job N] [--max-jobs N]\n"
        "                                       [--state-in FILE] [--state-out FILE]\n"
        "       whg3bf info <whg3_data.dat> <level> [WxH]\n");
    std::exit(2);
}

static bool parseWxH(const std::string &s, int &W, int &H) {
    auto x = s.find('x');
    if (x == std::string::npos || x == 0 || x + 1 >= s.size()) return false;
    for (size_t i = 0; i < s.size(); i++)
        if (i != x && !std::isdigit((unsigned char)s[i])) return false;
    W = std::stoi(s.substr(0, x));
    H = std::stoi(s.substr(x + 1));
    return W > 0 && H > 0;
}

int main(int argc, char **argv) try {
    if (argc == 1) {
        // Double-click interactive mode
        std::printf("=== World's Hardest Game 3 Bruteforcer ===\n");
        std::printf("Level (1-5) [1]: ");
        std::string line;
        std::getline(std::cin, line);
        int level = line.empty() ? 1 : std::stoi(line);
        std::printf("Resolution (WxH) [900x600]: ");
        std::getline(std::cin, line);
        int W = 900, H = 600;
        if (!line.empty()) parseWxH(line, W, H);

        SwfData D = loadData("whg3_data.dat");
        Level3 L;
        L.init(D, level, W, H);

        auto plans = planLevel3(L, 8);
        std::printf("\nStage 1 Macro Plans (%zu found):\n", plans.size());
        for (size_t i = 0; i < plans.size(); i++)
            std::printf("  [%2zu] %s\n", i, plans[i].summary.c_str());

        std::printf("\nRunning Stage 2 bruteforce (%dx%d, beam=4096, max=20000)...\n", W, H);
        Opts3 o;
        o.maxT = 20000;
        o.beamWidth = 4096;
        Bf3Result B = runBf3(L, o, 1);
        if (B.frame < 0) {
            std::printf("\nNo route found within %d frames (states=%ld).\n", o.maxT, B.states);
        } else {
            std::printf("\nFOUND! Level %d %dx%d: frame %d (states=%ld, verified=%d, path=%s)\n",
                        level, W, H, B.frame, B.states, (int)B.verified, B.roomPath.c_str());
            std::printf("Inputs: %s\n", B.inputs.c_str());
        }
        std::printf("\nPress Enter to exit...");
        std::getline(std::cin, line);
        return 0;
    }
    if (argc < 4) usage();
    std::string mode = argv[1];
    std::string dataPath = argv[2];
    int level = std::stoi(argv[3]);

    SwfData D = loadData(dataPath);
    if (D.game != 3) {
        std::fprintf(stderr, "error: %s is not a WHG3 data file (GAME %d)\n", dataPath.c_str(), D.game);
        return 1;
    }

    int W = 900, H = 600;
    int mapRoom = -1;
    uint32_t mapKeys = 0;
    Opts3 o;
    bool showPath = false;
    std::string replayFile;
    int playerY1Delta = 0;
    int playerRelShrink = 0;
    int wallBias = 0, wallBiasX = 0, wallBiasY = 0;
    int probeOverride = -1;
    int roomEnemyStart = 1;
    int noEnemyHits = 0;
    int ableNormal = 0;
    int noKeyCutscene = 1;
    int q = 1;

    for (int i = 4; i < argc; i++) {
        std::string a = argv[i];
        int w2, h2;
        if (mode == "replay" && replayFile.empty() && !parseWxH(a, w2, h2)) { replayFile = a; continue; }
        if (parseWxH(a, w2, h2)) { W = w2; H = h2; }
        else if (a == "--max" && i + 1 < argc) o.maxT = std::stoi(argv[++i]);
        else if (a == "--beam" && i + 1 < argc) o.beamWidth = std::stoi(argv[++i]);
        else if (a == "--plan" && i + 1 < argc) o.planIdx = std::stoi(argv[++i]);
        else if (a == "--candidates" && i + 1 < argc) o.maxCandidatePlans = std::stoi(argv[++i]);
        else if (a == "--exhaustive") o.exhaustive = true;
        else if (a == "--custom-route") o.customRoute = true;
        else if (a == "--anim-keys") o.animKeys = true;
        else if (a == "--anim-room" && i + 1 < argc) o.animRoom = std::stoi(argv[++i]);
        else if (a == "--swap-rooms" && i + 2 < argc) {
            o.swapA = std::stoi(argv[++i]);
            o.swapB = std::stoi(argv[++i]);
        }
        else if (a == "--no-deaths") o.allowDeaths = false;
        else if (a == "--nocoins") o.nocoins = true;
        else if (a == "--quality" && i + 1 < argc) {
            std::string v = argv[++i];
            q = (v == "low" || v == "0") ? 0 : 1;
        }
        else if (a == "--path") showPath = true;
        else if (a == "--room" && i + 1 < argc) mapRoom = std::stoi(argv[++i]);
        else if (a == "--keys" && i + 1 < argc) mapKeys = (uint32_t)std::stoul(argv[++i]);
        else if (a == "--start-job" && i + 1 < argc) o.startJob = std::stoi(argv[++i]);
        else if (a == "--max-jobs" && i + 1 < argc) o.maxJobs = std::stoi(argv[++i]);
        else if (a == "--state-out" && i + 1 < argc) o.stateOut = argv[++i];
        else if (a == "--state-in" && i + 1 < argc) {
            FILE *sf = std::fopen(argv[++i], "rb");
            if (!sf || std::fread(&o.startState, sizeof(o.startState), 1, sf) != 1) {
                std::fprintf(stderr, "error: cannot read state file\n");
                return 1;
            }
            std::fclose(sf);
            o.hasStartState = true;
        }
        else if (a == "--key-cutscene") noKeyCutscene = 0;
        else if (a == "--no-key-cutscene") noKeyCutscene = 1;
        else if (a == "--able-normal") ableNormal = 1;
        else if (a == "--no-enemy-hits") noEnemyHits = 1;
        else if (a == "--room-enemy-start" && i + 1 < argc) roomEnemyStart = std::stoi(argv[++i]);
        else if (a == "--probe" && i + 1 < argc) probeOverride = std::stoi(argv[++i]);
        else if (a == "--wall-bias" && i + 1 < argc) wallBias = std::stoi(argv[++i]);
        else if (a == "--wall-bias-x" && i + 1 < argc) wallBiasX = std::stoi(argv[++i]);
        else if (a == "--wall-bias-y" && i + 1 < argc) wallBiasY = std::stoi(argv[++i]);
        else if (a == "--player-rel-shrink" && i + 1 < argc) playerRelShrink = std::stoi(argv[++i]);
        else if (a == "--player-y1-delta" && i + 1 < argc) playerY1Delta = std::stoi(argv[++i]);
        else if (a == "--enemy-frame" && i + 1 < argc) o.enemyFrameOverride = std::stoi(argv[++i]);
        else if (a == "--coin-order" && i + 1 < argc) {
            std::string v = argv[++i];
            size_t p = 0;
            while (p < v.size()) {
                size_t q = v.find(',', p);
                if (q == std::string::npos) q = v.size();
                if (q > p) o.coinOrder.push_back(std::stoi(v.substr(p, q - p)));
                p = q + 1;
            }
        }
        else if (a == "--quiet") o.quiet = true;
        else usage();
    }

    Level3 L;
    L.init(D, level, W, H);
    setRoomEnemyStart3(roomEnemyStart);
    setNoEnemyHits3(noEnemyHits);
    setAbleNormal3(ableNormal);
    setNoKeyCutscene3(noKeyCutscene);
    setWallBias3(wallBias);
    if (probeOverride >= 0) { L.dxProbe = L.dyProbe = probeOverride; }
    setWallBiasXY3(wallBiasX, wallBiasY);
    if (playerY1Delta) L.playerRel.y1 += playerY1Delta;
    if (playerRelShrink) {
        L.playerRel.x0 += playerRelShrink;
        L.playerRel.x1 -= playerRelShrink;
        L.playerRel.y0 += playerRelShrink;
        L.playerRel.y1 -= playerRelShrink;
        L.dxProbe = (long)std::llround((L.playerRel.x1 - L.playerRel.x0) / 2.5);
        L.dyProbe = (long)std::llround((L.playerRel.y1 - L.playerRel.y0) / 2.5);
    }

    if (mode == "info") {
        std::printf("WHG3 Level %d (%dx%d): %zu rooms, %d coins, %d keys, start=%s%d, finish=%s%d (c%d)\n",
                    level, W, H, L.rooms.size(), L.totalCoins, L.totalKeys,
                    L.rooms[L.startRoom].col.c_str(), L.rooms[L.startRoom].row,
                    L.rooms[L.finishRoom].col.c_str(), L.rooms[L.finishRoom].row, L.finishCheck);
        if (L.finishRoom2 >= 0)
            std::printf("  second finish: %s%d (c%d)\n",
                        L.rooms[L.finishRoom2].col.c_str(), L.rooms[L.finishRoom2].row, L.finishCheck2);
        for (const auto &e : L.entrances)
            std::printf("  entrance: %s%d c%d -> %s%d c%d\n",
                        L.rooms[e.fromRoom].col.c_str(), L.rooms[e.fromRoom].row, e.fromCheck,
                        L.rooms[e.toRoom].col.c_str(), L.rooms[e.toRoom].row, e.toCheck);
        for (size_t i = 0; i < L.rooms.size(); i++) {
            const auto &r = L.rooms[i];
            std::printf("  room %2zu (%s%d): %zu coins, %zu keys, %zu doors, %zu checks\n",
                        i, r.col.c_str(), r.row, r.coins.size(), r.keys.size(), r.doors.size(), r.checks.size());
            if (mapRoom == (int)i) {
                for (const auto &c : r.coins)
                    std::printf("    coin %d: (%d,%d) raw hit=[%ld..%ld, %ld..%ld] outer=[%ld..%ld, %ld..%ld]\n", c.globalIdx,
                                (c.hit.x0 + c.hit.x1) / 40, (c.hit.y0 + c.hit.y1) / 40,
                                c.hit.x0, c.hit.x1, c.hit.y0, c.hit.y1,
                                c.outer.x0, c.outer.x1, c.outer.y0, c.outer.y1);
                for (const auto &k : r.keys)
                    std::printf("    key %d: (%d,%d) door=%s%d\n", k.keyIdx,
                                (k.hit.x0 + k.hit.x1) / 40, (k.hit.y0 + k.hit.y1) / 40,
                                L.keyDefs[k.keyIdx].doorRoom >= 0
                                    ? L.rooms[L.keyDefs[k.keyIdx].doorRoom].col.c_str() : "?",
                                L.keyDefs[k.keyIdx].doorRoom >= 0
                                    ? L.rooms[L.keyDefs[k.keyIdx].doorRoom].row : -1);
                for (const auto &d : r.doors) {
                    int r0 = 99, r1 = -1, c0 = 99, c1 = -1, n = 0;
                    for (int rr = 0; rr < 24; rr++)
                        for (int cc = 0; cc < 36; cc++)
                            if (d.closedMask[rr][cc]) {
                                n++;
                                r0 = std::min(r0, rr); r1 = std::max(r1, rr);
                                c0 = std::min(c0, cc); c1 = std::max(c1, cc);
                            }
                    std::printf("    door %s: key=%d openFrame=%d tiles=%d bbox=r%d..%d,c%d..%d\n",
                                d.name.c_str(), d.keyIdx, d.openFrame, n, r0, r1, c0, c1);
                }
                for (size_t ci = 0; ci < r.checks.size(); ci++) {
                    const Box &c = r.checks[ci];
                    std::printf("    check %zu: screen=(%ld,%ld) raw=[%ld..%ld, %ld..%ld] spawn=(%d,%d)\n",
                                ci, (c.x0 + c.x1) / 40, (c.y0 + c.y1) / 40,
                                c.x0, c.x1, c.y0, c.y1,
                                ci < r.spawns.size() ? r.spawns[ci].first : -1,
                                ci < r.spawns.size() ? r.spawns[ci].second : -1);
                }
            }
        }
        return 0;
    }

    if (mode == "plan") {
        auto plans = planLevel3(L, 16);
        std::printf("WHG3 Level %d Stage-1 Macro Plans (%zu found):\n", level, plans.size());
        size_t begin = 0, end = plans.size();
        if (o.planIdx >= 0) {
            if (o.planIdx >= (int)plans.size()) return 1;
            begin = (size_t)o.planIdx;
            end = begin + 1;
        }
        for (size_t i = begin; i < end; i++) {
            std::printf("  [%2zu] %s\n", i, plans[i].summary.c_str());
            for (const auto &job : plans[i].jobs)
                std::printf("        job %s\n", job.c_str());
        }
        return 0;
    }

    if (mode == "bf") {
        Bf3Result B = runBf3(L, o, q);
        if (B.frame < 0) {
            std::printf("Level %d %dx%d: no route within --max %d (lb=%d, states=%ld)\n",
                        level, W, H, o.maxT, B.lb0, B.states);
        } else {
            std::printf("Level %d %dx%d: frame %d  (lb=%d, states=%ld, deaths=%d, verified=%d, path=%s)\n",
                        level, W, H, B.frame, B.lb0, B.states, B.deaths, (int)B.verified, B.roomPath.c_str());
            if (showPath) {
                std::printf("  inputs: %s\n", B.inputs.c_str());
                for (const auto &job : B.jobs)
                    std::printf("  solved %s\n", job.c_str());
            }
        }
        return 0;
    }

    if (mode == "replay") {
        std::ifstream in(replayFile);
        if (!in) { std::fprintf(stderr, "error: cannot read %s\n", replayFile.c_str()); return 1; }
        State3 s;
        initState3(L, s);
        if (o.enemyFrameOverride >= 0) s.enemyFrame = o.enemyFrameOverride;
        std::string tok;
        int ex, ey, er;
        int frame = 0, div = 0, firstDiv = -1, lastDeaths = 0, lastCoins = 0;
        uint32_t lastKeys = 0;
        long maxErr = 0;
        while (in >> tok >> ex >> ey >> er) {
            if (s.room != er || s.px != ex || s.py != ey) {
                if (firstDiv < 0) {
                    firstDiv = frame;
                    std::printf("first divergence frame %d: sim room %d (%d,%d) vs tas room %d (%d,%d)\n",
                                frame, s.room, s.px, s.py, er, ex, ey);
                }
                long dx = s.px - ex, dy = s.py - ey;
                maxErr = std::max(maxErr, dx * dx + dy * dy);
                div++;
            }
            std::printf("C %d %d %d %d %d %d %d %s j%d%d%d%d\n", frame, s.room, s.px, s.py, er, ex, ey, tok.c_str(), (int)s.jTR, (int)s.jTL, (int)s.jBR, (int)s.jBL);
            int input = 0;
            if (tok == "U") input = 1;
            else if (tok == "D") input = 2;
            else if (tok == "L") input = 3;
            else if (tok == "R") input = 4;
            else if (tok == "UR") input = 5;
            else if (tok == "UL") input = 6;
            else if (tok == "DR") input = 7;
            else if (tok == "DL") input = 8;
            stepState3(L, s, input, q, true, false);
            frame++;
            if (s.deaths != lastDeaths) {
                std::printf("DTH %d room %d pos (%d,%d) enemyFrame %d deaths %d\n",
                            frame, s.room, s.px, s.py, s.enemyFrame, s.deaths);
                lastDeaths = s.deaths;
            }
            if (s.coinCount != lastCoins || s.keysCollected != lastKeys) {
                std::printf("EV %d room %d pos (%d,%d) coin %d keys %u\n",
                            frame, s.room, s.px, s.py, s.coinCount, s.keysCollected);
                lastCoins = s.coinCount;
                lastKeys = s.keysCollected;
            }
            if (frame % 200 == 0)
                std::printf("frame %d room %d pos (%d,%d) coins %d keys %u won %d\n",
                            frame, s.room, s.px, s.py, s.coinCount, s.keysCollected, (int)s.won);
            if (s.won) break;
        }
        std::printf("replay frames %d divergences %d first %d maxErr2 %ld won %d deaths %d coins %d keys %u\n",
                    frame, div, firstDiv, maxErr, (int)s.won, s.deaths, s.coinCount, s.keysCollected);
        return 0;
    }

    if (mode == "wmap") {
        int rm = (mapRoom >= 0 && mapRoom < (int)L.rooms.size()) ? mapRoom : 0;
        uint8_t wt[24][36];
        L.buildWallTiles(rm, mapKeys, false, wt);
        for (int r = 0; r < 24; r++) {
            for (int c = 0; c < 36; c++) std::putchar(wt[r][c] ? '#' : '.');
            std::putchar('\n');
        }
        std::printf("room %d (%s%d) keys=%u spawn0: (%d, %d)\n",
                    rm, L.rooms[rm].col.c_str(), L.rooms[rm].row, mapKeys,
                    L.rooms[rm].spawns[0].first, L.rooms[rm].spawns[0].second);
        return 0;
    }

    usage();
    return 2;
} catch (const std::exception &e) {
    std::fprintf(stderr, "exception: %s\n", e.what());
    return 1;
}
