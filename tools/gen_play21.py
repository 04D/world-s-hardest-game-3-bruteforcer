"""Replay a whgbf route in the real WHG 2.1 speedrun build (no TAS mod): Key.isDown is replaced by a function
that returns the recorded keys, and _quality is set from the recording between frames, as a q key press would.
'\\' (220): go to the level and play the recording, one frame per frame; the log goes to the clipboard:
  #PLAY21 / F i x y alpha currentLevel levelFrameCount deaths quality   (i = recording index used this frame)
usage: gen_play21.py in.swf out.swf level recording.txt
"""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
from as2 import Asm, patch_frame1
import gen_cap21 as G


def build(level, rec):
    t = Asm()
    t.root('capPlay').push(1).eq().jif('go'); G.ret_undef(t); t.label('go')
    t.root('player').push('Key').root('capFakeKey').setm()
    # log the state the previous frame left (this handler runs once per frame)
    t.push('F ').root('capRi').add().push(' ').add().root('player').push('_x').getm().add().push(' ').add()
    t.root('player').push('_y').getm().add().push(' ').add().root('player').push('_alpha').getm().add().push(' ').add()
    t.root('currentLevel').add().push(' ').add().root('levelFrameCount').add().push(' ').add().root('deaths').add()
    t.push(' ').add().getv('_quality').add()
    t.push(' K').add().root('capK').push(39).getm().add().push(',').add().root('capK').push(38).getm().add()
    t.push(' D').add().push(39).push(1).root('player').push('Key').getm().push('isDown').callm(1).add()
    t.push(' R').add().root('capRec').push('length').getm().add()
    t.push(1).root('cOut').push('push').callm(1).pop()
    t.push('f').root('capRec').root('capRi').getm().local()
    t.getv('f'); G.undef(t); t.eq().not_().jif('more')
    t.root('capTail').push(0).gt().jif('tail')
    t.push('\n').push(1).root('cOut').push('join').callm(1)
    t.push(1).getv('System').push('setClipboard').callm(1).pop()
    G.set_root(t, 'capPlay', lambda a: a.push(0)); G.ret_undef(t)
    t.label('tail')     # a few frames with no keys after the route (the finish is tested on the next frame)
    G.set_root(t, 'capTail', lambda a: a.root('capTail').push(1).sub())
    for k in (37, 38, 39, 40): t.root('capK').push(k).push(False).setm()
    G.set_root(t, 'capRi', lambda a: a.root('capRi').push(1).add()); G.ret_undef(t)
    t.label('more')
    for j, k in enumerate((38, 40, 37, 39)):
        t.root('capK').push(k).getv('f').push(j).getm().setm()
    t.getv('f').push(4).getm().push(1).eq().jif('qh')
    t.push('_quality').push('LOW').setv().jump('qd')
    t.label('qh'); t.push('_quality').push('HIGH').setv()
    t.label('qd')
    G.set_root(t, 'capRi', lambda a: a.root('capRi').push(1).add())
    G.ret_undef(t)

    kh = Asm()
    kh.push(0).getv('Key').push('getCode').callm(0).push(220).eq().not_().jif('no')
    G.set_root(kh, 'cOut', lambda a: a.push('#PLAY21').push(1).act(0x42))
    G.set_root(kh, 'capTail', lambda a: a.push(3))
    kh.push(0).getv('_root').push('capGo').callm(0).pop()
    kh.root('player').push('Key').root('capFakeKey').setm()
    # the first frame's keys and quality are set now, before the level's first frame runs (the model's frame 1)
    kh.push('f').root('capRec').push(0).getm().local()
    for j, k in enumerate((38, 40, 37, 39)):
        kh.root('capK').push(k).getv('f').push(j).getm().setm()
    kh.getv('f').push(4).getm().push(1).eq().jif('kqh')
    kh.push('_quality').push('LOW').setv().jump('kqd')
    kh.label('kqh'); kh.push('_quality').push('HIGH').setv()
    kh.label('kqd')
    G.set_root(kh, 'capRi', lambda a: a.push(1))
    G.set_root(kh, 'capPlay', lambda a: a.push(1))
    kh.label('no'); G.ret_undef(kh)

    a = Asm()
    G.set_root(a, 'capRec', lambda x: x.push(0).act(0x42))
    for i, r in enumerate(rec):
        a.root('capRec').push(i); G.push_value(a, r); a.setm()
    a.root('capInit'); G.undef(a); a.eq().not_().jif('end')
    G.set_root(a, 'capInit', lambda x: x.push(1))
    G.set_root(a, 'capPlay', lambda x: x.push(0))
    G.set_root(a, 'capK', lambda x: x.push(0).push('Object').act(0x40))
    isd = Asm(); isd.root('capK').getv('c').getm().push(True).eq().ret()
    # the native Key.isDown cannot be replaced; the player's script looks 'Key' up on its own clip first, so a fake
    # Key object is put on the player clip every frame
    G.set_root(a, 'capFakeKey', lambda x: x.push(0).push('Object').act(0x40))
    a.root('capFakeKey').push('isDown').func(['c'], isd).setm()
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
    src, dst, lv, rp = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
    rec = []
    for tok in open(rp).read().split():
        p = tok.split(',')
        rec.append([p[0] == 'true', p[1] == 'true', p[2] == 'true', p[3] == 'true', int(p[6])])
    patch_frame1(src, dst, build(lv, rec))
    print('wrote', dst, len(rec), 'frames')
