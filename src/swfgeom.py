"""Parse FFDec 18 swf2xml output: shapes (exact twip edges), sprite timelines, main timeline."""
import xml.etree.ElementTree as ET

def mat_from(el):
    """SWF MATRIX -> (a,b,c,d,tx,ty) with a,b,c,d as 16.16 fixed raw ints, tx,ty twips."""
    if el is None:
        return (65536, 0, 0, 65536, 0, 0)
    g = lambda k: int(el.get(k, '0'))
    a = g('scaleX') if el.get('hasScale') == 'true' else 65536
    d = g('scaleY') if el.get('hasScale') == 'true' else 65536
    b = g('rotateSkew0') if el.get('hasRotate') == 'true' else 0
    c = g('rotateSkew1') if el.get('hasRotate') == 'true' else 0
    return (a, b, c, d, g('translateX'), g('translateY'))

def parse_shape(el):
    """Return list of edges: (fill0, fill1, line, kind, pts) pts in twips; kind 'L' (x0,y0,x1,y1) or 'Q' (x0,y0,cx,cy,x1,y1).
    Fill indices are global within shape (style-array resets offset)."""
    shapes = el.find('shapes')
    def lstyles(ls_el):
        out = []
        if ls_el is None: return out
        for tag in ('lineStyles', 'lineStyles2'):
            for i in (ls_el.find(tag) or []):
                if i.get('type') == 'LINESTYLE2':
                    out.append((int(i.get('width')), (int(i.get('startCapStyle', '0')), int(i.get('endCapStyle', '0')), int(i.get('joinStyle', '0')),
                               int(round(float(i.get('miterLimitFactor', '0')) * 256)), 1 if i.get('noClose') == 'true' else 0)))
                else:
                    out.append((int(i.get('width')), (0, 0, 0, 0, 0)))
        return out
    alllines = lstyles(shapes.find('lineStyles'))
    lbase = 0
    fills = shapes.find('fillStyles').find('fillStyles')
    base = 0
    fillstyles = [f for f in fills] if fills is not None else []
    allfills = list(fillstyles)
    x = y = 0
    f0 = f1 = ln = 0
    edges = []; events = []
    recs = shapes.find('shapeRecords')
    for r in recs:
        t = r.get('type')
        if t == 'StyleChangeRecord':
            if r.get('stateNewStyles') == 'true':
                base = len(allfills)
                lbase = len(alllines)
                alllines += lstyles(r.find('lineStyles'))
                nf = r.find('fillStyles')
                if nf is not None and nf.find('fillStyles') is not None:
                    allfills += list(nf.find('fillStyles'))
            if r.get('stateMoveTo') == 'true':
                x = int(r.get('moveDeltaX')); y = int(r.get('moveDeltaY'))
            if r.get('stateFillStyle0') == 'true':
                v = int(r.get('fillStyle0')); f0 = v + base if v else 0
            if r.get('stateFillStyle1') == 'true':
                v = int(r.get('fillStyle1')); f1 = v + base if v else 0
            if r.get('stateLineStyle') == 'true':
                v = int(r.get('lineStyle')); ln = v + lbase if v else 0
            events.append(('S', r.get('stateMoveTo') == 'true' or r.get('stateLineStyle') == 'true', ln))
        elif t == 'StraightEdgeRecord':
            dx = int(r.get('deltaX')); dy = int(r.get('deltaY'))
            if r.get('generalLineFlag') != 'true':
                if r.get('vertLineFlag') == 'true': dx = 0
                else: dy = 0
            edges.append((f0, f1, ln, 'L', (x, y, x + dx, y + dy))); events.append(('E', len(edges) - 1))
            x += dx; y += dy
        elif t == 'CurvedEdgeRecord':
            cx = x + int(r.get('controlDeltaX')); cy = y + int(r.get('controlDeltaY'))
            ax = cx + int(r.get('anchorDeltaX')); ay = cy + int(r.get('anchorDeltaY'))
            edges.append((f0, f1, ln, 'Q', (x, y, cx, cy, ax, ay))); events.append(('E', len(edges) - 1))
            x, y = ax, ay
        elif t == 'EndShapeRecord':
            break
    colors = []
    for f in allfills:
        c = f.find('color')
        colors.append((f.get('fillStyleType'), None if c is None else (int(c.get('red')), int(c.get('green')), int(c.get('blue')))))
    b = el.find('shapeBounds')
    bounds = tuple(int(b.get(k)) for k in ('Xmin', 'Xmax', 'Ymin', 'Ymax'))
    lw = [w for w, _ in alllines]
    ls = [x for _, x in alllines]
    return {'edges': edges, 'events': events, 'lw': lw, 'ls': ls, 'fills': colors, 'bounds': bounds, 'tag': el.get('type'),
            'lines': len(shapes.find('lineStyles').find('lineStyles') or []) + len(shapes.find('lineStyles').find('lineStyles2') or [])}

def run_timeline(tags):
    """Return frames: list of (label, displaylist dict depth->dict(char, matrix, name, ratio, actions?))."""
    frames = []
    dl = {}
    label = None
    for t in tags:
        ty = t.get('type')
        if ty in ('PlaceObject2Tag', 'PlaceObjectTag', 'PlaceObject3Tag'):
            depth = int(t.get('depth'))
            m = t.find('matrix')
            if t.get('placeFlagMove') == 'true' and depth in dl:
                o = dict(dl[depth])
                if t.get('placeFlagHasCharacter') == 'true':
                    o = {'char': int(t.get('characterId')), 'name': None, 'matrix': (65536,0,0,65536,0,0), 'ratio': None, 'clipActions': False}
                    o.update({k: v for k, v in dl[depth].items() if k in ('name',)})
            else:
                o = {'char': int(t.get('characterId')), 'name': None, 'matrix': (65536,0,0,65536,0,0), 'ratio': None, 'clipActions': False}
            if m is not None and t.get('placeFlagHasMatrix', 'true') == 'true':
                o['matrix'] = mat_from(m)
            if t.get('placeFlagHasName') == 'true':
                o['name'] = t.get('name')
            if t.get('placeFlagHasRatio') == 'true':
                o['ratio'] = int(t.get('ratio'))
            if t.get('placeFlagHasClipActions') == 'true':
                o['clipActions'] = True
            if t.get('placeFlagHasClipDepth') == 'true':
                o['clip'] = int(t.get('clipDepth'))
            dl[depth] = o
        elif ty in ('RemoveObject2Tag', 'RemoveObjectTag'):
            dl.pop(int(t.get('depth')), None)
        elif ty == 'FrameLabelTag':
            label = t.get('name')
        elif ty == 'ShowFrameTag':
            frames.append((label, {k: dict(v) for k, v in dl.items()}))
            label = None
    return frames

def load(path):
    root = ET.parse(path).getroot()
    tags = root.find('tags')
    shapes, sprites = {}, {}
    for t in tags:
        ty = t.get('type')
        if ty and ty.startswith('DefineShape'):
            shapes[int(t.get('shapeId'))] = parse_shape(t)
        elif ty == 'DefineSpriteTag':
            sprites[int(t.get('spriteId'))] = run_timeline(t.find('subTags'))
    main = run_timeline(tags)
    return shapes, sprites, main
