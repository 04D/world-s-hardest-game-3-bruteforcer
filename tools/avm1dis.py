"""Minimal SWF + AVM1 (ActionScript 1/2) disassembler: walks all tags (also inside sprites), disassembles
DoAction, DoInitAction, clip actions and button actions, and prints readable lines.
usage: avm1dis.py file.swf > out.txt
"""
import struct, sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from as2 import read_swf

NAMES = {0x04:'nextFrame',0x05:'prevFrame',0x06:'play',0x07:'stop',0x08:'toggleQuality',0x09:'stopSounds',
 0x0A:'add',0x0B:'subtract',0x0C:'multiply',0x0D:'divide',0x0E:'equals',0x0F:'less',0x10:'and',0x11:'or',0x12:'not',
 0x13:'stringEquals',0x14:'stringLength',0x15:'stringExtract',0x17:'pop',0x18:'toInteger',0x1C:'getVariable',
 0x1D:'setVariable',0x20:'setTarget2',0x21:'stringAdd',0x22:'getProperty',0x23:'setProperty',0x24:'cloneSprite',
 0x25:'removeSprite',0x26:'trace',0x27:'startDrag',0x28:'endDrag',0x29:'stringLess',0x2A:'throw',0x2B:'castOp',
 0x2C:'implementsOp',0x30:'randomNumber',0x31:'mbStringLength',0x32:'charToAscii',0x33:'asciiToChar',0x34:'getTime',
 0x35:'mbStringExtract',0x36:'mbCharToAscii',0x37:'mbAsciiToChar',0x3A:'delete',0x3B:'delete2',0x3C:'defineLocal',
 0x3D:'callFunction',0x3E:'return',0x3F:'modulo',0x40:'newObject',0x41:'defineLocal2',0x42:'initArray',
 0x43:'initObject',0x44:'typeOf',0x45:'targetPath',0x46:'enumerate',0x47:'add2',0x48:'less2',0x49:'equals2',
 0x4A:'toNumber',0x4B:'toString',0x4C:'pushDuplicate',0x4D:'stackSwap',0x4E:'getMember',0x4F:'setMember',
 0x50:'increment',0x51:'decrement',0x52:'callMethod',0x53:'newMethod',0x54:'instanceOf',0x55:'enumerate2',
 0x60:'bitAnd',0x61:'bitOr',0x62:'bitXor',0x63:'bitLShift',0x64:'bitRShift',0x65:'bitURShift',0x66:'strictEquals',
 0x67:'greater',0x68:'stringGreater',0x69:'extends',
 0x81:'gotoFrame',0x83:'getURL',0x87:'storeRegister',0x88:'constantPool',0x8A:'waitForFrame',0x8B:'setTarget',
 0x8C:'goToLabel',0x8D:'waitForFrame2',0x8E:'defineFunction2',0x8F:'try',0x94:'with',0x96:'push',0x99:'jump',
 0x9A:'getURL2',0x9B:'defineFunction',0x9D:'if',0x9E:'call',0x9F:'gotoFrame2'}
PROPS = ['_x','_y','_xscale','_yscale','_currentframe','_totalframes','_alpha','_visible','_width','_height',
 '_rotation','_target','_framesloaded','_name','_droptarget','_url','_highquality','_focusrect','_soundbuftime',
 '_quality','_xmouse','_ymouse']

def cstr(b, p):
    e = b.index(b'\x00', p)
    return b[p:e].decode('latin-1'), e + 1

def dis(code, out, indent='', pool=None):
    pool = pool if pool is not None else []
    p = 0
    while p < len(code):
        start = p
        op = code[p]; p += 1
        if op == 0:
            out.append(f'{indent}{start:05x} end'); break
        ln = 0
        if op >= 0x80:
            ln, = struct.unpack('<H', code[p:p + 2]); p += 2
        body = code[p:p + ln]; p += ln
        name = NAMES.get(op, f'op_{op:02x}')
        arg = ''
        if op == 0x96:
            vals, q = [], 0
            while q < len(body):
                t = body[q]; q += 1
                if t == 0: s, q = cstr(body, q); vals.append(repr(s))
                elif t == 1: vals.append(repr(struct.unpack('<f', body[q:q+4])[0])); q += 4
                elif t == 2: vals.append('null')
                elif t == 3: vals.append('undefined')
                elif t == 4: vals.append(f'r{body[q]}'); q += 1
                elif t == 5: vals.append('true' if body[q] else 'false'); q += 1
                elif t == 6: d = body[q+4:q+8] + body[q:q+4]; vals.append(repr(struct.unpack('<d', d)[0])); q += 8
                elif t == 7: vals.append(str(struct.unpack('<i', body[q:q+4])[0])); q += 4
                elif t == 8: i = body[q]; q += 1; vals.append(repr(pool[i]) if i < len(pool) else f'c{i}')
                elif t == 9: i, = struct.unpack('<H', body[q:q+2]); q += 2; vals.append(repr(pool[i]) if i < len(pool) else f'c{i}')
                else: vals.append(f'?{t}'); break
            arg = ', '.join(vals)
        elif op == 0x88:
            n, = struct.unpack('<H', body[:2]); q = 2; pool[:] = []
            for _ in range(n):
                s, q = cstr(body, q); pool.append(s)
            arg = f'{n} entries'
        elif op in (0x99, 0x9D):
            off, = struct.unpack('<h', body); arg = f'-> {p + off:05x}'
        elif op == 0x9B:
            fn, q = cstr(body, 0); n, = struct.unpack('<H', body[q:q+2]); q += 2; ps = []
            for _ in range(n):
                s, q = cstr(body, q); ps.append(s)
            sz, = struct.unpack('<H', body[q:q+2])
            out.append(f'{indent}{start:05x} function {fn}({", ".join(ps)}) {{')
            dis(code[p:p + sz], out, indent + '  ', pool); p += sz
            out.append(f'{indent}}}'); continue
        elif op == 0x8E:
            fn, q = cstr(body, 0); n, = struct.unpack('<H', body[q:q+2]); q += 2
            rc = body[q]; q += 1; fl, = struct.unpack('<H', body[q:q+2]); q += 2; ps = []
            for _ in range(n):
                r = body[q]; q += 1; s, q = cstr(body, q); ps.append(f'{s}' + (f'=r{r}' if r else ''))
            sz, = struct.unpack('<H', body[q:q+2])
            out.append(f'{indent}{start:05x} function2 {fn}({", ".join(ps)}) regs={rc} flags={fl:04x} {{')
            dis(code[p:p + sz], out, indent + '  ', pool); p += sz
            out.append(f'{indent}}}'); continue
        elif op == 0x87:
            arg = f'r{body[0]}'
        elif op == 0x94:
            sz, = struct.unpack('<H', body); arg = f'size {sz}'
        elif op == 0x8F:
            arg = body.hex()
        elif op in (0x81,):
            arg = str(struct.unpack('<H', body)[0])
        elif op in (0x8B, 0x8C):
            arg = repr(cstr(body, 0)[0])
        elif op == 0x83:
            a, q = cstr(body, 0); b, _ = cstr(body, q); arg = f'{a!r}, {b!r}'
        elif ln:
            arg = body.hex()
        out.append(f'{indent}{start:05x} {name} {arg}'.rstrip())

def tags(body, p, end):
    while p < end:
        tc, = struct.unpack('<H', body[p:p + 2]); code, ln = tc >> 6, tc & 63; hl = 2
        if ln == 63: ln, = struct.unpack('<I', body[p + 2:p + 6]); hl = 6
        yield code, body[p + hl:p + hl + ln]
        p += hl + ln
        if code == 0: break

def clip_actions(d, ver):
    p = 2 + (4 if ver >= 6 else 2)       # reserved, all event flags
    res = []
    while True:
        fl = struct.unpack('<I', d[p:p+4])[0] if ver >= 6 else struct.unpack('<H', d[p:p+2])[0]
        if fl == 0: break
        p += 4 if ver >= 6 else 2
        sz, = struct.unpack('<I', d[p:p+4]); p += 4
        kc = 0
        if fl & 0x00020000: kc = d[p]; p += 1; sz -= 1
        res.append((fl, kc, d[p:p+sz])); p += sz
    return res

def place2(d, ver, out, ctx):
    fl = d[0]; p = 3
    if fl & 0x02: ch, = struct.unpack('<H', d[p:p+2]); p += 2
    else: ch = None
    if fl & 0x04:     # matrix
        nb = p * 8
        def bits(n):
            nonlocal nb
            v = 0
            for _ in range(n):
                v = (v << 1) | ((d[nb >> 3] >> (7 - (nb & 7))) & 1); nb += 1
            return v
        if bits(1): n = bits(5); bits(n); bits(n)
        if bits(1): n = bits(5); bits(n); bits(n)
        n = bits(5); bits(n); bits(n)
        p = (nb + 7) >> 3
    if fl & 0x08:     # cxform with alpha
        nb = p * 8
        def bits2(n):
            nonlocal nb
            v = 0
            for _ in range(n):
                v = (v << 1) | ((d[nb >> 3] >> (7 - (nb & 7))) & 1); nb += 1
            return v
        ha, hm = bits2(1), bits2(1); n = bits2(4)
        if hm: [bits2(n) for _ in range(4)]
        if ha: [bits2(n) for _ in range(4)]
        p = (nb + 7) >> 3
    if fl & 0x10: p += 2
    name = None
    if fl & 0x20: name, p = cstr(d, p)
    if fl & 0x40: p += 2
    if fl & 0x80:
        for ef, kc, code in clip_actions(d[p:], ver):
            out.append(f'=== {ctx} PlaceObject2 char {ch} name {name} onClipEvent flags {ef:08x} key {kc}')
            dis(code, out, '  ')

def walk(body, p, end, ver, out, ctx):
    for code, d in tags(body, p, end):
        if code == 12:
            out.append(f'=== {ctx} DoAction'); dis(d, out, '  ')
        elif code == 59:
            sid, = struct.unpack('<H', d[:2]); out.append(f'=== {ctx} DoInitAction sprite {sid}'); dis(d[2:], out, '  ')
        elif code == 39:
            sid, nf = struct.unpack('<HH', d[:4])
            sub = d[4:]
            walk(sub, 0, len(sub), ver, out, f'sprite {sid}')
        elif code == 26:
            try: place2(d, ver, out, ctx)
            except Exception as e: out.append(f'=== {ctx} PlaceObject2 parse error {e}')
        elif code == 34:
            bid, = struct.unpack('<H', d[:2]); off, = struct.unpack('<H', d[3:5])
            q = 3 + off if off else None
            while q:
                nxt, cond = struct.unpack('<HH', d[q:q+4])
                out.append(f'=== {ctx} button {bid} cond {cond:04x}')
                dis(d[q+4:q+nxt] if nxt else d[q+4:], out, '  ')
                q = q + nxt if nxt else None

if __name__ == '__main__':
    ver, body = read_swf(sys.argv[1])
    nbits = body[0] >> 3; p = (5 + 4 * nbits + 7) // 8 + 4
    out = []
    walk(body, p, len(body), ver, out, 'root')
    print('\n'.join(out))
