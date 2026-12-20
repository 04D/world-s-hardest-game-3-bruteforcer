#!/usr/bin/env python3
"""Export World's Hardest Game 2 / 2.1 levels straight from the SWF (no FFDec) into a whgbf data file.
usage: export_whg2b.py <game.swf> <out.dat> [--tutorial] [--title TEXT] [--exactdoors L,L...]

Same records as export_whg2.py (which reads FFDec's swf2xml + decompiled scripts); the clip scripts are read
from their AVM1 bytecode.  Levels are the main-timeline frames labelled level-N; with --tutorial the four
tutorial-N frames are added as levels 101..104 (TUTORIAL record: their in-game names).
"""
import sys, re, os, struct
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import swfbin

# ------------------------------------------------------------------ AVM1 tokens
def tokens(code, pool=None, out=None):
    """flat list of (op, [args]) with push split into one token per value; function bodies inlined."""
    pool = [] if pool is None else pool
    out = [] if out is None else out
    p = 0
    while p < len(code):
        op = code[p]; p += 1
        if op == 0: break
        ln = 0
        if op >= 0x80: ln, = struct.unpack_from('<H', code, p); p += 2
        body = code[p:p + ln]; p += ln
        if op == 0x96:
            q = 0
            while q < len(body):
                t = body[q]; q += 1
                if t == 0: e = body.index(b'\0', q); v = body[q:e].decode('latin-1'); q = e + 1
                elif t == 1: v = struct.unpack_from('<f', body, q)[0]; q += 4
                elif t == 2: v = None
                elif t == 3: v = 'undefined'
                elif t == 4: v = ('reg', body[q]); q += 1
                elif t == 5: v = bool(body[q]); q += 1
                elif t == 6: v = struct.unpack('<d', body[q + 4:q + 8] + body[q:q + 4])[0]; q += 8
                elif t == 7: v = struct.unpack_from('<i', body, q)[0]; q += 4
                elif t == 8: v = pool[body[q]] if body[q] < len(pool) else '?'; q += 1
                elif t == 9: i, = struct.unpack_from('<H', body, q); v = pool[i] if i < len(pool) else '?'; q += 2
                else: break
                out.append(('push', v))
        elif op == 0x88:
            n, = struct.unpack_from('<H', body, 0); q = 2; pool[:] = []
            for _ in range(n):
                e = body.index(b'\0', q); pool.append(body[q:e].decode('latin-1')); q = e + 1
        elif op in (0x9B, 0x8E):
            q = body.index(b'\0') + 1
            n, = struct.unpack_from('<H', body, q); q += 2
            if op == 0x8E:
                q += 3
                for _ in range(n): q += 1; q = body.index(b'\0', q) + 1
            else:
                for _ in range(n): q = body.index(b'\0', q) + 1
            sz, = struct.unpack_from('<H', body, q)
            tokens(code[p:p + sz], pool, out); p += sz
        else:
            out.append((op, body))
    return out

GETVAR, GETMEM, SETVAR, SETMEM, CALLF, CALLM, EQ2, LESS2, GETPROP = 0x1C, 0x4E, 0x1D, 0x4F, 0x3D, 0x52, 0x49, 0x48, 0x22

def exprs(tk):
    """Symbolic stack walk: yields readable expression strings for every comparison and call, in order
    (enough to recognise the WHG clip scripts)."""
    st, ev = [], []
    def pop():
        return st.pop() if st else '?'
    for op, a in tk:
        if op == 'push':
            st.append(a if isinstance(a, str) else repr(a)); continue
        if op == GETVAR: st.append(str(pop()))
        elif op == GETMEM: n = pop(); o = pop(); st.append('%s.%s' % (o, n))
        elif op == GETPROP: i = pop(); t = pop(); st.append('%s.prop%s' % (t, i))
        elif op in (EQ2, 0x66): b = pop(); x = pop(); s = '%s == %s' % (x, b); st.append(s); ev.append(s)
        elif op == LESS2: b = pop(); x = pop(); s = '%s < %s' % (x, b); st.append(s); ev.append(s)
        elif op == 0x67: b = pop(); x = pop(); s = '%s > %s' % (x, b); st.append(s); ev.append(s)
        elif op == CALLF:
            n = pop(); k = pop(); args = [pop() for _ in range(int(float(k)) if k not in ('?',) else 0)]
            s = '%s(%s)' % (n, ', '.join(map(str, args))); st.append(s); ev.append(s)
        elif op == CALLM:
            n = pop(); o = pop(); k = pop(); args = [pop() for _ in range(int(float(k)) if k not in ('?',) else 0)]
            s = '%s.%s(%s)' % (o, n, ', '.join(map(str, args))); st.append(s); ev.append(s)
        elif op == SETVAR: v = pop(); n = pop(); ev.append('SET %s = %s' % (n, v))
        elif op == SETMEM: v = pop(); n = pop(); o = pop(); ev.append('SET %s.%s = %s' % (o, n, v))
        elif op == 0x3C: v = pop(); n = pop(); ev.append('LOCAL %s = %s' % (n, v))
        elif op == 0x23: v = pop(); i = pop(); t = pop(); ev.append('SETPROP %s.prop%s = %s' % (t, i, v))
        elif op == 0x4C: st.append(st[-1] if st else '?')
        elif op == 0x12: x = pop(); st.append('!(%s)' % x)
        elif op == 0x17: pop()
        elif op == 0x9D: pop(); ev.append('IF')
        elif op in (0x0A, 0x0B, 0x0C, 0x0D, 0x47, 0x3F, 0x60, 0x61, 0x62):
            b = pop(); x = pop(); st.append('(%s %s %s)' % (x, {0x0A: '+', 0x47: '+', 0x0B: '-', 0x0C: '*', 0x0D: '/', 0x3F: '%'}.get(op, '&'), b))
        elif op in (0x50, 0x51): x = pop(); st.append('(%s %s 1)' % (x, '+' if op == 0x50 else '-'))
        elif op == 0x40: n = pop(); k = pop(); [pop() for _ in range(int(float(k)) if k != '?' else 0)]; st.append('new %s' % n)
        elif op == 0x4D:
            if len(st) > 1: st[-1], st[-2] = st[-2], st[-1]
        elif op == 0x87: pass
        elif op == 0x99: ev.append('JUMP')
    return ev


def script_text(events, which=swfbin.EV_ENTERFRAME):
    out = []
    for fl, kc, code in events or []:
        if fl & which: out += exprs(tokens(code))
    return out

# ------------------------------------------------------------------ export
def main():
    path, out = sys.argv[1], sys.argv[2]
    tut = '--tutorial' in sys.argv
    opt = lambda k: sys.argv[sys.argv.index(k) + 1] if k in sys.argv else None
    title, exd = opt('--title'), opt('--exactdoors')
    sw = swfbin.load(path)
    sh, sp, main_tl = sw
    used_sh, used_sp = set(), set()
    def need(c):
        if c in sh: used_sh.add(c); return
        if c in sp and c not in used_sp:
            used_sp.add(c)
            for lab, dl in sp[c]:
                for o in dl.values(): need(o['char'])
    COIN_CHAR = 102
    levels, extra, names = {}, [], {}
    for idx, (lab, dl) in enumerate(main_tl):
        if not lab: continue
        m = re.fullmatch(r'level-(\d+)', lab)
        t = re.fullmatch(r'tutorial-(\d+)', lab) if tut else None
        if m: L = int(m.group(1))
        elif t: L = 100 + int(t.group(1)); names[L] = lab
        else: continue
        objs = []; nc = 0
        for d, o in sorted(dl.items()):
            name = o['name']
            if name == 'noCheat_walls': name = 'walls'
            elif name == 'noCheat_enemies': name = 'enemies'
            ev = script_text(o.get('events'))
            txt = '\n'.join(ev)
            if not name and (o['char'] == COIN_CHAR or re.search(r'_root\.player\.currentCoins = \(_root\.player\.currentCoins \+ 1\)', txt)):
                name = 'c%d' % nc
                if not re.search(r'_root\.player\._alpha < 1(\.0)?\b', txt): ty = 'N'
                elif re.search(r'currentCheck == _root\.check2', txt): ty = 'S'
                else: ty = 'R'
                extra.append('COINTYPE %d %d %s' % (L, nc, ty))
                nc += 1
            if name and re.fullmatch(r'key\d+', name):
                mm = re.search(r'_root\.(?:noCheat_)?walls\.(door\d+)\.play\(', txt)
                extra.append('KEY %d %s %s' % (L, name, mm.group(1) if mm else '-'))
            if name == 'player':
                fin = None
                for i, e in enumerate(ev):
                    mm = re.fullmatch(r'hitTest\(_root\.(check\d+)\)', e)
                    if not mm: continue
                    tgt = mm.group(1); froms = []
                    for e2 in ev[i + 1:]:
                        if re.match(r'hitTest\(', e2) or e2.startswith('SET ') or e2 == 'JUMP': break
                        m2 = re.fullmatch(r'currentCheck == _root\.(check\d+)', e2)
                        if m2: froms.append(m2.group(1))
                        if re.fullmatch(r'currentCoins == _root\.coinsT?\..*', e2) and fin is None: fin = tgt
                    if froms: extra.append('CHECKRULE %d %s %s' % (L, tgt, ' '.join(froms)))
                extra.append('FINISH %d %s' % (L, fin or 'check2'))
                # speedrun builds: a typo (_root.noCheat_noCheat_walls.door1) means a death does not reset that door
                for mm in re.finditer(r'^_root\.noCheat_noCheat_walls\.(door\d+)\.gotoAndStop\(1\)$', txt, re.M):
                    extra.append('NORESET %d %s' % (L, mm.group(1)))
            if name and (name in ('walls', 'enemies', 'player') or re.fullmatch(r'(check|c|key)\d+', name)):
                objs.append((d, o, name)); need(o['char'])
        for d, o, name in objs:
            if name == 'walls' and o['char'] in sp:
                for dd, oo in sp[o['char']][0][1].items():
                    if oo['name'] and oo['name'].startswith('door'):
                        extra.append('DOOR %d %s %d' % (L, oo['name'], dd))
        levels[L] = objs
    f = open(out, 'w')
    f.write('WHGDATA 1\nGAME 2\n')
    if title: f.write('TITLE %s\n' % title)
    f.write('STAGE 14000 10000\n')
    for c in sorted(used_sh):
        s = sh[c]
        f.write('SHAPE %d %d %d %d %d %d %d\n' % (c, *s['bounds'], len(s['lw']), len(s['events'])))
        f.write('LW %s\n' % ' '.join(map(str, s['lw'])))
        if any(x != (0, 0, 0, 0, 0) for x in s.get('ls', [])):
            for x in s['ls']: f.write('LS %d %d %d %d %d\n' % x)
        for ev in s['events']:
            if ev[0] == 'S': f.write('S %d %d\n' % (1 if ev[1] else 0, ev[2]))
            else:
                f0, f1, ln, kind, p = s['edges'][ev[1]]
                f.write('E %d %d %d %s %s\n' % (f0, f1, ln, kind, ' '.join(map(str, p))))
    for c in sorted(used_sp):
        fr = sp[c]
        f.write('SPRITE %d %d\n' % (c, len(fr)))
        for i, (lab, dl) in enumerate(fr):
            f.write('FRAME %d %d\n' % (i + 1, len(dl)))
            for d, o in sorted(dl.items()):
                f.write('O %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], o['name'] if o['name'] else '-'))
                if o.get('clip'): f.write('C %d\n' % o['clip'])
    for n, objs in sorted(levels.items()):
        f.write('LEVEL %d %d\n' % (n, len(objs)))
        for d, o, name in objs:
            f.write('N %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], name))
    for e in extra: f.write(e + '\n')
    for L, nm in sorted(names.items()): f.write('LEVELNAME %d %s\n' % (L, nm))
    if exd: f.write('EXACTDOORS %s\n' % ' '.join(exd.split(',')))
    # coins per level: frame-1 script "var coins = [ ... ]" (an initArray of numbers)
    cn = frame1_coins(sw)
    f.write('COINS %s\n' % ' '.join(map(str, cn)))
    if names:
        ct = frame1_coins(sw, 'coinsT')
        f.write('TUTCOINS %s\n' % ' '.join(map(str, ct)))
    f.write('END\n')
    f.close()
    print('levels', len(levels), 'shapes', len(used_sh), 'sprites', len(used_sp))


def frame1_coins(sw, var='coins'):
    for fr in sorted(sw.actions):
        for code in sw.actions[fr]:
            tk = tokens(code)
            # 2.1: coins = new Array(); coins.push(n) ...
            pu = [re.fullmatch(var + r'\.push\(([-0-9.]+)\)', e) for e in exprs(tk)]
            pu = [int(float(m.group(1))) for m in pu if m]
            if pu: return pu
            for i, (op, a) in enumerate(tk):
                if op == 'push' and a == var and i + 2 < len(tk):
                    # push 'coins', v_n ... v_1, n ; initArray(0x42) ; defineLocal/setVariable
                    j = i + 1; vals = []
                    while j < len(tk) and tk[j][0] == 'push': vals.append(tk[j][1]); j += 1
                    if j < len(tk) and tk[j][0] == 0x42 and vals:
                        n = int(vals[-1]); arr = vals[:-1][::-1]
                        if len(arr) == n: return [int(v) for v in arr]
    raise SystemExit('coins array not found')


if __name__ == '__main__':
    main()
