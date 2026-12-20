"""compare a natural-playback capture with whgbf w2map enemies (fresh) at nearby steps.
usage: cmpnat.py cap.txt level WxH [offsets=-2..3] [data] [tas]"""
import sys, subprocess, functools
cap, L, res = sys.argv[1], sys.argv[2], sys.argv[3]
offs = range(-2, 4) if len(sys.argv) <= 4 else [int(x) for x in sys.argv[4].split(',')]
dat = sys.argv[5] if len(sys.argv) > 5 else '/home/claude/whgbf_zip/whgbf/whg21_data.dat'
BF = '/home/claude/whgbf_zip/whgbf/src/whgbf'
W, H = map(int, res.split('x'))
blocks = []
for ln in open(cap):
    p = ln.split()
    if not p: continue
    if p[0] == 'B': blocks.append((p[1], int(p[2]), {}))
    elif p[0] == 'R': blocks[-1][2][int(p[1])] = p[3]
@functools.lru_cache(None)
def model(qi, t):
    out = subprocess.run([BF, 'w2map', dat, L, res, str(qi), 'enemies', str(t)], capture_output=True, text=True).stdout
    m = {}
    for ln in out.splitlines():
        p = ln.split('\t'); m[int(p[1])] = ''.join(bin(int(c, 16))[2:].zfill(4) for c in p[2])[:W]
    return m
for q, k, rows in blocks:
    qi = 1 if q == 'HIGH' else 0
    res_ = []
    for o in offs:
        t = k + o
        if t < 0: continue
        m = model(qi, t)
        bad = sum(sum(1 for a, c in zip(b, m[r]) if a != c) for r, b in rows.items())
        res_.append(f't={t}:{bad}')
    ones = sum(b.count('1') for b in rows.values())
    print(f'L{L} {q} k={k} rows {len(rows)} hit-pixels {ones} | ' + ' '.join(res_))
