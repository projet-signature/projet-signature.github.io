# draw_stroke
# Type : Script CHOP — coller dans son DAT de callbacks, puis Setup Parameters.
# Entrées : hand_results (et pose_results pour le repère du corps).
# Tracé pour la reconnaissance unistroke (Max, unistroke.js) :
#   poing fermé = début du tracé, main rouverte = fin (au-dessus du seuil, ou ouverture remontée d'un écart
#   par rapport au poing du tracé : main ouverte vue par la tranche) ; point suivi = centre de la paume ;
#   coordonnées dans le repère du corps (défaut) ou de l'image, y vers le haut ;
#   début et fin du tracé coupés, tracés trop courts rejetés ;
#   main perdue pendant un tracé : le poignet de la pose prend le relais (décalé pour rester sur la paume),
#   jusqu'au retour de la main (ouverte = fin) ; au bout de « Durée max du relais » sans la main, le tracé
#   est annulé (raison perte : un vrai geste se termine main ouverte et visible) ;
#   sans relais possible (pose absente), main perdue plus de « Tolérance de perte » = annulation ;
#   main verrouillée pendant le tracé : une main étiquetée du bon côté mais dont le poignet est loin du
#   poignet de la pose choisi au début (erreur d'étiquette de MediaPipe), ou un point qui saute trop loin
#   d'une image à l'autre, est ignoré (le relais prend la suite).
# Sortie CHOP : l_* et r_* : x y open closed drawing npts valid ; strokes, cancels (compteurs).
# OSC (côté : 0 = gauche, 1 = droite) :
#   /draw/start  côté
#   /draw/point  côté x y              (en direct, pour l'affichage)
#   /draw/stroke côté n x1 y1 x2 y2 ... (tracé nettoyé, pour apprendre / reconnaître)
#   /draw/cancel côté raison           (raison : perte, court, petit, long)
# Dans Max : route -> mbegin / mpoint / mstroke / erase vers le jsui (voir max/README).
# Pour 14_unistroke (reconnaissance dans TD), le script garde dans sa mémoire (storage) :
#   'last'   : dernier tracé accepté {id, side, pts (repère du tracé), img (coordonnées image), frame, mirror}
#   'cancel' : dernière annulation {id, side, reason, img}
#   'st'     : état de chaque main, dont le tracé en cours ('img' = points en coordonnées image)
# Ne plus changer le miroir une fois les modèles enregistrés (le sens du tracé compte).
# Version du 02.12.2026 23:45
# Historique :
#   10.11.2026        première version
#   02.12.2026 21:00  raison des annulations (perte, court, petit), points image, liaison avec 14_unistroke
#   02.12.2026 22:55  relais par le poignet de la pose quand la main est perdue
#   02.12.2026 23:05  durée max du tracé (raison long)
#   02.12.2026 23:20  fin du relais sans la main = annulation (perte), et non plus tracé accepté
#   02.12.2026 23:30  main verrouillée pendant le tracé (erreurs d'étiquette gauche/droite), garde-fou des sauts
#   02.12.2026 23:45  fin du tracé aussi quand l'ouverture remonte d'un écart par rapport au poing (Openrel) ;
#                     garde-fou des sauts : après 3 sauts de suite, la nouvelle position est admise

import json, math

PALM = (0, 5, 9, 13, 17)                       # poignet + bases des doigts
FINGERS = [(5, 6, 7, 8), (9, 10, 11, 12), (13, 14, 15, 16), (17, 18, 19, 20)]
LS, RS, LH, RH = 11, 12, 23, 24                # tronc (pour le repère du corps)
SIDES = ('l', 'r')
CHANS = ['x', 'y', 'open', 'closed', 'drawing', 'npts', 'valid', 'relay']
POSE_WRISTS = (15, 16)                          # poignets de la pose (côté choisi par proximité)
FRAME_UNIT = {'body': 1.0, 'image': 0.2}         # unité de longueur : tronc, ou 1/5 de la largeur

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
    _float(page, 'Openrel',  'Fin si l\'ouverture remonte de (0 = seuil seul)', 0.3, 0.0, 1.0)

    page = scriptOp.appendCustomPage('Tracé')
    _float(page, 'Trimstart', 'Couper au début (ms)',       80.0, 0.0, 500.0)
    _float(page, 'Trimend',   'Couper à la fin (ms)',      150.0, 0.0, 500.0)
    _float(page, 'Mindur',    'Durée min (ms)',             300.0, 0.0, 3000.0)
    _float(page, 'Maxdur',    'Durée max (ms, 0 = aucune)',  5000.0, 0.0, 30000.0)
    _float(page, 'Minlen',    'Longueur min',                0.3, 0.0, 5.0)
    _float(page, 'Losstol',   'Tolérance de perte (ms)',    300.0, 0.0, 2000.0)
    _toggle(page, 'Verbose',  'Journal des tracés dans le Textport', True)

    page = scriptOp.appendCustomPage('Relais')
    _toggle(page, 'Posefallback', 'Poignet de la pose si la main est perdue', True)
    _float(page,  'Relaymax',     'Durée max du relais (ms)', 3000.0, 0.0, 10000.0)
    _float(page,  'Posevis',      'Visibilité min du poignet (pose)', 0.5, 0.0, 1.0)
    _toggle(page, 'Locklabel',    'Verrouiller la main pendant le tracé (poignet de la pose)', True)
    _float(page,  'Maxjump',      "Saut max d'une image à l'autre (largeur, 0 = aucun)", 0.15, 0.0, 1.0)

    page = scriptOp.appendCustomPage('OSC')
    _dat(page, 'Oscdat', 'DAT OSC Out', 'oscout2')
    _toggle(page, 'Oscsend',  'Envoyer en OSC', True)
    _toggle(page, 'Sendlive', 'Envoyer les points en direct', True)
    _str(page, 'Addr', 'Préfixe OSC', '/draw')
    page.appendPulse('Printnames', label='Afficher les formats OSC')
    return

def onPulse(par):
    if par.name == 'Printnames':
        a = par.owner.par.Addr.eval()
        print(a + '/start côté   (0 = gauche, 1 = droite)')
        print(a + '/point côté x y')
        print(a + '/stroke côté n x1 y1 ... xn yn')
        print(a + '/cancel côté raison   (perte, court, petit, long)')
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
    # Nettoie le tracé terminé : renvoie (points, points image, raison, détail) ;
    # points = None si le tracé est rejeté (raison : 'court' ou 'petit')
    t0 = s['t_start'] + P_.Trimstart.eval() / 1000.0
    t1 = now - P_.Trimend.eval() / 1000.0
    keep = [i for i, p in enumerate(s['pts']) if t0 <= p[0] <= t1]
    pts = [(s['pts'][i][1], s['pts'][i][2]) for i in keep]
    old = s.get('img', [])
    img = [(old[i][1], old[i][2]) for i in keep if i < len(old)]
    dur = t1 - s['t_start']
    length = sum(math.dist(pts[i - 1], pts[i]) for i in range(1, len(pts)))
    unit = FRAME_UNIT.get(P_.Frame.eval(), 1.0)
    detail = 'durée %d ms, %d points, longueur %.2f' % (max(0.0, dur) * 1000, len(pts), length / unit)
    if dur < P_.Mindur.eval() / 1000.0 or len(pts) < 5:
        return None, img, 'court', detail
    if length < P_.Minlen.eval() * unit:
        return None, img, 'petit', detail
    return pts, img, '', detail

def _place(s, x, y, frame, P_):
    # (x, y) en coordonnées image corrigées -> point du tracé (repère, miroir, lissage) et point image
    xi, yi = x, y
    if P_.Frame.eval() == 'body' and frame:
        cx, cy, sc = frame
        x, y = (x - cx) / sc, (y - cy) / sc
    if P_.Mirrorx.eval():
        x = -x if P_.Frame.eval() == 'body' else 1.0 - x
    a = P_.Smooth.eval()
    if 'x' in s and a > 0:
        x, y = a * s['x'] + (1 - a) * x, a * s['y'] + (1 - a) * y
    if 'xi' in s and a > 0:                          # (absent dans la mémoire d'une ancienne version)
        xi, yi = a * s['xi'] + (1 - a) * xi, a * s['yi'] + (1 - a) * yi
    s['x'], s['y'], s['xi'], s['yi'] = x, y, xi, yi
    return x, y, xi, yi

def _pose_img(pose, ratio):
    # poignets de la pose en coordonnées image corrigées : {indice: (x, y, visibilité)}
    try:
        p = pose['poseResults']['landmarks'][0]
    except Exception:
        return {}
    return {i: (p[i]['x'], (1.0 - p[i]['y']) * ratio, p[i].get('visibility', 1.0))
            for i in POSE_WRISTS if i < len(p)}

def _end_stroke(S, s, sd, t_end, P_, msgs, verbose, how=''):
    # fin du tracé : tracé accepté (/stroke) ou rejeté (/cancel)
    pre, side_id = P_.Addr.eval(), (1 if sd == 'r' else 0)
    s['drawing'] = False
    pts, pimg, why, detail = _finish(s, t_end, P_)
    if s.get('nrelay'):
        detail += ', dont %d par la pose' % s['nrelay']
    if s.get('nreject'):
        detail += ', %d points ignorés (autre main ou saut)' % s['nreject']
    if pts:
        flat = [float(v) for p in pts for v in p]
        msgs.append((pre + '/stroke', [side_id, len(pts)] + flat))
        S['nstroke'] = S.get('nstroke', 0) + 1
        S['last'] = {'id': S['nstroke'], 'side': sd, 'pts': pts, 'img': pimg,
                     'frame': P_.Frame.eval(), 'mirror': bool(P_.Mirrorx.eval())}
        if verbose:
            print('draw_stroke : tracé %d (%s) accepté%s, %s' % (S['nstroke'], sd, how, detail))
    else:
        S['ncancel'] = S.get('ncancel', 0) + 1
        S['cancel'] = {'id': S['ncancel'], 'side': sd, 'reason': why, 'img': pimg}
        msgs.append((pre + '/cancel', [side_id, why]))
        if verbose:
            print('draw_stroke : tracé annulé (%s, %s)%s, %s ; minimum %d ms et longueur %.2f'
                  % (sd, why, how, detail, P_.Mindur.eval(), P_.Minlen.eval()))
    s['pts'], s['img'], s['relay'], s['nrelay'], s['nreject'] = [], [], 0, 0, 0

# ---------- calcul ----------

def onCook(scriptOp):
    scriptOp.clear()
    scriptOp.numSamples = 1
    P_ = scriptOp.par
    S = scriptOp.storage
    st = S.get('st') or {sd: {'closed': False, 'drawing': False, 'pts': [], 'img': []} for sd in SIDES}
    verbose = P_.Verbose.eval()

    hand_dat = P_.Handsource.eval()
    pose_dat = P_.Posesource.eval()
    h = hash(hand_dat.text) if hand_dat is not None else None
    if h is not None and pose_dat is not None and P_.Posefallback.eval():
        h = hash((h, pose_dat.text))                     # nouvelle donnée des mains ou de la pose
    fresh = h is not None and h != S.get('drv')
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
        pose = _load(pose_dat) if pose_dat is not None else {}
        frame = None
        if P_.Frame.eval() == 'body' and pose:
            frame = _body_frame(pose, ratio)
            if frame:
                S['frame'] = frame
            frame = frame or S.get('frame')              # dernier repère connu
        wrists = _pose_img(pose, ratio) if P_.Posefallback.eval() else {}

        for sd in want:
            s = st[sd]
            side_id = 1 if sd == 'r' else 0
            if s['drawing'] and P_.Maxdur.eval() > 0 and now - s['t_start'] > P_.Maxdur.eval() / 1000.0:
                # tracé trop long (main restée fermée) : annulé ; il faut rouvrir la main pour recommencer
                S['ncancel'] = S.get('ncancel', 0) + 1
                S['cancel'] = {'id': S['ncancel'], 'side': sd, 'reason': 'long',
                               'img': [(p[1], p[2]) for p in s.get('img', [])]}
                msgs.append((pre + '/cancel', [side_id, 'long']))
                if verbose:
                    print('draw_stroke : tracé annulé (%s, long), plus de %d ms ; rouvrir la main pour recommencer'
                          % (sd, P_.Maxdur.eval()))
                s['drawing'], s['pts'], s['img'], s['relay'], s['nrelay'] = False, [], [], 0, 0
            # pendant un tracé : la main reçue est-elle bien la même ? (étiquette gauche/droite, saut)
            foreign = ''
            if sd in hands and s['drawing']:
                im = hands[sd][1]
                fx = sum(im[i]['x'] for i in PALM) / len(PALM)
                fy = (1.0 - sum(im[i]['y'] for i in PALM) / len(PALM)) * ratio
                hx0, hy0 = im[0]['x'], (1.0 - im[0]['y']) * ratio
                lk = wrists.get(s.get('lock'))
                if (P_.Locklabel.eval() and lk and lk[2] >= P_.Posevis.eval()
                        and math.hypot(lk[0] - hx0, lk[1] - hy0) > 0.1):
                    foreign = 'autre main'
                elif (P_.Maxjump.eval() > 0 and s.get('lastraw')
                        and math.hypot(fx - s['lastraw'][0], fy - s['lastraw'][1]) > P_.Maxjump.eval()):
                    s['njump'] = s.get('njump', 0) + 1
                    if s['njump'] <= 3:                      # au-delà de 3 sauts de suite : nouvelle position admise
                        foreign = 'saut'
                if foreign != 'saut':
                    s['njump'] = 0
                if foreign:
                    s['nreject'] = s.get('nreject', 0) + 1
            if sd not in hands or foreign:
                s['valid'] = 0
                if not s['drawing']:
                    continue
                lost = now - s.get('seen', now)
                w = wrists.get(s.get('lock') if s.get('lock') is not None else s.get('pidx'))
                if w and w[2] >= P_.Posevis.eval() and lost <= P_.Relaymax.eval() / 1000.0:
                    # relais : poignet de la pose + décalage poignet -> paume mesuré en dernier
                    ox, oy = s.get('poff', (0.0, 0.0))
                    x, y, xi, yi = _place(s, w[0] + ox, w[1] + oy, frame, P_)
                    s['lastraw'] = (w[0] + ox, w[1] + oy)
                    s['relay'] = 1
                    s['nrelay'] = s.get('nrelay', 0) + 1
                    s['pts'].append((now, x, y))
                    s.setdefault('img', []).append((now, xi, yi))
                    if P_.Sendlive.eval():
                        msgs.append((pre + '/point', [side_id, float(x), float(y)]))
                elif s.get('relay') or lost > P_.Losstol.eval() / 1000.0:
                    # pas de relais possible : main perdue trop longtemps, on annule
                    S['ncancel'] = S.get('ncancel', 0) + 1
                    S['cancel'] = {'id': S['ncancel'], 'side': sd, 'reason': 'perte',
                                   'img': [(p[1], p[2]) for p in s.get('img', [])]}
                    why = ('main perdue plus de %d ms, fin du relais par la pose (%d points)'
                           % (P_.Relaymax.eval(), s.get('nrelay', 0)) if s.get('relay') else
                           'main perdue plus de %d ms, pas de relais par la pose' % P_.Losstol.eval())
                    s['drawing'], s['pts'], s['img'], s['relay'], s['nrelay'], s['nreject'] = \
                        False, [], [], 0, 0, 0
                    msgs.append((pre + '/cancel', [side_id, 'perte']))
                    if verbose:
                        print('draw_stroke : tracé annulé (%s), %s' % (sd, why))
                continue
            s['valid'], s['seen'], s['relay'] = 1, now, 0
            world, img = hands[sd]

            # Point : centre de la paume, en coordonnées image corrigées
            px = sum(img[i]['x'] for i in PALM) / len(PALM)
            py = (1.0 - sum(img[i]['y'] for i in PALM) / len(PALM)) * ratio
            # poignet de la pose le plus proche du poignet de la main, et décalage poignet -> paume
            hx, hy = img[0]['x'], (1.0 - img[0]['y']) * ratio
            near = [(math.hypot(w[0] - hx, w[1] - hy), i) for i, w in wrists.items()
                    if w[2] >= P_.Posevis.eval()]
            if near:
                d, i = min(near)
                # moins de 10 % de la largeur de l'image ; pendant un tracé, seulement le poignet verrouillé
                if d < 0.1 and (not s['drawing'] or s.get('lock') is None or i == s['lock']):
                    s['pidx'], s['poff'] = i, (px - wrists[i][0], py - wrists[i][1])
                    if s['drawing'] and s.get('lock') is None:
                        s['lock'] = i
            s['lastraw'] = (px, py)
            x, y, xi, yi = _place(s, px, py, frame, P_)

            # Ouverture et état fermé, avec hystérésis puis confirmation
            o = _openness(world, P_.Fistdeg.eval())
            s['open'] = o
            if s['drawing']:
                s['omin'] = min(s.get('omin', o), o)          # poing le plus serré du tracé
            rel = P_.Openrel.eval()
            relopen = (s['drawing'] and rel > 0 and o > s.get('omin', o) + rel
                       and o > P_.Closet.eval() + 0.1)        # ouverture remontée nettement
            raw = s['closed']
            if o > P_.Opent.eval() or relopen:
                raw = False
            elif o < P_.Closet.eval():
                raw = True
            if not raw and s['closed']:
                s['endhow'] = '' if o > P_.Opent.eval() else ' (fin par écart d\'ouverture %.2f -> %.2f)' % (s.get('omin', o), o)
            if raw != s['closed']:
                if s.get('cand') != raw:
                    s['cand'], s['cand_t'] = raw, now
                elif now - s['cand_t'] >= P_.Confirm.eval() / 1000.0:
                    s['closed'] = raw
                    s['cand'] = None
                    if raw:                                  # main fermée : début du tracé
                        s['drawing'], s['pts'], s['img'], s['t_start'] = True, [], [], s['cand_t']
                        s['nrelay'], s['nreject'], s['lock'] = 0, 0, s.get('pidx')
                        s['omin'] = o
                        msgs.append((pre + '/start', [side_id]))
                    elif s['drawing']:                       # main rouverte : fin du tracé
                        _end_stroke(S, s, sd, s['cand_t'], P_, msgs, verbose, s.get('endhow', ''))
            else:
                s['cand'] = None

            if s['drawing']:
                s['pts'].append((now, x, y))
                s.setdefault('img', []).append((now, xi, yi))
                if P_.Sendlive.eval():
                    msgs.append((pre + '/point', [side_id, float(x), float(y)]))

    S['st'] = st

    for sd in SIDES:
        s = st[sd]
        vals = {'x': s.get('x', 0.0), 'y': s.get('y', 0.0), 'open': s.get('open', 0.0),
                'closed': float(s['closed']), 'drawing': float(s['drawing']),
                'npts': float(len(s['pts'])), 'valid': float(s.get('valid', 0)),
                'relay': float(s.get('relay', 0))}
        for n in CHANS:
            scriptOp.appendChan(sd + '_' + n)[0] = vals[n]
    scriptOp.appendChan('strokes')[0] = float(S.get('nstroke', 0))
    scriptOp.appendChan('cancels')[0] = float(S.get('ncancel', 0))

    # ---------- envoi OSC ----------
    if msgs and P_.Oscsend.eval():
        osc = P_.Oscdat.eval()
        if osc is not None and hasattr(osc, 'sendOSC'):
            for addr, args in msgs:
                osc.sendOSC(addr, args)
        elif osc is not None:
            debug('Oscdat doit être un OSC Out DAT, pas', osc.OPType)
    return
