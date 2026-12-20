// whg2.cpp — see whg2.hpp
#include "whg2.hpp"
#include <functional>
#include <cstdlib>
#include <cmath>

namespace whg {
int g_gateOff[4] = {0, 0, 0, 0};
GateHook g_gateHook;

Quality qualityModel(int q) {
    Quality Q;
    if (q == 0) {          // LOW: fitted to projector captures (whole-pixel edges, no stroke hinting, min stroke 4)
        Q.aa = 1; Q.minW = 1; Q.crossT = 4; Q.splitT = 256; Q.hint = 0;
    }
    return Q;
}
void useQuality(int q) { g_q = qualityModel(q); }

// hitTest's bounding-box gate covers the edges as built (a hinted stroke can reach past shapeBounds; measured on L15 at 700x500)
static void growBox(ShapeInst &si) {
    for (const Edge &e : si.edges) {
        si.bx0 = std::min({si.bx0, e.x0, e.x1}); si.bx1 = std::max({si.bx1, e.x0, e.x1});
        si.by0 = std::min(si.by0, e.y0); si.by1 = std::max(si.by1, e.y1);
    }
}
static ShapeInst mkInst(const SwfData &D, int sh, const DevM &M) {
    ShapeInst si; si.shape = sh;
    const Shape &s = D.shapes.at(sh);
    shapeEdges(s, M, si.edges);
    instBBox(s, M, si.bx0, si.bx1, si.by0, si.by1);
    growBox(si);
    return si;
}

void Level2::init(const SwfData &d, int level, int W, int H) {
    D = &d; L = level;
    Quality save = g_q;
    for (int q = 0; q < 2; q++) roots[q] = makeRoot(W, H, d.stageW, d.stageH, qualityModel(q).aa);
    root = roots[1];
    const auto &objs = d.levels.at(level);
    std::map<int, Box> cn, ck, ky; std::map<int, std::pair<long, long>> cp; std::map<int, std::string> kname;
    bool havePlayer = false;
    for (int q = 0; q < 2; q++) {
        useQuality(q); rootM[q] = roots[q].dev();
    }
    for (const LevelObj &o : objs) {
        if (o.name == "walls") {
            // doors: named children of the walls sprite; everything else is static
            std::map<int, std::string> doorAt;
            if (!d.isShape(o.ch))
                for (const PlaceObj &c : d.sprites.at(o.ch).frames.at(0))
                    if (c.name.rfind("door", 0) == 0) doorAt[c.depth] = c.name;
            for (int q = 0; q < 2; q++) {
                useQuality(q);
                DevM M = compose(rootM[q], o.m);
                std::function<void(int, const DevM &)> rec = [&](int ch, const DevM &MM) {
                    if (d.isShape(ch)) { walls[q].push_back(mkInst(d, ch, MM)); return; }
                    for (const PlaceObj &c : d.sprites.at(ch).frames.at(0)) rec(c.ch, compose(MM, c.m));
                };
                if (d.isShape(o.ch)) rec(o.ch, M);
                else
                    for (const PlaceObj &c : d.sprites.at(o.ch).frames.at(0)) {
                        if (doorAt.count(c.depth)) {
                            if (q == 0) { Door dr; dr.name = c.name; dr.ch = c.ch; dr.nframes = (int)d.sprites.at(c.ch).frames.size(); doors.push_back(dr); }
                            Door *dr = nullptr;
                            for (auto &x : doors) if (x.name == c.name) dr = &x;
                            dr->M[q] = compose(M, c.m);
                            const Sprite &ds = d.sprites.at(c.ch);
                            dr->fr[q].resize(ds.frames.size());
                            for (size_t f = 0; f < ds.frames.size(); f++)
                                for (const PlaceObj &e : ds.frames[f]) {
                                    std::function<void(int, const DevM &, int)> r2 = [&](int ch, const DevM &MM, int key) {
                                        if (d.isShape(ch)) { dr->fr[q][f].push_back({key, e.depth, e.clip, mkInst(d, ch, MM)}); return; }
                                        for (const PlaceObj &g2 : d.sprites.at(ch).frames.at(0)) r2(g2.ch, compose(MM, g2.m), key * 64 + g2.depth);
                                    };
                                    r2(e.ch, compose(dr->M[q], e.m), e.depth);
                                }
                        } else rec(c.ch, compose(M, c.m));
                    }
            }
        } else if (o.name == "enemies") {
            enemyChar = o.ch; std::copy(o.m, o.m + 6, enemyMat);
        } else if (o.name == "player") {
            int m0[6] = {o.m[0], o.m[1], o.m[2], o.m[3], 0, 0};
            playerRel = placedBounds(d, o.ch, m0);
            halfW = (playerRel.x1 - playerRel.x0) / 2; halfH = (playerRel.y1 - playerRel.y0) / 2;
            havePlayer = true;
        } else if (o.name.rfind("check", 0) == 0) {
            int i = std::stoi(o.name.substr(5));
            ck[i] = placedBounds(d, o.ch, o.m); cp[i] = {o.m[4], o.m[5]};
        } else if (o.name.rfind("key", 0) == 0) {
            int i = std::stoi(o.name.substr(3));
            ky[i] = placedBounds(d, o.ch, o.m); kname[i] = o.name;
        } else if (o.name.size() > 1 && o.name[0] == 'c' && isdigit((unsigned char)o.name[1])) {
            cn[std::stoi(o.name.substr(1))] = placedBounds(d, o.ch, o.m);
        }
    }
    g_q = save;
    if (!havePlayer) throw std::runtime_error("level has no player");
    for (int i = 0; cn.count(i); i++) coins.push_back(cn[i]);
    auto ct = d.coinType.find(level);
    for (size_t i = 0; i < coins.size(); i++) coinType.push_back(ct != d.coinType.end() && i < ct->second.size() ? ct->second[i] : 'R');
    for (int i = 1; ck.count(i); i++) { checks.push_back(ck[i]); checkPos.push_back(cp[i]); }
    auto chkIndex = [&](const std::string &n) { return std::stoi(n.substr(5)) - 1; };
    finish = (int)checks.size() - 1;
    auto fi = d.finishCheck.find(level);
    if (fi != d.finishCheck.end()) finish = chkIndex(fi->second);
    ruleFrom.assign(checks.size(), 0);
    auto cr = d.checkRules.find(level);
    if (cr != d.checkRules.end())
        for (auto &r : cr->second) {
            int t = chkIndex(r.first);
            for (auto &f : r.second) ruleFrom.at(t) |= 1u << chkIndex(f);
        }
    for (auto &k : ky) {
        keys.push_back(k.second);
        int di = -1;
        auto kd = d.keyDoor.find(level);
        if (kd != d.keyDoor.end())
            for (auto &p : kd->second)
                if (p.first == kname[k.first])
                    for (size_t j = 0; j < doors.size(); j++) if (doors[j].name == p.second) di = (int)j;
        keyDoor.push_back(di);
    }
}

int Level2::probeX(int q, long T) const { Quality Q = qualityModel(q); return Q.aa * (rint_((double)((float)T * roots[q].kx)) + roots[q].tx) + Q.probeOff; }
int Level2::probeY(int q, long T) const { Quality Q = qualityModel(q); return Q.aa * (rint_((double)((float)T * roots[q].ky)) + roots[q].ty) + Q.probeOff; }

bool Level2::wallHitPx(int q, int px, int py, const uint8_t *doorPrev, const uint8_t *doorCur) const {
    (void)doorPrev;   // WHG2 hit tests see the current geometry (measured), so only the current door frame matters
    for (const ShapeInst &si : walls[q]) if (instHit(si, px, py)) return true;
    for (size_t i = 0; i < doors.size(); i++) {
        if (doorHitPx(q, (int)i, doorCur ? doorCur[i] : 1, px, py)) return true;
    }
    return false;
}
bool Level2::staticHitPx(int q, int px, int py) const {
    for (const ShapeInst &si : walls[q]) if (instHit(si, px, py)) return true;
    return false;
}
bool Level2::doorHitPx(int q, int door, int frame, int px, int py) const {
    // masks (clipDepth) are not hit themselves; an object under a mask counts only inside the mask
    const auto &parts = doors[door].fr[q][frame - 1];
    for (const auto &c : parts) {
        if (c.clip) continue;
        if (!instHit(c.si, px, py)) continue;
        bool ok = true;
        for (const auto &m : parts)
            if (m.clip && m.depth < c.depth && c.depth <= m.clip && !instHit(m.si, px, py)) { ok = false; break; }
        if (ok) return true;
    }
    return false;
}
Box Level2::doorBox(int door) const {
    // device bounding boxes (HIGH) back to stage twips, generously rounded outwards
    long x0 = 1L << 30, x1 = -(1L << 30), y0 = 1L << 30, y1 = -(1L << 30);
    const Root &R = roots[1];
    for (const auto &f : doors[door].fr[1])
        for (const auto &cc : f) {
            const auto &c = std::make_pair(0, cc.si);
            x0 = std::min(x0, (long)std::floor((c.second.bx0 / 4.0 - R.tx) / R.kx) - 40);
            x1 = std::max(x1, (long)std::ceil((c.second.bx1 / 4.0 - R.tx) / R.kx) + 40);
            y0 = std::min(y0, (long)std::floor((c.second.by0 / 4.0 - R.ty) / R.ky) - 40);
            y1 = std::max(y1, (long)std::ceil((c.second.by1 / 4.0 - R.ty) / R.ky) + 40);
        }
    return {x0, x1, y0, y1};
}
bool Level2::wallHit(int q, long Tx, long Ty, const uint8_t *doorPrev, const uint8_t *doorCur) const {
    Quality save = g_q; useQuality(q);
    bool r = wallHitPx(q, probeX(q, Tx), probeY(q, Ty), doorPrev, doorCur);
    g_q = save;
    return r;
}

// ---------------------------------------------------------------- enemies
// Sprites nested below the container's children play on their own (WHG 2.1 has tweens inside tweens): each
// one advances a frame per frame and loops; one that appears (a new depth/character under its parent) starts on
// frame g_deepNew. The container and its direct children step as the TAS mod's enemiesFrameNext does.
int g_deepNew = getenv("WHG_DEEPNEW") ? atoi(getenv("WHG_DEEPNEW")) : 2;
// does a sprite (or anything under it) have more than one frame? only those need a frame counter
static bool animated(const SwfData &D, int ch, std::map<int, bool> &memo) {
    auto it = memo.find(ch);
    if (it != memo.end()) return it->second;
    memo[ch] = false;
    const Sprite &s = D.sprites.at(ch);
    bool a = s.frames.size() > 1;
    for (const auto &fr : s.frames) for (const PlaceObj &p : fr) if (!a && !D.isShape(p.ch) && animated(D, p.ch, memo)) a = true;
    return memo[ch] = a;
}
static void deepWalk(const SwfData &D, int ch, int f, const std::string &prefix, const std::map<std::string, int> *old,
                     std::map<std::string, int> &out) {
    static thread_local const SwfData *memoFor = nullptr; static thread_local std::map<int, bool> memo;
    if (memoFor != &D) { memo.clear(); memoFor = &D; }
    for (const PlaceObj &p : D.sprites.at(ch).frames.at(f - 1)) {
        if (D.isShape(p.ch) || !animated(D, p.ch, memo)) continue;
        std::string key = prefix + "/" + std::to_string(p.depth) + ":" + std::to_string(p.ch);
        int tot = (int)D.sprites.at(p.ch).frames.size(), nf = 1;
        if (old) {
            auto it = old->find(key);
            nf = it != old->end() ? (it->second == tot ? 1 : it->second + 1) : std::min(g_deepNew, tot);
        }
        out[key] = nf;
        deepWalk(D, p.ch, nf, key, old, out);
    }
}
Level::EState Level2::enemyState(int t) const {
    while ((int)stateCache.size() <= t) {
        Level::EState s;
        if (stateCache.empty()) {
            s.cf = 1;
            if (enemyChar && !D->isShape(enemyChar))
                for (const PlaceObj &o : D->sprites.at(enemyChar).frames.at(0))
                    if (!D->isShape(o.ch)) { s.child[o.depth] = 1; deepWalk(*D, o.ch, 1, std::to_string(o.depth), nullptr, s.deep); }
        } else {
            const Level::EState &prev = stateCache.back();
            s = prev;
            if (enemyChar && !D->isShape(enemyChar)) {
                const Sprite &cont = D->sprites.at(enemyChar);
                int tot = (int)cont.frames.size();
                s.cf = (s.cf == tot) ? 1 : s.cf + 1;
                std::map<int, int> nc;
                std::map<std::string, int> nd;
                for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
                    if (D->isShape(o.ch)) continue;
                    int f = s.child.count(o.depth) ? s.child[o.depth] : 1;
                    int ctot = (int)D->sprites.at(o.ch).frames.size();
                    nc[o.depth] = (f == ctot) ? 1 : f + 1;
                    deepWalk(*D, o.ch, nc[o.depth], std::to_string(o.depth), &prev.deep, nd);
                }
                s.child = nc; s.deep = nd;
            }
        }
        stateCache.push_back(s);
    }
    return stateCache[t];
}

static int g_concat = getenv("WHG_CONCAT") ? atoi(getenv("WHG_CONCAT")) : 0;   // experiment
static DevM composeM(const DevM &p, const DevM &l) {
    DevM m;
    m.A = p.A * l.A + p.C * l.B; m.B = p.B * l.A + p.D * l.B;
    m.C = p.A * l.C + p.C * l.D; m.D = p.B * l.C + p.D * l.D;
    m.TX = p.TX + rint_((double)(p.A * (float)l.TX + p.C * (float)l.TY));
    m.TY = p.TY + rint_((double)(p.B * (float)l.TX + p.D * (float)l.TY));
    return m;
}
void Level2::enemyInstances(int q, const Level::EState &s, std::vector<std::pair<std::string, std::pair<int, DevM>>> &out) const {
    if (g_concat == 2) {   // experiment: fixed-point (16.16, integer twips) concatenation of the local chain, then the root
        Quality save = g_q; useQuality(q);
        struct FM { long long a, b, c, d, tx, ty; };
        auto fmul = [](long long x, long long y) { return (x * y + 0x8000) >> 16; };
        auto cat = [&](const FM &p, const int *l) {
            FM m; m.a = fmul(p.a, l[0]) + fmul(p.c, l[1]); m.b = fmul(p.b, l[0]) + fmul(p.d, l[1]);
            m.c = fmul(p.a, l[2]) + fmul(p.c, l[3]); m.d = fmul(p.b, l[2]) + fmul(p.d, l[3]);
            m.tx = p.tx + fmul(p.a, l[4]) + fmul(p.c, l[5]); m.ty = p.ty + fmul(p.b, l[4]) + fmul(p.d, l[5]);
            return m;
        };
        FM I{65536, 0, 0, 65536, 0, 0};
        FM E = cat(I, enemyMat);
        const Sprite &cont = D->sprites.at(enemyChar);
        auto emit = [&](const std::string &k, int sh, const FM &m) {
            int lm[6] = {(int)m.a, (int)m.b, (int)m.c, (int)m.d, (int)m.tx, (int)m.ty};
            out.push_back({k, {sh, compose(rootM[q], lm)}});
        };
        std::function<void(const Sprite &, int, const FM &, const std::string &, const std::string &)> rec =
            [&](const Sprite &spr, int fr, const FM &M, const std::string &k, const std::string &dk) {
                for (const PlaceObj &p : spr.frames.at(fr - 1)) {
                    FM mm = cat(M, p.m);
                    std::string kk = k + "/" + std::to_string(p.depth);
                    if (D->isShape(p.ch)) { emit(kk, p.ch, mm); continue; }
                    std::string dd = dk + "/" + std::to_string(p.depth) + ":" + std::to_string(p.ch);
                    auto it = s.deep.find(dd);
                    rec(D->sprites.at(p.ch), it == s.deep.end() ? 1 : it->second, mm, kk, dd);
                }
            };
        for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
            FM m = cat(E, o.m);
            std::string key = std::to_string(o.depth);
            if (D->isShape(o.ch)) { emit(key, o.ch, m); continue; }
            auto it = s.child.find(o.depth);
            rec(D->sprites.at(o.ch), it == s.child.end() ? 1 : it->second, m, key, key);
        }
        g_q = save;
        return;
    }
    if (g_concat == 1) {   // concatenate in stage twips (integer twip translation per level), then the root
        std::vector<std::pair<std::string, std::pair<int, DevM>>> o2;
        Quality save = g_q; useQuality(q);
        DevM R = rootM[q];
        DevM I; I.A = I.D = 1; I.B = I.C = 0; I.TX = I.TY = 0;
        g_q.aa = 4;
        // build the chain with the root replaced by the identity (twips)
        Level2 &self = const_cast<Level2 &>(*this);
        DevM keep = self.rootM[q]; self.rootM[q] = I;
        g_concat = 0; enemyInstances(q, s, o2); g_concat = 1;
        self.rootM[q] = keep;
        g_q = save;
        for (auto &x : o2) out.push_back({x.first, {x.second.first, composeM(R, x.second.second)}});
        return;
    }
    if (!enemyChar) return;
    Quality save = g_q; useQuality(q);
    DevM cm = compose(rootM[q], enemyMat);
    if (D->isShape(enemyChar)) { out.push_back({"s", {enemyChar, cm}}); g_q = save; return; }
    const Sprite &cont = D->sprites.at(enemyChar);
    // k: instance key (depth path, used to match an instance with its last-drawn edges); dk: deep-state key
    std::function<void(const Sprite &, int, const DevM &, const std::string &, const std::string &)> rec =
        [&](const Sprite &spr, int fr, const DevM &M, const std::string &k, const std::string &dk) {
            for (const PlaceObj &p : spr.frames.at(fr - 1)) {
                DevM mm = compose(M, p.m);
                std::string kk = k + "/" + std::to_string(p.depth);
                if (D->isShape(p.ch)) { out.push_back({kk, {p.ch, mm}}); continue; }
                std::string dd = dk + "/" + std::to_string(p.depth) + ":" + std::to_string(p.ch);
                auto it = s.deep.find(dd);
                rec(D->sprites.at(p.ch), it == s.deep.end() ? 1 : it->second, mm, kk, dd);
            }
        };
    for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
        DevM m = compose(cm, o.m);
        std::string key = std::to_string(o.depth);
        if (D->isShape(o.ch)) { out.push_back({key, {o.ch, m}}); continue; }
        auto it = s.child.find(o.depth);
        rec(D->sprites.at(o.ch), it == s.child.end() ? 1 : it->second, m, key, key);
    }
    g_q = save;
}

const std::vector<Edge> &Level2::cachedEdges(int q, int sh, const DevM &M) const {
    std::pair<int, Level::EKey> k{q, Level::EKey{sh, M.A, M.B, M.C, M.D, M.TX, M.TY}};
    auto it = edgeCache.find(k);
    if (it != edgeCache.end()) return *it->second;
    Quality save = g_q; useQuality(q);
    auto v = std::make_shared<std::vector<Edge>>();
    shapeEdges(D->shapes.at(sh), M, *v);
    g_q = save;
    return *(edgeCache[k] = v);
}

// hitTest's bounding-box gate (shape device bounds, fp.exe 0x004b4bd0), computed with the current matrix:
//  1. the shape's edge bounds (path box: shape bounds less half the widest line) through the matrix (0x004c33b0:
//     exact box of the 4 transformed corners, point transform 0x004c30d0);
//  2. stroke margin m = shape bounds - edge bounds (twips); if the matrix has a rotation/skew term (b or c != 0,
//     and not a pure 90-degree swap: 0x004c2b50) Flash allows for a rotated stroke box: m = m * 142 / 100 (~sqrt 2);
//  3. pad = (len(2m) + 1) / 2 with len(n) = |M (n, n)| / sqrt 2 (0x004c35f0: vector transform 0x004c3270 rounded to
//     integers, float32 length rounded, * 0xB505 / 65536 rounded, at least 1), added on every side;
//  4. SWF >= 9: xmax and ymax grow by (aa + 1) / 2 (1 at LOW, 2 at HIGH).
// Measured against the projector before the exact padding: 0 mismatches on unrotated and constant-angle enemies;
// the x1.42 margin is what rotating (orbiting) enemies need.
static int fxLen(const DevM &M, int n) {   // 0x004c35f0, float matrix path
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
void taGateBox(const Shape &sh, const DevM &M, int q, int &x0, int &x1, int &y0, int &y1) {
    int lw = 0;
    for (int w : sh.lw) lw = std::max(lw, w);
    Shape eb = sh;
    eb.bx0 += lw / 2; eb.bx1 -= lw / 2; eb.by0 += lw / 2; eb.by1 -= lw / 2;
    instBBox(eb, M, x0, x1, y0, y1);
    Quality Q = qualityModel(q);
    int m = lw / 2;
    bool rot = (M.B != 0 || M.C != 0) && (M.A != 0 || M.D != 0);
    if (rot) m = m * 142 / 100;
    int pd = (fxLen(M, 2 * m) + 1) / 2;
    int ex = (Q.aa + 1) / 2;
    x0 -= pd; y0 -= pd; x1 += pd + ex; y1 += pd + ex;
}

EnemyFrame Level2::enemyFrame(int q, int t) const {
    EnemyFrame ef;
    std::vector<std::pair<std::string, std::pair<int, DevM>>> cur, prev;
    enemyInstances(q, enemyState(t), cur);
    enemyInstances(q, enemyState(t > 0 ? t - 1 : 0), prev);
    std::map<std::string, std::pair<int, DevM>> pm(prev.begin(), prev.end());
    for (auto &c : cur) {
        auto it = pm.find(c.first);
        bool has = it != pm.end() && it->second.first == c.second.first;
        ShapeInst si; si.shape = c.second.first;
        if (has) si.edges = cachedEdges(q, si.shape, it->second.second);
        taGateBox(D->shapes.at(si.shape), c.second.second, q, si.bx0, si.bx1, si.by0, si.by1);
        if (g_gateHook) g_gateHook(*this, q, si, has ? &it->second.second : nullptr, c.second.second);
        si.bx0 += g_gateOff[0]; si.bx1 += g_gateOff[1]; si.by0 += g_gateOff[2]; si.by1 += g_gateOff[3];
        ef.inst.push_back(std::move(si)); ef.key.push_back(c.first);
    }
    return ef;
}
EnemyFrame Level2::enemyFrameFresh(int q, int t) const {
    EnemyFrame ef;
    std::vector<std::pair<std::string, std::pair<int, DevM>>> cur;
    enemyInstances(q, enemyState(t), cur);
    for (auto &c : cur) {
        ShapeInst si; si.shape = c.second.first;
        si.edges = cachedEdges(q, si.shape, c.second.second);
        instBBox(D->shapes.at(si.shape), c.second.second, si.bx0, si.bx1, si.by0, si.by1);
        growBox(si);
        ef.inst.push_back(std::move(si));
    }
    return ef;
}

}  // namespace whg
