"""Run gen_play21's SWF in the projector: play21.py WxH level recording.txt out.txt [exe] [prefix]"""
import os, subprocess, sys, time
ROOT = '/home/claude'
W, H = map(int, sys.argv[1].split('x')); level = int(sys.argv[2]); rec = sys.argv[3]; out = sys.argv[4]
FPX = os.environ.get('FP_EXE', ROOT + '/fp/fp.exe')
ENV = dict(os.environ, DISPLAY=':99', WINEPREFIX=os.environ.get('WP', ROOT + '/fp/wp'), WINEDEBUG='-all')
sh = lambda *a: subprocess.run(a, env=ENV, capture_output=True, text=True).stdout
swf = ROOT + '/w21/play.swf'
subprocess.run([sys.executable, ROOT + '/w2/tools/gen_play21.py', ROOT + '/w21/in/w21.swf', swf, str(level), rec], check=True)
for p in (ROOT + '/fp/wp', ROOT + '/guitest/wp64'):
    subprocess.run(['wineserver', '-k'], env=dict(ENV, WINEPREFIX=p), capture_output=True)
time.sleep(2)
subprocess.Popen(['wine', FPX, 'Z:' + swf.replace('/', '\\')], env=ENV, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, cwd=ROOT + '/fp')
w = None
for _ in range(60):
    ids = sh('xdotool', 'search', '--name', 'Adobe Flash Player').split()
    if ids: w = ids[0]; break
    time.sleep(1)
time.sleep(6)
sh('xdotool', 'windowsize', w, str(W), str(H + 19)); time.sleep(3)
subprocess.run(['sh', '-c', 'printf x | xclip -selection clipboard >/dev/null 2>&1 &'], env=ENV)
sh('xdotool', 'windowactivate', w); sh('xdotool', 'windowfocus', w)
sh('xdotool', 'key', '--window', w, 'backslash')
t0 = time.time()
while time.time() - t0 < float(os.environ.get('CAP_TMO', '600')):
    time.sleep(3)
    c = sh('timeout', '20', 'xclip', '-o', '-selection', 'clipboard')
    if c.startswith('#PLAY21') and c.count('\n') > 2:
        open(out, 'w').write(c); print('captured', out, c.count('\n'), 'lines in', int(time.time() - t0), 's'); break
else:
    print('timeout')
subprocess.run(['wineserver', '-k'], env=ENV, capture_output=True)
