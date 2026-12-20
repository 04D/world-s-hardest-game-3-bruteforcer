// level.cpp — see level.hpp
#include "level.hpp"
#include <functional>
#include <climits>

namespace whg {

static void boundsRec(const SwfData &D, int ch, double a, double b, double c, double d, double tx, double ty,
                      double &x0, double &x1, double &y0, double &y1) {
    auto it = D.shapes.find(ch);
    if (it != D.shapes.end()) {
        const Shape &s = it->second;
        double xs[2] = {(double)s.bx0, (double)s.bx1}, ys[2] = {(double)s.by0, (double)s.by1};
        for (double x : xs) for (double y : ys) {
            double X = a * x + c * y + tx, Y = b * x + d * y + ty;
            x0 = std::min(x0, X); x1 = std::max(x1, X); y0 = std::min(y0, Y); y1 = std::max(y1, Y);
        }
        return;
    }
    const Sprite &sp = D.sprites.at(ch);
    for (const PlaceObj &o : sp.frames.at(0)) {
        double la = o.m[0] / 65536.0, lb = o.m[1] / 65536.0, lc = o.m[2] / 65536.0, ld = o.m[3] / 65536.0;
        boundsRec(D, o.ch, a * la + c * lb, b * la + d * lb, a * lc + c * ld, b * lc + d * ld,
                  a * o.m[4] + c * o.m[5] + tx, b * o.m[4] + d * o.m[5] + ty, x0, x1, y0, y1);
    }
}
Box placedBounds(const SwfData &D, int ch, const int m[6]) {
    double x0 = 1e18, x1 = -1e18, y0 = 1e18, y1 = -1e18;
    boundsRec(D, ch, m[0] / 65536.0, m[1] / 65536.0, m[2] / 65536.0, m[3] / 65536.0, m[4], m[5], x0, x1, y0, y1);
    return Box{(long)std::llround(x0), (long)std::llround(x1), (long)std::llround(y0), (long)std::llround(y1)};
}

// collect shape instances of a placed character (all nested sprites at frame 1)
static void collect(const SwfData &D, int ch, const DevM &M, std::vector<std::pair<int, DevM>> &out) {
    if (D.isShape(ch)) { out.push_back({ch, M}); return; }
    for (const PlaceObj &o : D.sprites.at(ch).frames.at(0)) collect(D, o.ch, compose(M, o.m), out);
}

static ShapeInst makeInst(const SwfData &D, int sh, const DevM &edgesM, const DevM &boxM, bool hasEdges = true) {
    ShapeInst si; si.shape = sh;
    const Shape &s = D.shapes.at(sh);
    if (hasEdges) shapeEdges(s, edgesM, si.edges);
    instBBox(s, boxM, si.bx0, si.bx1, si.by0, si.by1);
    return si;
}

void Level::init(const SwfData &d, int level, int W, int H) {
    D = &d; L = level;
    root = makeRoot(W, H, d.stageW, d.stageH); rootM = root.dev();
    const auto &objs = d.levels.at(level);
    std::map<int, Box> cn, ck; std::map<int, std::pair<long, long>> cp;
    bool havePlayer = false;
    for (const LevelObj &o : objs) {
        if (o.name == "walls") {
            std::vector<std::pair<int, DevM>> v; collect(d, o.ch, compose(rootM, o.m), v);
            for (auto &p : v) walls.push_back(makeInst(d, p.first, p.second, p.second));
        } else if (o.name == "enemies") {
            enemyChar = o.ch; std::copy(o.m, o.m + 6, enemyMat);
        } else if (o.name == "player") {
            int m0[6] = {o.m[0], o.m[1], o.m[2], o.m[3], 0, 0};
            playerRel = placedBounds(d, o.ch, m0);
            playerW = (int)((playerRel.x1 - playerRel.x0) / 20);
            havePlayer = true;
        } else if (o.name.rfind("check", 0) == 0) {
            ck[std::stoi(o.name.substr(5))] = placedBounds(d, o.ch, o.m);
            cp[std::stoi(o.name.substr(5))] = {o.m[4], o.m[5]};
            if (o.name == "check1") { startX = o.m[4]; startY = o.m[5]; }
        } else if (o.name.size() > 1 && o.name[0] == 'c' && isdigit((unsigned char)o.name[1])) {
            cn[std::stoi(o.name.substr(1))] = placedBounds(d, o.ch, o.m);
        }
    }
    if (!havePlayer) throw std::runtime_error("level has no player");
    for (int i = 0; cn.count(i); i++) coins.push_back(cn[i]);
    for (int i = 1; ck.count(i); i++) { checks.push_back(ck[i]); checkPos.push_back(cp[i]); }
}

bool Level::wallsHitPx(int px, int py) const {
    for (const ShapeInst &si : walls) if (instHit(si, px, py)) return true;
    return false;
}
bool Level::wallsHitTw(long Tx, long Ty) const { return wallsHitPx(probeX(Tx), probeY(Ty)); }

// ---------------------------------------------------------------- enemy timeline
Level::EState Level::enemyState(int t) const {
    EState s; s.cf = 1;
    if (!enemyChar || D->isShape(enemyChar)) return s;
    const Sprite &cont = D->sprites.at(enemyChar);
    int tot = (int)cont.frames.size();
    auto kids = [&](int cf) { return cont.frames.at(cf - 1); };
    for (const PlaceObj &o : kids(1)) if (!D->isShape(o.ch)) s.child[o.depth] = 1;
    for (int k = 0; k < t; k++) {
        // enemies: gotoAndStop(1) at the last frame, else nextFrame
        s.cf = (s.cf == tot) ? 1 : s.cf + 1;
        std::map<int, int> nc;
        for (const PlaceObj &o : kids(s.cf)) {
            if (D->isShape(o.ch)) continue;
            int f = s.child.count(o.depth) ? s.child[o.depth] : 1;
            int ctot = (int)D->sprites.at(o.ch).frames.size();
            nc[o.depth] = (f == ctot) ? 1 : f + 1;      // for (pattern in enemies) step every child
        }
        s.child = nc;
    }
    return s;
}

void Level::enemyInstances(const EState &s, std::vector<std::pair<std::string, std::pair<int, DevM>>> &out) const {
    if (!enemyChar) return;
    DevM cm = compose(rootM, enemyMat);
    if (D->isShape(enemyChar)) { out.push_back({"s", {enemyChar, cm}}); return; }
    const Sprite &cont = D->sprites.at(enemyChar);
    for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
        DevM m = compose(cm, o.m);
        std::string key = std::to_string(o.depth);
        if (D->isShape(o.ch)) { out.push_back({key, {o.ch, m}}); continue; }
        auto it = s.child.find(o.depth);
        int f = it == s.child.end() ? 1 : it->second;
        const Sprite &sp = D->sprites.at(o.ch);
        std::function<void(const Sprite &, int, const DevM &, const std::string &)> rec =
            [&](const Sprite &spr, int fr, const DevM &M, const std::string &k) {
                for (const PlaceObj &q : spr.frames.at(fr - 1)) {
                    DevM mm = compose(M, q.m);
                    std::string kk = k + "/" + std::to_string(q.depth);
                    if (D->isShape(q.ch)) out.push_back({kk, {q.ch, mm}});
                    else rec(D->sprites.at(q.ch), 1, mm, kk);
                }
            };
        rec(sp, f, m, key);
    }
}

const std::vector<Edge> &Level::cachedEdges(int sh, const DevM &M) const {
    EKey k{sh, M.A, M.B, M.C, M.D, M.TX, M.TY};
    auto it = edgeCache.find(k);
    if (it != edgeCache.end()) return *it->second;
    auto v = std::make_shared<std::vector<Edge>>();
    shapeEdges(D->shapes.at(sh), M, *v);
    return *(edgeCache[k] = v);
}

EnemyFrame Level::enemyFrame(int t) const {
    EnemyFrame ef;
    // states 0..t, computed incrementally (enemyState(t) is the reference definition)
    while ((int)stateCache.size() <= t) {
        int n = (int)stateCache.size();
        if (n == 0) stateCache.push_back(enemyState(0));
        else {
            EState s = stateCache.back();
            if (enemyChar && !D->isShape(enemyChar)) {
                const Sprite &cont = D->sprites.at(enemyChar);
                int tot = (int)cont.frames.size();
                s.cf = (s.cf == tot) ? 1 : s.cf + 1;
                std::map<int, int> nc;
                for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
                    if (D->isShape(o.ch)) continue;
                    int f = s.child.count(o.depth) ? s.child[o.depth] : 1;
                    int ctot = (int)D->sprites.at(o.ch).frames.size();
                    nc[o.depth] = (f == ctot) ? 1 : f + 1;
                }
                s.child = nc;
            }
            stateCache.push_back(s);
        }
    }
    std::vector<std::pair<std::string, std::pair<int, DevM>>> cur, prev;
    enemyInstances(stateCache[t], cur);
    enemyInstances(stateCache[t > 0 ? t - 1 : 0], prev);
    std::map<std::string, std::pair<int, DevM>> pm(prev.begin(), prev.end());
    for (auto &c : cur) {
        auto it = pm.find(c.first);
        bool has = it != pm.end() && it->second.first == c.second.first;
        ShapeInst si; si.shape = c.second.first;
        if (has) si.edges = cachedEdges(si.shape, it->second.second);
        instBBox(D->shapes.at(si.shape), c.second.second, si.bx0, si.bx1, si.by0, si.by1);
        ef.inst.push_back(std::move(si));
    }
    return ef;
}

bool Level::enemiesHit(const EnemyFrame &f, int px, int py) {
    for (const ShapeInst &si : f.inst) if (instHit(si, px, py)) return true;
    return false;
}

}  // namespace whg
