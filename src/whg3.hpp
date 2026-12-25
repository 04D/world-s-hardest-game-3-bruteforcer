// whg3.hpp — World's Hardest Game 3 multi-room level simulator (exact Flash 11.4 hit tests + wallTiles movement)
#pragma once
#include "whg2.hpp"
#include <array>
#include <cstdint>
#include <map>
#include <string>
#include <unordered_map>
#include <vector>

namespace whg {

struct Room3 {
    int id = 0;       // SWFData room ID (e.g. 1012 for l1_B2)
    int level = 0;
    std::string col;
    int colNum = 0;   // 'A'->0, 'B'->1, ...
    int row = 0;
    std::string label;

    // 24x36 tile grid (row 0..23, col 0..35); 1 = wall, 0 = empty
    uint8_t baseTiles[24][36]{};

    struct Door3 {
        std::string name;     // "d0".."dN" or "gd"
        int keyIdx = -1;      // >= 0 for dK, -1 for gd
        int openFrame = 40;
        uint8_t closedMask[24][36]{}; // tiles blocked when door is closed
        uint8_t openMask[24][36]{};   // tiles blocked when door is open
    };
    std::vector<Door3> doors;

    struct Coin3 {
        int localIdx = 0;     // index within this room's coinsMc (c0, c1, ...)
        int globalIdx = 0;    // index within level's coins (0..totalCoins-1)
        Box hit{};            // coins.c_i.hit stage-twip box
        Box outer{};          // coins.c_i stage-twip box
    };
    std::vector<Coin3> coins;

    struct Key3 {
        int keyIdx = 0;       // global key index in mapKeys[level]
        Box hit{};            // keys.k_i.hit stage-twip box
        Box outer{};          // keys.k_i stage-twip box
    };
    std::vector<Key3> keys;

    std::vector<Box> checks;                  // c0..cN stage-twip boxes
    std::vector<std::pair<int, int>> spawns;  // playerAtCheck (px, py) for each check

    int enemyChar = 0;
    int enemyMat[6]{};
    mutable std::vector<Level::EState> stateCache;
    mutable std::map<std::pair<int, Level::EKey>, std::shared_ptr<const std::vector<Edge>>> edgeCache;
    mutable std::map<std::pair<int, int>, std::vector<ShapeInst>> enemyFrameCache; // (q, t) -> ShapeInsts
    mutable std::unordered_map<uint64_t, uint8_t> enemyHitCache; // (t,q,px,py) -> hit, bounded
};

struct Level3 {
    const SwfData *D = nullptr;
    int L = 0;
    Root roots[2];
    DevM rootM[2];

    std::vector<Room3> rooms;
    std::map<std::pair<int, int>, int> coordToRoom; // (colNum, row) -> index in rooms

    int startRoom = 0;
    int finishRoom = 0, finishCheck = 0;
    int finishRoom2 = -1, finishCheck2 = -1; // Level 5 has a second finish condition

    int totalCoins = 0;
    int totalKeys = 0;

    struct KeyDef {
        int keyIdx = 0;
        int keyRoom = 0;
        int doorRoom = 0;
    };
    std::vector<KeyDef> keyDefs;

    struct EntranceDef {
        int fromRoom = 0, fromCheck = 0;
        int toRoom = 0, toCheck = 0;
    };
    std::vector<EntranceDef> entrances;

    Box playerRel{};
    long dxProbe = 0, dyProbe = 0; // player.width / 2.5, player.height / 2.5 in twips

    void init(const SwfData &d, int level, int W, int H);
    int findRoom(const std::string &col, int row) const;
    int findRoom(int colNum, int row) const;
    bool enemyHit(int roomIdx, int q, int t, int px, int py) const;

    // Build 24x36 wallTiles for a room given opened key mask and whether all coins are collected
    void buildWallTiles(int roomIdx, uint32_t keyMask, bool allCoins, uint8_t out[24][36]) const;
};

// WHG3 player state for exact frame-by-frame simulation
struct State3 {
    int room = 0;
    int px = 0, py = 0;
    bool jTR = false, jTL = false, jBR = false, jBL = false;

    int curCheckRoom = 0, curCheckIdx = 0;
    uint64_t coinsCollected[13]{}; // up to 832 coins (L5 has 795)
    uint64_t coinsBanked[13]{};
    int coinCount = 0;
    int bankedCoinCount = 0;

    uint32_t keysCollected = 0;
    uint32_t keysBanked = 0;

    bool justGotItem = false;
    bool justDied = false;
    bool justSwitchedMapWithCheck = false;
    bool moveReady = true;
    int deathFade = 0;        // >0 while fading out (20 frames)
    int doorCutTimer = 0;     // >0 during frozen camera-switch portion of doorOpenCut
    int invincibleLeft = 0;   // >0 while invincible (includes 10f pre-cut window + cutscene)
    int preCutLeft = 0;       // >0 during 10-frame movable invincible window before cutscene freeze
    int enemyFrame = 1;       // current enemy frame in current room (1-based)
    int deaths = 0;           // deaths taken so far (reporting only; not part of the search hash)
    bool won = false;

    bool hasCoin(int i) const { return (coinsCollected[i >> 6] >> (i & 63)) & 1ULL; }
    void setCoin(int i) {
        if (!hasCoin(i)) {
            coinsCollected[i >> 6] |= (1ULL << (i & 63));
            coinCount++;
        }
    }
};

// 9 input choices: 0:none, 1:U, 2:D, 3:L, 4:R, 5:UR, 6:UL, 7:DR, 8:DL
void setWallBias3(int b);
void setRoomEnemyStart3(int v);
void setNoEnemyHits3(int v);
void setAbleNormal3(int v);
void setNoKeyCutscene3(int v);
void setWallBiasXY3(int x, int y);
void movePlayer3(const uint8_t wallTiles[24][36], int input, int &px, int &py,
                 bool &jTR, bool &jTL, bool &jBR, bool &jBL);

void initState3(const Level3 &L, State3 &s);
void nudgeArrival(const Level3 &L, State3 &s);
void stepState3(const Level3 &L, State3 &s, int input, int q = 1, bool allowDeaths = true,
                bool openGoldDoor = false);

} // namespace whg
