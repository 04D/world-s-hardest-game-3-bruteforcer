// main.cpp — World's Hardest Game bruteforcer with exact Flash Player 11.4 resolution simulation
//
//   whgbf bf    <data> <level> <res...> [options]   corrected search (default)
//   whgbf swf   <data> <level> <res...> [options]   replica of whg1_level_bruteforce_v4.2 (for comparison)
//   whgbf wmap  <data> <level> <WxH>                wall map, one line per window row (same format as the capture mod)
//   whgbf emats <data> <level> <WxH> <tmax>         enemy shape instances per step (device matrices)
//   whgbf ehit  <data> <level> <WxH>                read "t x_tw y_tw" lines on stdin, print enemy hit 0/1
//   whgbf info  <data> <level> <res>                level summary at a resolution
//
// Resolutions:  WxH | <H>h (height-limited) | <H>hd (hidden at HIGH) | <H>hdl (WHG2: every hidden width, LOW and HIGH)
//               | <W>w (width-limited); ranges: 600-700h, 600-700hd, 600-700hdl, 800-900w, 600-700h/2 (/N = every Nth)
// Options:      --target N   prune routes that cannot finish by frame N (bf), or the SWF targetTime (swf)
//               --max N      give up after N frames (default 3000)
//               --threads N  resolutions in parallel (default: hardware threads)
//               --path       print the inputs of one optimal route
//               --quiet      one line per resolution
//               --backwards  start at the last checkpoint and finish on check1
//               --nocoins    finish without collecting coins
//               --no-deaths  never die (by default a death, 24-frame fade and respawn may be part of a route)
//               --quality both|high|low   (World's Hardest Game 2) qualities the route may use, default both
//               --respawn-check1          (World's Hardest Game 2) respawn on check1 as the TAS mod does
//               --doors auto|simple|exact (World's Hardest Game 2) simple: a door is a wall until its key, then gone,
//                                         and keys come before coins; exact: the 26-frame door animation.
//                                         auto (default): simple except L32
// The game (1 or 2) comes from the data file.
#include "bf.hpp"
#include "whg2.hpp"
#include "bf2.hpp"
#include "whg3.hpp"
#include "bf3.hpp"
#include <cstdio>
#include <map>
#include <fstream>
#include <cmath>
#include <cstring>
#include <thread>
#include <atomic>
#include <mutex>
#include <deque>
#include <functional>
#include <unordered_map>
#include <iostream>
#include <sstream>

using namespace whg;

// ---------------------------------------------------------------- driver
static void usage() {
    std::fprintf(stderr,
        "usage: whgbf bf|swf <data.dat> <level> <res...> [--target N] [--max N] [--threads N] [--path] [--quiet] [--backwards] [--nocoins] [--no-deaths]\n"
        "       whgbf wmap <data.dat> <level> <WxH>\n"
        "       whgbf emats <data.dat> <level> <WxH> <tmax>\n"
        "       whgbf ehit <data.dat> <level> <WxH>   (stdin: t x_tw y_tw)\n"
        "       whgbf info <data.dat> <level> <res>\n"
        "res: WxH | <H>h | <H>hd | <H>hdl (WHG2: all hidden widths, LOW and HIGH) | <W>w | ranges like 600-700h, 600-700hdl or 600-700hd/2 (every 2nd)\n");
    std::exit(2);
}

static void installGate() {
    const char *e = getenv("WHG_GATE"); if (!e) return;
    std::string m = e;
    g_gateHook = [m](const Level2 &L, int q, ShapeInst &si, const DevM *pm, const DevM &cm) {
        if (!pm) return;
        int px0, px1, py0, py1;
        instBBox(L.D->shapes.at(si.shape), *pm, px0, px1, py0, py1);
        if (m == "B1" || m == "B1e") {   // last render's box (prev bbox grown by prev edges), moved by the device translation delta
            if (m == "B1") for (const Edge &ed : si.edges) {
                px0 = std::min({px0, ed.x0, ed.x1}); px1 = std::max({px1, ed.x0, ed.x1});
                py0 = std::min(py0, ed.y0); py1 = std::max(py1, ed.y1);
            }
            int dx = cm.TX - pm->TX, dy = cm.TY - pm->TY;
            si.bx0 = px0 + dx; si.bx1 = px1 + dx; si.by0 = py0 + dy; si.by1 = py1 + dy;
        } else if (m == "B2") {          // bounds of the last-built edges, moved by the device translation delta
            int e0 = 1 << 30, e1 = -(1 << 30), f0 = 1 << 30, f1 = -(1 << 30);
            for (const Edge &ed : si.edges) { e0 = std::min({e0, ed.x0, ed.x1}); e1 = std::max({e1, ed.x0, ed.x1}); f0 = std::min(f0, ed.y0); f1 = std::max(f1, ed.y1); }
            if (si.edges.empty()) return;
            int dx = cm.TX - pm->TX, dy = cm.TY - pm->TY;
            si.bx0 = e0 + dx; si.bx1 = e1 + dx; si.by0 = f0 + dy; si.by1 = f1 + dy;
        } else if (m == "E") {           // current matrix on the path bounds, padded by the device stroke width
            const Shape &sh = L.D->shapes.at(si.shape);
            int lw = 0; for (int w : sh.lw) lw = std::max(lw, w);
            Shape eb = sh; eb.bx0 += lw / 2; eb.bx1 -= lw / 2; eb.by0 += lw / 2; eb.by1 -= lw / 2;
            int x0, x1, y0, y1; instBBox(eb, cm, x0, x1, y0, y1);
            double sc = std::sqrt(std::fabs((double)cm.A * cm.D - (double)cm.B * cm.C));
            Quality Q = qualityModel(q);
            int W = lw ? std::max(rint_(lw * sc), Q.minW) : 0;
            int pd = (W + 1) / 2, ex = lw ? (Q.aa == 1 ? 1 : 2) : 0;
            static int exo[2] = {getenv("WHG_EXL") ? atoi(getenv("WHG_EXL")) : -99, getenv("WHG_EXH") ? atoi(getenv("WHG_EXH")) : -99};
            if (exo[Q.aa == 1 ? 0 : 1] != -99) ex = exo[Q.aa == 1 ? 0 : 1];
            si.bx0 = x0 - pd; si.bx1 = x1 + pd + ex; si.by0 = y0 - pd; si.by1 = y1 + pd + ex;
        } else if (m == "R1" || m == "R2" || m == "R3") {
            bool chg = pm->A != cm.A || pm->B != cm.B || pm->C != cm.C || pm->D != cm.D;
            if (!chg) return;
            const Shape &sh = L.D->shapes.at(si.shape);
            if (m == "R1") { int a, b, c, d; instBBox(sh, cm, a, b, c, d); int ex = qualityModel(q).aa == 1 ? 1 : 2; si.bx0 = a; si.bx1 = b + ex; si.by0 = c; si.by1 = d + ex; }
            if (m == "R2") { DevM M2 = *pm; M2.TX = cm.TX; M2.TY = cm.TY; int a, b, c, d; taGateBox(sh, M2, q, a, b, c, d);
                si.bx0 = std::min(si.bx0, a); si.bx1 = std::max(si.bx1, b); si.by0 = std::min(si.by0, c); si.by1 = std::max(si.by1, d); }
            if (m == "R3") { int g = qualityModel(q).aa == 1 ? 1 : 4; si.bx0 -= g; si.bx1 += g; si.by0 -= g; si.by1 += g; }
        } else if (m == "D" || m == "DU") {   // last render's gate pushed through the delta matrix (cur * prev^-1), re-boxed
            const Shape &sh = L.D->shapes.at(si.shape);
            int a0, a1, b0, b1; taGateBox(sh, *pm, q, a0, a1, b0, b1);     // gate at the last render (prev state)
            double A = pm->A, B = pm->B, C = pm->C, Dd = pm->D, det = A * Dd - B * C;
            double ia = Dd / det, ib = -B / det, ic = -C / det, id = A / det;
            double x0 = 1e30, x1 = -1e30, y0 = 1e30, y1 = -1e30;
            for (int k = 0; k < 4; k++) {
                double px = (k & 1) ? a1 : a0, py = (k & 2) ? b1 : b0;
                double ux = px - pm->TX, uy = py - pm->TY;                    // device -> prev local
                double lx = ia * ux + ic * uy, ly = ib * ux + id * uy;
                double nx = cm.A * lx + cm.C * ly + cm.TX, ny = cm.B * lx + cm.D * ly + cm.TY;
                x0 = std::min(x0, nx); x1 = std::max(x1, nx); y0 = std::min(y0, ny); y1 = std::max(y1, ny);
            }
            int g0 = (int)std::floor(x0), g1 = (int)std::ceil(x1), h0 = (int)std::floor(y0), h1 = (int)std::ceil(y1);
            if (m == "DU") { g0 = std::min(g0, si.bx0); g1 = std::max(g1, si.bx1); h0 = std::min(h0, si.by0); h1 = std::max(h1, si.by1); }
            si.bx0 = g0; si.bx1 = g1; si.by0 = h0; si.by1 = h1;
        } else if (m == "UPR" || m == "UP" || m == "UPE" || m == "UPS") {
            bool lin = pm->A != cm.A || pm->B != cm.B || pm->C != cm.C || pm->D != cm.D;
            if (m != "UP" && !lin) return;
            const Shape &sh = L.D->shapes.at(si.shape);
            int a0, a1, b0, b1;
            if (m == "UPE") {   // union with the last render's edge bounds
                a0 = b0 = 1 << 30; a1 = b1 = -(1 << 30);
                for (const Edge &ed : si.edges) { a0 = std::min({a0, ed.x0, ed.x1}); a1 = std::max({a1, ed.x0, ed.x1}); b0 = std::min(b0, ed.y0); b1 = std::max(b1, ed.y1); }
            } else if (m == "UPS") { instBBox(sh, *pm, a0, a1, b0, b1); }
            else taGateBox(sh, *pm, q, a0, a1, b0, b1);
            si.bx0 = std::min(si.bx0, a0); si.bx1 = std::max(si.bx1, a1); si.by0 = std::min(si.by0, b0); si.by1 = std::max(si.by1, b1);
        } else if (m.rfind("BB", 0) == 0) {    // box in box: an axis-aligned box rotated and re-boxed once more
            // BBa: shape bounds through M, re-boxed, then rotated again by M's rotation about the centre and re-boxed
            // BBb: the same from the current TA gate (path bounds + stroke)
            // BBc: the last render's gate (prev matrix) rotated by the current rotation, moved to the current centre
            // suffix "c": only when the 2x2 part changed since the last render
            bool lin = pm->A != cm.A || pm->B != cm.B || pm->C != cm.C || pm->D != cm.D;
            if (m.size() > 3 && m[3] == 'c' && !lin) return;
            const Shape &sh = L.D->shapes.at(si.shape);
            int a0, a1, b0, b1; double cx = cm.TX, cy = cm.TY;
            if (m[2] == 'a') instBBox(sh, cm, a0, a1, b0, b1);
            else if (m[2] == 'b') { a0 = si.bx0; a1 = si.bx1; b0 = si.by0; b1 = si.by1; }
            else { taGateBox(sh, *pm, q, a0, a1, b0, b1); a0 += cm.TX - pm->TX; a1 += cm.TX - pm->TX; b0 += cm.TY - pm->TY; b1 += cm.TY - pm->TY; }
            double sc = std::hypot((double)cm.A, (double)cm.B), co = cm.A / sc, sn = cm.B / sc;
            double x0 = 1e30, x1 = -1e30, y0 = 1e30, y1 = -1e30;
            for (int k = 0; k < 4; k++) {
                double ux = ((k & 1) ? a1 : a0) - cx, uy = ((k & 2) ? b1 : b0) - cy;
                double nx = cx + co * ux - sn * uy, ny = cy + sn * ux + co * uy;
                x0 = std::min(x0, nx); x1 = std::max(x1, nx); y0 = std::min(y0, ny); y1 = std::max(y1, ny);
            }
            int ex = qualityModel(q).aa == 1 ? 1 : 2;
            si.bx0 = (int)std::floor(x0); si.bx1 = (int)std::ceil(x1) + (m[2] == 'a' ? ex : 0);
            si.by0 = (int)std::floor(y0); si.by1 = (int)std::ceil(y1) + (m[2] == 'a' ? ex : 0);
        } else if (m == "U") {           // union of last render's box and the new bbox
            for (const Edge &ed : si.edges) {
                px0 = std::min({px0, ed.x0, ed.x1}); px1 = std::max({px1, ed.x0, ed.x1});
                py0 = std::min(py0, ed.y0); py1 = std::max(py1, ed.y1);
            }
            si.bx0 = std::min(si.bx0, px0); si.bx1 = std::max(si.bx1, px1); si.by0 = std::min(si.by0, py0); si.by1 = std::max(si.by1, py1);
        }
    };
}
int main(int argc, char **argv) {
    if (argc < 5) usage();
    std::string mode = argv[1];
    SwfData D = loadData(argv[2]);
    // level: a number, or t1..t4 / tutorial1..4 for the WHG 2.1 tutorial parts (levels 101..104)
    int level = 0;
    {
        std::string a = argv[3];
        for (auto &ch : a) ch = (char)std::tolower((unsigned char)ch);
        if (a.rfind("tutorial", 0) == 0) level = 100 + std::atoi(a.c_str() + 8);
        else if (a[0] == 't') level = 100 + std::atoi(a.c_str() + 1);
        else level = std::atoi(a.c_str());
    }
    std::vector<Res> res;
    Opts o;
    int quals = 3; bool respawn1 = false; int doorMode = -1;
    g_resGame = D.game;
    std::vector<std::string> rest;
    for (int i = 4; i < argc; i++) {
        std::string a = argv[i];
        if (a == "--target" && i + 1 < argc) o.target = std::atoi(argv[++i]);
        else if (a == "--max" && i + 1 < argc) o.maxT = std::atoi(argv[++i]);
        else if (a == "--threads" && i + 1 < argc) o.threads = std::atoi(argv[++i]);
        else if (a == "--path") o.path = true;
        else if (a == "--quiet") o.quiet = true;
        else if (a == "--backwards") o.backwards = true;
        else if (a == "--nocoins") o.nocoins = true;
        else if (a == "--no-deaths") o.deaths = false;
        else if (a == "--quality" && i + 1 < argc) { std::string v = argv[++i]; quals = v == "low" ? 1 : v == "high" ? 2 : 3; }
        else if (a == "--respawn-check1") respawn1 = true;
        else if (a == "--doors" && i + 1 < argc) { std::string v = argv[++i]; doorMode = v == "exact" ? 0 : v == "simple" ? 1 : -1; }
        else rest.push_back(a);
    }
    if (const char *q = getenv("WHG_AA")) setQuality(atoi(q));
    if (const char *q = getenv("WHG_MINW")) g_q.minW = atoi(q);
    if (const char *q = getenv("WHG_CROSST")) g_q.crossT = atoi(q);
    if (const char *q = getenv("WHG_SPLITT")) g_q.splitT = atoi(q);
    if (const char *q = getenv("WHG_HINT")) g_q.hint = atoi(q);
    if (const char *q = getenv("WHG_DOWN")) g_q.down = atoi(q);
    if (mode == "w2edges") {   // whgbf w2edges data L WxH q
        auto r = parseRes(rest.at(0)).at(0);
        int q = std::atoi(rest.at(1).c_str());
        Level2 L; L.init(D, level, r.W, r.H);
        for (auto &si : L.walls[q]) {
            std::printf("INST shape %d bbox %d %d %d %d edges %zu\n", si.shape, si.bx0, si.bx1, si.by0, si.by1, si.edges.size());
            for (auto &e : si.edges) std::printf("  %s %d,%d %d,%d %d,%d flat%d dir%d f%d,%d\n", e.stroke ? "S" : "F", e.x0, e.y0, e.cx, e.cy, e.x1, e.y1, (int)e.flat, e.dir, e.f0, e.f1);
        }
        for (auto &dr : L.doors) {
            std::printf("DOOR %s M %.9g %.9g %.9g %.9g %d %d\n", dr.name.c_str(), dr.M[q].A, dr.M[q].B, dr.M[q].C, dr.M[q].D, dr.M[q].TX, dr.M[q].TY);
            for (auto &pr : dr.fr[q][0]) {
                auto &si = pr.si;
                std::printf("INST door shape %d bbox %d %d %d %d edges %zu\n", si.shape, si.bx0, si.bx1, si.by0, si.by1, si.edges.size());
                for (auto &e : si.edges) std::printf("  %s %d,%d %d,%d %d,%d flat%d dir%d f%d,%d\n", e.stroke ? "S" : "F", e.x0, e.y0, e.cx, e.cy, e.x1, e.y1, (int)e.flat, e.dir, e.f0, e.f1);
            }
        }
        return 0;
    }
    if (mode == "w2info") {   // whgbf w2info data L WxH: coins, keys, doors, enemies (stationary / moving), enemy period
        auto r = parseRes(rest.empty() ? "700x500" : rest.at(0)).at(0);
        Level2 L; L.init(D, level, r.W, r.H);
        int lim = 20000, t0 = -1, P = 0;
        std::map<std::pair<int, std::map<int, int>>, int> seen;
        for (int t = 0; t <= lim; t++) {
            auto s = L.enemyState(t);
            auto k = std::make_pair(s.cf, s.child);
            auto it = seen.find(k);
            if (it != seen.end()) { t0 = it->second; P = t - t0; break; }
            seen[k] = t;
        }
        std::map<std::string, std::pair<int, DevM>> first; std::map<std::string, bool> stat; int moving = 0, nst = 0;
        int tEnd = t0 >= 0 ? t0 + P : 200;
        for (int t = 0; t <= tEnd; t++) {
            std::vector<std::pair<std::string, std::pair<int, DevM>>> cur; L.enemyInstances(1, L.enemyState(t), cur);
            for (auto &c : cur) {
                auto it = first.find(c.first);
                if (it == first.end()) { first[c.first] = c.second; stat[c.first] = (t == 0); continue; }
                const DevM &a = it->second.second, &b = c.second.second;
                if (it->second.first != c.second.first || a.A != b.A || a.B != b.B || a.C != b.C || a.D != b.D || a.TX != b.TX || a.TY != b.TY) stat[c.first] = false;
            }
        }
        for (auto &x : stat) { if (x.second) nst++; else moving++; }
        std::printf("L%d coins %zu need %d keys %zu doors %zu checks %zu enemies %zu (stationary %d moving %d) cycle t0 %d period %d\n",
                    level, L.coins.size(), D.coinsFor(level), L.keys.size(), L.doors.size(), L.checks.size(), stat.size(), nst, moving, t0, P);
        return 0;
    }
    if (mode == "w2inst") {   // whgbf w2inst data L WxH q t [x y]: TA instances (prev/cur matrices, boxes) and probe pixels
        auto r = parseRes(rest.at(0)).at(0);
        int q = std::atoi(rest.at(1).c_str()), t = std::atoi(rest.at(2).c_str());
        Level2 L; L.init(D, level, r.W, r.H);
        std::vector<std::pair<std::string, std::pair<int, DevM>>> cur, prev;
        L.enemyInstances(q, L.enemyState(t), cur); L.enemyInstances(q, L.enemyState(t - 1), prev);
        std::map<std::string, std::pair<int, DevM>> pm(prev.begin(), prev.end());
        Quality save = g_q; useQuality(q);
        for (auto &c : cur) {
            const DevM &M = c.second.second; auto it = pm.find(c.first);
            int a0, a1, b0, b1; instBBox(D.shapes.at(c.second.first), M, a0, a1, b0, b1);
            std::printf("%s sh %d cur A %.9g B %.9g C %.9g D %.9g T %d %d box %d %d %d %d", c.first.c_str(), c.second.first, M.A, M.B, M.C, M.D, M.TX, M.TY, a0, a1, b0, b1);
            if (it != pm.end()) {
                const DevM &P = it->second.second; int p0, p1, r0, r1; instBBox(D.shapes.at(c.second.first), P, p0, p1, r0, r1);
                const auto &E = L.cachedEdges(q, c.second.first, P);
                int e0 = 1 << 30, e1 = -(1 << 30), f0 = 1 << 30, f1 = -(1 << 30);
                for (auto &ed : E) { e0 = std::min({e0, ed.x0, ed.x1}); e1 = std::max({e1, ed.x0, ed.x1}); f0 = std::min(f0, ed.y0); f1 = std::max(f1, ed.y1); }
                std::printf(" | prev T %d %d box %d %d %d %d edges %d %d %d %d", P.TX, P.TY, p0, p1, r0, r1, e0, e1, f0, f1);
            }
            std::printf("\n");
        }
        if (rest.size() > 4) {
            double x = std::atof(rest[3].c_str()), y = std::atof(rest[4].c_str());
            double hw = (L.playerRel.x1 - L.playerRel.x0) / 40.0, hh = (L.playerRel.y1 - L.playerRel.y0) / 40.0;
            const double xs[9] = {x, x + hw, x - hw, x, x, x + hw, x - hw, x + hw, x - hw};
            const double ys[9] = {y, y, y, y - hh, y + hh, y + hh, y + hh, y - hh, y - hh};
            for (int n = 0; n < 9; n++) std::printf("probe %d px %d %d\n", n, L.probeX(q, (long)std::trunc(xs[n] * 20)), L.probeY(q, (long)std::trunc(ys[n] * 20)));
        }
        g_q = save;
        return 0;
    }
    if (mode == "w2plan") {   // whgbf w2plan data L WxH q t margin: ROOT line + window-px rects (union of TA prev/cur boxes + margin)
        auto r = parseRes(rest.at(0)).at(0);
        int q = std::atoi(rest.at(1).c_str()), t = std::atoi(rest.at(2).c_str()), mg = std::atoi(rest.at(3).c_str());
        Level2 L; L.init(D, level, r.W, r.H);
        const Root &RT = L.roots[q]; int aa = qualityModel(q).aa;
        std::printf("ROOT %d %d %.17g %.17g\n", RT.tx, RT.ty, RT.ax(), RT.ay());
        std::vector<std::pair<std::string, std::pair<int, DevM>>> cur, prev;
        L.enemyInstances(q, L.enemyState(t), cur); L.enemyInstances(q, L.enemyState(t - 1), prev);
        std::map<std::string, std::pair<int, DevM>> pm(prev.begin(), prev.end());
        Quality save = g_q; useQuality(q);
        for (auto &c : cur) {
            int a0, a1, b0, b1; instBBox(D.shapes.at(c.second.first), c.second.second, a0, a1, b0, b1);
            auto it = pm.find(c.first);
            if (it != pm.end()) { int p0, p1, r0, r1; instBBox(D.shapes.at(c.second.first), it->second.second, p0, p1, r0, r1);
                a0 = std::min(a0, p0); a1 = std::max(a1, p1); b0 = std::min(b0, r0); b1 = std::max(b1, r1); }
            int x0 = std::max(0, a0 / aa - mg), x1 = std::min(r.W - 1, a1 / aa + mg), y0 = std::max(0, b0 / aa - mg), y1 = std::min(r.H - 1, b1 / aa + mg);
            if (x0 <= x1 && y0 <= y1) std::printf("RECT %s %d %d %d %d\n", c.first.c_str(), x0, x1, y0, y1);
        }
        g_q = save;
        return 0;
    }
    if (mode == "w2cmp") {   // whgbf w2cmp data L WxH capfile [maxlist]: model (TA, WHG_GATE hook) vs capture
        auto r = parseRes(rest.at(0)).at(0);
        int maxl = rest.size() > 2 ? std::atoi(rest[2].c_str()) : 20;
        installGate();
        Level2 L; L.init(D, level, r.W, r.H);
        std::ifstream f(rest.at(1)); std::string line; int q = 0, t = 0; EnemyFrame ef; long diff = 0, tot = 0, d10 = 0, d01 = 0; bool have = false;
        auto flush = [&]() { if (have) std::printf("BLOCK q%d t%d diffs %ld (flash1/model0 %ld, flash0/model1 %ld) of %ld\n", q, t, diff, d10, d01, tot); diff = tot = d10 = d01 = 0; };
        int listed = 0;
        while (std::getline(f, line)) {
            if (line.rfind("B ", 0) == 0) {
                flush(); char qs[16], qr[16] = ""; std::sscanf(line.c_str(), "B %15s %d %15s", qs, &t, qr); q = std::string(qr[0] ? qr : qs) == "HIGH" ? 1 : 0;
                static int fresh = getenv("WHG_CMPFRESH") != nullptr;
                ef = fresh ? L.enemyFrameFresh(q, t) : L.enemyFrame(q, t); have = true; listed = 0; continue;
            }
            if (line.rfind("R ", 0) != 0) continue;
            int m, x0; char bits[8192]; if (std::sscanf(line.c_str(), "R %d %d %8191s", &m, &x0, bits) != 3) continue;
            const Root &RT = L.roots[q]; Quality save = g_q; useQuality(q);
            int py = g_q.aa * probePx((m - RT.ty) / RT.ay(), RT.ky, RT.ty) + g_q.probeOff;
            for (int i = 0; bits[i]; i++) {
                int n = x0 + i;
                int px = g_q.aa * probePx((n - RT.tx) / RT.ax(), RT.kx, RT.tx) + g_q.probeOff;
                bool h = Level::enemiesHit(ef, px, py), fl = bits[i] == '1';
                tot++;
                if (h != fl) { diff++; if (fl) d10++; else d01++; if (listed++ < maxl) std::printf("  diff q%d t%d m %d n %d flash %d model %d (px %d py %d)\n", q, t, m, n, (int)fl, (int)h, px, py); }
            }
            g_q = save;
        }
        flush();
        return 0;
    }
    if (mode == "w2gate") {   // whgbf w2gate data L WxH capfile: per instance, Flash hit extent vs prev-edge (ungated) extent vs boxes
        auto r = parseRes(rest.at(0)).at(0);
        Level2 L; L.init(D, level, r.W, r.H);
        std::ifstream f(rest.at(1)); std::string line; int q = 0, t = 0;
        struct Inst { std::string key; ShapeInst si; int cb[4], pb[4], eb[4], gb[4]; long vout = 0, vin = 0; DevM cm, pm; int fh[4], uh[4]; long nf = 0, nu = 0, nviol = 0; };
        std::vector<Inst> I;
        auto flush = [&]() {
            for (auto &x : I) {
                if (!x.nu && !x.nf) continue;
                std::printf("M %.9g %.9g %.9g %.9g P %.9g %.9g %.9g %.9g\n", x.cm.A, x.cm.B, x.cm.C, x.cm.D, x.pm.A, x.pm.B, x.pm.C, x.pm.D);
                std::printf("I q%d t%d %s curT %d %d prevT %d %d cur %d %d %d %d prev %d %d %d %d edges %d %d %d %d | flash %d %d %d %d (n %ld) ungated %d %d %d %d (n %ld) viol %ld gate %d %d %d %d out %ld in %ld sh %d\n", q, t, x.key.c_str(),
                    x.cm.TX, x.cm.TY, x.pm.TX, x.pm.TY, x.cb[0], x.cb[1], x.cb[2], x.cb[3], x.pb[0], x.pb[1], x.pb[2], x.pb[3], x.eb[0], x.eb[1], x.eb[2], x.eb[3],
                    x.fh[0], x.fh[1], x.fh[2], x.fh[3], x.nf, x.uh[0], x.uh[1], x.uh[2], x.uh[3], x.nu, x.nviol, x.gb[0], x.gb[1], x.gb[2], x.gb[3], x.vout, x.vin, x.si.shape);
            }
            I.clear();
        };
        while (std::getline(f, line)) {
            if (line.rfind("B ", 0) == 0) {
                flush(); char qs[16]; std::sscanf(line.c_str(), "B %15s %d", qs, &t); q = std::string(qs) == "HIGH" ? 1 : 0;
                std::vector<std::pair<std::string, std::pair<int, DevM>>> cur, prev;
                L.enemyInstances(q, L.enemyState(t), cur); L.enemyInstances(q, L.enemyState(t - 1), prev);
                std::map<std::string, std::pair<int, DevM>> pm(prev.begin(), prev.end());
                // twip-space positions: same chain with an identity root
                Level2 Lt = L; DevM id; Lt.rootM[0] = Lt.rootM[1] = id;
                std::vector<std::pair<std::string, std::pair<int, DevM>>> ctw, ptw;
                Lt.enemyInstances(q, L.enemyState(t), ctw); Lt.enemyInstances(q, L.enemyState(t - 1), ptw);
                std::map<std::string, DevM> ctm, ptm; for (auto &z : ctw) ctm[z.first] = z.second.second; for (auto &z : ptw) ptm[z.first] = z.second.second;
                Quality save = g_q; useQuality(q);
                for (auto &c : cur) {
                    auto it = pm.find(c.first); if (it == pm.end()) continue;
                    std::printf("TW q%d t%d %s cur %d %d prev %d %d root %.9g %.9g %d %d\n", q, t, c.first.c_str(), ctm[c.first].TX, ctm[c.first].TY, ptm[c.first].TX, ptm[c.first].TY, (double)L.roots[q].kx, (double)L.roots[q].ky, L.roots[q].tx, L.roots[q].ty);
                    Inst x; x.key = c.first; x.cm = c.second.second; x.pm = it->second.second;
                    x.si.shape = c.second.first; x.si.edges = L.cachedEdges(q, x.si.shape, x.pm);
                    instBBox(D.shapes.at(x.si.shape), x.cm, x.cb[0], x.cb[1], x.cb[2], x.cb[3]);
                    instBBox(D.shapes.at(x.si.shape), x.pm, x.pb[0], x.pb[1], x.pb[2], x.pb[3]);
                    taGateBox(D.shapes.at(x.si.shape), x.cm, q, x.gb[0], x.gb[1], x.gb[2], x.gb[3]);
                    x.eb[0] = x.eb[2] = 1 << 30; x.eb[1] = x.eb[3] = -(1 << 30);
                    for (auto &e : x.si.edges) { x.eb[0] = std::min({x.eb[0], e.x0, e.x1}); x.eb[1] = std::max({x.eb[1], e.x0, e.x1}); x.eb[2] = std::min(x.eb[2], e.y0); x.eb[3] = std::max(x.eb[3], e.y1); }
                    x.si.bx0 = x.si.by0 = -(1 << 30); x.si.bx1 = x.si.by1 = 1 << 30;
                    for (int k = 0; k < 2; k++) { x.fh[2 * k] = x.uh[2 * k] = 1 << 30; x.fh[2 * k + 1] = x.uh[2 * k + 1] = -(1 << 30); }
                    I.push_back(x);
                }
                g_q = save;
                continue;
            }
            if (line.rfind("R ", 0) != 0) continue;
            int m, x0; char bits[8192]; if (std::sscanf(line.c_str(), "R %d %d %8191s", &m, &x0, bits) != 3) continue;
            const Root &RT = L.roots[q]; Quality save = g_q; useQuality(q);
            int py = g_q.aa * probePx((m - RT.ty) / RT.ay(), RT.ky, RT.ty) + g_q.probeOff;
            for (int i = 0; bits[i]; i++) {
                int px = g_q.aa * probePx((x0 + i - RT.tx) / RT.ax(), RT.kx, RT.tx) + g_q.probeOff;
                bool fl = bits[i] == '1', any = false;
                for (auto &x : I) {
                    if (!instHit(x.si, px, py)) continue;
                    any = true;
                    x.nu++; x.uh[0] = std::min(x.uh[0], px); x.uh[1] = std::max(x.uh[1], px); x.uh[2] = std::min(x.uh[2], py); x.uh[3] = std::max(x.uh[3], py);
                    bool ing = x.gb[0] <= px && px <= x.gb[1] && x.gb[2] <= py && py <= x.gb[3];
                    if (fl && !ing) x.vout++;
                    if (!fl && ing) x.vin++;
                    if (fl) { x.nf++; x.fh[0] = std::min(x.fh[0], px); x.fh[1] = std::max(x.fh[1], px); x.fh[2] = std::min(x.fh[2], py); x.fh[3] = std::max(x.fh[3], py); }
                }
                if (fl && !any) std::printf("VIOL q%d t%d flash hit outside prev edges at px %d py %d\n", q, t, px, py);
            }
            g_q = save;
        }
        flush();
        return 0;
    }
    if (mode == "w2sim") {   // whgbf w2sim data L WxH rec.txt defaultQ [ta 0|1] [noenemies 0|1] [verbose 0|1]
        auto r = parseRes(rest.at(0)).at(0);
        std::ifstream f(rest.at(1)); std::string tok, all;
        int dq = std::atoi(rest.at(2).c_str());
        bool ta = rest.size() > 3 && rest[3] == "1", noe = rest.size() > 4 && rest[4] == "1", vb = rest.size() > 5 && rest[5] == "1";
        std::vector<std::array<int, 3>> in; std::vector<std::pair<long, long>> ex;
        while (f >> tok) {
            std::vector<std::string> p; std::string c; for (char ch : tok) { if (ch == ',') { p.push_back(c); c.clear(); } else c += ch; } p.push_back(c);
            if (p.size() < 6) continue;
            int dx = (p[3] == "true") - (p[2] == "true"), dy = (p[1] == "true") - (p[0] == "true");
            int q = p.size() > 6 ? std::atoi(p[6].c_str()) : dq;
            in.push_back({dx, dy, q});
            ex.push_back({std::lround(std::atof(p[4].c_str()) * 20), std::lround(std::atof(p[5].c_str()) * 20)});
        }
        if (const char *e = getenv("WHG_GATEOFF")) std::sscanf(e, "%d,%d,%d,%d", &g_gateOff[0], &g_gateOff[1], &g_gateOff[2], &g_gateOff[3]);
        installGate();
        Level2 L; L.init(D, level, r.W, r.H);
        int res = simulate2(L, in, &ex, ta, noe, vb);
        std::printf("RESULT %d\n", res);
        return 0;
    }
    if (mode == "w2map") {   // whgbf w2map data L WxH q walls|enemies [steps] [tas]
        auto r = parseRes(rest.at(0)).at(0);
        int q = std::atoi(rest.at(1).c_str());
        std::string kind = rest.at(2);
        int steps = rest.size() > 3 ? std::atoi(rest[3].c_str()) : 0;
        bool tas = rest.size() > 4 && rest[4] == "1";
        Level2 L; L.init(D, level, r.W, r.H);
        useQuality(q);
        const Root &RT = L.roots[q];
        double ax = RT.ax(), ay = RT.ay();
        EnemyFrame ef;
        if (kind == "enemies") ef = tas ? L.enemyFrame(q, steps) : L.enemyFrameFresh(q, steps);
        for (int m2 = 0; m2 < r.H; m2++) {
            int py = g_q.aa * probePx((m2 - RT.ty) / ay, RT.ky, RT.ty) + g_q.probeOff;
            std::printf("R\t%d\t", m2);
            int nib = 0, nb = 0;
            for (int n = 0; n < r.W; n++) {
                int px = g_q.aa * probePx((n - RT.tx) / ax, RT.kx, RT.tx) + g_q.probeOff;
                bool h = kind == "walls" ? L.wallHitPx(q, px, py, nullptr, nullptr) : Level::enemiesHit(ef, px, py);
                nib = (nib << 1) | (int)h;
                if (++nb == 4) { std::putchar("0123456789abcdef"[nib]); nib = nb = 0; }
            }
            if (nb) std::putchar("0123456789abcdef"[nib << (4 - nb)]);
            std::putchar('\n');
        }
        return 0;
    }
    if (mode == "wmap") {
        auto r = parseRes(rest.at(0)).at(0);
        Level L; L.init(D, level, r.W, r.H);
        double ax = L.root.ax(), ay = L.root.ay();
        std::string line;
        for (int m = 0; m < r.H; m++) {
            int py = g_q.aa * probePx((m - L.root.ty) / ay, L.root.ky, L.root.ty);
            std::printf("R\t%d\t", m);
            int nib = 0, nb = 0;
            for (int n = 0; n < r.W; n++) {
                int px = g_q.aa * probePx((n - L.root.tx) / ax, L.root.kx, L.root.tx);
                nib = (nib << 1) | (int)L.wallsHitPx(px, py);
                if (++nb == 4) { std::putchar("0123456789abcdef"[nib]); nib = nb = 0; }
            }
            if (nb) std::putchar("0123456789abcdef"[nib << (4 - nb)]);
            std::putchar('\n');
        }
        return 0;
    }
    if (mode == "emats") {
        auto r = parseRes(rest.at(0)).at(0);
        int tmax = std::atoi(rest.at(1).c_str());
        Level L; L.init(D, level, r.W, r.H);
        for (int t = 0; t <= tmax; t++) {
            std::vector<std::pair<std::string, std::pair<int, DevM>>> v;
            L.enemyInstances(L.enemyState(t), v);
            for (auto &x : v) {
                const DevM &M = x.second.second;
                std::printf("%d\t%s\t%d\t%.9g\t%.9g\t%.9g\t%.9g\t%d\t%d\n", t, x.first.c_str(), x.second.first,
                            M.A, M.B, M.C, M.D, M.TX, M.TY);
            }
        }
        return 0;
    }
    if (mode == "ehit") {
        auto r = parseRes(rest.at(0)).at(0);
        Level L; L.init(D, level, r.W, r.H);
        int t; long x, y; int lastT = -1; EnemyFrame ef;
        while (std::scanf("%d %ld %ld", &t, &x, &y) == 3) {
            if (t != lastT) { ef = L.enemyFrame(t); lastT = t; }
            std::printf("%d\n", (int)Level::enemiesHit(ef, L.probeX(x), L.probeY(y)));
        }
        return 0;
    }
    if (mode == "plan3") {
        if (D.game != 3) throw std::runtime_error("plan3 requires GAME 3 data");
        Level3 L3; L3.init(D, level, 900, 600);
        auto plans = planLevel3(L3, 16);
        std::printf("WHG3 Level %d: %zu rooms, %d coins, %d keys, start=%s%d, finish=%s%d (c%d)\n",
                    level, L3.rooms.size(), L3.totalCoins, L3.totalKeys,
                    L3.rooms[L3.startRoom].col.c_str(), L3.rooms[L3.startRoom].row,
                    L3.rooms[L3.finishRoom].col.c_str(), L3.rooms[L3.finishRoom].row, L3.finishCheck);
        for (size_t i = 0; i < plans.size(); i++) {
            std::printf("  plan %2zu: %s\n", i, plans[i].summary.c_str());
        }
        return 0;
    }
    if (mode == "info") {
        auto r = parseRes(rest.at(0)).at(0);
        if (D.game == 3) {
            Level3 L3; L3.init(D, level, r.W, r.H);
            std::printf("res %s = %dx%d  WHG3 Level %d: %zu rooms, %d coins, %d keys\n",
                        r.label.c_str(), r.W, r.H, level, L3.rooms.size(), L3.totalCoins, L3.totalKeys);
            return 0;
        }
        Level L; L.init(D, level, r.W, r.H);
        std::printf("res %s = %dx%d  k=(%.9g,%.9g) t=(%d,%d) hidden=%d  walls %zu shapes, coins %zu, checks %zu, start (%ld,%ld) tw, need %d coins\n",
                    r.label.c_str(), r.W, r.H, L.root.kx, L.root.ky, L.root.tx, L.root.ty, (int)L.root.hidden,
                    L.walls.size(), L.coins.size(), L.checks.size(), L.startX, L.startY, D.coinsFor(level));
        return 0;
    }
    if (mode != "bf" && mode != "swf") usage();
    for (auto &s : rest) { auto v = parseRes(s); res.insert(res.end(), v.begin(), v.end()); }
    if (res.empty()) usage();
    int nth = o.threads ? o.threads : (int)std::max(1u, std::thread::hardware_concurrency());
    const int nthAll = nth;
    nth = std::min<int>(nth, (int)res.size());
    const int inner = std::max(1, nthAll / nth);     // threads left over go into each search (WHG2)
    std::vector<std::string> out(res.size());
    std::atomic<int> next{0};
    std::mutex pm;
    int need = D.coinsFor(level);
    auto work = [&]() {
        for (;;) {
            int i = next++;
            if (i >= (int)res.size()) return;
            const Res &r = res[i];
            std::ostringstream ss;
            try {
                char hdr[128];
                std::snprintf(hdr, sizeof hdr, "%-8s %4dx%-4d", r.label.c_str(), r.W, r.H);
                if (D.game == 3) {
                    if (mode != "bf") throw std::runtime_error("only bf is available for World's Hardest Game 3");
                    Level3 L3; L3.init(D, level, r.W, r.H);
                    Opts3 o3; o3.maxT = o.maxT; o3.allowDeaths = o.deaths; o3.nocoins = o.nocoins; o3.quiet = o.quiet;
                    int q3 = (quals == 1) ? 0 : 1;
                    Bf3Result B = runBf3(L3, o3, q3);
                    ss << hdr << "  ";
                    if (B.frame < 0) ss << "no route within --max " << o3.maxT << " (lb=" << B.lb0 << ", states=" << B.states << ")";
                    else ss << "frame " << B.frame << "  (lb=" << B.lb0 << ", states=" << B.states << ", path: " << B.roomPath << ")";
                    if (!o.quiet && B.frame >= 0 && o.path) ss << "\n    inputs: " << B.inputs;
                    std::lock_guard<std::mutex> g(pm);
                    out[i] = ss.str();
                    std::printf("%s\n", out[i].c_str()); std::fflush(stdout);
                    continue;
                }
                if (D.game == 2) {
                    if (mode != "bf") throw std::runtime_error("only bf is available for World's Hardest Game 2");
                    Level2 L2; L2.init(D, level, r.W, r.H);
                    Opts2 o2; o2.target = o.target; o2.maxT = o.maxT; o2.quals = quals; o2.deaths = o.deaths;
                    o2.nocoins = o.nocoins; o2.respawnCheck1 = respawn1; o2.quiet = o.quiet; o2.doorMode = doorMode; o2.threads = inner;
                    Bf2Result B = runBf2Auto(D, level, L2, o2);
                    ss << hdr << "  ";
                    if (B.frame < 0) ss << "no route" << (o.target ? " within --target" : "");
                    else ss << "frame " << B.frame;
                    if (B.frame >= 0) ss << "  (LOW on " << B.lowFrames << " frame" << (B.lowFrames == 1 ? "" : "s") << ")";
                    if (B.frame >= 0 && B.deaths) ss << "  (" << B.deaths << " death" << (B.deaths > 1 ? "s" : "") << ")";
                    if (B.coinsSearched != B.coinsTotal && !o.nocoins) ss << "  (coins tracked " << B.coinsSearched << "/" << B.coinsTotal << ")";
                    if (B.simpleDoors) ss << "  (simplified doors" << (B.doorCheck > 0 ? ", route checked with the real doors)" : ")");
                    else if (B.doorCheck < 0) ss << "  (exact doors: the simplified-door route failed at frame " << -B.doorCheck << ")";
                    if (!B.deathEnd && B.frameDeathOK >= 0 && (B.frame < 0 || B.frameDeathOK < B.frame))
                        ss << "  (finish on an enemy-touching frame: " << B.frameDeathOK << ")";
                    if (!o.quiet && B.frame >= 0) {
                        ss << "  coin order:";
                        for (int c : B.order) ss << ' ' << c;
                        if (o.path) ss << "\n    inputs: " << B.inputs << "\n    recording: " << B.csv;
                    }
                    if (B.deathEnd) {
                        // deathend: finishes on a frame where an enemy hits (the finish test comes first next frame)
                        const Bf2Result &E = *B.deathEnd;
                        ss << "\n" << hdr << "  deathend frame " << E.frame << "  (LOW on " << E.lowFrames << " frame" << (E.lowFrames == 1 ? "" : "s") << ")";
                        if (E.deaths) ss << "  (" << E.deaths << " death" << (E.deaths > 1 ? "s" : "") << " before)";
                        if (E.simpleDoors && E.doorCheck < 0) ss << "  (fails with the real doors at frame " << -E.doorCheck << ")";
                        if (!o.quiet) {
                            ss << "  coin order:";
                            for (int c : E.order) ss << ' ' << c;
                            if (o.path) ss << "\n    inputs: " << E.inputs << "\n    recording: " << E.csv;
                        }
                    }
                    std::lock_guard<std::mutex> g(pm);
                    out[i] = ss.str();
                    std::printf("%s\n", out[i].c_str()); std::fflush(stdout);
                    continue;
                }
                Level L; L.init(D, level, r.W, r.H);
                std::snprintf(hdr, sizeof hdr, "%-8s %4dx%-4d", r.label.c_str(), r.W, r.H);
                if (mode == "bf") {
                    BfResult B = runBfAuto(D, level, L, o);
                    ss << hdr << "  ";
                    if (B.frame < 0) ss << "no route" << (o.target ? " within --target" : "");
                    else ss << "frame " << B.frame;
                    if (B.frame >= 0 && B.deaths) ss << "  (" << B.deaths << " death" << (B.deaths > 1 ? "s" : "") << ")";
                    if (B.coinsSearched != B.coinsTotal && !o.nocoins) ss << "  (coins searched " << B.coinsSearched << "/" << B.coinsTotal << ")";
                    if (B.frameDeathOK >= 0 && (B.frame < 0 || B.frameDeathOK < B.frame))
                        ss << "  (finish on an enemy-touching frame: " << B.frameDeathOK << ")";
                    if (!o.quiet && B.frame >= 0) {
                        ss << "  coin orders:";
                        for (auto &x : B.orders) ss << " [" << x << "]";
                        if (B.coinsSearched != B.coinsTotal && !o.nocoins) { ss << "\n    coins searched:"; for (int c : B.searched) ss << ' ' << c; }
                        if (o.path) ss << "\n    inputs: " << B.inputs;
                    }
                } else {
                    SwfResult S = runSwf(D, L, level, o);
                    ss << hdr << "  resIndex " << S.resIndex << " target " << S.target << "  min "
                       << (S.minFrame == 1000 ? std::string("none") : std::to_string(S.minFrame)) << "  orders<target:";
                    for (int x : S.ordersBelow) ss << ' ' << x;
                }
            } catch (std::exception &e) { ss.str(""); ss << r.label << "  error: " << e.what(); }
            std::lock_guard<std::mutex> g(pm);
            out[i] = ss.str();
            if (!o.quiet || true) { std::printf("%s\n", out[i].c_str()); std::fflush(stdout); }
        }
    };
    std::vector<std::thread> th;
    for (int i = 0; i < nth; i++) th.emplace_back(work);
    for (auto &t : th) t.join();
    return 0;
}
