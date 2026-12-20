"""(2.1 variant, generated from gen_cap.py: works on the speedrun build, which has no TAS-mod helpers)
Build a WHG2 capture SWF: frame 1 of the TAS mod plus a TA enemy scanner on the ']' key.

plan.json: [{"q": "LOW"|"HIGH", "step": s, "tx": .., "ty": .., "ax": .., "ay": .., "rects": [x0,x1,y0,y1, ...]}, ...]
For each block: _quality = q; enemiesFirstFrame(); enemiesFrameNext() x (s-1); let 2 frames render;
then enemiesFrameNext() once and scan the rects (window pixels n, m -> stage ((n - tx) / ax, (m - ty) / ay))
with _root.noCheat_enemies.hitTest(x, y, true), no render in between. Output goes to the clipboard:
  #CAP <nblocks>
  B <q> <step> <_quality read back>
  R <m> <x0> <bits>
usage: gen_cap.py in.swf out.swf plan.json
"""
import json, sys
sys.path.insert(0, __import__('os').path.dirname(__file__))
from as2 import Asm, patch_frame1


def undef(a):
    return a.act(0x96, b'\x03')


def ret_undef(a):
    undef(a); return a.ret()


def call0(a, objname, meth):           # _root.<objname>... simple: _root[meth]() with 0 args, result popped
    a.push(0).getv('_root').push(meth).callm(0).pop()


def set_root(a, name, emit_value):
    a.getv('_root').push(name); emit_value(a); a.setm()


def push_value(a, v):
    if isinstance(v, list):
        for x in reversed(v):
            push_value(a, x)
        a.push(len(v)).act(0x42)
    else:
        a.push(v)


REC = ''
ENAME = 'noCheat_enemies'
SETKEYS = bool(int(__import__('os').environ.get('CAP_SETKEYS', '0')))


def reg_push(a, r): return a.act(0x96, b'\x04' + bytes([r]))
def reg_store(a, r): return a.act(0x87, bytes([r]))

def step_fn(first):
    """_root.capFirst / capNext: the TAS mod's enemiesFirstFrame / enemiesFrameNext on _root[ENAME]"""
    f = Asm()
    def one(obj_emit, lab):
        if first:
            f.push(1).push(1); obj_emit(); f.push('gotoAndStop').callm(1).pop(); return
        obj_emit(); f.push('_totalframes').getm(); obj_emit(); f.push('_currentframe').getm(); f.eq().not_().jif(lab + 'n')
        f.push(1).push(1); obj_emit(); f.push('gotoAndStop').callm(1).pop(); f.jump(lab + 'e')
        f.label(lab + 'n'); f.push(0); obj_emit(); f.push('nextFrame').callm(0).pop(); f.label(lab + 'e')
    one(lambda: f.root(ENAME), 'top')
    f.root(ENAME).act(0x55)                    # enumerate2
    f.label('loop'); reg_store(f, 0); f.push(None).eq().jif('done')
    f.push('c'); f.root(ENAME); reg_push(f, 0); f.getm(); f.local()
    one(lambda: f.getv('c'), 'ch')
    f.jump('loop'); f.label('done')
    return f

def build(plan, level=1):
    # ---- tick
    t = Asm()
    t.root('capKq').push(1).eq().not_().jif('nokq')
    t.root('capWait').push(0).gt().not_().jif('kw')
    set_root(t, 'capWait', lambda a: a.root('capWait').push(1).sub()); ret_undef(t)
    t.label('kw')
    t.root('capKph').push(0).eq().not_().jif('kp1')
    call0(t, '_root', 'capFirst')
    set_root(t, 'capKph', lambda a: a.push(1)); set_root(t, 'capWait', lambda a: a.push(2)); ret_undef(t)
    t.label('kp1')
    t.push('b').root('cPlan').root('cBi').getm().local()
    t.getv('b'); undef(t); t.eq().not_().jif('khas')
    t.push('\n').push(1).root('cOut').push('join').callm(1)
    t.push(1).getv('System').push('setClipboard').callm(1).pop()
    set_root(t, 'capKq', lambda a: a.push(0)); ret_undef(t)
    t.label('khas')
    call0(t, '_root', 'capNext')
    t.push('B ').getv('_quality').add().push(' ').add().getv('b').push(1).getm().add().push(' ').add().getv('_quality').add()
    t.push(' L').add().root('currentLevel').add()
    t.push(1).root('cOut').push('push').callm(1).pop()
    t.push('k').push(0).local()
    t.push('r').getv('b').push(6).getm().local()
    t.label('kk')
    t.getv('k').getv('r').push('length').getm().lt().not_().jif('kke')
    for j, nm in enumerate(['x0', 'x1', 'y0', 'y1']):
        t.push(nm).getv('r').getv('k').push(j).add().getm().local()
    t.push('m').getv('y0').local()
    t.label('km')
    t.getv('m').getv('y1').gt().jif('kme')
    t.push('line').push('R ').getv('m').add().push(' ').add().getv('x0').add().push(' ').add().local()
    t.push('y').getv('m').getv('b').push(3).getm().sub().getv('b').push(5).getm().div().local()
    t.push('n').getv('x0').local()
    t.label('kn')
    t.getv('n').getv('x1').gt().jif('kne')
    t.push('x').getv('n').getv('b').push(2).getm().sub().getv('b').push(4).getm().div().local()
    t.push(True).getv('y').getv('x').push(3).root(ENAME).push('hitTest').callm(3)
    t.jif('kone')
    t.push('line').getv('line').push('0').add().setv().jump('kcont')
    t.label('kone')
    t.push('line').getv('line').push('1').add().setv()
    t.label('kcont')
    t.push('n').getv('n').push(1).add().setv()
    t.jump('kn')
    t.label('kne')
    t.getv('line').push(1).root('cOut').push('push').callm(1).pop()
    t.push('m').getv('m').push(1).add().setv()
    t.jump('km')
    t.label('kme')
    t.push('k').getv('k').push(4).add().setv()
    t.jump('kk')
    t.label('kke')
    set_root(t, 'cBi', lambda a: a.root('cBi').push(1).add())
    ret_undef(t)
    t.label('nokq')
    t.root('capPlay').push(1).eq().not_().jif('noplay')
    t.root('capWait').push(0).gt().not_().jif('pw')
    set_root(t, 'capWait', lambda a: a.root('capWait').push(1).sub()); ret_undef(t)
    t.label('pw')
    t.push('f').root('capRec').root('capRi').getm().local()
    t.push('lv0').root('currentLevel').local()
    t.getv('f'); undef(t); t.eq().not_().jif('pf')
    t.push('\n').push(1).root('cOut').push('join').callm(1)
    t.push(1).getv('System').push('setClipboard').callm(1).pop()
    set_root(t, 'capPlay', lambda a: a.push(0)); ret_undef(t)
    t.label('pf')
    if SETKEYS:   # old harness: keys and quality written at the start of the frame (not what the mod does)
        for k in ('up', 'down', 'left', 'right'):
            t.root('currentKeys').push(k).getv('f').push('keys').getm().push(k).getm().setm()
        t.root('currentKeys').push('quality').getv('f').push('quality').getm().setm()
    t.root('player').push(1).getv('_root').push('gotoNextFrame').callm(1).pop()
    t.push('F ').root('capRi').add().push(' ').add().root('player').push('_x').getm().add().push(' ').add()
    t.root('player').push('_y').getm().add().push(' ').add().root('deathFrameDisplay').push('text').getm().add()
    t.push(' L').add().root('currentLevel').add().push(' Q').add().getv('_quality').add()
    t.push(1).root('cOut').push('push').callm(1).pop()
    set_root(t, 'capRi', lambda a: a.root('capRi').push(1).add())
    ret_undef(t)
    t.label('noplay')
    t.root('capRun').push(1).eq().jif('go'); ret_undef(t); t.label('go')
    t.root('cWait').push(0).gt().not_().jif('nowait')
    set_root(t, 'cWait', lambda a: a.root('cWait').push(1).sub()); ret_undef(t)
    t.label('nowait')
    t.push('b').root('cPlan').root('cBi').getm().local()
    t.getv('b'); undef(t); t.eq().not_().jif('has')
    # finished: clipboard
    t.push('\n').push(1).root('cOut').push('join').callm(1)
    t.push(1).getv('System').push('setClipboard').callm(1).pop()
    set_root(t, 'capRun', lambda a: a.push(0))
    t.push('_quality').push('HIGH').setv()
    ret_undef(t)
    t.label('has')
    t.root('cPh').push(0).eq().not_().jif('ph1')
    # setup phase
    t.push('_quality').getv('b').push(0).getm().setv()
    call0(t, '_root', 'capFirst')
    t.push('i').push(0).local()
    t.label('l0')
    t.getv('i').getv('b').push(1).getm().push(1).sub().lt().not_().jif('l0e')
    call0(t, '_root', 'capNext')
    t.push('i').getv('i').push(1).add().setv()
    t.jump('l0')
    t.label('l0e')
    set_root(t, 'cPh', lambda a: a.push(1))
    set_root(t, 'cWait', lambda a: a.push(2))
    ret_undef(t)
    # pre + scan phase
    t.label('ph1')
    # optional _quality set before the enemy step (b[7]) and after it (b[8]), as strings; '' = none
    t.getv('b').push(7).getm().push('').eq().jif('nopre')
    t.push('_quality').getv('b').push(7).getm().setv()
    t.label('nopre')
    call0(t, '_root', 'capNext')
    t.getv('b').push(8).getm().push('').eq().jif('nopost')
    t.push('_quality').getv('b').push(8).getm().setv()
    t.label('nopost')
    t.push('B ').getv('b').push(0).getm().add().push(' ').add().getv('b').push(1).getm().add().push(' ').add()
    t.getv('_quality').add().push(' L').add().root('currentLevel').add()
    t.push(1).root('cOut').push('push').callm(1).pop()
    t.push('r').getv('b').push(6).getm().local()
    t.push('k').push(0).local()
    t.label('lk')
    t.getv('k').getv('r').push('length').getm().lt().not_().jif('lke')
    for j, nm in enumerate(['x0', 'x1', 'y0', 'y1']):
        t.push(nm).getv('r').getv('k').push(j).add().getm().local()
    t.push('m').getv('y0').local()
    t.label('lm')
    t.getv('m').getv('y1').gt().jif('lme')
    t.push('line').push('R ').getv('m').add().push(' ').add().getv('x0').add().push(' ').add().local()
    t.push('y').getv('m').getv('b').push(3).getm().sub().getv('b').push(5).getm().div().local()
    t.push('n').getv('x0').local()
    t.label('ln')
    t.getv('n').getv('x1').gt().jif('lne')
    t.push('x').getv('n').getv('b').push(2).getm().sub().getv('b').push(4).getm().div().local()
    t.push(True).getv('y').getv('x').push(3).root(ENAME).push('hitTest').callm(3)
    t.jif('one')
    t.push('line').getv('line').push('0').add().setv().jump('cont')
    t.label('one')
    t.push('line').getv('line').push('1').add().setv()
    t.label('cont')
    t.push('n').getv('n').push(1).add().setv()
    t.jump('ln')
    t.label('lne')
    t.getv('line').push(1).root('cOut').push('push').callm(1).pop()
    t.push('m').getv('m').push(1).add().setv()
    t.jump('lm')
    t.label('lme')
    t.push('k').getv('k').push(4).add().setv()
    t.jump('lk')
    t.label('lke')
    set_root(t, 'cBi', lambda a: a.root('cBi').push(1).add())
    set_root(t, 'cPh', lambda a: a.push(0))
    ret_undef(t)

    # ---- key handler
    kh = Asm()
    kh.push(0).getv('Key').push('getCode').callm(0).push(219).eq().not_().jif('nokq')
    set_root(kh, 'capKq', lambda a: a.push(1)); set_root(kh, 'capKph', lambda a: a.push(0))
    set_root(kh, 'cBi', lambda a: a.push(0)); set_root(kh, 'capWait', lambda a: a.push(8))
    kh.push(0).getv('_root').push('capGo').callm(0).pop()
    set_root(kh, 'cOut', lambda a: a.push('#CAP ' + str(len(plan))).push(1).act(0x42))
    kh.label('nokq')
    # 'q' (81) during kq: toggle _quality from the key event (as the speedrun game's onClipEvent(keyPress "q"))
    kh.push(0).getv('Key').push('getCode').callm(0).push(192).eq().not_().jif('noq')
    kh.root('capKq').push(1).eq().not_().jif('noq')
    kh.getv('_quality').push('LOW').eq().jif('tohigh')
    kh.push('_quality').push('LOW').setv().jump('noq')
    kh.label('tohigh')
    kh.push('_quality').push('HIGH').setv()
    kh.label('noq')
    kh.push(0).getv('Key').push('getCode').callm(0).push(221).eq().not_().jif('no')
    set_root(kh, 'capRun', lambda a: a.push(1))
    set_root(kh, 'cBi', lambda a: a.push(0))
    set_root(kh, 'cPh', lambda a: a.push(0))
    set_root(kh, 'cWait', lambda a: a.push(8))
    kh.push(0).getv('_root').push('capGo').callm(0).pop()
    set_root(kh, 'cOut', lambda a: a.push('#CAP ' + str(len(plan))).push(1).act(0x42))
    kh.label('no')
    # '\\' (220): load the baked recording into the level's slot
    kh.push(0).getv('Key').push('getCode').callm(0).push(220).eq().not_().jif('no2')
    set_root(kh, 'capRec', lambda a: a.root('capRecStr').push(1).getv('_root').push('csvToLevel').callm(1))
    set_root(kh, 'capRi', lambda a: a.push(0))
    set_root(kh, 'capPlay', lambda a: a.push(1))
    set_root(kh, 'capWait', lambda a: a.push(12))
    kh.root('capRecStr').push(1).getv('_root').push('csvToLevel').callm(1)
    kh.push(level).push(2).getv('_root').push('setLevelRecording').callm(2).pop()
    kh.push(0).getv('_root').push('capGo').callm(0).pop()
    set_root(kh, 'cOut', lambda a: a.push('#PLAY').push(1).act(0x42))
    kh.label('no2')
    # "'" (222): level and frame counters to the clipboard
    kh.push(0).getv('Key').push('getCode').callm(0).push(222).eq().not_().jif('no3')
    kh.push('#LVL ').root('currentLevel').add().push(' ').add().root('levelFrameCount').add().push(' ').add().root('playbackActive').add().push(' ').add().root('deaths').add()
    kh.push(1).getv('System').push('setClipboard').callm(1).pop()
    kh.label('no3')
    ret_undef(kh)

    # ---- init (once)
    a = Asm()
    set_root(a, 'capRecStr', lambda x: x.push(REC))   # outside every jump (one push, < 64 KB)
    # plan: rebuilt (identically) whenever frame 1 runs; one block at a time keeps every push small
    rows = [[b['q'], b['step'], float(b['tx']), float(b['ty']), float(b['ax']), float(b['ay']), [int(v) for v in b['rects']], b.get('qpre', ''), b.get('qpost', '')] for b in plan]
    set_root(a, 'cPlan', lambda x: x.push(0).act(0x42))
    for i, r in enumerate(rows):
        a.root('cPlan').push(i); push_value(a, r); a.setm()
    a.getv('_root').push('capFirst').func([], step_fn(True)).setm()
    a.getv('_root').push('capNext').func([], step_fn(False)).setm()
    g = Asm()
    if level > 100: g.push('tutorialMode').push(True).setv(); n = level - 100
    else: g.push('tutorialMode').push(False).setv(); n = level
    g.push(n).push(1).getv('_root').push('goToLevel').callm(1).pop()
    a.getv('_root').push('capGo').func([], g).setm()
    a.root('capInit'); undef(a); a.eq().not_().jif('end')
    set_root(a, 'capInit', lambda x: x.push(1))
    set_root(a, 'capRun', lambda x: x.push(0))
    set_root(a, 'capKey', lambda x: x.push(0).push('Object').act(0x40))
    a.root('capKey').push('onKeyDown').func([], kh).setm()
    a.root('capKey').push(1).getv('Key').push('addListener').callm(1).pop()
    a.push(999100).push('capW').push(2).getv('_root').push('createEmptyMovieClip').callm(2).pop()
    a.root('capW').push('onEnterFrame').func([], t).setm()
    a.label('end')
    return a.bytes()


if __name__ == '__main__':
    src, dst, pj = sys.argv[1:4]
    plan = json.load(open(pj))
    if len(sys.argv) > 5:
        REC = open(sys.argv[5]).read().strip()
    lv = int(sys.argv[4]) if len(sys.argv) > 4 else 1
    if lv > 100: ENAME = 'enemies'
    if __import__('os').environ.get('CAP_KIND') == 'walls': ENAME = 'walls' if lv > 100 else 'noCheat_walls'
    patch_frame1(src, dst, build(plan, lv))
    print('wrote', dst)
