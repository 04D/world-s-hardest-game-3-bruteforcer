"""compare a walls capture (cap21.py CAP_KIND=walls) with whgbf w2map. usage: cmpwalls.py cap.txt level WxH [data]"""
import sys, subprocess
cap, L, res = sys.argv[1], sys.argv[2], sys.argv[3]
dat = sys.argv[4] if len(sys.argv) > 4 else '/home/claude/whgbf_zip/whgbf/whg21_data.dat'
W, H = map(int, res.split('x'))
got = {}; q = None
for ln in open(cap):
    p = ln.split()
    if not p: continue
    if p[0] == 'B': q = p[1]
    elif p[0] == 'R': got.setdefault(q, {})[int(p[1])] = (int(p[2]), p[3])
tot = 0
for qn, qi in (('LOW', 0), ('HIGH', 1)):
    if qn not in got: continue
    out = subprocess.run(['/home/claude/whgbf_zip/whgbf/src/whgbf', 'w2map', dat, L, res, str(qi), 'walls'], capture_output=True, text=True).stdout
    model = {}
    for ln in out.splitlines():
        p = ln.split('\t')
        bits = ''.join(bin(int(c, 16))[2:].zfill(4) for c in p[2])[:W]
        model[int(p[1])] = bits
    bad = 0; rows = 0
    for m, (x0, b) in got[qn].items():
        rows += 1
        mb = model[m][x0:x0 + len(b)]
        bad += sum(1 for a, c in zip(b, mb) if a != c)
    tot += bad
    print(f'L{L} {res} {qn}: rows {rows}/{H} pixels {rows * W} mismatches {bad}')
sys.exit(1 if tot else 0)
