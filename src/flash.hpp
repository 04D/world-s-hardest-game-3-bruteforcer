// flash.hpp — exact model of Flash Player 11.4 (WIN 11,4,402,287, quality HIGH) hit testing
// as reverse-engineered from fp.exe and validated against the real projector.
//
//  * window -> root matrix (showAll, letterbox, hidden resolutions)
//  * display-list matrix concatenation in subpixels (1/4 window px), integer translation
//  * shape -> integer edge list (FUN_00449e80), strokes -> outline edges (FUN_0060593a ...)
//  * hitTest(x, y, true): probe -> whole pixel, bbox gate, recursive crossing test (FUN_005c5bee)
//  * hitTest(x, y, false) and clip.hitTest(clip): stage-twip bounding boxes, inclusive
//
// Must be compiled for SSE (x86-64) with -ffp-contract=off so float arithmetic is
// IEEE single precision without fused multiply-add.
#pragma once
#include <cstdint>
#include <cmath>
#include <vector>
#include <map>
#include <string>
#include <algorithm>
#include <stdexcept>

namespace fl {

using i64 = int64_t;
static inline float f32(double v) { return (float)v; }
static inline int rint_(double v) { return (int)std::nearbyint(v); }   // round half to even

// ---------------------------------------------------------------- SWF data
struct ShapeEv {            // shape record event, in SWF order
    char type;              // 'S' style change, 'E' edge
    int moveOrLine = 0, ln = 0;               // for 'S'
    int f0 = 0, f1 = 0, eln = 0; char kind = 'L';  // for 'E'
    int p[6] = {0, 0, 0, 0, 0, 0};           // twips: L x0 y0 x1 y1 | Q x0 y0 cx cy x1 y1
};
struct Shape {
    int id = 0;
    int bx0 = 0, bx1 = 0, by0 = 0, by1 = 0;  // shapeBounds (twips)
    std::vector<int> lw;                       // line widths (twips)
    struct LineStyle { int capS = 0, capE = 0, join = 0, miter = 0; bool noClose = false; };  // caps 0 round 1 none 2 square; join 0 round 1 bevel 2 miter (limit 8.8)
    std::vector<LineStyle> ls;                 // LINESTYLE2 details (empty: all round, DefineShape 1-3)
    std::vector<ShapeEv> ev;
};
struct PlaceObj { int depth, ch; int m[6]; std::string name; int clip = 0; };   // clip: mask for depths up to clip  // m: a b c d (16.16) tx ty (twips)
struct Sprite { int id = 0; std::vector<std::vector<PlaceObj>> frames; };
struct LevelObj { int depth, ch; int m[6]; std::string name; };

struct SwfData {
    std::map<int, Shape> shapes;
    std::map<int, Sprite> sprites;
    std::map<int, std::vector<LevelObj>> levels;
    std::vector<int> coins, bfTimes, targetTimes;
    std::map<int, std::vector<int>> coinSets;   // per level: coins to search first (the rest are checked on the route)
    std::vector<int> swfCoins;
    std::vector<int> bwTimes;        // backwards bruteforcer's best times (1000 = none)       // coin counts the bruteforcer SWF used (L18/L23 had coins removed); empty = coins
    std::map<int, std::vector<std::vector<double>>> orders;
    // World's Hardest Game 2
    int game = 1;
    int stageW = 11000, stageH = 8000;                       // twips
    std::map<int, std::vector<char>> coinType;               // per level, per coin: R reset on death, S kept once at check2, N never reset
    std::map<int, std::vector<std::pair<std::string, std::string>>> keyDoor;   // key name -> door name
    std::map<int, std::vector<std::pair<std::string, std::vector<std::string>>>> checkRules;   // target <- from...
    std::map<int, std::string> finishCheck;
    // WHG 2.1: tutorial parts are levels 101..104 (TUTCOINS gives their coin counts, LEVELNAME their labels)
    std::vector<int> tutCoins;
    std::map<int, std::string> levelNames;
    std::string title;                                       // TITLE record, e.g. "World's Hardest Game 2.1"
    std::vector<int> exactDoors; bool haveExactDoors = false; // EXACTDOORS: levels searched with the real door animation
    // WHG 3: multi-room levels
    struct Room3 { int id = 0, level = 0, row = 0; std::string col, label; };
    struct Door3 { int roomId = 0; std::string name; int openFrame = 40, depth = 0; };
    struct Key3 { int level = 0, idx = 0, keyRow = 0, doorRow = 0; std::string keyCol, doorCol; };
    struct Entrance3 { int level = 0, fromRow = 0, fromCheck = 0, toRow = 0, toCheck = 0; std::string fromCol, toCol; };
    struct Finish3 { int level = 0, row = 0, check = 0, row2 = 0, check2 = -1; std::string col, col2; };
    std::vector<Room3> rooms3;
    std::vector<Door3> doors3;
    std::map<int, std::pair<std::string, int>> starts3;
    std::map<int, Finish3> finishes3;
    std::map<int, std::vector<Key3>> keys3;
    std::vector<Entrance3> entrances3;
    bool wantsExactDoors(int L) const {
        if (!haveExactDoors) return L == 32;                 // WHG2 data without the record: its L32
        return std::find(exactDoors.begin(), exactDoors.end(), L) != exactDoors.end();
    }
    bool isShape(int c) const { return shapes.count(c) > 0; }
    int coinsFor(int L) const {
        if (L >= 101 && L - 101 < (int)tutCoins.size()) return tutCoins[L - 101];
        return coins.at(L - 1);
    }
    std::vector<int> levelIds() const {                      // the playable levels in menu order (1..N, then tutorials)
        std::vector<int> v;
        if (levels.empty()) for (int i = 1; i <= (int)coins.size(); i++) v.push_back(i);
        for (auto &l : levels) v.push_back(l.first);
        return v;
    }
    std::string levelLabel(int L) const {
        if (L >= 101) return "Tutorial " + std::to_string(L - 100);
        return std::to_string(L);
    }
};
SwfData loadData(const std::string &path);

// ---------------------------------------------------------------- matrices
// Render quality.  HIGH antialiases with 4x4 subpixels; LOW draws whole pixels.  The hit test works on the
// edges built for drawing, so the subpixel factor changes every coordinate.  Knobs are exposed so the
// model can be fitted to captures.
struct Quality {
    int aa = 4;          // subpixels per window pixel: LOW 1, MEDIUM 2, HIGH/BEST 4
    int minW = 4;        // minimum stroke width (subpixels)
    int crossT = 4;      // crossing test: subdivide curves larger than this (subpixels)
    int splitT = 256;    // edge builder: halve curves larger than this (subpixels)
    int hint = 1;        // stroke hinting: 1 = HIGH rule (W 4/12 -> centres, 8 -> edges), 0 = none, 2 = scaled
    int txRound = 0;
    int probeOff = 0;    // probe subpixel offset inside the pixel (experiment)     // translation rounding: 0 half-even, 1 half-up
    int down = 0;        // build edges at HIGH (4x) and convert to this quality: 0 off, 1 floor (>>2), 2 round
};
extern thread_local Quality g_q;
void setQuality(int aa);   // 1 LOW, 2 MEDIUM, 4 HIGH (with the fitted knobs)

// Device matrix: twips -> subpixels (1/4 window pixel).  A..D float, translation integer subpixels.
struct DevM { float A = 1, B = 0, C = 0, D = 1; int TX = 0, TY = 0; };

struct Root {
    int W = 550, H = 400;
    int SW = 11000, SH = 8000;      // stage size (twips)
    float kx = 0.05f, ky = 0.05f;   // window pixels per twip (internal)
    int tx = 0, ty = 0;              // letterbox, whole window pixels
    bool hidden = false;
    double ax() const { return (double)f32((double)kx * 20.0f); }  // reported scale
    double ay() const { return (double)f32((double)ky * 20.0f); }
    DevM dev() const {
        DevM m; m.A = kx * (float)g_q.aa; m.D = ky * (float)g_q.aa; m.TX = g_q.aa * tx; m.TY = g_q.aa * ty; return m;
    }
};
Root makeRoot(int W, int H, int SW = 11000, int SH = 8000, int aa = 4);

DevM compose(const DevM &p, const int lm[6]);

// stage coordinate (px, double) -> whole window pixel (FUN_004c30d0 float path on the root matrix)
static inline int probePx(double v, float k, int t) {
    long T = (long)std::trunc(v * 20.0);
    return rint_((double)f32((double)(float)T * (double)k)) + t;
}

// ---------------------------------------------------------------- edges
struct Edge {
    int x0, y0, cx, cy, x1, y1;   // y0 < y1
    bool flat;
    bool stroke;                   // false: fill edge (toggles f0/f1), true: stroke (winding)
    int f0, f1;                    // fill ids, or line style id in f0 for strokes
    int dir;
};
struct Curve { int x0, y0, cx, cy, x1, y1; bool line; };
void buildEdges(const Curve &c, bool stroke, int f0, int f1, std::vector<Edge> &out, int depth = 0);
int crossCount(const Edge &e, int px, int py);  // FUN_005c5bee on an edge
void shapeEdges(const Shape &s, const DevM &M, std::vector<Edge> &out);

// one shape placed on the window: its edges (as last rendered) and current bbox
struct ShapeInst {
    int shape = 0;
    std::vector<Edge> edges;
    int bx0, bx1, by0, by1;          // device bbox in subpixels (current matrix)
};
void instBBox(const Shape &s, const DevM &M, int &x0, int &x1, int &y0, int &y1);
bool instHit(const ShapeInst &si, int px, int py);  // bbox gate + crossing test

// stage-twip bounds of a placed shape (for hitTest(x,y,false) and clip-vs-clip tests)
struct TwBox { double x0, x1, y0, y1; };

}  // namespace fl
