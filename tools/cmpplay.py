"""compare a play21 log with the route recording: cmpplay.py log.txt rec.txt"""
import sys
log = [l.split() for l in open(sys.argv[1]) if l.startswith('F ')]
rec = [t.split(',') for t in open(sys.argv[2]).read().split()]
first = None; deaths0 = None; qmis = 0
for p in log:
    if p[2] == 'undefined':
        print('level left after log frame', int(p[1]) - 1, '(level', p[5] + ')'); break
    i = int(p[1]); x, y, al, lv, lfc, de, q = float(p[2]), float(p[3]), p[4], p[5], int(p[6]), int(p[7]), p[8]
    if deaths0 is None: deaths0 = de
    if i < len(rec):
        rx, ry = float(rec[i][4]), float(rec[i][5])
        if (abs(rx - x) > 1e-9 or abs(ry - y) > 1e-9) and first is None: first = (i, (x, y), (rx, ry), al, de)
        if i > 0:
            want = 'HIGH' if rec[i - 1][6] == '1' else 'LOW'
            if q != want: qmis += 1
print('frames logged', len(log), 'recording', len(rec), 'first position mismatch', first, 'quality mismatches', qmis)
print('last:', ' '.join(log[-1][:9]), '| deaths', int(log[-1][7]) - deaths0, '| level at start', log[0][5], 'at end', log[-1][5])
