"""Read a SWF straight from the binary (no FFDec): shapes with exact twip edges, sprite timelines, the main
timeline, and the AVM1 code of DoAction tags and clip events.  Produces the same structures as swfgeom.load
(which reads FFDec's swf2xml output), so the exporters work on either.

    shapes, sprites, main = load(path)
    shapes[id]  = {'edges', 'events', 'lw', 'ls', 'fills', 'bounds', 'tag'}
    sprites[id] = [(label, {depth: obj}), ...] per frame       obj: char, name, matrix, ratio, clip, actions
    main        = same for the root timeline; plus load(path).actions = {frame: [DoAction bytes]}
Clip events are kept per placed object as obj['events'] = [(flags, keycode, bytes)].
"""
import struct, zlib

try:
    import lzma
except ImportError:
    lzma = None


class Bits:
    def __init__(self, d, p=0):
        self.d, self.nb = d, p * 8

    def u(self, n):
        v = 0
        d, nb = self.d, self.nb
        for _ in range(n):
            v = (v << 1) | ((d[nb >> 3] >> (7 - (nb & 7))) & 1); nb += 1
        self.nb = nb
        return v

    def s(self, n):
        v = self.u(n)
        if n and v & (1 << (n - 1)): v -= 1 << n
        return v

    def align(self):
        self.nb = (self.nb + 7) & ~7
        return self.nb >> 3


def read_swf(path):
    d = open(path, 'rb').read()
    sig, ver = d[:3], d[3]
    if sig == b'CWS': body = zlib.decompress(d[8:])
    elif sig == b'ZWS':
        props, raw = d[12:17], d[17:]
        body = lzma.LZMADecompressor(lzma.FORMAT_RAW, filters=[lzma._decode_filter_properties(lzma.FILTER_LZMA1, props)]).decompress(raw)
    else: body = d[8:]
    return ver, body


def rect(b):
    n = b.u(5)
    return tuple(b.s(n) for _ in range(4))      # xmin xmax ymin ymax


def matrix(b):
    a = dd = 65536; bb = c = 0
    if b.u(1): n = b.u(5); a = b.s(n); dd = b.s(n)
    if b.u(1): n = b.u(5); bb = b.s(n); c = b.s(n)
    n = b.u(5); tx = b.s(n); ty = b.s(n)
    return (a, bb, c, dd, tx, ty)


def cxform(b, alpha):
    ha, hm = b.u(1), b.u(1); n = b.u(4)
    k = 4 if alpha else 3
    mul = [b.s(n) for _ in range(k)] if hm else None
    add = [b.s(n) for _ in range(k)] if ha else None
    return mul, add


def tags(body, p=0, end=None):
    end = len(body) if end is None else end
    while p < end:
        tc, = struct.unpack_from('<H', body, p); code, ln = tc >> 6, tc & 63; hl = 2
        if ln == 63: ln, = struct.unpack_from('<I', body, p + 2); hl = 6
        yield code, body[p + hl:p + hl + ln]
        p += hl + ln
        if code == 0: break


def cstr(d, p):
    e = d.index(b'\0', p)
    return d[p:e].decode('latin-1'), e + 1


# ------------------------------------------------------------------ shapes
def fillstyles(b, d, shapever):
    p = b.align()
    n = d[p]; p += 1
    if n == 0xFF and shapever >= 2: n, = struct.unpack_from('<H', d, p); p += 2
    out = []
    for _ in range(n):
        t = d[p]; p += 1
        if t == 0:
            if shapever >= 3: col = tuple(d[p:p + 4]); p += 4
            else: col = tuple(d[p:p + 3]); p += 3
            out.append(('SOLID', col[:3]))
        elif t in (0x10, 0x12, 0x13):
            bb = Bits(d, p); matrix(bb); p = bb.align()
            g = d[p]; p += 1; ng = g & 15
            p += ng * (1 + (4 if shapever >= 3 else 3))
            if t == 0x13: p += 2
            out.append(('GRADIENT', None))
        elif t in (0x40, 0x41, 0x42, 0x43):
            p += 2; bb = Bits(d, p); matrix(bb); p = bb.align()
            out.append(('BITMAP', None))
        else:
            raise ValueError('fill style %x' % t)
    b.nb = p * 8
    return out


def linestyles(b, d, shapever):
    p = b.align()
    n = d[p]; p += 1
    if n == 0xFF: n, = struct.unpack_from('<H', d, p); p += 2
    out = []
    for _ in range(n):
        w, = struct.unpack_from('<H', d, p); p += 2
        if shapever == 4:
            bb = Bits(d, p)
            sc = bb.u(2); join = bb.u(2); hasfill = bb.u(1); bb.u(1); bb.u(1); bb.u(1); bb.u(5); noclose = bb.u(1); ec = bb.u(2)
            p = bb.align()
            ml = 0
            if join == 2: ml, = struct.unpack_from('<H', d, p); p += 2
            if hasfill:
                bb = Bits(d, p); fillstyles_one(bb, d, 4); p = bb.nb >> 3
            else:
                p += 4
            out.append((w, (sc, ec, join, ml, noclose)))
        else:
            p += 4 if shapever >= 3 else 3
            out.append((w, (0, 0, 0, 0, 0)))
    b.nb = p * 8
    return out


def fillstyles_one(b, d, shapever):
    """one FILLSTYLE (inside a LINESTYLE2 with a fill)"""
    p = b.align()
    t = d[p]; p += 1
    if t == 0: p += 4
    elif t in (0x10, 0x12, 0x13):
        bb = Bits(d, p); matrix(bb); p = bb.align()
        g = d[p]; p += 1; p += (g & 15) * 5
        if t == 0x13: p += 2
    elif t in (0x40, 0x41, 0x42, 0x43):
        p += 2; bb = Bits(d, p); matrix(bb); p = bb.align()
    b.nb = p * 8


def parse_shape(code, d):
    ver = {2: 1, 22: 2, 32: 3, 83: 4}[code]
    sid, = struct.unpack_from('<H', d, 0)
    b = Bits(d, 2)
    bounds = rect(b)
    if ver == 4:
        b.align(); rect(b); b.u(5); b.u(1); b.u(1); b.u(1)
    fills = fillstyles(b, d, ver)
    lines = linestyles(b, d, ver)
    allfills, alllines = list(fills), list(lines)
    b.align()
    nfb, nlb = b.u(4), b.u(4)
    x = y = 0; f0 = f1 = ln = 0; base = lbase = 0
    edges, events = [], []
    while True:
        if b.u(1) == 0:   # non-edge
            fl = b.u(5)
            if fl == 0: break
            newst, stl, sf1, sf0, smv = fl >> 4 & 1, fl >> 3 & 1, fl >> 2 & 1, fl >> 1 & 1, fl & 1
            if smv:
                n = b.u(5); x = b.s(n); y = b.s(n)
            v0 = b.u(nfb) if sf0 else None
            v1 = b.u(nfb) if sf1 else None
            vl = b.u(nlb) if stl else None
            if newst:
                base = len(allfills); lbase = len(alllines)
                allfills += fillstyles(b, d, ver)
                alllines += linestyles(b, d, ver)
                nfb, nlb = b.u(4), b.u(4)
            if v0 is not None: f0 = v0 + base if v0 else 0
            if v1 is not None: f1 = v1 + base if v1 else 0
            if vl is not None: ln = vl + lbase if vl else 0
            events.append(('S', bool(smv or stl), ln))
        else:
            if b.u(1):    # straight
                n = b.u(4) + 2
                if b.u(1): dx = b.s(n); dy = b.s(n)
                elif b.u(1): dx = 0; dy = b.s(n)
                else: dx = b.s(n); dy = 0
                edges.append((f0, f1, ln, 'L', (x, y, x + dx, y + dy))); events.append(('E', len(edges) - 1))
                x += dx; y += dy
            else:
                n = b.u(4) + 2
                cx = x + b.s(n); cy = y + b.s(n); ax = cx + b.s(n); ay = cy + b.s(n)
                edges.append((f0, f1, ln, 'Q', (x, y, cx, cy, ax, ay))); events.append(('E', len(edges) - 1))
                x, y = ax, ay
    return sid, {'edges': edges, 'events': events, 'lw': [w for w, _ in alllines], 'ls': [s for _, s in alllines],
                 'fills': allfills, 'bounds': bounds, 'tag': 'DefineShape%s' % ('' if ver == 1 else ver)}


# ------------------------------------------------------------------ placement
def clip_events(d, p, ver):
    p += 2 + (4 if ver >= 6 else 2)
    res = []
    while p + 4 <= len(d):
        fl = struct.unpack_from('<I', d, p)[0] if ver >= 6 else struct.unpack_from('<H', d, p)[0]
        if fl == 0: break
        p += 4 if ver >= 6 else 2
        sz, = struct.unpack_from('<I', d, p); p += 4
        kc = 0
        if ver >= 6 and fl & 0x00020000: kc = d[p]; p += 1; sz -= 1
        res.append((fl, kc, d[p:p + sz])); p += sz
    return res

# clip event flag bits (as read little-endian UI32)
EV_LOAD, EV_ENTERFRAME, EV_UNLOAD, EV_KEYDOWN, EV_KEYUP = 0x01, 0x02, 0x04, 0x40, 0x80


def place(code, d, ver):
    o = {}
    if code == 4:          # PlaceObject
        ch, dep = struct.unpack_from('<HH', d, 0)
        b = Bits(d, 4)
        return dep, {'move': False, 'char': ch, 'matrix': matrix(b)}
    f = d[0]; p = 1
    f2 = 0
    if code == 70: f2 = d[1]; p = 2
    dep, = struct.unpack_from('<H', d, p); p += 2
    o['move'] = bool(f & 1)
    if code == 70 and (f2 & 0x08 or (f2 & 0x10 and f & 2)):
        _, p = cstr(d, p)
    if f & 0x02: o['char'], = struct.unpack_from('<H', d, p); p += 2
    if f & 0x04:
        b = Bits(d, p); o['matrix'] = matrix(b); p = b.align()
    if f & 0x08:
        b = Bits(d, p); o['cx'] = cxform(b, True); p = b.align()
    if f & 0x10: o['ratio'], = struct.unpack_from('<H', d, p); p += 2
    if f & 0x20: o['name'], p = cstr(d, p)
    if f & 0x40: o['clip'], = struct.unpack_from('<H', d, p); p += 2
    if code == 70:
        if f2 & 0x01:          # filter list: not needed, skip by giving up on clip actions after it
            o['filters'] = True
        if f2 & 0x02 and not f2 & 0x01: p += 1
        if f2 & 0x04 and not f2 & 0x01: p += 1
    if f & 0x80 and not o.get('filters'):
        o['events'] = clip_events(d, p, ver)
    return dep, o


def run_timeline(tag_iter, ver, actions=None, shapes=None, sprites=None):
    frames, dl, label, fr = [], {}, None, 0
    for code, d in tag_iter:
        if code in (4, 26, 70):
            dep, t = place(code, d, ver)
            if t['move'] and dep in dl:
                o = dict(dl[dep])
                if 'char' in t:
                    o = {'char': t['char'], 'name': dl[dep].get('name'), 'matrix': (65536, 0, 0, 65536, 0, 0), 'ratio': None,
                         'clipActions': False}
            else:
                o = {'char': t.get('char'), 'name': None, 'matrix': (65536, 0, 0, 65536, 0, 0), 'ratio': None, 'clipActions': False}
            if 'matrix' in t: o['matrix'] = t['matrix']
            if 'name' in t: o['name'] = t['name']
            if 'ratio' in t: o['ratio'] = t['ratio']
            if 'clip' in t: o['clip'] = t['clip']
            if 'events' in t: o['clipActions'] = True; o['events'] = t['events']
            dl[dep] = o
        elif code in (5, 28):
            dep, = struct.unpack_from('<H', d, 2 if code == 5 else 0)
            dl.pop(dep, None)
        elif code == 43:
            label = cstr(d, 0)[0]
        elif code == 12 and actions is not None:
            actions.setdefault(fr + 1, []).append(d)
        elif code == 1:
            frames.append((label, {k: dict(v) for k, v in dl.items()}))
            label = None; fr += 1
    return frames


class Swf(tuple):
    pass


def load(path):
    ver, body = read_swf(path)
    nb = body[0] >> 3; p = (5 + 4 * nb + 7) // 8 + 4
    shapes, sprites, init, actions, spactions, exports = {}, {}, {}, {}, {}, {}
    alltags = list(tags(body, p))
    for code, d in alltags:
        if code in (2, 22, 32, 83):
            sid, s = parse_shape(code, d); shapes[sid] = s
        elif code == 39:
            sid, nf = struct.unpack_from('<HH', d, 0)
            spactions[sid] = {}
            sprites[sid] = run_timeline(tags(d, 4), ver, spactions[sid])
        elif code == 59:
            sid, = struct.unpack_from('<H', d, 0); init[sid] = d[2:]
        elif code == 56:
            n, = struct.unpack_from('<H', d, 0); q = 2
            for _ in range(n):
                cid, = struct.unpack_from('<H', d, q); nm, q = cstr(d, q + 2); exports[cid] = nm
    main = run_timeline(iter(alltags), ver, actions)
    r = Swf((shapes, sprites, main))
    r.ver, r.actions, r.spactions, r.init, r.exports = ver, actions, spactions, init, exports
    return r
