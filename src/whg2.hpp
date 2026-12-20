// whg2.hpp — a World's Hardest Game 2 level in a window, with exact Flash hit tests at LOW and HIGH quality
#pragma once
#include "level.hpp"
#include <functional>

namespace whg {

// quality index: 0 = LOW (whole pixels, no antialiasing), 1 = HIGH (4x4 subpixels)
Quality qualityModel(int q);
void useQuality(int q);

struct Level2 {
    const SwfData *D = nullptr;
    int L = 0;
    Root root; Root roots[2]; DevM rootM[2];          // root = roots[1] (HIGH); the stretch rule depends on quality
    std::vector<ShapeInst> walls[2];                 // walls without the doors
    struct Door {
        std::string name; int ch = 0; int nframes = 0;
        DevM M[2];                                    // door clip matrix per quality
        struct Part { int key, depth, clip; ShapeInst si; };   // depth: in the door sprite; clip > 0: a mask for depths up to clip
        std::vector<std::vector<Part>> fr[2];                    // per door frame
    };
    std::vector<Door> doors;
    std::vector<Box> coins; std::vector<char> coinType;   // R / S / N
    std::vector<Box> keys; std::vector<int> keyDoor;       // door index opened by each key (-1 none)
    std::vector<Box> checks; std::vector<std::pair<long, long>> checkPos;
    int finish = 1;                                         // index of the finishing checkpoint
    std::vector<uint32_t> ruleFrom;                         // per checkpoint: becomes current if touched while current is in this mask
    Box playerRel{};                                        // player bounds relative to its position (twips)
    long halfW = 185, halfH = 185;                          // player._width / 2, _height / 2 in twips
    int enemyChar = 0; int enemyMat[6]{};

    void init(const SwfData &d, int level, int W, int H);
    int probeX(int q, long T) const;
    int probeY(int q, long T) const;
    // walls.hitTest(Tx/20, Ty/20, true) with the doors on frames doorPrev (last drawn: edges) / doorCur (bounding boxes)
    bool wallHit(int q, long Tx, long Ty, const uint8_t *doorPrev = nullptr, const uint8_t *doorCur = nullptr) const;
    bool wallHitPx(int q, int px, int py, const uint8_t *doorPrev, const uint8_t *doorCur) const;
    bool staticHitPx(int q, int px, int py) const;                 // walls without the doors
    bool doorHitPx(int q, int door, int frame, int px, int py) const;   // one door on frame 1..nframes (fresh edges)
    Box doorBox(int door) const;                                   // stage-twip box around every frame of a door

    // enemies (same timeline rules as World's Hardest Game 1)
    Level::EState enemyState(int t) const;
    void enemyInstances(int q, const Level::EState &s, std::vector<std::pair<std::string, std::pair<int, DevM>>> &out) const;
    EnemyFrame enemyFrame(int q, int t) const;             // TA: edges of state t-1 (last render), gate of state t (taGateBox)
    EnemyFrame enemyFrameFresh(int q, int t) const;        // fresh: edges of state t (a quality change before the step drops the cache)
    mutable std::vector<Level::EState> stateCache;
    mutable std::map<std::pair<int, Level::EKey>, std::shared_ptr<const std::vector<Edge>>> edgeCache;
    const std::vector<Edge> &cachedEdges(int q, int sh, const DevM &M) const;
};

void taGateBox(const Shape &sh, const DevM &M, int q, int &x0, int &x1, int &y0, int &y1);
// experiments on the TA bounding-box gate: constant offsets, and a hook that may rewrite the gate
// (args: level, quality, instance with current-matrix instBBox and previous edges, previous matrix or null, current matrix)
extern int g_gateOff[4];
using GateHook = std::function<void(const Level2 &, int, ShapeInst &, const DevM *, const DevM &)>;
extern GateHook g_gateHook;
}  // namespace whg
