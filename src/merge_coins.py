#!/usr/bin/env python3
"""Put the speedrun version's coins back into a bruteforcer data file.
usage: merge_coins.py <bruteforcer.dat> <speedrun.dat> <out.dat> [coinsets.txt]
Coins that exist in the bruteforcer data keep their names (c0.. as used by its coinOrders);
coins only in the speedrun data are appended as cN, cN+1, ... in depth order.
COINS becomes the speedrun's required counts; the bruteforcer's counts are kept as SWFCOINS for `swf` mode."""
import sys, re
bf, sr, out = sys.argv[1:4]
sets = [l.strip() for l in open(sys.argv[4]) if l.startswith('COINSET')] if len(sys.argv) > 4 else []
def levels(p):
    L = None; res = {}
    for ln in open(p):
        if ln.startswith('LEVEL'): L = int(ln.split()[1]); res[L] = []
        elif ln.startswith('N '): res[L].append(ln.split())
    return res
S = levels(sr)
srcoins = next(l for l in open(sr) if l.startswith('COINS')).split()[1:]
lines = open(bf).read().split('\n')
outl = []; L = None; i = 0; added = {}
while i < len(lines):
    ln = lines[i]
    if ln.startswith('LEVEL'):
        L = int(ln.split()[1]); j = i + 1; objs = []
        while j < len(lines) and lines[j].startswith('N '): objs.append(lines[j].split()); j += 1
        bfc = {tuple(o[3:9]): o for o in objs if re.fullmatch(r'c\d+', o[-1])}
        extra = [o for o in S[L] if re.fullmatch(r'c\d+', o[-1]) and tuple(o[3:9]) not in bfc]
        n = len(bfc)
        for o in extra:
            o = o[:-1] + ['c%d' % n]; n += 1; objs.append(o)
        if extra: added[L] = len(extra)
        outl.append('LEVEL %d %d' % (L, len(objs)))
        outl += [' '.join(o) for o in objs]
        i = j; continue
    if ln.startswith('COINS'):
        outl.append('COINS ' + ' '.join(srcoins)); outl.append('SWFCOINS ' + ln.split(None, 1)[1]); i += 1; continue
    outl.append(ln); i += 1
if outl and outl[-1] == '': outl.pop()
if outl and outl[-1] == 'END': outl = outl[:-1] + sets + ['END']
open(out, 'w').write('\n'.join(outl) + '\n')
print('added coins:', added)
