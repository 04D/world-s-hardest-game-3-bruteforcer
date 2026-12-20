// bf2.hpp — World's Hardest Game 2 bruteforcer (TAS mod rules, exact Flash hit tests, per-frame quality)
#pragma once
#include <array>
#include "whg2.hpp"
#include "bf.hpp"
#include <atomic>
#include <memory>

namespace whg {

// called at the start of every search worker thread (the GUI lowers their priority); null = nothing
extern void (*g_poolThreadInit)();

struct Opts2 {
    int target = 0, maxT = 6000;
    int quals = 3;               // bit 0: LOW may be used, bit 1: HIGH may be used
    bool deaths = true;          // allow dying (24-frame fade, respawn)
    bool nocoins = false;        // finish without the coins
    bool respawnCheck1 = false;  // respawn on check1 like the TAS mod's onPlayerEnterFrame (default: the player's checkpoint)
    bool quiet = false;
    int doorMode = -1;           // doors: -1 auto (simplified except L32), 0 exact animation, 1 simplified
    int threads = 1;             // threads for one search (the result does not depend on it)
};

struct Bf2Result {
    int frame = -1;                       // first frame the level is completed (without touching an enemy that frame)
    int frameDeathOK = -1;                // first frame if the finishing frame may also touch an enemy
    std::vector<int> moves;               // per frame 1..frame: 0..8 (DXS/DYS), 9 = dead (fading)
    std::vector<int> qual;                // per frame: quality used (0 LOW, 1 HIGH)
    std::vector<std::pair<long, long>> pos;   // player position (stage twips), frames 0..frame
    std::vector<int> coins;               // coins held, frames 0..frame
    std::vector<Mask> masks;              // which coins are held, frames 0..frame
    std::vector<uint32_t> doors;          // door frames used by the wall check (5 bits per door), frames 0..frame
    std::string inputs;                   // "RD r - * ..." (upper case HIGH, lower case LOW, * dead)
    std::string csv;                      // TAS mod recording (paste into the recording box, press N)
    std::vector<int> order;               // coin collection order
    Mask held = 0;                        // coins held at the finish (all coins, tracked or not)
    long states = 0; int lb0 = 0, deaths = 0, lowFrames = 0;
    int coinsSearched = 0, coinsTotal = 0; std::vector<int> searched;
    bool cancelled = false;
    bool simpleDoors = false;             // searched with simplified doors (wall until the key, then gone; keys before coins)
    int doorCheck = 0;                    // simplified doors: 1 the route replays with the real door animation, -N fails at frame N
    int implied = 0;                      // coins left out because touching another coin always touches them
    int statEnemies = 0;                  // stationary enemies (cached once, walls for the lower bound)
    std::shared_ptr<Bf2Result> deathEnd;  // fastest route that finishes on a frame an enemy hits (deathend), if faster
    int nextBound = 1 << 29;              // search with a target and no route: no route finishes before this frame
    long pruneHist[64] = {};              // candidates cut by the target, by how far over it they were (63: 63 or more)
};

Bf2Result runBf2Auto(const SwfData &D, int level, const Level2 &L, const Opts2 &o, const std::atomic<bool> *cancel = nullptr);

int simulate2(const Level2 &L, const std::vector<std::array<int, 3>> &in, const std::vector<std::pair<long, long>> *expect,
              bool ta, bool noEnemies, bool verbose);
}  // namespace whg
