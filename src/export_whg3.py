#!/usr/bin/env python3
"""Export World's Hardest Game 3 from whg3.swf + scripts/TWHG3_AG_fla/con_7.as into whg3_data.dat.
usage: export_whg3.py [whg3.swf] [con_7.as] [whg3_data.dat]
"""
import sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import swfbin

swf_path = sys.argv[1] if len(sys.argv) > 1 else 'whg3.swf'
as_path = sys.argv[2] if len(sys.argv) > 2 else os.path.join('scripts', 'TWHG3_AG_fla', 'con_7.as')
out_path = sys.argv[3] if len(sys.argv) > 3 else 'whg3_data.dat'

sh, sp, main = swfbin.load(swf_path)

# Find the 'g' sprite (the room container with labels l1_A2, etc.)
g_sid = None
for sid, frames in sp.items():
    if any(lab and lab.startswith('l1_') for lab, _ in frames):
        g_sid = sid
        break
assert g_sid is not None, "Could not find 'g' room container sprite in SWF"

used_sh, used_sp = set(), set()
def need(c):
    if c in sh:
        used_sh.add(c)
        return
    if c in sp and c not in used_sp:
        used_sp.add(c)
        for lab, dl in sp[c]:
            for o in dl.values():
                need(o['char'])

rooms = []       # (room_id, level, col, row, label, objs)
room_doors = []  # (room_id, door_name, open_frame, depth)

for idx, (lab, dl) in enumerate(sp[g_sid]):
    if not lab:
        continue
    m = re.fullmatch(r'l(\d+)_([A-Z])(\d+)', lab)
    if not m:
        continue
    L = int(m.group(1))
    col = m.group(2)
    row = int(m.group(3))
    rid = L * 1000 + (ord(col) - ord('A')) * 10 + row

    objs = []
    for d, o in sorted(dl.items()):
        name = o['name']
        if not name:
            continue
        if name in ('walls', 'enemies', 'player', 'coins', 'keys', 'paint') or re.fullmatch(r'c\d+', name):
            objs.append((d, o, name))
            need(o['char'])
            if name == 'walls' and o['char'] in sp:
                for dd, oo in sorted(sp[o['char']][0][1].items()):
                    dname = oo['name']
                    if dname and (dname == 'gd' or re.fullmatch(r'd\d+', dname)):
                        open_fr = 40
                        if oo['char'] in sp:
                            for fi, (flab, _) in enumerate(sp[oo['char']]):
                                if flab == 'open':
                                    open_fr = fi + 1
                                    break
                        room_doors.append((rid, dname, open_fr, dd))
    rooms.append((rid, L, col, row, lab, objs))

# Parse con_7.as for levelStarts, levelFinishes, mapKeys, mapEntrances, mapCoins
as_src = open(as_path, 'r', encoding='utf-8').read()
frame1_src = as_src[as_src.index('function frame1()'):]

def extract_expr(name):
    m = re.search(rf'this\.{name}\s*=\s*new Array\(', frame1_src)
    assert m, f"Could not find {name} in {as_path}"
    i = m.end()
    depth = 1
    while i < len(frame1_src) and depth > 0:
        if frame1_src[i] == '(': depth += 1
        elif frame1_src[i] == ')': depth -= 1
        i += 1
    txt = frame1_src[m.end():i-1]
    txt = txt.replace('false', 'False').replace('true', 'True')
    return eval('[' + txt + ']')

level_starts = extract_expr('levelStarts')
level_finishes = extract_expr('levelFinishes')
map_keys = extract_expr('mapKeys')
map_entrances = extract_expr('mapEntrances')
map_coins = extract_expr('mapCoins')

with open(out_path, 'w', encoding='utf-8') as f:
    f.write('WHGDATA 1\n')
    f.write('TITLE World\'s Hardest Game 3\n')
    f.write('GAME 3\n')
    f.write('STAGE 18000 12000\n')
    for c in sorted(used_sh):
        s = sh[c]
        f.write('SHAPE %d %d %d %d %d %d %d\n' % (c, *s['bounds'], len(s['lw']), len(s['events'])))
        f.write('LW %s\n' % ' '.join(map(str, s['lw'])))
        if any(x != (0, 0, 0, 0, 0) for x in s.get('ls', [])):
            for x in s['ls']:
                f.write('LS %d %d %d %d %d\n' % x)
        for ev in s['events']:
            if ev[0] == 'S':
                f.write('S %d %d\n' % (1 if ev[1] else 0, ev[2]))
            else:
                f0, f1, ln, kind, p = s['edges'][ev[1]]
                f.write('E %d %d %d %s %s\n' % (f0, f1, ln, kind, ' '.join(map(str, p))))
    for c in sorted(used_sp):
        fr = sp[c]
        f.write('SPRITE %d %d\n' % (c, len(fr)))
        for i, (lab, dl) in enumerate(fr):
            f.write('FRAME %d %d\n' % (i + 1, len(dl)))
            for d, o in sorted(dl.items()):
                nm = o['name'] if o['name'] else '-'
                f.write('O %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], nm))
                if o.get('clip'):
                    f.write('C %d\n' % o['clip'])
    for rid, L, col, row, lab, objs in rooms:
        f.write('LEVEL %d %d\n' % (rid, len(objs)))
        for d, o, name in objs:
            f.write('N %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], name))
        f.write('ROOM3 %d %d %s %d %s\n' % (rid, L, col, row, lab))
    for rid, dname, open_fr, dd in room_doors:
        f.write('DOOR3 %d %s %d %d\n' % (rid, dname, open_fr, dd))
    for L in range(1, 6):
        sc, sr = level_starts[L]
        f.write('START3 %d %s %d\n' % (L, sc, sr))
        lf = level_finishes[L]
        if len(lf) >= 7:
            f.write('FINISH3 %d %s %d %d %s %d %d\n' % (L, lf[0], lf[1], lf[2], lf[4], lf[5], lf[6]))
        else:
            f.write('FINISH3 %d %s %d %d\n' % (L, lf[0], lf[1], lf[2]))
        for ki, k in enumerate(map_keys[L]):
            f.write('KEY3 %d %d %s %d %s %d\n' % (L, ki, k[0], k[1], k[2], k[3]))
    for e in map_entrances:
        f.write('ENTRANCE3 %d %s %d %d %s %d %d\n' % (e[0], e[1], e[2], e[3], e[4], e[5], e[6]))
    # Total coins per level
    lvl_coins = []
    for L in range(1, 6):
        tot = sum(len(r) for col_arr in map_coins[L] for r in col_arr)
        lvl_coins.append(tot)
    f.write('COINS %s\n' % ' '.join(map(str, lvl_coins)))
    f.write('END\n')

print(f"Exported {out_path}: {len(rooms)} rooms, {len(used_sh)} shapes, {len(used_sp)} sprites")
for L in range(1, 6):
    rlist = [lab for _, l, _, _, lab, _ in rooms if l == L]
    tot_c = sum(len(r) for col_arr in map_coins[L] for r in col_arr)
    print(f"  Level {L}: {len(rlist)} rooms {rlist}, {tot_c} coins, {len(map_keys[L])} keys, start={level_starts[L]}, finish={level_finishes[L]}")
