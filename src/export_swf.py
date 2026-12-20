#!/usr/bin/env python3
"""Export WHG level geometry + bruteforcer tables from an FFDec swf2xml dump into a plain-text data file
read by whgbf (C++).  Usage: export_swf.py <swf.xml> <bruteforcer DoAction.as or -> <out.dat>"""
import sys, re, json
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import swfgeom as g

xml, asfile, out = sys.argv[1:4]
COINCHAR = int(sys.argv[4]) if len(sys.argv) > 4 else None   # name unnamed placements of this sprite c0, c1, ... by depth
sh, sp, main = g.load(xml)
used_sh, used_sp = set(), set()
def need(c):
    if c in sh: used_sh.add(c); return
    if c in sp and c not in used_sp:
        used_sp.add(c)
        for lab, dl in sp[c]:
            for o in dl.values(): need(o['char'])
levels = {}
for lab, dl in main:
    if lab and re.fullmatch(r'L\d+', lab):
        n = int(lab[1:])
        if COINCHAR is not None:
            k = 0
            for d, o in sorted(dl.items()):
                if o['char'] == COINCHAR and not o['name']: o = dict(o); o['name'] = 'c%d' % k; dl[d] = o; k += 1
        objs = [(d, o) for d, o in sorted(dl.items()) if o['name'] and (o['name'] in ('walls', 'enemies', 'player') or re.fullmatch(r'(check|c)\d+', o['name']))]
        levels[n] = objs
        for d, o in objs: need(o['char'])
f = open(out, 'w')
f.write('WHGDATA 1\n')
for c in sorted(used_sh):
    s = sh[c]
    f.write('SHAPE %d %d %d %d %d %d %d\n' % (c, *s['bounds'], len(s['lw']), len(s['events'])))
    f.write('LW %s\n' % ' '.join(map(str, s['lw'])))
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
            f.write('O %d %d %d %d %d %d %d %d\n' % (d, o['char'], *o['matrix']))
for n, objs in sorted(levels.items()):
    f.write('LEVEL %d %d\n' % (n, len(objs)))
    for d, o in objs:
        f.write('N %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], o['name']))
if asfile != '-':
    s = open(asfile).read()
    def arr(name):
        m = re.search(name + r' = (\[.*?\]);\n', s, re.S); return json.loads(m.group(1)) if m else None
    co = arr('coinOrders'); tt = arr('targetTimes'); bt = arr('bruteforceTimes'); cn = arr('coins')
    f.write('COINS %s\n' % ' '.join(map(str, cn)))
    if bt: f.write('BFTIMES %s\n' % ' '.join(map(str, bt)))
    if tt: f.write('TARGETTIMES %d %s\n' % (len(tt), ' '.join(map(str, tt))))
    for L, orders in enumerate(co or []):
        for o in orders:
            f.write('ORDER %d %s\n' % (L + 1, ' '.join(repr(x) for x in o)))
f.write('END\n')
f.close()
print('levels', len(levels), 'shapes', len(used_sh), 'sprites', len(used_sp))
