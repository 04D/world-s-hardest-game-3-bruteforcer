// flash.cpp — see flash.hpp
#include "flash.hpp"
#include <fstream>
#include <sstream>
#include <iostream>
#include <cstdlib>

namespace fl {

#include "sintab.inc"
static int g_dumpStroke = getenv("WHG_DUMPSTROKE") ? atoi(getenv("WHG_DUMPSTROKE")) : 0;   // debug: stroke input / output curves

// ================================================================ data file
SwfData loadData(const std::string &path) {
    std::ifstream in(path);
    if (!in) throw std::runtime_error("cannot open " + path);
    SwfData d;
    std::string line, tag;
    Shape *cs = nullptr; Sprite *csp = nullptr; std::vector<LevelObj> *cl = nullptr;
    while (std::getline(in, line)) {
        std::istringstream ss(line);
        ss >> tag;
        if (tag == "SHAPE") {
            Shape s; int nlw, nev; ss >> s.id >> s.bx0 >> s.bx1 >> s.by0 >> s.by1 >> nlw >> nev;
            d.shapes[s.id] = s; cs = &d.shapes[s.id];
        } else if (tag == "LW") {
            int w; while (ss >> w) cs->lw.push_back(w);
        } else if (tag == "LS") {   // one line style: startCap endCap join miterLimit(8.8) noClose
            Shape::LineStyle l; int nc = 0; ss >> l.capS >> l.capE >> l.join >> l.miter >> nc; l.noClose = nc != 0;
            cs->ls.push_back(l);
        } else if (tag == "S") {
            ShapeEv e; e.type = 'S'; ss >> e.moveOrLine >> e.ln; cs->ev.push_back(e);
        } else if (tag == "E") {
            ShapeEv e; e.type = 'E'; std::string k; ss >> e.f0 >> e.f1 >> e.eln >> k; e.kind = k[0];
            int n = e.kind == 'L' ? 4 : 6;
            for (int i = 0; i < n; i++) ss >> e.p[i];
            cs->ev.push_back(e);
        } else if (tag == "SPRITE") {
            Sprite s; int nf; ss >> s.id >> nf; d.sprites[s.id] = s; csp = &d.sprites[s.id];
        } else if (tag == "FRAME") {
            csp->frames.emplace_back();
        } else if (tag == "O") {
            PlaceObj o; ss >> o.depth >> o.ch; for (int i = 0; i < 6; i++) ss >> o.m[i];
            if (!(ss >> o.name) || o.name == "-") o.name.clear();
            csp->frames.back().push_back(o);
        } else if (tag == "C") {
            ss >> csp->frames.back().back().clip;
        } else if (tag == "LEVEL") {
            int n, c; ss >> n >> c; cl = &d.levels[n];
        } else if (tag == "N") {
            LevelObj o; ss >> o.depth >> o.ch; for (int i = 0; i < 6; i++) ss >> o.m[i]; ss >> o.name;
            cl->push_back(o);
        } else if (tag == "COINS") {
            int v; while (ss >> v) d.coins.push_back(v);
        } else if (tag == "GAME") {
            ss >> d.game;
        } else if (tag == "STAGE") {
            ss >> d.stageW >> d.stageH;
        } else if (tag == "COINTYPE") {
            int L, i; std::string t; ss >> L >> i >> t;
            auto &v = d.coinType[L]; if ((int)v.size() <= i) v.resize(i + 1, 'R'); v[i] = t[0];
        } else if (tag == "KEY") {
            int L; std::string k, dr; ss >> L >> k >> dr; d.keyDoor[L].push_back({k, dr});
        } else if (tag == "CHECKRULE") {
            int L; std::string t, f; ss >> L >> t; std::vector<std::string> fr; while (ss >> f) fr.push_back(f);
            d.checkRules[L].push_back({t, fr});
        } else if (tag == "FINISH") {
            int L; std::string f; ss >> L >> f; d.finishCheck[L] = f;
        } else if (tag == "COINSET") {
            int L, v; ss >> L; while (ss >> v) d.coinSets[L].push_back(v);
        } else if (tag == "BWTIMES") {
            int v; while (ss >> v) d.bwTimes.push_back(v);
        } else if (tag == "SWFCOINS") {
            int v; while (ss >> v) d.swfCoins.push_back(v);
        } else if (tag == "BFTIMES") {
            int v; while (ss >> v) d.bfTimes.push_back(v);
        } else if (tag == "EXACTDOORS") {
            int v; d.haveExactDoors = true; while (ss >> v) d.exactDoors.push_back(v);
        } else if (tag == "TUTCOINS") {
            int v; while (ss >> v) d.tutCoins.push_back(v);
        } else if (tag == "LEVELNAME") {
            int L; std::string n; ss >> L >> n; d.levelNames[L] = n;
        } else if (tag == "TITLE") {
            std::string t; std::getline(ss, t); while (!t.empty() && t[0] == ' ') t.erase(0, 1); d.title = t;
        } else if (tag == "TARGETTIMES") {
            int n, v; ss >> n; while (ss >> v) d.targetTimes.push_back(v);
        } else if (tag == "ORDER") {
            int L; double v; ss >> L; std::vector<double> o; while (ss >> v) o.push_back(v);
            d.orders[L].push_back(o);
        } else if (tag == "ROOM3") {
            SwfData::Room3 r; ss >> r.id >> r.level >> r.col >> r.row >> r.label;
            d.rooms3.push_back(r);
        } else if (tag == "DOOR3") {
            SwfData::Door3 dr; ss >> dr.roomId >> dr.name >> dr.openFrame >> dr.depth;
            d.doors3.push_back(dr);
        } else if (tag == "START3") {
            int L, r; std::string c; ss >> L >> c >> r;
            d.starts3[L] = {c, r};
        } else if (tag == "FINISH3") {
            SwfData::Finish3 f; ss >> f.level >> f.col >> f.row >> f.check;
            if (ss >> f.col2 >> f.row2 >> f.check2) {}
            d.finishes3[f.level] = f;
        } else if (tag == "KEY3") {
            SwfData::Key3 k; ss >> k.level >> k.idx >> k.keyCol >> k.keyRow >> k.doorCol >> k.doorRow;
            d.keys3[k.level].push_back(k);
        } else if (tag == "ENTRANCE3") {
            SwfData::Entrance3 e; ss >> e.level >> e.fromCol >> e.fromRow >> e.fromCheck >> e.toCol >> e.toRow >> e.toCheck;
            d.entrances3.push_back(e);
        }
    }
    return d;
}

thread_local Quality g_q;
void setQuality(int aa) {
    Quality q; q.aa = aa;
    if (aa != 4) { q.minW = aa; q.crossT = 4; q.splitT = 256; q.hint = 2; }
    g_q = q;
}

// ================================================================ root matrix
Root makeRoot(int W, int H, int SW, int SH, int aa) {
    Root r; r.W = W; r.H = H; r.SW = SW; r.SH = SH;
    float kx = (float)W / (float)SW, ky = (float)H / (float)SH;
    // stretch ("hidden") rule, fitted to 1,255 WHG1 sizes (HIGH) and the WHG2 sweep (HIGH and LOW):
    // with d = kx * SH - H (the stage height implied by the window width, minus the window height, in window pixels),
    // the stage is stretched to the window when -1/aa < d < 2/aa (aa = 4 at HIGH, 1 at LOW) and the aspect is not exact.
    double d = (double)kx * (double)SH - (double)H;
    // LOW (aa = 1) letterbox: tx = floor(W/2) - floor(kx*SW/2) with the product in double, also when stretched
    // (fitted to 180 WHG2 window sizes; at HIGH the stretched stage has no offset)
    auto lowOff = [](int n, float k, int S) { return (int)(n / 2 - (long)std::floor((double)k * (double)S / 2.0)); };
    if ((long)W * SH != (long)H * SW && d > -1.0 / aa && d < 2.0 / aa) {
        r.kx = kx; r.ky = ky; r.tx = r.ty = 0; r.hidden = true;
        if (aa == 1) { r.tx = lowOff(W, kx, SW); r.ty = lowOff(H, ky, SH); }
        return r;
    }
    float k = std::min(kx, ky);
    r.kx = r.ky = k;
    if (aa == 1) { r.tx = lowOff(W, k, SW); r.ty = lowOff(H, k, SH); return r; }
    long sw = (long)std::floor((double)SW * (double)k + 0.5), sh = (long)std::floor((double)SH * (double)k + 0.5);
    auto fdiv = [](long a, long b) { long q = a / b; if ((a % b != 0) && ((a < 0) != (b < 0))) q--; return q; };
    r.tx = (int)fdiv(W - sw, 2); r.ty = (int)fdiv(H - sh, 2);
    return r;
}

// concatenation (FUN_004c37e0, float path): scale products in single precision,
// translation = parent translation + round(parent 2x2 * child translation in twips), integer subpixels
static int g_composeMode = getenv("WHG_COMPOSE") ? atoi(getenv("WHG_COMPOSE")) : 0;   // experiment
DevM compose(const DevM &p, const int lm[6]) {
    float la = (float)(lm[0] / 65536.0), lb = (float)(lm[1] / 65536.0);
    float lc = (float)(lm[2] / 65536.0), ld = (float)(lm[3] / 65536.0);
    float ltx = (float)lm[4], lty = (float)lm[5];
    DevM m;
    if (g_composeMode == 1) {   // double products, one rounding
        m.A = (float)((double)p.A * la + (double)p.C * lb); m.B = (float)((double)p.B * la + (double)p.D * lb);
        m.C = (float)((double)p.A * lc + (double)p.C * ld); m.D = (float)((double)p.B * lc + (double)p.D * ld);
        m.TX = p.TX + rint_((double)p.A * ltx + (double)p.C * lty);
        m.TY = p.TY + rint_((double)p.B * ltx + (double)p.D * lty);
        return m;
    }
    m.A = p.A * la + p.C * lb;
    m.B = p.B * la + p.D * lb;
    m.C = p.A * lc + p.C * ld;
    m.D = p.B * lc + p.D * ld;
    if (g_q.txRound == 1) {   // experiment: half-up
        m.TX = p.TX + (int)std::floor((double)(p.A * ltx + p.C * lty) + 0.5);
        m.TY = p.TY + (int)std::floor((double)(p.B * ltx + p.D * lty) + 0.5);
    } else {
        m.TX = p.TX + rint_((double)(p.A * ltx + p.C * lty));
        m.TY = p.TY + rint_((double)(p.B * ltx + p.D * lty));
    }
    return m;
}

// point transform twips -> subpixels (FUN_004c30d0 float path)
static inline void xf(const DevM &M, int x, int y, int &X, int &Y) {
    float fx = (float)x, fy = (float)y;
    if (M.B == 0 && M.C == 0) {
        float vx = fx * M.A, vy = fy * M.D;
        X = M.TX + rint_((double)vx); Y = M.TY + rint_((double)vy);
    } else {
        float cy = M.C * fy, ax = M.A * fx, vx = cy + ax;
        float bx = M.B * fx, dy = M.D * fy, vy = bx + dy;
        X = M.TX + rint_((double)vx); Y = M.TY + rint_((double)vy);
    }
}

// ================================================================ edge builder (FUN_00449e80)
static int fixdiv(i64 a, i64 b) {   // FUN_005c5ed4
    bool neg = (a < 0) != (b < 0); a = a < 0 ? -a : a; b = b < 0 ? -b : b;
    if (b == 0 || ((a / b) >> 15)) return neg ? INT32_MIN : INT32_MAX;
    i64 q = (a << 16) / b, r = (a << 16) % b;
    if (2 * r >= b) q++;
    return (int)(neg ? -q : q);
}
static inline int lerp(int p, int q, int t) {  // FUN_005c5759
    i64 v = (i64)t * (i64)(p - q);
    return q + (int)((v >> 16) + ((v >> 15) & 1));
}
static void splitT(const Curve &c, int t, Curve &L, Curve &R) {
    int ax = lerp(c.cx, c.x0, t), ay = lerp(c.cy, c.y0, t);
    int bx = lerp(c.x1, c.cx, t), by = lerp(c.y1, c.cy, t);
    int mx = lerp(bx, ax, t), my = lerp(by, ay, t);
    L = {c.x0, c.y0, ax, ay, mx, my, c.line}; R = {mx, my, bx, by, c.x1, c.y1, c.line};
}
static void splitHalf(const Curve &c, Curve &L, Curve &R) {  // FUN_005c5ac9
    int a3 = (c.cy + c.y0) >> 1, a6 = (c.cy + c.y1) >> 1, a2 = (c.cx + c.x0) >> 1, a5 = (c.x1 + c.cx) >> 1;
    int a4 = (a5 + a2) >> 1, a7 = (a6 + a3) >> 1;
    L = {c.x0, c.y0, a2, a3, a4, a7, c.line}; R = {a4, a7, a5, a6, c.x1, c.y1, c.line};
}
void buildEdges(const Curve &c, bool stroke, int f0, int f1, std::vector<Edge> &out, int depth) {
    if (g_dumpStroke && stroke && depth == 0) std::fprintf(stderr, "OUT %d %d %d %d %d %d %d\n", c.x0, c.y0, c.cx, c.cy, c.x1, c.y1, c.line ? 1 : 0);
    int d, ya, xa, yb, xb;
    if (c.y1 < c.y0) { d = -1; ya = c.y1; xa = c.x1; yb = c.y0; xb = c.x0; }
    else { d = 1; ya = c.y0; xa = c.x0; yb = c.y1; xb = c.x1; }
    int ccy = c.cy;
    if (!c.line) {
        bool splitY = false;
        if (c.cy < ya) { ccy = ya; if (ya - c.cy > 2) splitY = true; }
        else if (c.cy > yb) { ccy = yb; if (c.cy - yb > 2) splitY = true; }
        if (splitY) {
            if (depth >= 16) return;
            Curve L, R; splitT(c, fixdiv((i64)c.y0 - c.cy, (i64)c.y0 - 2 * (i64)c.cy + c.y1), L, R);
            buildEdges(L, stroke, f0, f1, out, depth + 1); buildEdges(R, stroke, f0, f1, out, depth + 1);
            return;
        }
        if (yb - ya > g_q.splitT || std::abs(xb - xa) > g_q.splitT) {
            if (depth >= 16) return;
            Curve L, R; splitHalf(c, L, R);
            buildEdges(L, stroke, f0, f1, out, depth + 1); buildEdges(R, stroke, f0, f1, out, depth + 1);
            return;
        }
    }
    if (ya == yb) return;
    bool flat;
    if (c.line) flat = true;
    else {
        int dx = std::abs(((xb + xa) >> 1) - c.cx), dy = std::abs(((ya + yb) >> 1) - ccy);
        flat = (dy - (std::min(dx, dy) >> 1) + dx) < 2;
    }
    out.push_back(Edge{xa, ya, c.cx, ccy, xb, yb, flat, stroke, f0, f1, d});
}

// ================================================================ crossing test (FUN_005c5bee)
static inline int flen(int w, int h) {
    float fw = (float)w, fh = (float)h; float s = std::sqrt(fw * fw + fh * fh);
    return rint_((double)s);
}
static int crossRec(int x0, int y0, int cx, int cy, int x1, int y1, bool line, int px, int py, int depth) {
    int xmin = std::min(x0, x1), xmax = std::max(x0, x1), ymin = std::min(y0, y1), ymax = std::max(y0, y1);
    if (!line) {
        if (cx < xmin) xmin = cx; else if (cx > xmax) xmax = cx;
        if (cy < ymin) ymin = cy; else if (cy > ymax) ymax = cy;
    }
    if (px <= xmax && ymin <= py && py < ymax) {
        bool inside = xmin <= px && px <= xmax && ymin <= py && py <= ymax;
        if (inside && depth < 12 && flen(xmax - xmin, ymax - ymin) > 4) {
            int a3 = (cy + y0) >> 1, a6 = (cy + y1) >> 1, a2 = (cx + x0) >> 1, a5 = (x1 + cx) >> 1;
            int a4 = (a5 + a2) >> 1, a7 = (a6 + a3) >> 1;
            int u = crossRec(x0, y0, a2, a3, a4, a7, line, px, py, depth + 1);
            return crossRec(a4, a7, a5, a6, x1, y1, line, px, py, depth + 1) + (u & 0xffff);
        }
        if (y0 != y1 && std::min(y0, y1) <= py && py < std::max(y0, y1)) return 1;
    }
    return 0;
}
int crossCount(const Edge &e, int px, int py) {
    return crossRec(e.x0, e.y0, e.cx, e.cy, e.x1, e.y1, e.flat, px, py, 0);
}

// ================================================================ stroker
static const int D90 = 0x5a0000, D180 = 0xb40000, D270 = 0x10e0000, D360 = 0x1680000;
static int sinQ(int a) {   // FUN_00542cb0
    int idx = (a >> 14) & 0x1ff; int frac = a - (idx << 14);
    i64 t0 = SINTAB[idx], t1 = SINTAB[idx + 1], v;
    if (t1 >= t0) { i64 p = (t1 - t0) * frac; v = t0 + (p >> 16) + ((p >> 15) & 1); }
    else { i64 p = (t0 - t1) * frac; v = t0 - ((p >> 16) + ((p >> 15) & 1)); }
    return (int)((v + (1 << 14)) >> 15);
}
static int modAng(i64 a) {
    if (a >= D360) a -= (a / D360) * D360;
    if (a < 0) a += ((-a) / D360 + 1) * D360;
    return (int)a;
}
static int fcos(i64 a0) {
    int a = modAng(a0); bool neg = false;
    if (a >= D270) a -= D270;
    else if (a < D90) a = D90 - a;
    else { a -= D90; neg = true; if (a > D90) a = D180 - a; }
    int v = sinQ(a); return neg ? -v : v;
}
static int fsin(i64 a0) {
    int a = modAng(a0); bool neg = false;
    if (a >= D180) { neg = true; a -= D180; }
    if (a > D90) a = D180 - a;
    int v = sinQ(a); return neg ? -v : v;
}
// fixed-point helpers (FUN_005c5e57: (a << n) / b rounded, saturating)
static int fdivq(i64 a, i64 b, int n) {
    bool neg = false;
    if (a < 0) { neg = !neg; a = -a; }
    if (b == 0) return neg ? INT32_MIN : INT32_MAX;
    if (b < 0) { neg = !neg; b = -b; }
    if (((uint64_t)a / (uint64_t)b) >> (31 - n)) return neg ? INT32_MIN : INT32_MAX;
    uint64_t num = (uint64_t)a << n, q = num / (uint64_t)b, r = num % (uint64_t)b;
    if (2 * r >= (uint64_t)b) { q++; if (q >= 0x80000000ull) return neg ? INT32_MIN : INT32_MAX; }
    return neg ? -(int)q : (int)q;
}
// atan polynomial in Q25 (FUN_00542e90), coefficients from fp.exe 0xae26bc / 0xae26e8
static const int ATAN_T1[10] = {30198988, 23488102, 16777216, 10066329, 3355443, 335544, 33554, 16777, 3355, 0};
static const int ATAN_T2[10] = {-51671014, 172290461, -174281885, -104783335, 381432251, 4459892, -640841711, -384492, 1922527331, 0};
static int atanPoly(int x) {
    int e = (int)((uint32_t)x << 9), acc = (int)0xfe34e3a5;
    for (int i = 0; i < 10; i++) {
        int t = (int)((uint32_t)e - (uint32_t)ATAN_T1[i]); i64 p = (i64)acc * t;
        acc = (int)((uint32_t)(int)((p >> 25) + ((p >> 24) & 1)) + (uint32_t)ATAN_T2[i]);
    }
    return (acc + (1 << 8)) >> 9;
}
static int atanRatio(int x) {   // FUN_00542f10
    bool neg = x < 0; if (neg) x = (x == INT32_MIN) ? INT32_MAX : -x;
    int r = (x > (1 << 16)) ? 0x5a0000 - atanPoly(fdivq(1 << 16, x, 16)) : atanPoly(x);
    return neg ? -r : r;
}
static int fatan2(int dy, int dx) {   // FUN_00542fb0: degrees in 16.16
    if (dx == 0) return dy < 0 ? -D90 : D90;
    int r = atanRatio(fdivq(dy, dx, 16));
    if (dx < 0) return dy < 0 ? r - D180 : r + D180;
    return r;
}
static inline int fmul(int t, int v) { i64 p = (i64)t * v; return (int)((p >> 16) + ((p >> 15) & 1)); }
static void normalize(int vx, int vy, int L, int &ox, int &oy) {   // FUN_004c2d90 float path
    float fx = (float)vx, fy = (float)vy;
    float sq = fx * fx + fy * fy; float ln = std::sqrt(sq);
    if (ln > 0) {
        float k = (float)L / ln;
        float rx = k * fx, ry = k * fy;
        ox = rint_((double)rx); oy = rint_((double)ry);
    } else { ox = vx; oy = vy; }
}
static int adist(int ax, int ay, int bx, int by) {
    int dx = std::abs(ax - bx), dy = std::abs(ay - by), m = std::min(dx, dy);
    return dx + dy - (m >> 1);
}
struct Pt { int x, y; };
struct Stroker {
    std::vector<Edge> &out; int W; int ln; bool first = true;
    Pt sP, sC, sM, eP, eC, eM;
    Shape::LineStyle st;
    bool noHint = false;   // experiment: no stroke hinting under rotated matrices
    Curve prvP{}, prvM{}, curP{}, curM{}, fstP{}, fstM{};   // offset pieces kept for miter joins (+0x90/+0xac/+200/+0xe4/+0x100/+0x11c)
    Stroker(std::vector<Edge> &o, int w, int l, const Shape::LineStyle &s = Shape::LineStyle()) : out(o), W(std::max(w, g_q.minW)), ln(l), st(s) { thin = W <= 3; }   // FUN_00605863: W = max(W, aa); wide iff W > 3
    bool thin = false;
    // FUN_00604a63: square cap from p1 to p2
    void square(Pt p1, Pt p2) {
        int hy = (p2.y - p1.y) / 2, hx = (p2.x - p1.x) / 2;
        Pt a{p1.x - hy, p1.y + hx}, b{p2.x - hy, p2.y + hx};
        line(p1, a); line(a, b); line(b, p2);
    }
    // FUN_00604bc0: miter join between the end of offset piece A and the start of offset piece B around centre C
    // (x87 code: float stores, products and quotients in double, FISTP round-to-nearest-even)
    void miter(const Curve &A0, const Curve &B0, Pt C, bool side) {
        Curve A = A0, B = B0, tmp;
        if (!A0.line) splitT(A0, 0xf000, tmp, A);
        if (!B0.line) splitT(B0, 0x1000, B, tmp);
        Pt A1{A.x1, A.y1}, Bs{B.x0, B.y0};
        auto bevel = [&]() { if (side) line(Bs, A1); else line(A1, Bs); };
        float dxA = (float)(A.x1 - A.x0), dxB = (float)(B.x1 - B.x0), dyA = (float)(A.y1 - A.y0), dyB = (float)(B.y1 - B.y0);
        float cr = (float)((double)dyB * dxA - (double)dyA * dxB);
        if (cr == 0.0f) { bevel(); return; }
        float ex = (float)(A.x0 - B.x0), ey = (float)(A.y0 - B.y0);
        float s = (float)(((double)ey * dxB - (double)ex * dyB) / (double)cr);
        if (!(s > 1.0f)) { bevel(); return; }
        float u = (float)(((double)ey * dxA - (double)ex * dyA) / (double)cr);
        if (!(u < 0.0f)) { bevel(); return; }
        Pt M{rint_((double)s * dxA) + A.x0, rint_((double)s * dyA) + A.y0};
        float dx = (float)(C.x - M.x), dy = (float)(C.y - M.y);
        float sq = (float)std::sqrt((double)dy * dy + (double)dx * dx);
        float twoD = sq + sq;
        float lim = (float)((double)W * (double)st.miter * 0.00390625);
        if (lim >= twoD) {
            if (side) { line(Bs, M); line(M, A1); } else { line(A1, M); line(M, Bs); }
            return;
        }
        double r = 1.0 - (double)lim / (double)twoD;
        float px = (float)((double)dx * r + M.x), py = (float)(r * (double)dy + M.y);
        float t1 = px - dy, nx = t1 - px, t2 = py + dx, ny = t2 - py;
        float d1 = (float)((double)ny * dxA - (double)nx * dyA);
        if (d1 == 0.0f) { bevel(); return; }
        float a1 = (float)(A.y0 - (double)py), b1 = (float)(A.x0 - (double)px);
        float tA = (float)(((double)a1 * nx - (double)b1 * ny) / (double)d1);
        Pt Q1{rint_((double)tA * dxA) + A.x0, rint_((double)tA * dyA) + A.y0};
        float d2 = (float)((double)ny * dxB - (double)nx * dyB);
        if (d2 == 0.0f) { bevel(); return; }
        float a2 = (float)(B.y0 - (double)py), b2 = (float)(B.x0 - (double)px);
        float tB = (float)(((double)a2 * nx - (double)b2 * ny) / (double)d2);
        Pt Q2{rint_((double)tB * dxB) + B.x0, rint_((double)tB * dyB) + B.y0};
        if (side) { line(Bs, Q2); line(Q2, Q1); line(Q1, A1); }
        else { line(A1, Q1); line(Q1, Q2); line(Q2, Bs); }
    }
    void line(Pt a, Pt b) {
        buildEdges(Curve{a.x, a.y, (a.x + b.x) >> 1, (a.y + b.y) >> 1, b.x, b.y, true}, true, ln, 0, out);
    }
    void arc(Pt A, Pt B, Pt C) {
        if (adist(A.x, A.y, B.x, B.y) > 4) {
            i64 a1 = fatan2(A.y - C.y, A.x - C.x), a2 = fatan2(B.y - C.y, B.x - C.x);
            if (a1 < a2) a1 = a1 + D360 + ((a2 - a1 - 1) / D360) * D360;
            i64 sw = a1 - a2;
            if (sw - 0x10001 >= 0 && sw - 0x10001 < 0xb30000) {
                i64 n = std::max<i64>((sw + 0x2c0000) / 0x2d0000, 1); i64 st = sw / n;
                i64 h = (-st) >> 1; int r = fixdiv(W / 2, fcos(h)); i64 ang = h + a1;
                std::vector<Pt> P;
                for (int k = 0; k < n; k++) { P.push_back({C.x + fmul(r, fcos(ang)), C.y + fmul(r, fsin(ang))}); ang -= st; }
                Pt s = A;
                for (int k = 0; k < n; k++) {
                    Pt e = (k == n - 1) ? B : Pt{(P[k + 1].x + P[k].x) >> 1, (P[k + 1].y + P[k].y) >> 1};
                    buildEdges(Curve{s.x, s.y, P[k].x, P[k].y, e.x, e.y, false}, true, ln, 0, out);
                    s = e;
                }
                return;
            }
        }
        line(A, B);
    }
    void seg(int x0, int y0, int x1, int y1) {
        if (x0 == x1 && y0 == y1) return;
        if (noHint) {
        } else if (g_q.hint == 1) {
            if (W == 4 || W == 12) {
                if (x0 == x1 && std::abs(y0 - y1) > 12) x0 = x1 = (x0 & ~3) + 2;
                else if (y0 == y1 && std::abs(x0 - x1) > 12) y0 = y1 = (y0 & ~3) + 2;
            } else if (W == 8) {
                if (x0 == x1 && std::abs(y0 - y1) > 12) x0 = x1 = (x0 + 2) & ~3;
                else if (y0 == y1 && std::abs(x0 - x1) > 12) y0 = y1 = (y0 + 2) & ~3;
            }
        } else if (g_q.hint == 2 && g_q.aa >= 2) {   // same rule on the coarser grid (FUN_0060593a, aa 2)
            int a = g_q.aa, h = a / 2, mask = ~(a - 1);
            if (W == a || W == 3 * a) {
                if (x0 == x1 && std::abs(y0 - y1) > 3 * a) x0 = x1 = (x0 & mask) + h;
                else if (y0 == y1 && std::abs(x0 - x1) > 3 * a) y0 = y1 = (y0 & mask) + h;
            } else if (W == 2 * a) {
                if (x0 == x1 && std::abs(y0 - y1) > 3 * a) x0 = x1 = (x0 + h) & mask;
                else if (y0 == y1 && std::abs(x0 - x1) > 3 * a) y0 = y1 = (y0 + h) & mask;
            }
        }
        piece(Curve{x0, y0, (x0 + x1) >> 1, (y0 + y1) >> 1, x1, y1, true}, 0);
    }
    void curve(const Curve &c) {
        if (c.x0 == c.x1 && c.y0 == c.y1 && c.x0 == c.cx && c.y0 == c.cy) return;
        piece(c, 0);
    }
    static bool tooCurved(const Curve &c) {   // FUN_005c5d14
        if (c.line) return false;
        int mx = (c.x1 + c.x0) >> 1, my = (c.y1 + c.y0) >> 1;
        int d = adist(c.cx, c.cy, mx, my);
        if (d <= 6) return false;
        return 2 * d > adist(c.x0, c.y0, c.x1, c.y1);
    }
    static int alen(int x, int y) { x = std::abs(x); y = std::abs(y); return x + y - (std::min(x, y) >> 1); }
    static Pt offsetCtrl(const Curve &c, Pt A, Pt B) {   // FUN_005c5d6f
        int lo = flen(c.x0 - c.x1, c.y0 - c.y1);
        int s = lo < 1 ? 0x10000 : fixdiv(flen(A.x - B.x, A.y - B.y), lo);
        int v1x = c.cx - c.x0, v1y = c.cy - c.y0, v2x = c.cx - c.x1, v2y = c.cy - c.y1;
        if (alen(v1x, v1y) > alen(v2x, v2y)) return {A.x + fmul(s, v1x), A.y + fmul(s, v1y)};
        return {B.x + fmul(s, v2x), B.y + fmul(s, v2y)};
    }
    static int sgn(int v) { return v > 0 ? 1 : (v < 0 ? -1 : 0); }
    static bool sameSign(int a, int b) { if (a == 0) return true; return a < 1 ? b < 1 : b >= 0; }   // FUN_00604ae4
    // strokes 1..3 units wide (FUN_0060540f lines, FUN_006055db curves): fixed one-sided offsets, straight joins
    void thinPiece(const Curve &c) {
        if (!c.line) {
            int mx = ((c.x1 + c.x0) >> 1) - c.cx, my = ((c.y1 + c.y0) >> 1) - c.cy;
            if (alen(mx, my) > 2) {
                int dy0 = c.cy - c.y0, dx0 = c.x0 - c.cx, dx1 = c.cx - c.x1, dy1 = c.y1 - c.cy;
                if ((std::abs(dx0) < std::abs(dy0)) != (std::abs(dx1) < std::abs(dy1)) || !sameSign(dy0, dy1) || !sameSign(dx0, dx1)) {
                    Curve L, R; splitHalf(c, L, R); thinPiece(L); thinPiece(R); return;
                }
            }
        }
        Curve P = c, M = c;     // plus and minus copies
        int dy = c.y1 - c.y0, dx = c.x0 - c.x1;
        bool vert = std::abs(dx) < std::abs(dy);
        auto addX = [](Curve &q, int v) { q.x0 += v; q.cx += v; q.x1 += v; };
        auto addY = [](Curve &q, int v) { q.y0 += v; q.cy += v; q.y1 += v; };
        if (vert) {
            int u = sgn(dy);
            if (W == 1) { if (u > 0) addX(P, u); else addX(M, -u); }
            else if (W == 2) { addX(P, u); addX(M, -u); }
            else if (W == 3) { addX(P, u); addX(M, -2 * u); }
        } else {
            int u = sgn(dx);
            if (W == 1) { if (u > 0) addY(P, u); else addY(M, -u); }
            else if (W == 2) { addY(P, u); addY(M, -u); }
            else if (W == 3) { addY(P, u); addY(M, -2 * u); }
        }
        if (c.line) {
            P.cx = (P.x0 + P.x1) >> 1; P.cy = (P.y0 + P.y1) >> 1; M.cx = (M.x0 + M.x1) >> 1; M.cy = (M.y0 + M.y1) >> 1;
            line(Pt{P.x1, P.y1}, Pt{P.x0, P.y0}); line(Pt{M.x0, M.y0}, Pt{M.x1, M.y1});
        } else {
            buildEdges(Curve{P.x1, P.y1, P.cx, P.cy, P.x0, P.y0, false}, true, ln, 0, out);
            buildEdges(M, true, ln, 0, out);
        }
        Pt P0p{P.x0, P.y0}, P0m{M.x0, M.y0}, P1p{P.x1, P.y1}, P1m{M.x1, M.y1};
        if (first) { sP = P0p; sC = {c.x0, c.y0}; sM = P0m; first = false; }
        else { line(P0p, eP); line(eM, P0m); }
        eP = P1p; eC = {c.x1, c.y1}; eM = P1m;
    }
    void piece(const Curve &c, int depth) {   // FUN_006050ad
        if (thin) { thinPiece(c); return; }
        if (tooCurved(c) && depth < 5) {
            Curve L, R; splitHalf(c, L, R);
            piece(L, depth + 1); piece(R, depth + 1);
            return;
        }
        int n0x = c.cy - c.y0, n0y = c.x0 - c.cx;
        if (n0x == 0 && n0y == 0) { n0x = c.y1 - c.y0; n0y = c.x0 - c.x1; }
        normalize(n0x, n0y, W / 2, n0x, n0y);
        int n1x = n0x, n1y = n0y;
        if (!c.line) {
            n1x = c.y1 - c.cy; n1y = c.cx - c.x1;
            if (n1x == 0 && n1y == 0) { n1x = c.y1 - c.y0; n1y = c.x0 - c.x1; }
            normalize(n1x, n1y, W / 2, n1x, n1y);
        }
        Pt P0p{c.x0 + n0x, c.y0 + n0y}, P0m{c.x0 - n0x, c.y0 - n0y}, P1p{c.x1 + n1x, c.y1 + n1y}, P1m{c.x1 - n1x, c.y1 - n1y};
        if (!c.line) {
            Pt cp = offsetCtrl(c, P0p, P1p);
            buildEdges(Curve{P1p.x, P1p.y, cp.x, cp.y, P0p.x, P0p.y, false}, true, ln, 0, out);
            Pt cm = offsetCtrl(c, P0m, P1m);
            buildEdges(Curve{P0m.x, P0m.y, cm.x, cm.y, P1m.x, P1m.y, false}, true, ln, 0, out);
            curP = Curve{P0p.x, P0p.y, cp.x, cp.y, P1p.x, P1p.y, false};
            curM = Curve{P0m.x, P0m.y, cm.x, cm.y, P1m.x, P1m.y, false};
        } else {
            line(P1p, P0p); line(P0m, P1m);
            curP = Curve{P0p.x, P0p.y, (P0p.x + P1p.x) >> 1, (P0p.y + P1p.y) >> 1, P1p.x, P1p.y, true};
            curM = Curve{P0m.x, P0m.y, (P0m.x + P1m.x) >> 1, (P0m.y + P1m.y) >> 1, P1m.x, P1m.y, true};
        }
        // joins (FUN_006050ad tail): miter / bevel only where the piece starts at the previous end, else round
        bool connected = c.x0 == eC.x && c.y0 == eC.y;
        if (first) { sP = P0p; sC = {c.x0, c.y0}; sM = P0m; first = false; fstP = curP; fstM = curM; }
        else if (st.join == 2 && connected) { miter(prvP, curP, eC, true); miter(prvM, curM, eC, false); }
        else if (st.join != 0 && connected) { line(P0p, eP); line(eM, P0m); }
        else { arc(P0p, eP, eC); arc(eM, P0m, eC); }
        prvP = curP; prvM = curM;
        eP = P1p; eC = {c.x1, c.y1}; eM = P1m;
    }
    void end() {   // FUN_00605de6
        if (first) return;
        bool closed = eC.x == sC.x && eC.y == sC.y;
        if (thin) {
            if (closed) { line(sP, eP); line(eM, sM); }
            else { line(sP, sM); line(eM, eP); }
            return;
        }
        if (closed && !st.noClose) {
            if (st.join == 2) { miter(prvP, fstP, eC, true); miter(prvM, fstM, eC, false); }
            else if (st.join == 1) { line(sP, eP); line(eM, sM); }
            else { arc(sP, eP, eC); arc(eM, sM, eC); }
        } else {
            if (st.capE == 1) line(eM, eP); else if (st.capE == 2) square(eM, eP); else arc(eM, eP, eC);
            if (st.capS == 1) line(sP, sM); else if (st.capS == 2) square(sP, sM); else arc(sP, sM, sC);
        }
    }
};

// ================================================================ shape -> edges
static void shapeEdgesRaw(const Shape &s, const DevM &M, std::vector<Edge> &out);
void shapeEdges(const Shape &s, const DevM &M, std::vector<Edge> &out) {
    if (g_q.down && g_q.aa != 4) {
        // edges as built at HIGH, then scaled down to the coarser grid
        Quality save = g_q; Quality hq; g_q = hq;
        int f = 4 / save.aa;
        DevM M4 = M; M4.A *= (float)f; M4.B *= (float)f; M4.C *= (float)f; M4.D *= (float)f; M4.TX *= f; M4.TY *= f;
        std::vector<Edge> tmp; shapeEdgesRaw(s, M4, tmp);
        g_q = save;
        int sh = f == 4 ? 2 : 1;
        auto cv = [&](int v) { return save.down == 1 ? (v >> sh) : ((v + (f >> 1)) >> sh); };
        for (Edge e : tmp) {
            e.x0 = cv(e.x0); e.y0 = cv(e.y0); e.cx = cv(e.cx); e.cy = cv(e.cy); e.x1 = cv(e.x1); e.y1 = cv(e.y1);
            if (e.y0 == e.y1) continue;
            out.push_back(e);
        }
        return;
    }
    shapeEdgesRaw(s, M, out);
}
// device line width: Flash scales each line style's width with 0x004c35f0 (callers 0x45a9a3, 0x45b530 in the shape
// renderer): |M (n, n)| / sqrt 2 with integer rounding (the same routine pads the TA gate). The older rule,
// rint(width * sqrt|det|), gives the same result for unrotated uniform scales but not for rotations near 7 degrees
// (measured on WHG 2.1 L18, L20, L39: W 11 instead of 12).
int vecLenW(const DevM &M, int n) {
    double fn = n;
    float vxf = M.C != 0 ? (float)(fn * M.C + fn * M.A) : (float)(fn * M.A);
    float vyf = M.B != 0 ? (float)(fn * M.B + fn * M.D) : (float)(fn * M.D);
    int vx = rint_((double)vxf), vy = rint_((double)vyf);
    float fx = (float)vx, fy = (float)vy;
    float sq = std::sqrt(fx * fx + fy * fy);
    long long len = rint_((double)sq);
    long long p = len * 0xB505;
    int r = (int)((p >> 16) + ((p >> 15) & 1));
    if (n > 0 && r < 1) r = 1;
    return r;
}
static void shapeEdgesRaw(const Shape &s, const DevM &M, std::vector<Edge> &out) {
    Stroker *st = nullptr;
    auto flush = [&]() { if (st) { st->end(); delete st; st = nullptr; } };
    for (const ShapeEv &e : s.ev) {
        if (e.type == 'S') {
            if (e.moveOrLine) {
                flush();
                if (e.ln) {
                    int tw = s.lw.at(e.ln - 1);
                    int W = vecLenW(M, tw);
                    if (g_dumpStroke) std::fprintf(stderr, "BEGIN %d\n", W);
                    st = new Stroker(out, W, e.ln, (size_t)e.ln <= s.ls.size() ? s.ls[e.ln - 1] : Shape::LineStyle());
                }
            }
            continue;
        }
        Curve c;
        if (e.kind == 'L') {
            int x0, y0, x1, y1; xf(M, e.p[0], e.p[1], x0, y0); xf(M, e.p[2], e.p[3], x1, y1);
            c = {x0, y0, (x0 + x1) >> 1, (y0 + y1) >> 1, x1, y1, true};
        } else {
            int x0, y0, cx, cy, x1, y1; xf(M, e.p[0], e.p[1], x0, y0); xf(M, e.p[2], e.p[3], cx, cy); xf(M, e.p[4], e.p[5], x1, y1);
            c = {x0, y0, cx, cy, x1, y1, false};
        }
        if (e.f0 != e.f1) buildEdges(c, false, e.f0, e.f1, out);
        if (st) {
            if (g_dumpStroke) std::fprintf(stderr, "IN %d %d %d %d %d %d %d\n", c.x0, c.y0, c.cx, c.cy, c.x1, c.y1, c.line ? 1 : 0);
            if (c.line) st->seg(c.x0, c.y0, c.x1, c.y1);
            else st->curve(c);
        }
    }
    flush();
    if (g_dumpStroke) std::fprintf(stderr, "END\n");
}

void instBBox(const Shape &s, const DevM &M, int &x0, int &x1, int &y0, int &y1) {
    int xs[4], ys[4];
    xf(M, s.bx0, s.by0, xs[0], ys[0]); xf(M, s.bx1, s.by0, xs[1], ys[1]);
    xf(M, s.bx0, s.by1, xs[2], ys[2]); xf(M, s.bx1, s.by1, xs[3], ys[3]);
    x0 = *std::min_element(xs, xs + 4); x1 = *std::max_element(xs, xs + 4);
    y0 = *std::min_element(ys, ys + 4); y1 = *std::max_element(ys, ys + 4);
}

bool instHit(const ShapeInst &si, int px, int py) {
    if (px < si.bx0 || px > si.bx1 || py < si.by0 || py > si.by1) return false;
    uint64_t fills = 0; int wind[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    for (const Edge &e : si.edges) {
        if (!(e.y0 <= py && py < e.y1)) continue;
        if (crossCount(e, px, py) == 0) continue;
        if (!e.stroke) {
            if (e.f0) fills ^= (1ull << (e.f0 & 63));
            if (e.f1) fills ^= (1ull << (e.f1 & 63));
        } else wind[e.f0 & 7] += e.dir;
    }
    if (fills) return true;
    for (int i = 0; i < 8; i++) if (wind[i]) return true;
    return false;
}

}  // namespace fl
