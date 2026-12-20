"""Tiny ActionScript 2 bytecode assembler and SWF frame-1 patcher (no FFDec needed).

Assembler: build a list of ops with the helper methods, labels for jumps, then .bytes().
Patcher:   insert a DoAction tag right before the first ShowFrame of an SWF (after the game's own frame-1 code).
"""
import struct, zlib


class Asm:
    def __init__(self):
        self.ops = []          # (kind, payload)
        self.n = 0

    # ---- raw actions
    def act(self, code, payload=b''):
        self.ops.append(('a', (code, payload)))
        return self

    def push(self, *vals):
        out = b''
        for v in vals:
            if v is None:
                out += b'\x02'
            elif isinstance(v, bool):
                out += b'\x05' + (b'\x01' if v else b'\x00')
            elif isinstance(v, int):
                out += b'\x07' + struct.pack('<i', v)
            elif isinstance(v, float):
                d = struct.pack('<d', v)
                out += b'\x06' + d[4:] + d[:4]          # SWF doubles: high dword first
            elif isinstance(v, str):
                out += b'\x00' + v.encode('latin-1') + b'\x00'
            else:
                raise TypeError(v)
        return self.act(0x96, out)

    def label(self, name):
        self.ops.append(('l', name)); return self

    def jump(self, name):
        self.ops.append(('j', (0x99, name))); return self

    def jif(self, name):                      # pops condition, jumps if true
        self.ops.append(('j', (0x9D, name))); return self

    def func(self, params, body, name=''):   # DefineFunction (v1), body is an Asm
        bb = body.bytes()
        p = name.encode() + b'\x00' + struct.pack('<H', len(params))
        for x in params:
            p += x.encode() + b'\x00'
        p += struct.pack('<H', len(bb))
        self.act(0x9B, p)
        self.ops.append(('r', bb))
        return self

    # ---- common ops
    def getv(self, n): return self.push(n).act(0x1C)
    def setv(self): return self.act(0x1D)              # stack: name, value
    def local(self): return self.act(0x3C)             # stack: name, value
    def getm(self): return self.act(0x4E)              # stack: obj, name
    def setm(self): return self.act(0x4F)              # stack: obj, name, value
    def pop(self): return self.act(0x17)
    def add(self): return self.act(0x47)
    def sub(self): return self.act(0x0B)
    def mul(self): return self.act(0x0C)
    def div(self): return self.act(0x0D)
    def lt(self): return self.act(0x48)
    def gt(self): return self.act(0x67)
    def eq(self): return self.act(0x49)
    def not_(self): return self.act(0x12)
    def ret(self): return self.act(0x3E)

    def root(self, name):                              # push _root[name]
        return self.getv('_root').push(name).getm()

    def callm(self, nargs):                            # stack: args(rev)..., nargs, obj, name
        return self.act(0x52)

    # ---- assemble
    def bytes(self):
        # first pass: sizes
        def size(op):
            k, p = op
            if k == 'a':
                code, pl = p
                return 1 if code < 0x80 else 3 + len(pl)
            if k == 'j':
                return 5
            if k == 'r':
                return len(p)
            return 0
        pos, labels = 0, {}
        for op in self.ops:
            if op[0] == 'l':
                labels[op[1]] = pos
            pos += size(op)
        out, pos = b'', 0
        for op in self.ops:
            k, p = op
            pos += size(op)
            if k == 'a':
                code, pl = p
                out += bytes([code]) if code < 0x80 else bytes([code]) + struct.pack('<H', len(pl)) + pl
            elif k == 'j':
                code, name = p
                out += bytes([code]) + struct.pack('<Hh', 2, labels[name] - pos)
            elif k == 'r':
                out += p
        return out


def read_swf(path):
    d = open(path, 'rb').read()
    sig, ver = d[:3], d[3]
    if sig == b'CWS':
        body = zlib.decompress(d[8:])
    elif sig == b'FWS':
        body = d[8:]
    else:
        raise ValueError('unsupported SWF ' + repr(sig))
    return ver, body


def write_swf(path, ver, body):
    full = 8 + len(body)
    open(path, 'wb').write(b'CWS' + bytes([ver]) + struct.pack('<I', full) + zlib.compress(body, 9))


def tags(body):
    nbits = body[0] >> 3
    rect = (5 + 4 * nbits + 7) // 8
    p = rect + 4                      # frame rate, frame count
    hdr = body[:p]
    out = []
    while p < len(body):
        tc, = struct.unpack('<H', body[p:p + 2])
        code, ln = tc >> 6, tc & 63
        hl = 2
        if ln == 63:
            ln, = struct.unpack('<I', body[p + 2:p + 6]); hl = 6
        out.append((code, body[p:p + hl + ln]))
        p += hl + ln
        if code == 0:
            break
    return hdr, out


def mk_tag(code, data):
    return struct.pack('<HI', (code << 6) | 63, len(data)) + data


def patch_frame1(src, dst, actions):
    ver, body = read_swf(src)
    hdr, tg = tags(body)
    out = hdr
    done = False
    for code, raw in tg:
        if code == 1 and not done:    # ShowFrame
            out += mk_tag(12, actions + b'\x00')
            done = True
        out += raw
    write_swf(dst, ver, out)
