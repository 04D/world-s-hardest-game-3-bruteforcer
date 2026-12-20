// level.hpp — a WHG level placed in a window of a given size, with exact Flash hit tests
#pragma once
#include "flash.hpp"
#include <memory>
#include <tuple>

namespace whg {
using namespace fl;

struct Box { long x0, x1, y0, y1; };   // stage twips, inclusive

// one frame of the enemy layer as hitTest sees it inside gotoNextFrame:
// edges from the previous (rendered) frame, bounding boxes from the current frame
struct EnemyFrame { std::vector<ShapeInst> inst; std::vector<std::string> key; };   // key: instance path (WHG2 only)

struct Level {
    const SwfData *D = nullptr;
    int L = 0;
    Root root; DevM rootM;
    std::vector<ShapeInst> walls;
    // enemies
    int enemyChar = 0; int enemyMat[6]{};
    // objects in stage twips
    std::vector<Box> coins;        // c0..cN-1
    std::vector<Box> checks;       // check1..checkN
    std::vector<std::pair<long, long>> checkPos;   // their positions (twips): where the player is placed
    long startX = 0, startY = 0;   // check1 position (twips)
    Box playerRel{};               // player bounds relative to its position (twips)
    int playerW = 18;              // player._width in px (bounds width / 20)

    void init(const SwfData &d, int level, int W, int H);
    bool wallsHitTw(long Tx, long Ty) const;               // walls.hitTest(Tx/20, Ty/20, true)
    bool wallsHitPx(int px, int py) const;                 // by window probe pixel
    int probeX(long T) const { return g_q.aa * (rint_((double)((float)T * root.kx)) + root.tx); }
    int probeY(long T) const { return g_q.aa * (rint_((double)((float)T * root.ky)) + root.ty); }

    // enemy timeline: state after `t` steps from gotoAndStop(1)
    struct EState { int cf = 1; std::map<int, int> child; std::map<std::string, int> deep; };   // deep (WHG2): frames of sprites below the container's children, by path "d/d2:ch2/..."
    EState enemyState(int t) const;
    void enemyInstances(const EState &s, std::vector<std::pair<std::string, std::pair<int, DevM>>> &out) const;
    EnemyFrame enemyFrame(int t) const;
    // edge lists are a pure function of (shape, device matrix); enemies revisit the same matrices every cycle
    struct EKey { int sh; float A, B, C, D; int TX, TY;
        bool operator<(const EKey &o) const { return std::tie(sh, A, B, C, D, TX, TY) < std::tie(o.sh, o.A, o.B, o.C, o.D, o.TX, o.TY); } };
    mutable std::map<EKey, std::shared_ptr<const std::vector<Edge>>> edgeCache;
    mutable std::vector<EState> stateCache;
    const std::vector<Edge> &cachedEdges(int sh, const DevM &M) const;    // hit-test view during step t (t>=1); t=0: static frame 1
    static bool enemiesHit(const EnemyFrame &f, int px, int py);
};

// stage-twip bounding box of a placed character (union of all shape bounds in its subtree, frame 1)
Box placedBounds(const SwfData &D, int ch, const int m[6]);

}  // namespace whg
