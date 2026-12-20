// bf.hpp — the search engines (corrected bruteforcer and SWF replica) shared by the CLI and the GUI
#pragma once
#include "level.hpp"
#include <atomic>
#include <string>
#include <vector>

namespace whg {

struct Res { int W, H; std::string label; };

// set of coins held (the speedrun version has up to 67 coins in a level)
typedef unsigned __int128 Mask;
static inline Mask bit(int c) { return (Mask)1 << c; }
static inline int popcnt(Mask v) { return __builtin_popcountll((unsigned long long)v) + __builtin_popcountll((unsigned long long)(v >> 64)); }
std::vector<Res> parseRes(const std::string &s);   // WxH | <H>h | <H>hd | <W>w | ranges a-b, a-b/step
extern int g_resGame;                              // 1: WHG1 550x400 labels, 2: WHG2 700x500 labels
int swfResIndex(int W, int H);                       // index into the SWF's targetTimes table

struct Opts {
    int target = 0, maxT = 3000, threads = 0; bool path = false, quiet = false;
    bool backwards = false;   // start at the last checkpoint, finish on check1 (respawn at the last checkpoint)
    bool nocoins = false;     // finish without collecting coins
    bool deaths = true;       // allow dying: 25-frame fade, respawn at the current checkpoint, coins lost
};

struct BfResult {
    int frame = -1;               // first frame the level is completed without touching an enemy
    int frameDeathOK = -1;        // first frame completion is possible if the final frame may touch an enemy
    std::vector<std::string> orders;   // distinct coin orders among optimal finishes
    std::string inputs;                // inputs of one optimal route ("RD R - ...")
    std::vector<int> moves;            // per frame: move code 0..8 (dx = DXS[k], dy = DYS[k]), 9 = dead (fading)
    std::vector<std::pair<long, long>> pos;   // player position (stage twips) at frames 0..frame
    std::vector<Mask> masks;                  // coins held at frames 0..frame
    long states = 0; int lb0 = 0, deaths = 0;   // lower bound at the start; deaths on the route
    int coinsSearched = 0, coinsTotal = 0; std::vector<int> searched;    // coins kept after dropping ones collected automatically
    bool cancelled = false;
};
BfResult runBf(const Level &L, int need, const Opts &o, const std::atomic<bool> *cancel = nullptr,
               const std::vector<int> *active = nullptr);   // active: coins to track (all if null)
BfResult runBfAuto(const SwfData &D, int level, const Level &L, const Opts &o, const std::atomic<bool> *cancel = nullptr);

struct SwfResult { int minFrame = 1000; std::vector<int> ordersBelow; int target = 0; int resIndex = 0; };
SwfResult runSwf(const SwfData &D, const Level &L, int level, const Opts &o);

const char *moveName(int k);
extern const int DXS[9], DYS[9];

}  // namespace whg
