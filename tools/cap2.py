"""Drive the Flash projector: build a capture SWF for level 1, start the game, resize, press ']' and save the clipboard.
usage: cap.py WxH out.txt [steps=2-16] [quals=LOW,HIGH] [margin=4] [level=1]
"""
import json, os, subprocess, sys, time

ROOT = '/home/claude'
TMO = float(os.environ.get('CAP_TMO', '1800'))
BF = ROOT + '/whgbf_zip/whgbf/whgbf'
DAT = ROOT + '/whgbf_zip/whgbf/whg2_data.dat'
FPX = os.environ.get('FP_EXE', ROOT + '/fp/fp.exe')
ENV = dict(os.environ, DISPLAY=':99', WINEPREFIX=os.environ.get('WP', ROOT + '/fp/wp'), WINEDEBUG='-all')


def sh(*a, **k):
    return subprocess.run(a, env=ENV, capture_output=True, text=True, **k).stdout


def plan_for(W, H, steps, quals, margin, level):
    """quals: setup qualities, or variants 'SETUP:PRE:POST' (_quality set before / after the enemy step)."""
    plan, cache = [], {}
    def geo(q, s):
        if (q, s) not in cache:
            out = sh(BF, 'w2plan', DAT, str(level), f'{W}x{H}', str(q), str(s), str(margin))
            rects, root = [], None
            for ln in out.splitlines():
                p = ln.split()
                if p[0] == 'ROOT':
                    root = p[1:]
                elif p[0] == 'RECT':
                    rects += [int(v) for v in p[2:6]]
            cache[(q, s)] = (root, rects)
        return cache[(q, s)]
    for s in steps:
        for v in quals:
            setup, pre, post = (v.split(':') + ['', ''])[:3]
            scanq = post or pre or setup
            root, rects = geo(1 if scanq == 'HIGH' else 0, s)
            r2 = geo(1 if setup == 'HIGH' else 0, s)[1]
            plan.append({'q': setup, 'qpre': pre, 'qpost': post, 'step': s, 'tx': float(root[0]), 'ty': float(root[1]),
                         'ax': float(root[2]), 'ay': float(root[3]), 'rects': rects if r2 == rects or scanq == setup else rects})
    return plan


def win():
    for _ in range(60):
        ids = sh('xdotool', 'search', '--name', 'Adobe Flash Player').split()
        if ids:
            return ids[0]
        time.sleep(1)
    raise RuntimeError('no projector window')


def click(w, x, y):
    sh('xdotool', 'mousemove', str(x), str(y + 19))
    sh('xdotool', 'click', '1')
    time.sleep(1.5)


def main():
    W, H = map(int, sys.argv[1].split('x'))
    out = sys.argv[2]
    st = sys.argv[3] if len(sys.argv) > 3 else '2-16'
    a, b = map(int, st.split('-')) if '-' in st else (int(st), int(st))
    quals = (sys.argv[4] if len(sys.argv) > 4 else 'LOW,HIGH').split(',')
    margin = int(sys.argv[5]) if len(sys.argv) > 5 else 4
    level = int(sys.argv[6]) if len(sys.argv) > 6 else 1
    plan = plan_for(W, H, range(a, b + 1), quals, margin, level)
    pj = ROOT + '/w2/plan.json'
    json.dump(plan, open(pj, 'w'))
    swf = ROOT + '/w2/cap.swf'
    subprocess.run([sys.executable, ROOT + '/w2/tools/gen_cap.py', ROOT + '/w2/in/w2.swf', swf, pj, str(level)], check=True)
    for pid in sh('pgrep', '-x', os.path.basename(FPX)).split():
        sh('kill', pid)
    for p in (ROOT + '/fp/wp', ROOT + '/guitest/wp64'):
        subprocess.run(['wineserver', '-k'], env=dict(ENV, WINEPREFIX=p), capture_output=True)
    time.sleep(2)
    subprocess.Popen(['wine', FPX, 'Z:' + swf.replace('/', '\\')], env=ENV, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, cwd=ROOT + '/fp')
    w = win()
    time.sleep(6)
    sh('xdotool', 'windowsize', w, '700', '519'); time.sleep(2)
    for x, y in [(353, 405 - 19), (622, 485 - 19), (100, 276 - 19), (430, 360 - 19), (430, 372 - 19)]:
        click(w, x, y)
    time.sleep(2)
    sh('xdotool', 'windowsize', w, str(W), str(H + 19)); time.sleep(3)
    shot = out + '.png'
    sh('import', '-window', 'root', '-crop', f'{W + 20}x{H + 60}+0+0', shot)
    subprocess.run(['sh', '-c', 'printf x | xclip -selection clipboard >/dev/null 2>&1 &'], env=ENV)
    sh('xdotool', 'windowactivate', w); sh('xdotool', 'windowfocus', w)
    sh('xdotool', 'key', '--window', w, 'bracketright')
    t0 = time.time()
    while time.time() - t0 < TMO:
        time.sleep(3)
        c = sh('timeout', '20', 'xclip', '-o', '-selection', 'clipboard')
        if c.startswith('#CAP') and (' L%d\n' % level) in c[:300]:
            open(out, 'w').write(c)
            print('captured', out, len(c.splitlines()), 'lines in', int(time.time() - t0), 's')
            return
    sh('import', '-window', 'root', '-crop', f'{W + 20}x{H + 60}+0+0', shot)
    print('timeout; screenshot', shot)


main()
