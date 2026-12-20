"""Natural-playback enemy capture for the WHG 2.1 speedrun build: for each block [q, k, tx, ty, ax, ay, W, H]:
restart the level, let the game run k frames by itself (every timeline playing), then stop every clip under the
enemies (recursively), let 2 frames render, and hitTest every window pixel against the enemies (40 rows a frame).
Output (clipboard): #CAP n / B q k _quality Llevel / R m 0 bits
usage: gen_nat21.py in.swf out.swf plan.json level
"""
import json, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from as2 import Asm, patch_frame1
import gen_cap21 as G


def build(plan, level):
    en = 'enemies' if level > 100 else 'noCheat_enemies'
    # stopAll(c): c.stop(); for (n in c) if (c[n]._parent == c) stopAll(c[n])   (recursion through _root.capStop)
    s = Asm()
    s.push(0).getv('c').push('stop').callm(0).pop()
    s.getv('c').act(0x55)
    s.label('loop'); G.reg_store(s, 0); s.push(None).eq().jif('done')
    s.push('k'); G.reg_push(s, 0); s.local()
    s.getv('c').getv('k').getm().push('_parent').getm().getv('c').eq().not_().jif('skip')
    # recursion clobbers the enumeration (registers are global in DefineFunction v1): collect names first
    s.label('skip'); s.jump('loop'); s.label('done')
    # second pass with an array, so recursion is safe
    s2 = Asm()
    s2.push(0).getv('c').push('stop').callm(0).pop()
    s2.push('a').push(0).push('Array').act(0x40).local()
    s2.getv('c').act(0x55)
    s2.label('loop'); G.reg_store(s2, 0); s2.push(None).eq().jif('done')
    s2.push('k'); G.reg_push(s2, 0); s2.local()
    s2.getv('c').getv('k').getm().push('_parent').getm().getv('c').eq().not_().jif('loop')
    s2.getv('c').getv('k').getm().push(1).getv('a').push('push').callm(1).pop()
    s2.jump('loop'); s2.label('done')
    s2.push('i').push(0).local()
    s2.label('l2'); s2.getv('i').getv('a').push('length').getm().lt().not_().jif('e2')
    s2.getv('a').getv('i').getm().push(1).getv('_root').push('capStop').callm(1).pop()
    s2.push('i').getv('i').push(1).add().setv().jump('l2')
    s2.label('e2')

    t = Asm()
    t.root('capRun').push(1).eq().jif('go'); G.ret_undef(t); t.label('go')
    t.push('b').root('cPlan').root('cBi').getm().local()
    t.getv('b'); G.undef(t); t.eq().not_().jif('has')
    t.push('\n').push(1).root('cOut').push('join').callm(1)
    t.push(1).getv('System').push('setClipboard').callm(1).pop()
    G.set_root(t, 'capRun', lambda a: a.push(0)); G.ret_undef(t)
    t.label('has')
    # phase 0: leave the level (another frame), phase 1: enter it, phase 2: count k frames, 3: wait 2, 4: scan
    t.root('cPh').push(0).eq().not_().jif('p1')
    t.push('tip').push(1).getv('_root').push('gotoAndStop').callm(1).pop()
    G.set_root(t, 'cPh', lambda a: a.push(1)); G.ret_undef(t)
    t.label('p1')
    t.root('cPh').push(1).eq().not_().jif('p2')
    t.push('_quality').getv('b').push(0).getm().setv()
    t.push(0).getv('_root').push('capGo').callm(0).pop()
    G.set_root(t, 'cN', lambda a: a.push(0)); G.set_root(t, 'cPh', lambda a: a.push(2)); G.ret_undef(t)
    t.label('p2')
    t.root('cPh').push(2).eq().not_().jif('p3')
    G.set_root(t, 'cN', lambda a: a.root('cN').push(1).add())
    t.root('cN').getv('b').push(1).getm().lt().jif('ret2')
    t.root(en).push(1).getv('_root').push('capStop').callm(1).pop()
    G.set_root(t, 'cW', lambda a: a.push(int(os.environ.get('NAT_WAIT', '2')))); G.set_root(t, 'cPh', lambda a: a.push(3))
    t.label('ret2'); G.ret_undef(t)
    t.label('p3')
    t.root('cPh').push(3).eq().not_().jif('p4')
    G.set_root(t, 'cW', lambda a: a.root('cW').push(1).sub())
    t.root('cW').push(0).gt().jif('ret3')
    t.push('B ').getv('b').push(0).getm().add().push(' ').add().getv('b').push(1).getm().add().push(' ').add()
    t.getv('_quality').add().push(' L').add().root('currentLevel').add()
    t.push(1).root('cOut').push('push').callm(1).pop()
    G.set_root(t, 'cM', lambda a: a.push(0)); G.set_root(t, 'cPh', lambda a: a.push(4))
    t.label('ret3'); G.ret_undef(t)
    t.label('p4')
    t.push('m1').root('cM').push(40).add().local()
    t.label('lm')
    t.root('cM').getv('m1').lt().not_().jif('lme')
    t.root('cM').getv('b').push(7).getm().lt().not_().jif('blockdone')
    t.push('line').push('R ').root('cM').add().push(' 0 ').add().local()
    t.push('y').root('cM').getv('b').push(3).getm().sub().getv('b').push(5).getm().div().local()
    t.push('n').push(0).local()
    t.label('ln')
    t.getv('n').getv('b').push(6).getm().lt().not_().jif('lne')
    t.push('x').getv('n').getv('b').push(2).getm().sub().getv('b').push(4).getm().div().local()
    t.push(True).getv('y').getv('x').push(3).root(en).push('hitTest').callm(3)
    t.jif('one')
    t.push('line').getv('line').push('0').add().setv().jump('cont')
    t.label('one'); t.push('line').getv('line').push('1').add().setv()
    t.label('cont'); t.push('n').getv('n').push(1).add().setv(); t.jump('ln')
    t.label('lne')
    t.getv('line').push(1).root('cOut').push('push').callm(1).pop()
    G.set_root(t, 'cM', lambda a: a.root('cM').push(1).add())
    t.jump('lm')
    t.label('lme'); G.ret_undef(t)
    t.label('blockdone')
    G.set_root(t, 'cBi', lambda a: a.root('cBi').push(1).add()); G.set_root(t, 'cPh', lambda a: a.push(0))
    G.ret_undef(t)

    kh = Asm()
    kh.push(0).getv('Key').push('getCode').callm(0).push(221).eq().not_().jif('no')
    G.set_root(kh, 'capRun', lambda a: a.push(1)); G.set_root(kh, 'cBi', lambda a: a.push(0)); G.set_root(kh, 'cPh', lambda a: a.push(0))
    G.set_root(kh, 'cOut', lambda a: a.push('#CAP ' + str(len(plan))).push(1).act(0x42))
    kh.label('no'); G.ret_undef(kh)

    a = Asm()
    rows = [[b['q'], b['k'], float(b['tx']), float(b['ty']), float(b['ax']), float(b['ay']), b['W'], b['H']] for b in plan]
    G.set_root(a, 'cPlan', lambda x: x.push(0).act(0x42))
    for i, r in enumerate(rows):
        a.root('cPlan').push(i); G.push_value(a, r); a.setm()
    a.root('capInit'); G.undef(a); a.eq().not_().jif('end')
    G.set_root(a, 'capInit', lambda x: x.push(1)); G.set_root(a, 'capRun', lambda x: x.push(0))
    a.getv('_root').push('capStop').func(['c'], s2).setm()
    g = Asm()
    if level > 100: g.push('tutorialMode').push(True).setv(); n = level - 100
    else: g.push('tutorialMode').push(False).setv(); n = level
    g.push(n).push(1).getv('_root').push('goToLevel').callm(1).pop()
    a.getv('_root').push('capGo').func([], g).setm()
    a.push('capKey').push(0).push('Object').act(0x40).setv()
    a.getv('capKey').push('onKeyDown').func([], kh).setm()
    a.getv('capKey').push(1).getv('Key').push('addListener').callm(1).pop()
    a.push(999100).push('capW').push(2).getv('_root').push('createEmptyMovieClip').callm(2).pop()
    a.root('capW').push('onEnterFrame').func([], t).setm()
    a.label('end')
    return a.bytes()


if __name__ == '__main__':
    src, dst, pj, lv = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    patch_frame1(src, dst, build(json.load(open(pj)), lv))
    print('wrote', dst)
