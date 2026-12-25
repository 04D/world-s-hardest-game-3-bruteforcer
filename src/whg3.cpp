// whg3.cpp — World's Hardest Game 3 multi-room level simulator
#include "whg3.hpp"
#include <algorithm>
#include <cmath>
#include <cstring>
#include <functional>

namespace whg {

static void growBox3(ShapeInst &si) {
    for (const Edge &e : si.edges) {
        si.bx0 = std::min({si.bx0, e.x0, e.x1});
        si.bx1 = std::max({si.bx1, e.x0, e.x1});
        si.by0 = std::min(si.by0, e.y0);
        si.by1 = std::max(si.by1, e.y1);
    }
}

static ShapeInst mkInst3(const SwfData &D, int sh, const DevM &M) {
    ShapeInst si;
    si.shape = sh;
    const Shape &s = D.shapes.at(sh);
    shapeEdges(s, M, si.edges);
    instBBox(s, M, si.bx0, si.bx1, si.by0, si.by1);
    growBox3(si);
    return si;
}

static bool hitBox(const Box &a, const Box &b) {
    return a.x0 <= b.x1 && a.x1 >= b.x0 && a.y0 <= b.y1 && a.y1 >= b.y0;
}

static Box playerBoxAt(const Level3 &L, int px, int py) {
    long Tx = (long)px * 20, Ty = (long)py * 20;
    return {L.playerRel.x0 + Tx, L.playerRel.x1 + Tx, L.playerRel.y0 + Ty, L.playerRel.y1 + Ty};
}

// Compose two 16.16+twips SWF matrices (parent * child)
static void mulMat6(const int p[6], const int c[6], int out[6]) {
    auto m16 = [](int64_t a, int64_t b) -> int { return (int)((a * b + 0x8000) >> 16); };
    // Exact SWF float/fixed matrix composition matching placedBounds
    double pa = p[0] / 65536.0, pb = p[1] / 65536.0, pc = p[2] / 65536.0, pd = p[3] / 65536.0;
    double ca = c[0] / 65536.0, cb = c[1] / 65536.0, cc = c[2] / 65536.0, cd = c[3] / 65536.0;
    out[0] = (int)std::llround((pa * ca + pc * cb) * 65536.0);
    out[1] = (int)std::llround((pb * ca + pd * cb) * 65536.0);
    out[2] = (int)std::llround((pa * cc + pc * cd) * 65536.0);
    out[3] = (int)std::llround((pb * cc + pd * cd) * 65536.0);
    out[4] = p[4] + (int)std::llround(pa * c[4] + pc * c[5]);
    out[5] = p[5] + (int)std::llround(pb * c[4] + pd * c[5]);
    (void)m16;
}

static const PlaceObj *findChildNamed(const SwfData &D, int spId, const std::string &name) {
    if (D.isShape(spId)) return nullptr;
    const auto &fr = D.sprites.at(spId).frames.at(0);
    for (const auto &o : fr) if (o.name == name) return &o;
    return nullptr;
}

// ---------------------------------------------------------------- Room3 enemies
static bool animated3(const SwfData &D, int ch, std::map<int, bool> &memo) {
    auto it = memo.find(ch);
    if (it != memo.end()) return it->second;
    memo[ch] = false;
    const Sprite &s = D.sprites.at(ch);
    bool a = s.frames.size() > 1;
    for (const auto &fr : s.frames)
        for (const PlaceObj &p : fr)
            if (!a && !D.isShape(p.ch) && animated3(D, p.ch, memo)) a = true;
    return memo[ch] = a;
}

static void deepWalk3(const SwfData &D, int ch, int f, const std::string &prefix,
                      const std::map<std::string, int> *old, std::map<std::string, int> &out) {
    static thread_local const SwfData *memoFor = nullptr;
    static thread_local std::map<int, bool> memo;
    if (memoFor != &D) { memo.clear(); memoFor = &D; }
    for (const PlaceObj &p : D.sprites.at(ch).frames.at(f - 1)) {
        if (D.isShape(p.ch) || !animated3(D, p.ch, memo)) continue;
        std::string key = prefix + "/" + std::to_string(p.depth) + ":" + std::to_string(p.ch);
        int tot = (int)D.sprites.at(p.ch).frames.size(), nf = 1;
        if (old) {
            auto it = old->find(key);
            nf = it != old->end() ? (it->second == tot ? 1 : it->second + 1) : std::min(2, tot);
        }
        out[key] = nf;
        deepWalk3(D, p.ch, nf, key, old, out);
    }
}

static Level::EState stepRoomEnemyState(const SwfData &D, const Room3 &R, int t) {
    while ((int)R.stateCache.size() <= t) {
        Level::EState s;
        if (R.stateCache.empty()) {
            s.cf = 1;
            if (R.enemyChar && !D.isShape(R.enemyChar)) {
                for (const PlaceObj &o : D.sprites.at(R.enemyChar).frames.at(0)) {
                    if (!D.isShape(o.ch)) {
                        s.child[o.depth] = 1;
                        deepWalk3(D, o.ch, 1, std::to_string(o.depth), nullptr, s.deep);
                    }
                }
            }
        } else {
            const Level::EState &prev = R.stateCache.back();
            s = prev;
            if (R.enemyChar && !D.isShape(R.enemyChar)) {
                const Sprite &cont = D.sprites.at(R.enemyChar);
                int tot = (int)cont.frames.size();
                s.cf = (s.cf == tot) ? 1 : s.cf + 1;
                std::map<int, int> nc;
                std::map<std::string, int> nd;
                for (const PlaceObj &o : cont.frames.at(s.cf - 1)) {
                    if (D.isShape(o.ch)) continue;
                    int f = s.child.count(o.depth) ? s.child[o.depth] : 1;
                    int ctot = (int)D.sprites.at(o.ch).frames.size();
                    nc[o.depth] = (f == ctot) ? 1 : f + 1;
                    deepWalk3(D, o.ch, nc[o.depth], std::to_string(o.depth), &prev.deep, nd);
                }
                s.child = nc;
                s.deep = nd;
            }
        }
        R.stateCache.push_back(s);
    }
    return R.stateCache[t];
}

static void roomEnemyInstances(const SwfData &D, const Room3 &R, const DevM &rootM,
                               const Level::EState &s,
                               std::vector<std::pair<std::string, std::pair<int, DevM>>> &out) {
    if (!R.enemyChar) return;
    DevM em = compose(rootM, R.enemyMat);
    std::function<void(int, int, const DevM &, const std::string &)> rec =
        [&](int ch, int fr, const DevM &M, const std::string &path) {
            if (D.isShape(ch)) {
                out.push_back({path, {ch, M}});
                return;
            }
            const auto &f = D.sprites.at(ch).frames.at(fr - 1);
            for (const PlaceObj &o : f) {
                std::string p = path + "/" + std::to_string(o.depth) + ":" + std::to_string(o.ch);
                int cf = 1;
                if (!D.isShape(o.ch)) {
                    auto it = s.deep.find(p);
                    cf = it != s.deep.end() ? it->second : 1;
                }
                rec(o.ch, cf, compose(M, o.m), p);
            }
        };
    if (D.isShape(R.enemyChar)) {
        out.push_back({"0", {R.enemyChar, em}});
        return;
    }
    const auto &cont = D.sprites.at(R.enemyChar).frames.at(s.cf - 1);
    for (const PlaceObj &o : cont) {
        if (D.isShape(o.ch)) {
            out.push_back({std::to_string(o.depth), {o.ch, compose(em, o.m)}});
            continue;
        }
        int f = s.child.count(o.depth) ? s.child.at(o.depth) : 1;
        rec(o.ch, f, compose(em, o.m), std::to_string(o.depth));
    }
}

static const std::vector<Edge> &cachedRoomEdges(const SwfData &D, const Room3 &R, int q, int sh, const DevM &M) {
    Level::EKey k{sh, M.A, M.B, M.C, M.D, M.TX, M.TY};
    auto it = R.edgeCache.find({q, k});
    if (it != R.edgeCache.end()) return *it->second;
    auto ep = std::make_shared<std::vector<Edge>>();
    shapeEdges(D.shapes.at(sh), M, *ep);
    R.edgeCache[{q, k}] = ep;
    return *ep;
}

// ---------------------------------------------------------------- Level3::init
void Level3::init(const SwfData &d, int level, int W, int H) {
    D = &d;
    L = level;
    Quality save = g_q;
    for (int q = 0; q < 2; q++) {
        roots[q] = makeRoot(W, H, d.stageW, d.stageH, qualityModel(q).aa);
        useQuality(q);
        rootM[q] = roots[q].dev();
    }
    useQuality(1);

    int globalCoinOffset = 0;
    for (const auto &rmMeta : d.rooms3) {
        if (rmMeta.level != level) continue;
        Room3 rm;
        rm.id = rmMeta.id;
        rm.level = level;
        rm.col = rmMeta.col;
        rm.colNum = rmMeta.col[0] - 'A';
        rm.row = rmMeta.row;
        rm.label = rmMeta.label;

        const auto &objs = d.levels.at(rm.id);
        std::map<int, Box> cks;
        std::map<int, std::pair<int, int>> spns;

        for (const LevelObj &o : objs) {
            if (getenv("WHG3_OBJ_TRACE"))
                std::printf("  room %s%d obj '%s'\n", rm.col.c_str(), rm.row, o.name.c_str());
            if (o.name == "walls") {
                std::vector<ShapeInst> staticShapes;
                struct RawDoor { std::string name; int ch; int openFr; int m[6]; };
                std::vector<RawDoor> rawDoors;

                DevM M = compose(rootM[1], o.m);
                std::function<void(int, const DevM &)> recStatic = [&](int ch, const DevM &MM) {
                    if (d.isShape(ch)) { staticShapes.push_back(mkInst3(d, ch, MM)); return; }
                    for (const PlaceObj &c : d.sprites.at(ch).frames.at(0))
                        recStatic(c.ch, compose(MM, c.m));
                };

                if (d.isShape(o.ch)) {
                    recStatic(o.ch, M);
                } else {
                    for (const PlaceObj &c : d.sprites.at(o.ch).frames.at(0)) {
                        bool isDoor = (c.name == "gd") || (c.name.size() >= 2 && c.name[0] == 'd' && std::isdigit((unsigned char)c.name[1]));
                        if (isDoor) {
                            int openFr = 40;
                            for (const auto &drMeta : d.doors3) {
                                if (drMeta.roomId == rm.id && drMeta.name == c.name) {
                                    openFr = drMeta.openFrame;
                                    break;
                                }
                            }
                            RawDoor rd{c.name, c.ch, openFr, {}};
                            std::copy(c.m, c.m + 6, rd.m);
                            rawDoors.push_back(rd);
                        } else {
                            recStatic(c.ch, compose(M, c.m));
                        }
                    }
                }

                // Rasterize baseTiles[24][36]
                for (int r = 0; r < 24; r++) {
                    for (int c = 0; c < 36; c++) {
                        long Tx = c * 500 + 250, Ty = r * 500 + 250;
                        int px = 4 * (rint_((double)((float)Tx * roots[1].kx)) + roots[1].tx);
                        int py = 4 * (rint_((double)((float)Ty * roots[1].ky)) + roots[1].ty);
                        bool hit = false;
                        for (const ShapeInst &si : staticShapes) {
                            if (instHit(si, px, py)) { hit = true; break; }
                        }
                        rm.baseTiles[r][c] = hit ? 1 : 0;
                    }
                }

                // Rasterize each door's closedMask and openMask
                for (const auto &rd : rawDoors) {
                    Room3::Door3 dr;
                    dr.name = rd.name;
                    dr.openFrame = rd.openFr;
                    dr.keyIdx = (rd.name == "gd") ? -1 : std::stoi(rd.name.substr(1));
                    DevM dm = compose(M, rd.m);

                    auto rasterDoorFrame = [&](int frIdx, uint8_t mask[24][36]) {
                        struct DPart { int depth, clip; ShapeInst si; };
                        std::vector<DPart> parts;
                        if (d.isShape(rd.ch)) {
                            parts.push_back({1, 0, mkInst3(d, rd.ch, dm)});
                        } else {
                            const auto &sp = d.sprites.at(rd.ch);
                            int fi = std::min(std::max(0, frIdx - 1), (int)sp.frames.size() - 1);
                            std::function<void(int, const DevM &, int, int)> recD = [&](int ch, const DevM &MM, int dep, int clp) {
                                if (d.isShape(ch)) { parts.push_back({dep, clp, mkInst3(d, ch, MM)}); return; }
                                for (const PlaceObj &cc : d.sprites.at(ch).frames.at(0))
                                    recD(cc.ch, compose(MM, cc.m), dep, clp);
                            };
                            for (const PlaceObj &cc : sp.frames[fi]) {
                                if (cc.name == "close") continue;
                                recD(cc.ch, compose(dm, cc.m), cc.depth, cc.clip);
                            }
                        }
                        for (int r = 0; r < 24; r++) {
                            for (int c = 0; c < 36; c++) {
                                long Tx = c * 500 + 250, Ty = r * 500 + 250;
                                int px = 4 * (rint_((double)((float)Tx * roots[1].kx)) + roots[1].tx);
                                int py = 4 * (rint_((double)((float)Ty * roots[1].ky)) + roots[1].ty);
                                bool hit = false;
                                for (const auto &pt : parts) {
                                    if (pt.clip) continue;
                                    if (!instHit(pt.si, px, py)) continue;
                                    bool ok = true;
                                    for (const auto &m : parts)
                                        if (m.clip && m.depth < pt.depth && pt.depth <= m.clip && !instHit(m.si, px, py)) { ok = false; break; }
                                    if (ok) { hit = true; break; }
                                }
                                mask[r][c] = hit ? 1 : 0;
                            }
                        }
                    };
                    rasterDoorFrame(1, dr.closedMask);
                    rasterDoorFrame(rd.openFr, dr.openMask);
                    rm.doors.push_back(dr);
                }
            } else if (o.name == "enemies") {
                rm.enemyChar = o.ch;
                std::copy(o.m, o.m + 6, rm.enemyMat);
            } else if (o.name == "player") {
                int m0[6] = {o.m[0], o.m[1], o.m[2], o.m[3], 0, 0};
                playerRel = placedBounds(d, o.ch, m0);
                dxProbe = (long)std::llround((playerRel.x1 - playerRel.x0) / 2.5);
                dyProbe = (long)std::llround((playerRel.y1 - playerRel.y0) / 2.5);
            } else if (o.name == "coins" && !d.isShape(o.ch)) {
                std::map<int, Room3::Coin3> cmap;
                for (const PlaceObj &c : d.sprites.at(o.ch).frames.at(0)) {
                    if (c.name.size() >= 2 && c.name[0] == 'c' && std::isdigit((unsigned char)c.name[1])) {
                        int ci = std::stoi(c.name.substr(1));
                        int cm[6]; mulMat6(o.m, c.m, cm);
                        Room3::Coin3 co;
                        co.localIdx = ci;
                        co.outer = placedBounds(d, c.ch, cm);
                        if (const PlaceObj *h = findChildNamed(d, c.ch, "hit")) {
                            int hm[6]; mulMat6(cm, h->m, hm);
                            co.hit = placedBounds(d, h->ch, hm);
                        } else {
                            co.hit = co.outer;
                        }
                        cmap[ci] = co;
                    }
                }
                for (auto &kv : cmap) {
                    kv.second.globalIdx = globalCoinOffset++;
                    rm.coins.push_back(kv.second);
                }
            } else if (o.name == "keys" && !d.isShape(o.ch)) {
                for (const PlaceObj &k : d.sprites.at(o.ch).frames.at(0)) {
                    if (k.name.size() >= 2 && k.name[0] == 'k' && std::isdigit((unsigned char)k.name[1])) {
                        int ki = std::stoi(k.name.substr(1));
                        int km[6]; mulMat6(o.m, k.m, km);
                        Room3::Key3 ky;
                        ky.keyIdx = ki;
                        ky.outer = placedBounds(d, k.ch, km);
                        if (const PlaceObj *h = findChildNamed(d, k.ch, "hit")) {
                            int hm[6]; mulMat6(km, h->m, hm);
                            ky.hit = placedBounds(d, h->ch, hm);
                        } else {
                            ky.hit = ky.outer;
                        }
                        rm.keys.push_back(ky);
                    }
                }
            } else if (o.name.size() >= 2 && o.name[0] == 'c' && std::isdigit((unsigned char)o.name[1])) {
                int ci = std::stoi(o.name.substr(1));
                Box b = placedBounds(d, o.ch, o.m);
                cks[ci] = b;
                int px = (int)std::floor(b.x0 / 20.0 + (b.x1 - b.x0) / 40.0 + 1.0);
                int py = (int)std::floor(b.y0 / 20.0 + (b.y1 - b.y0) / 40.0 + 1.0);
                if (px >= 877 - 10) px -= 6;
                else if (px <= 24 + 10) px += 5;
                spns[ci] = {px, py};
            }
        }
        for (int i = 0; cks.count(i); i++) {
            rm.checks.push_back(cks[i]);
            rm.spawns.push_back(spns[i]);
        }

        int idx = (int)rooms.size();
        coordToRoom[{rm.colNum, rm.row}] = idx;
        rooms.push_back(std::move(rm));
    }

    totalCoins = globalCoinOffset;

    // Start, Finish, Keys, Entrances
    auto st = d.starts3.at(level);
    startRoom = findRoom(st.first, st.second);

    auto fn = d.finishes3.at(level);
    finishRoom = findRoom(fn.col, fn.row);
    finishCheck = fn.check;
    if (fn.check2 >= 0) {
        finishRoom2 = findRoom(fn.col2, fn.row2);
        finishCheck2 = fn.check2;
    }

    auto kdIt = d.keys3.find(level);
    if (kdIt != d.keys3.end()) {
        totalKeys = (int)kdIt->second.size();
        for (const auto &k : kdIt->second) {
            keyDefs.push_back({k.idx, findRoom(k.keyCol, k.keyRow), findRoom(k.doorCol, k.doorRow)});
        }
    }

    for (const auto &e : d.entrances3) {
        if (e.level == level) {
            entrances.push_back({findRoom(e.fromCol, e.fromRow), e.fromCheck, findRoom(e.toCol, e.toRow), e.toCheck});
        }
    }

    g_q = save;
}

int Level3::findRoom(const std::string &col, int row) const {
    return findRoom(col[0] - 'A', row);
}

int Level3::findRoom(int colNum, int row) const {
    auto it = coordToRoom.find({colNum, row});
    return it != coordToRoom.end() ? it->second : -1;
}

void Level3::buildWallTiles(int roomIdx, uint32_t keyMask, bool allCoins, uint8_t out[24][36]) const {
    const Room3 &R = rooms[roomIdx];
    std::memcpy(out, R.baseTiles, sizeof(R.baseTiles));
    for (const auto &dr : R.doors) {
        bool open = (dr.keyIdx >= 0) ? ((keyMask >> dr.keyIdx) & 1u) : allCoins;
        const auto &m = open ? dr.openMask : dr.closedMask;
        for (int r = 0; r < 24; r++)
            for (int c = 0; c < 36; c++)
                out[r][c] |= m[r][c];
    }
}

bool Level3::enemyHit(int roomIdx, int q, int t, int px, int py) const {
    const Room3 &R = rooms[roomIdx];
    if (!R.enemyChar) return false;

    // Positions repeat heavily across beam states; the hit depends only on the room,
    // quality, enemy frame and position, so memoize it. Clear in bulk to bound memory.
    uint64_t key = ((uint64_t)(uint32_t)t << 41) | ((uint64_t)(q & 1) << 40) |
                   ((uint64_t)(uint32_t)px << 20) | (uint64_t)(uint32_t)py;
    auto hcIt = R.enemyHitCache.find(key);
    if (hcIt != R.enemyHitCache.end()) return hcIt->second != 0;
    if (R.enemyHitCache.size() > 2000000) R.enemyHitCache.clear();

    Quality save = g_q;
    useQuality(q);

    auto efIt = R.enemyFrameCache.find({q, t});
    if (efIt == R.enemyFrameCache.end()) {
        if (R.enemyFrameCache.size() > 256) R.enemyFrameCache.clear();
        Level::EState prev = stepRoomEnemyState(*D, R, t > 0 ? t - 1 : 0);
        Level::EState cur = stepRoomEnemyState(*D, R, t);
        std::vector<std::pair<std::string, std::pair<int, DevM>>> pinst, cinst;
        roomEnemyInstances(*D, R, rootM[q], prev, pinst);
        roomEnemyInstances(*D, R, rootM[q], cur, cinst);

        std::map<std::string, std::pair<int, DevM>> pmap;
        for (const auto &p : pinst) pmap[p.first] = p.second;

        std::vector<ShapeInst> inst;
        inst.reserve(cinst.size());
        for (const auto &c : cinst) {
            ShapeInst si;
            si.shape = c.second.first;
            auto it = pmap.find(c.first);
            if (it != pmap.end() && it->second.first == c.second.first)
                si.edges = cachedRoomEdges(*D, R, q, it->second.first, it->second.second);
            else
                si.edges = cachedRoomEdges(*D, R, q, c.second.first, c.second.second);
            taGateBox(D->shapes.at(c.second.first), c.second.second, q, si.bx0, si.bx1, si.by0, si.by1);
            inst.push_back(std::move(si));
        }
        efIt = R.enemyFrameCache.emplace(std::make_pair(q, t), std::move(inst)).first;
    }
    const std::vector<ShapeInst> &inst = efIt->second;

    const Root &rt = roots[q];
    const Quality Q = qualityModel(q);
    auto prX = [&](long T) { return Q.aa * (rint_((double)((float)T * rt.kx)) + rt.tx); };
    auto prY = [&](long T) { return Q.aa * (rint_((double)((float)T * rt.ky)) + rt.ty); };

    long Tx = (long)px * 20, Ty = (long)py * 20;
    const long dxs[9] = {0, dxProbe, -dxProbe, 0, 0, dxProbe, -dxProbe, dxProbe, -dxProbe};
    const long dys[9] = {0, 0, 0, -dyProbe, dyProbe, dyProbe, dyProbe, -dyProbe, -dyProbe};
    bool hit = false;
    for (int i = 0; i < 9; i++) {
        int wx = prX(Tx + dxs[i]), wy = prY(Ty + dys[i]);
        for (const ShapeInst &si : inst) {
            if (instHit(si, wx, wy)) { hit = true; break; }
        }
        if (hit) break;
    }
    R.enemyHitCache[key] = hit ? 1 : 0;
    g_q = save;
    return hit;
}

// ---------------------------------------------------------------- WHG3 Movement (exact port of con_7.as)
static inline int clampTileR(int r) { return r < 0 ? 0 : (r >= 24 ? 23 : r); }
static inline int clampTileC(int c) { return c < 0 ? 0 : (c >= 36 ? 35 : c); }
static inline int tileAt(const uint8_t w[24][36], int r, int c) {
    return w[clampTileR(r)][clampTileC(c)];
}

struct Bounds3 {
    int pT, pB, pR, pL;
    int pTps, pBps, pRps, pLps;
    int pTms, pBms, pRms, pLms;
    int pTms2, pBms2, pRms2, pLms2;
    bool aT, aB, aR, aL, aTR, aTL, aBR, aBL;
};

int g_wallBiasX = 0, g_wallBiasY = 0;
int g_roomEnemyStart = 1;
int g_noEnemyHits = 0;
int g_ableNormal = 0;
int g_noKeyCutscene = 1;
void setNoKeyCutscene3(int v) { g_noKeyCutscene = v; }
void setAbleNormal3(int v) { g_ableNormal = v; }
void setNoEnemyHits3(int v) { g_noEnemyHits = v; }
void setRoomEnemyStart3(int v) { g_roomEnemyStart = v; }
void setWallBias3(int b) { g_wallBiasX = g_wallBiasY = b; }
void setWallBiasXY3(int x, int y) { g_wallBiasX = x; g_wallBiasY = y; }

static void computeAbleMove(const uint8_t w[24][36], int px, int py, Bounds3 &b) {
    // speed = 4, playerSizeWalls = 25, tileSize = 25
    // Note: floor((y - 12.5 + 4 - 1) / 25) = floor((2*y - 19) / 50)
    auto flDiv = [](int num, int den) -> int {
        int q = num / den;
        int r = num % den;
        if (r != 0 && ((r < 0) != (den < 0))) q--;
        return q;
    };
    b.pT    = flDiv(2 * py - 19 + g_wallBiasY, 50);
    b.pB    = flDiv(2 * py + 17 + g_wallBiasY, 50);
    b.pR    = flDiv(2 * px + 17 + g_wallBiasX, 50);
    b.pL    = flDiv(2 * px - 19 + g_wallBiasX, 50);
    b.pTps  = flDiv(2 * py - 27 + g_wallBiasY, 50);
    b.pBps  = flDiv(2 * py + 25 + g_wallBiasY, 50);
    b.pRps  = flDiv(2 * px + 25 + g_wallBiasX, 50);
    b.pLps  = flDiv(2 * px - 27 + g_wallBiasX, 50);
    b.pTms  = flDiv(2 * py - 11 + g_wallBiasY, 50);
    b.pBms  = flDiv(2 * py + 9,  50);
    b.pRms  = flDiv(2 * px + 9,  50);
    b.pLms  = flDiv(2 * px - 11 + g_wallBiasX, 50);
    b.pTms2 = flDiv(2 * py + 13 + g_wallBiasY, 50);
    b.pBms2 = flDiv(2 * py - 15 + g_wallBiasY, 50);
    b.pRms2 = flDiv(2 * px - 15 + g_wallBiasX, 50);
    b.pLms2 = flDiv(2 * px + 13 + g_wallBiasX, 50);

    if (g_ableNormal) {
        b.aT  = tileAt(w, b.pT, b.pR) == 0 && tileAt(w, b.pT, b.pL) == 0;
        b.aB  = tileAt(w, b.pB, b.pR) == 0 && tileAt(w, b.pB, b.pL) == 0;
        b.aR  = tileAt(w, b.pT, b.pR) == 0 && tileAt(w, b.pB, b.pR) == 0;
        b.aL  = tileAt(w, b.pT, b.pL) == 0 && tileAt(w, b.pB, b.pL) == 0;
    } else {
        b.aT  = tileAt(w, b.pTps, b.pR)   == 0 && tileAt(w, b.pTps, b.pL)   == 0;
        b.aB  = tileAt(w, b.pBps, b.pR)   == 0 && tileAt(w, b.pBps, b.pL)   == 0;
        b.aR  = tileAt(w, b.pT,   b.pRps) == 0 && tileAt(w, b.pB,   b.pRps) == 0;
        b.aL  = tileAt(w, b.pT,   b.pLps) == 0 && tileAt(w, b.pB,   b.pLps) == 0;
    }
    b.aTR = tileAt(w, b.pTps, b.pRps) == 0 && tileAt(w, b.pTps, b.pLms) == 0 && tileAt(w, b.pBms, b.pRps) == 0;
    b.aTL = tileAt(w, b.pTps, b.pRms) == 0 && tileAt(w, b.pTps, b.pLps) == 0 && tileAt(w, b.pBms, b.pLps) == 0;
    b.aBR = tileAt(w, b.pBps, b.pRps) == 0 && tileAt(w, b.pBps, b.pLms) == 0 && tileAt(w, b.pTms, b.pRps) == 0;
    b.aBL = tileAt(w, b.pBps, b.pRms) == 0 && tileAt(w, b.pBps, b.pLps) == 0 && tileAt(w, b.pTms, b.pLps) == 0;
}

void movePlayer3(const uint8_t w[24][36], int input, int &px, int &py,
                 bool &jTR, bool &jTL, bool &jBR, bool &jBL) {
    // 0:none, 1:U, 2:D, 3:L, 4:R, 5:UR, 6:UL, 7:DR, 8:DL
    bool kU = (input == 1 || input == 5 || input == 6);
    bool kD = (input == 2 || input == 7 || input == 8);
    bool kL = (input == 3 || input == 6 || input == 8);
    bool kR = (input == 4 || input == 5 || input == 7);

    constexpr int speed = 4;
    Bounds3 b{};
    computeAbleMove(w, px, py, b);

    auto doDiag = [&](int sx, int sy, bool &aDiag, bool &aOppDiag, bool &aVert, bool &aHoriz,
                      bool &jThis, bool &jO1, bool &jO2, bool &jO3,
                      int (Bounds3::*pVert), int (Bounds3::*pHorizA), int (Bounds3::*pHorizB)) {
        (void)aOppDiag;
        jThis = !aOppDiag;
        jO1 = jO2 = jO3 = false;
        py += sy * (speed - 1);
        px += sx * (speed - 1);
        computeAbleMove(w, px, py, b);
        while (!aDiag) {
            py -= sy;
            px -= sx;
            computeAbleMove(w, px, py, b);
        }
        bool skip = false;
        py += sy;
        computeAbleMove(w, px, py, b);
        if (aVert) skip = true;
        px += sx;
        computeAbleMove(w, px, py, b);
        if (aHoriz) skip = true;
        if (!skip) {
            if (!aDiag && aVert) {
                py += sy * speed;
                computeAbleMove(w, px, py, b);
                while (!aVert) { py -= sy; computeAbleMove(w, px, py, b); }
            } else if (!aDiag && aHoriz) {
                px += sx * speed;
                computeAbleMove(w, px, py, b);
                while (!aHoriz) { px -= sx; computeAbleMove(w, px, py, b); }
            }
        }
        if (tileAt(w, b.*pVert, b.*pHorizA) == 1) {
            while (tileAt(w, b.*pVert, b.*pHorizA) == 1) { px -= sx; computeAbleMove(w, px, py, b); }
            px += sx;
        } else if (tileAt(w, b.*pVert, b.*pHorizB) == 1) {
            while (tileAt(w, b.*pVert, b.*pHorizB) == 1) { px += sx; computeAbleMove(w, px, py, b); }
            px -= sx;
        }
    };

    if (kU && kR && b.aTR && !jBL) {
        doDiag(+1, -1, b.aTR, b.aTL, b.aT, b.aR, jTR, jTL, jBR, jBL, &Bounds3::pT, &Bounds3::pRps, &Bounds3::pLps);
    } else if (kU && kL && b.aTL && !jBR) {
        doDiag(-1, -1, b.aTL, b.aTR, b.aT, b.aL, jTL, jTR, jBR, jBL, &Bounds3::pT, &Bounds3::pLps, &Bounds3::pRps);
    } else if (kD && kR && b.aBR && !jTL) {
        doDiag(+1, +1, b.aBR, b.aBL, b.aB, b.aR, jBR, jTR, jTL, jBL, &Bounds3::pB, &Bounds3::pRps, &Bounds3::pLps);
    } else if (kD && kL && b.aBL && !jTR) {
        doDiag(-1, +1, b.aBL, b.aBR, b.aB, b.aL, jBL, jTR, jTL, jBR, &Bounds3::pB, &Bounds3::pLps, &Bounds3::pRps);
    } else if (kU && b.aT) {
        jTR = jTL = jBR = jBL = false;
        py -= speed;
        computeAbleMove(w, px, py, b);
        while (!b.aT) { py++; computeAbleMove(w, px, py, b); }
        if (tileAt(w, b.pTps, b.pRps) == 1 && tileAt(w, b.pTps, b.pRms) == 0 && tileAt(w, b.pTms, b.pLps) == 0) {
            px -= speed; computeAbleMove(w, px, py, b);
        } else if (tileAt(w, b.pTps, b.pLps) == 1 && tileAt(w, b.pTps, b.pLms) == 0 && tileAt(w, b.pTms, b.pRps) == 0) {
            px += speed; computeAbleMove(w, px, py, b);
        }
    } else if (kD && b.aB) {
        jTR = jTL = jBR = jBL = false;
        py += speed;
        computeAbleMove(w, px, py, b);
        while (!b.aB) { py--; computeAbleMove(w, px, py, b); }
        if (tileAt(w, b.pBps, b.pRps) == 1 && tileAt(w, b.pBps, b.pRms) == 0 && tileAt(w, b.pBms, b.pLps) == 0) {
            px -= speed; computeAbleMove(w, px, py, b);
        } else if (tileAt(w, b.pBps, b.pLps) == 1 && tileAt(w, b.pBps, b.pLms) == 0 && tileAt(w, b.pBms, b.pRps) == 0) {
            px += speed; computeAbleMove(w, px, py, b);
        }
    } else if (kR && b.aR) {
        jTR = jTL = jBR = jBL = false;
        px += speed;
        computeAbleMove(w, px, py, b);
        while (!b.aR) { px--; computeAbleMove(w, px, py, b); }
        if (tileAt(w, b.pTps, b.pRps) == 1 && tileAt(w, b.pTms, b.pRps) == 0 && tileAt(w, b.pBps, b.pLms) == 0) {
            py += speed; computeAbleMove(w, px, py, b);
        } else if (tileAt(w, b.pBps, b.pRps) == 1 && tileAt(w, b.pBms, b.pRps) == 0 && tileAt(w, b.pTps, b.pLms) == 0) {
            py -= speed; computeAbleMove(w, px, py, b);
        }
    } else if (kL && b.aL) {
        jTR = jTL = jBR = jBL = false;
        px -= speed;
        computeAbleMove(w, px, py, b);
        while (!b.aL) { px++; computeAbleMove(w, px, py, b); }
        if (tileAt(w, b.pTps, b.pLps) == 1 && tileAt(w, b.pTms, b.pLps) == 0 && tileAt(w, b.pBps, b.pRms) == 0) {
            py += speed; computeAbleMove(w, px, py, b);
        } else if (tileAt(w, b.pBps, b.pLps) == 1 && tileAt(w, b.pBms, b.pLps) == 0 && tileAt(w, b.pTps, b.pRms) == 0) {
            py -= speed; computeAbleMove(w, px, py, b);
        }
    } else if (kU) {
        jTR = jTL = jBR = jBL = false;
        if (tileAt(w, b.pTps, b.pRps) == 1 && tileAt(w, b.pTps, b.pRms2) == 0) px -= speed;
        else if (tileAt(w, b.pTps, b.pLps) == 1 && tileAt(w, b.pTps, b.pLms2) == 0) px += speed;
    } else if (kD) {
        jTR = jTL = jBR = jBL = false;
        if (tileAt(w, b.pBps, b.pRps) == 1 && tileAt(w, b.pBps, b.pRms2) == 0) px -= speed;
        else if (tileAt(w, b.pBps, b.pLps) == 1 && tileAt(w, b.pBps, b.pLms2) == 0) px += speed;
    } else if (kR) {
        jTR = jTL = jBR = jBL = false;
        if (tileAt(w, b.pTps, b.pRps) == 1 && tileAt(w, b.pTms2, b.pRps) == 0) py += speed;
        else if (tileAt(w, b.pBps, b.pRps) == 1 && tileAt(w, b.pBms2, b.pRps) == 0) py -= speed;
    } else if (kL) {
        jTR = jTL = jBR = jBL = false;
        if (tileAt(w, b.pTps, b.pLps) == 1 && tileAt(w, b.pTms2, b.pLps) == 0) py += speed;
        else if (tileAt(w, b.pBps, b.pLps) == 1 && tileAt(w, b.pBms2, b.pLps) == 0) py -= speed;
    } else {
        jTR = jTL = jBR = jBL = false;
    }
}

void initState3(const Level3 &L, State3 &s) {
    s = State3{};
    s.room = L.startRoom;
    s.curCheckRoom = L.startRoom;
    s.curCheckIdx = 0;
    s.px = L.rooms[s.room].spawns[0].first;
    s.py = L.rooms[s.room].spawns[0].second;
    nudgeArrival(L, s);
    s.moveReady = true;
    s.enemyFrame = g_roomEnemyStart;
}

// Room edges are wall tiles in the map. A transition places the player on the
// opposite edge, which can leave the whole player box inside the border wall.
// Walk toward the room centre until at least one move is possible.
void nudgeArrival(const Level3 &L, State3 &s) {
    int ox = s.px, oy = s.py;
    uint8_t wt[24][36];
    L.buildWallTiles(s.room, s.keysCollected, s.coinCount == L.totalCoins, wt);
    const int cx = 450, cy = 300;
    Bounds3 b;
    auto canEnter = [&]() {
        bool vert = (s.py < cy) ? b.aB : (s.py > cy ? b.aT : (b.aT || b.aB));
        bool horiz = (s.px < cx) ? b.aR : (s.px > cx ? b.aL : (b.aL || b.aR));
        return vert || horiz;
    };
    computeAbleMove(wt, s.px, s.py, b);
    if (canEnter()) return;
    int dx = (cx > s.px) ? 1 : -1;
    int dy = (cy > s.py) ? 1 : -1;
    for (int step = 0; step < 400; step++) {
        if (s.px != cx) s.px += dx;
        if (s.py != cy) s.py += dy;
        computeAbleMove(wt, s.px, s.py, b);
        if (canEnter()) break;
    }
    if (getenv("WHG3_NUDGE_TRACE"))
        std::printf("  nudge room=%d (%d,%d) -> (%d,%d)\n", s.room, ox, oy, s.px, s.py);
}

void stepState3(const Level3 &L, State3 &s, int input, int q, bool allowDeaths, bool openGoldDoor) {
    if (s.won) return;

    // 1. Movement (allowed during normal play and during pre-cut invincible window)
    if (s.moveReady) {
        uint8_t wt[24][36];
        L.buildWallTiles(s.room, s.keysCollected, openGoldDoor || s.coinCount == L.totalCoins, wt);
        movePlayer3(wt, input, s.px, s.py, s.jTR, s.jTL, s.jBR, s.jBL);
    }

    // 2. Enemy hit test (blocked by invincibility / cutscene freeze / respawn fade)
    bool canHit = s.moveReady && s.doorCutTimer == 0 && s.invincibleLeft == 0 && !g_noEnemyHits;
    if (canHit) {
        if (L.enemyHit(s.room, q, s.enemyFrame, s.px, s.py)) {
            s.deaths++;
            if (!allowDeaths) {
                s.moveReady = false;
                s.deathFade = 20;
                return;
            }
            s.moveReady = false;
            s.deathFade = 19; // alpha = 0.95 -> 0 in 20 frames
        }
    }

    // 3. Door open cutscene timers.
    // WHG3 startDoorOpenCut sets invincible and timer=70 immediately (player can still move for 10 frames).
    // At timer==60 (total-10) it switches to the door room and freezes movement; at <=0 it restores.
    if (s.invincibleLeft > 0) s.invincibleLeft--;
    if (s.preCutLeft > 0) {
        // Enemies keep animating during the 10 movable invincible frames before the freeze.
        s.preCutLeft--;
        s.enemyFrame++;
        if (s.preCutLeft == 0) {
            // Cutscene freeze begins (camera switch / door animation). Player becomes non-movable.
            s.moveReady = false;
            s.doorCutTimer = 60;
        }
    } else if (s.doorCutTimer > 0) {
        s.doorCutTimer--;
        if (s.doorCutTimer == 0) {
            s.moveReady = true;
        }
    } else {
        s.enemyFrame++;
    }

    // 4. Coins
    if (s.moveReady && s.doorCutTimer == 0) {
        const Room3 &R = L.rooms[s.room];
        Box pb = playerBoxAt(L, s.px, s.py);
        for (const auto &co : R.coins) {
            if (!s.hasCoin(co.globalIdx) && hitBox(co.hit, pb)) {
                s.setCoin(co.globalIdx);
                bool onCheck = false;
                for (const auto &ck : R.checks) {
                    if (hitBox(pb, ck)) { onCheck = true; break; }
                }
                if (onCheck) {
                    s.coinsBanked[co.globalIdx >> 6] |= (1ULL << (co.globalIdx & 63));
                    s.bankedCoinCount++;
                } else {
                    s.justGotItem = true;
                }
                if (s.coinCount == L.totalCoins && !onCheck) {
                    // Last coin: the gold-door animation is the same cutscene type as a
                    // remote key clip -- 10 movable invincible frames, then 60 frozen.
                    // Banking the last coin on a checkpoint cancels it.
                    s.invincibleLeft = 70;
                    s.preCutLeft = 10;
                }
            }
        }
    }

    // 5. Keys
    if (s.moveReady && s.doorCutTimer == 0) {
        const Room3 &R = L.rooms[s.room];
        Box pb = playerBoxAt(L, s.px, s.py);
        for (const auto &ky : R.keys) {
            if (!((s.keysCollected >> ky.keyIdx) & 1u) && hitBox(ky.hit, pb)) {
                s.keysCollected |= (1u << ky.keyIdx);
                bool onCheck = false;
                for (const auto &ck : R.checks) {
                    if (hitBox(pb, ck)) { onCheck = true; break; }
                }
                if (!onCheck) s.justGotItem = true;
                if (!g_noKeyCutscene && !onCheck && L.keyDefs[ky.keyIdx].doorRoom != s.room) {
                    // Remote door cutscene: 10 movable invincible frames, then 60 frozen.
                    // Collecting the key while standing on a checkpoint cancels it.
                    s.invincibleLeft = 70;
                    s.preCutLeft = 10;
                }
            }
        }
    }

    // 6. Death fade & respawn
    if (!s.moveReady && s.doorCutTimer == 0 && s.deathFade > 0) {
        s.deathFade--;
        if (s.deathFade == 0) {
            s.justDied = true;
            if (s.room != s.curCheckRoom) {
                s.room = s.curCheckRoom;
                s.enemyFrame = g_roomEnemyStart;
            }
            std::memcpy(s.coinsCollected, s.coinsBanked, sizeof(s.coinsCollected));
            s.coinCount = s.bankedCoinCount;
            s.keysCollected = s.keysBanked;
            s.px = L.rooms[s.room].spawns[s.curCheckIdx].first;
            s.py = L.rooms[s.room].spawns[s.curCheckIdx].second;
            nudgeArrival(L, s);
            s.moveReady = true;
            s.justGotItem = false;
            s.invincibleLeft = 0;
            s.preCutLeft = 0;
            s.jTR = s.jTL = s.jBR = s.jBL = false;
        }
    }

    // 7. Checkpoints, finish, room transitions
    if (s.moveReady) {
        const Room3 &R = L.rooms[s.room];
        Box pb = playerBoxAt(L, s.px, s.py);

        auto loc = [&]() -> int {
            if (s.px < 24) return 1;       // left
            if (s.px > 877) return 2;      // right
            if (s.py < 61) return 3;       // top
            if (s.py > 539) return 4;      // bottom
            return 0;                      // middle
        };

        for (int ci = 0; ci < (int)R.checks.size(); ci++) {
            if (!hitBox(pb, R.checks[ci])) continue;
            if (L.finishRoom2 >= 0 && s.room == L.finishRoom2 && ci == L.finishCheck2) {
                s.won = true;
                return;
            }
            if (s.justGotItem) {
                s.justGotItem = false;
                s.curCheckRoom = s.room;
                s.curCheckIdx = ci;
                std::memcpy(s.coinsBanked, s.coinsCollected, sizeof(s.coinsCollected));
                s.bankedCoinCount = s.coinCount;
                s.keysBanked = s.keysCollected;
            } else if (s.room == L.finishRoom && ci == L.finishCheck) {
                s.won = true;
                return;
            } else if (s.justDied) {
                s.justDied = false;
                s.curCheckRoom = s.room;
                s.curCheckIdx = ci;
                std::memcpy(s.coinsBanked, s.coinsCollected, sizeof(s.coinsCollected));
                s.bankedCoinCount = s.coinCount;
                s.keysBanked = s.keysCollected;
            } else if (s.justSwitchedMapWithCheck) {
                s.justSwitchedMapWithCheck = false;
                s.curCheckRoom = s.room;
                s.curCheckIdx = ci;
                std::memcpy(s.coinsBanked, s.coinsCollected, sizeof(s.coinsCollected));
                s.bankedCoinCount = s.coinCount;
                s.keysBanked = s.keysCollected;
            } else if (s.curCheckRoom != s.room || s.curCheckIdx != ci) {
                s.justGotItem = false;
                s.curCheckRoom = s.room;
                s.curCheckIdx = ci;
                std::memcpy(s.coinsBanked, s.coinsCollected, sizeof(s.coinsCollected));
                s.bankedCoinCount = s.coinCount;
                s.keysBanked = s.keysCollected;
            } else if (loc() != 0) {
                // switchMap(ci, true)
                for (const auto &e : L.entrances) {
                    if (e.fromRoom == s.room && e.fromCheck == ci) {
                        s.justSwitchedMapWithCheck = true;
                        s.room = e.toRoom;
                        s.curCheckRoom = e.toRoom;
                        s.curCheckIdx = e.toCheck;
                        s.enemyFrame = g_roomEnemyStart;
                        int l = loc();
                        if (l == 3) s.py = 539;
                        else if (l == 4) s.py = 61;
                        else if (l == 1) s.px = 877;
                        else if (l == 2) s.px = 24;
                        nudgeArrival(L, s);
                        return;
                    }
                }
            }
        }
        int l = loc();
        if (l != 0) {
            int nr = R.row, nc = R.colNum;
            if (l == 3) { nr--; s.py = 539; }
            else if (l == 4) { nr++; s.py = 61; }
            else if (l == 1) { nc--; s.px = 877; }
            else if (l == 2) { nc++; s.px = 24; }
            int nextRoom = L.findRoom(nc, nr);
            if (nextRoom >= 0) {
                s.room = nextRoom;
                s.enemyFrame = g_roomEnemyStart;
                nudgeArrival(L, s);
            }
        }
    }
}

} // namespace whg
