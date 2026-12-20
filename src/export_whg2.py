#!/usr/bin/env python3
"""Export World's Hardest Game 2 levels from an FFDec swf2xml dump (+ decompiled scripts) into a whgbf data file.
usage: export_whg2.py <swf.xml> <decompiled scripts dir> <out.dat>

Records (in addition to the WHG1 format: SHAPE/LW/S/E, SPRITE/FRAME/O, LEVEL/N, COINS):
  STAGE w h                      stage size in twips
  GAME 2
  COINTYPE L i R|S|N             coin ci: R reset on death, S kept once check2 is the player's checkpoint, N never reset
  KEY L keyName doorName         touching the key opens noCheat_walls.<door>
  DOOR L doorName                a door sprite inside the walls (frame 1 closed, plays to 26 = open)
  CHECKRULE L target from...     player.currentCheck becomes <target> when touching it while currentCheck is one of <from>
  FINISH L checkName             touching it with all coins completes the level
"""
import sys, re, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import swfgeom as g

xml, scripts, out = sys.argv[1:4]
sh, sp, main = g.load(xml)

def frame_scripts(fi):
    d = os.path.join(scripts, 'frame_%d' % fi)
    return d if os.path.isdir(d) else None

def find_clip_script(fi, char, depth, event='enterFrame'):
    """clip action of the object placed at <depth> (searching back from frame fi)."""
    for f in range(fi, 0, -1):
        d = os.path.join(scripts, 'frame_%d' % f, 'PlaceObject2_%d_%d' % (char, depth))
        p = os.path.join(d, 'CLIPACTIONRECORD onClipEvent(%s).as' % event)
        if os.path.exists(p):
            return open(p).read()
    return None

used_sh, used_sp = set(), set()
def need(c):
    if c in sh: used_sh.add(c); return
    if c in sp and c not in used_sp:
        used_sp.add(c)
        for lab, dl in sp[c]:
            for o in dl.values(): need(o['char'])

COIN_CHAR = 102
levels = {}
extra = []
for idx, (lab, dl) in enumerate(main):
    if not (lab and re.fullmatch(r'level-\d+', lab)): continue
    L = int(lab[6:]); fi = idx + 1
    objs = []; nc = 0
    for d, o in sorted(dl.items()):
        name = o['name']
        if name == 'noCheat_walls': name = 'walls'
        elif name == 'noCheat_enemies': name = 'enemies'
        if o['char'] == COIN_CHAR and not name:
            name = 'c%d' % nc
            s = find_clip_script(fi, o['char'], d) or ''
            if '_root.player._alpha < 1' not in s: t = 'N'
            elif 'currentCheck != _root.check2' in s: t = 'S'
            else: t = 'R'
            extra.append('COINTYPE %d %d %s' % (L, nc, t))
            nc += 1
        if name and re.fullmatch(r'key\d+', name):
            s = find_clip_script(fi, o['char'], d) or ''
            m = re.search(r'noCheat_walls\.(door\d+)\.play', s)
            extra.append('KEY %d %s %s' % (L, name, m.group(1) if m else '-'))
        if name == 'player':
            s = find_clip_script(fi, o['char'], d) or ''
            # checkpoint rules
            for m in re.finditer(r'hitTest\(_root\.(check\d+)\) && \(?([^)]*?currentCheck == _root\.check\d+[^)]*)\)', s):
                tgt = m.group(1); froms = re.findall(r'currentCheck == _root\.(check\d+)', m.group(2))
                extra.append('CHECKRULE %d %s %s' % (L, tgt, ' '.join(froms)))
            m = re.search(r'hitTest\(_root\.(check\d+)\) && currentCoins == _root\.coins', s)
            extra.append('FINISH %d %s' % (L, m.group(1) if m else 'check2'))
        if name and (name in ('walls', 'enemies', 'player') or re.fullmatch(r'(check|c|key)\d+', name)):
            objs.append((d, o, name))
            need(o['char'])
    # doors inside the walls sprite
    for d, o, name in objs:
        if name == 'walls' and o['char'] in sp:
            for dd, oo in sp[o['char']][0][1].items():
                if oo['name'] and oo['name'].startswith('door'):
                    extra.append('DOOR %d %s %d' % (L, oo['name'], dd))
    levels[L] = objs

f = open(out, 'w')
f.write('WHGDATA 1\nGAME 2\n')
f.write('STAGE 14000 10000\n')
for c in sorted(used_sh):
    s = sh[c]
    f.write('SHAPE %d %d %d %d %d %d %d\n' % (c, *s['bounds'], len(s['lw']), len(s['events'])))
    f.write('LW %s\n' % ' '.join(map(str, s['lw'])))
    if any(x != (0, 0, 0, 0, 0) for x in s.get('ls', [])):
        for x in s['ls']: f.write('LS %d %d %d %d %d\n' % x)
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
            if o.get('clip'): f.write('C %d\n' % o['clip'])   # the object above is a mask for depths up to this
for n, objs in sorted(levels.items()):
    f.write('LEVEL %d %d\n' % (n, len(objs)))
    for d, o, name in objs:
        f.write('N %d %d %d %d %d %d %d %d %s\n' % (d, o['char'], *o['matrix'], name))
for e in extra: f.write(e + '\n')
src = open(os.path.join(scripts, 'frame_1', 'DoAction.as')).read()
cn = json.loads(re.search(r'var coins = (\[.*?\]);', src).group(1))
f.write('COINS %s\n' % ' '.join(map(str, cn)))
f.write('END\n')
f.close()
print('levels', len(levels), 'shapes', len(used_sh), 'sprites', len(used_sp))
