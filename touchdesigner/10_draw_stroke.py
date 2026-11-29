# draw_stroke
# Type : Script CHOP — coller dans son DAT de callbacks, puis Setup Parameters.
# Entrées : hand_results (et pose_results pour le repère du corps).
# Tracé pour la reconnaissance unistroke (Max, unistroke.js) :
#   poing fermé = début du tracé, main rouverte = fin ; point suivi = centre de la paume ;
#   coordonnées dans le repère du corps (défaut) ou de l'image, y vers le haut ;
#   début et fin du tracé coupés, tracés trop courts rejetés, main perdue = annulation.
# Sortie CHOP : l_* et r_* : x y open closed drawing npts valid.
# OSC (côté : 0 = gauche, 1 = droite) :
#   /draw/start  côté
#   /draw/point  côté x y              (en direct, pour l'affichage)
#   /draw/stroke côté n x1 y1 x2 y2 ... (tracé nettoyé, pour apprendre / reconnaître)
#   /draw/cancel côté
# Dans Max : route -> mbegin / mpoint / mstroke / erase vers le jsui (voir max/README).
# Ne plus changer le miroir une fois les modèles enregistrés (le sens du tracé compte).
# Version du 10.11.2026.

import json, math

PALM = (0, 5, 9, 13, 17)                       # poignet + bases des doigts
FINGERS = [(5, 6, 7, 8), (9, 10, 11, 12), (13, 14, 15, 16), (17, 18, 19, 20)]
LS, RS, LH, RH = 11, 12, 23, 24                # tronc (pour le repère du corps)
SIDES = ('l', 'r')
CHANS = ['x', 'y', 'open', 'closed', 'drawing', 'npts', 'valid']

# ---------- paramètres ----------

def _float(page, name, label, default, lo, hi):
    p = page.appendFloat(name, label=label)[0]
    p.default = default
    p.val = default
    p.normMin = lo
    p.normMax = hi

def _toggle(page, name, label, default):
    p = page.appendToggle(name, label=label)[0]
    p.default = default
    p.val = default

def _str(page, name, label, default):
    p = page.appendStr(name, label=label)[0]
    p.default = default
    p.val = default

def _menu(page, name, label, names, labels, default):
    p = page.appendMenu(name, label=label)[0]
    p.menuNames = names
    p.menuLabels = labels
    p.default = default
    p.val = default

def _dat(page, name, label, default):
    p = page.appendDAT(name, label=label)[0]
    p.default = default
    p.val = default

def onSetupParameters(scriptOp):
    scriptOp.destroyCustomPars()

    page = scriptOp.appendCustomPage('Sources')
    _dat(page, 'Handsource', 'DAT hand_results', 'MediaPipe/hand_results')
    _dat(page, 'Posesource', 'DAT pose_results', 'MediaPipe/pose_results')
    _menu(page, 'Hand', 'Main qui dessine', ['r', 'l', 'both'],
          ['Droite', 'Gauche', 'Les deux'], 'r')
    _float(page,  'Minscore',  'Score min (handedness)', 0.5, 0.0, 1.0)
    _toggle(page, 'Swapsides', 'Inverser gauche/droite', False)

    page = scriptOp.appendCustomPage('Repère')
    _menu(page, 'Frame', 'Repère du tracé', ['image', 'body'],
          ['Image', 'Corps (centre et échelle du tronc)'], 'body')
    _toggle(page, 'Mirrorx', 'Miroir de x', True)
    _float(page,  'Smooth',  'Lissage du point (0 = aucun)', 0.3, 0.0, 0.9)

    page = scriptOp.appendCustomPage('Main')
    _float(page, 'Closet',   'Fermée sous (ouverture)',  0.35, 0.0, 1.0)
    _float(page, 'Opent',    'Ouverte au-dessus de',     0.55, 0.0, 1.0)
    _float(page, 'Fistdeg',  'Flexion du poing (°)',      220.0, 100.0, 300.0)
    _float(page, 'Confirm',  'Confirmation (ms)',           80.0, 0.0, 300.0)

    page = scriptOp.appendCustomPage('Tracé')
    _float(page, 'Trimstart', 'Couper au début (ms)',       80.0, 0.0, 500.0)
    _float(page, 'Trimend',   'Couper à la fin (ms)',      150.0, 0.0, 500.0)
    _float(page, 'Mindur',    'Durée min (ms)',             300.0, 0.0, 3000.0)
    _float(page, 'Minlen',    'Longueur min',                0.3, 0.0, 5.0)
    _float(page, 'Losstol',   'Tolérance de perte (ms)',    300.0, 0.0, 2000.0)

    page = scriptOp.appendCustomPage('OSC')
    _dat(page, 'Oscdat', 'DAT OSC Out', 'oscout1')
    _toggle(page, 'Oscsend',  'Envoyer en OSC', True)
    _toggle(page, 'Sendlive', 'Envoyer les points en direct', True)
    _str(page, 'Addr', 'Préfixe OSC', '/draw')
    return

# ---------- géométrie ----------

def _sub(a, b): return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
def _dot(a, b): return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
def _len(a):    return math.sqrt(_dot(a, a))

def _angle(u, v):
    nu, nv = _len(u), _len(v)
    if nu < 1e-9 or nv < 1e-9:
        return 0.0
    return math.degrees(math.acos(max(-1.0, min(1.0, _dot(u, v) / (nu * nv)))))

def _openness(h, fist):
    # 1 = main grande ouverte, 0 = poing (même calcul que hands_open)
    P = [(p['x'], p['y'], p['z']) for p in h]
    total = 0.0
    for mcp, pip, dip, tip in FINGERS:
        total += _angle(_sub(P[mcp], P[0]),   _sub(P[pip], P[mcp]))
        total += _angle(_sub(P[pip], P[mcp]), _sub(P[dip], P[pip]))
        total += _angle(_sub(P[dip], P[pip]), _sub(P[tip], P[dip]))
    return 1.0 - max(0.0, min(1.0, total / len(FINGERS) / fist))

def _load(dat):
    try:
        return json.loads(dat.text)
    except Exception:
        return {}

def _hands(data, P_):
    # {côté: (worldLandmarks, landmarks image)}
    res = data.get('gestureResults', {})
    world, img = res.get('worldLandmarks', []), res.get('landmarks', [])
    cats = res.get('handedness') or res.get('handednesses') or []
    out = {}
    for i, w in enumerate(world):
        if len(w) != 21 or i >= len(img) or i >= len(cats) or not cats[i]:
            continue
        c = cats[i][0]
        if c.get('score', 0.0) < P_.Minscore.eval():
            continue
        sd = {'left': 'l', 'right': 'r'}.get(c.get('categoryName', '').lower())
        if sd and P_.Swapsides.eval():
            sd = {'l': 'r', 'r': 'l'}[sd]
        if sd and sd not in out:
            out[sd] = (w, img[i])
    return out

def _body_frame(pose_data, ratio):
    # centre et échelle du tronc en coordonnées image corrigées, ou None
    try:
        p = pose_data['poseResults']['landmarks'][0]
    except Exception:
        return None
    if min(p[i].get('visibility', 1) for i in (LS, RS, LH, RH)) < 0.5:
        return None
    Q = lambda i: (p[i]['x'], (1.0 - p[i]['y']) * ratio)
    cx = sum(Q(i)[0] for i in (LS, RS, LH, RH)) / 4.0
    cy = sum(Q(i)[1] for i in (LS, RS, LH, RH)) / 4.0
    d1, d2 = math.dist(Q(LS), Q(RH)), math.dist(Q(RS), Q(LH))
    scale = 0.5 * (d1 + d2)
    return (cx, cy, scale) if scale > 1e-6 else None

# ---------- fin de tracé ----------

def _finish(s, now, P_):
    # Nettoie le tracé terminé ; renvoie la liste des points (x, y) ou None
    t0 = s['t_start'] + P_.Trimstart.eval() / 1000.0
    t1 = now - P_.Trimend.eval() / 1000.0
    pts = [(x, y) for t, x, y in s['pts'] if t0 <= t <= t1]
    if t1 - s['t_start'] < P_.Mindur.eval() / 1000.0 or len(pts) < 5:
        return None
    length = sum(math.dist(pts[i - 1], pts[i]) for i in range(1, len(pts)))
    unit = 1.0 if P_.Frame.eval() == 'body' else 1.0 / 5.0   # en image, 1 = largeur
    if length < P_.Minlen.eval() * unit:
        return None
    return pts

# ---------- calcul ----------

def onCook(scriptOp):
    scriptOp.clear()
    scriptOp.numSamples = 1
    P_ = scriptOp.par
    S = scriptOp.storage
    st = S.get('st') or {sd: {'closed': False, 'drawing': False, 'pts': []} for sd in SIDES}

    hand_dat = P_.Handsource.eval()
    h = hash(hand_dat.text) if hand_dat is not None else None
    fresh = h is not None and h != S.get('drv')        # nouvelle donnée des mains
    S['drv'] = h

    msgs = []
    want = SIDES if P_.Hand.eval() == 'both' else (P_.Hand.eval(),)
    pre = P_.Addr.eval()

    if fresh:
        now = absTime.seconds
        data = _load(hand_dat)
        r = data.get('resolution', {})
        ratio = r.get('height', 720) / r.get('width', 1280)
        hands = _hands(data, P_)
        frame = None
        if P_.Frame.eval() == 'body' and P_.Posesource.eval() is not None:
            frame = _body_frame(_load(P_.Posesource.eval()), ratio)
            if frame:
                S['frame'] = frame
            frame = frame or S.get('frame')              # dernier repère connu

        for sd in want:
            s = st[sd]
            side_id = 1 if sd == 'r' else 0
            if sd not in hands:
                s['valid'] = 0
                # main perdue trop longtemps pendant un tracé : on annule
                if s['drawing'] and now - s.get('seen', now) > P_.Losstol.eval() / 1000.0:
                    s['drawing'], s['pts'] = False, []
                    msgs.append((pre + '/cancel', [side_id]))
                continue
            s['valid'], s['seen'] = 1, now
            world, img = hands[sd]

            # Point : centre de la paume, en coordonnées image corrigées
            x = sum(img[i]['x'] for i in PALM) / len(PALM)
            y = (1.0 - sum(img[i]['y'] for i in PALM) / len(PALM)) * ratio
            if P_.Frame.eval() == 'body' and frame:
                cx, cy, sc = frame
                x, y = (x - cx) / sc, (y - cy) / sc
            if P_.Mirrorx.eval():
                x = -x if P_.Frame.eval() == 'body' else 1.0 - x
            a = P_.Smooth.eval()
            if 'x' in s and a > 0:
                x, y = a * s['x'] + (1 - a) * x, a * s['y'] + (1 - a) * y
            s['x'], s['y'] = x, y

            # Ouverture et état fermé, avec hystérésis puis confirmation
            o = _openness(world, P_.Fistdeg.eval())
            s['open'] = o
            raw = s['closed']
            if o < P_.Closet.eval():
                raw = True
            elif o > P_.Opent.eval():
                raw = False
            if raw != s['closed']:
                if s.get('cand') != raw:
                    s['cand'], s['cand_t'] = raw, now
                elif now - s['cand_t'] >= P_.Confirm.eval() / 1000.0:
                    s['closed'] = raw
                    s['cand'] = None
                    if raw:                                  # main fermée : début du tracé
                        s['drawing'], s['pts'], s['t_start'] = True, [], s['cand_t']
                        msgs.append((pre + '/start', [side_id]))
                    elif s['drawing']:                       # main rouverte : fin du tracé
                        s['drawing'] = False
                        pts = _finish(s, s['cand_t'], P_)
                        if pts:
                            flat = [float(v) for p in pts for v in p]
                            msgs.append((pre + '/stroke', [side_id, len(pts)] + flat))
                        else:
                            msgs.append((pre + '/cancel', [side_id]))
                        s['pts'] = []
            else:
                s['cand'] = None

            if s['drawing']:
                s['pts'].append((now, x, y))
                if P_.Sendlive.eval():
                    msgs.append((pre + '/point', [side_id, float(x), float(y)]))

    S['st'] = st

    for sd in SIDES:
        s = st[sd]
        vals = {'x': s.get('x', 0.0), 'y': s.get('y', 0.0), 'open': s.get('open', 0.0),
                'closed': float(s['closed']), 'drawing': float(s['drawing']),
                'npts': float(len(s['pts'])), 'valid': float(s.get('valid', 0))}
        for n in CHANS:
            scriptOp.appendChan(sd + '_' + n)[0] = vals[n]

    # ---------- envoi OSC ----------
    if msgs and P_.Oscsend.eval():
        osc = P_.Oscdat.eval()
        if osc is not None and hasattr(osc, 'sendOSC'):
            for addr, args in msgs:
                osc.sendOSC(addr, args)
        elif osc is not None:
            debug('Oscdat doit être un OSC Out DAT, pas', osc.OPType)
    return
