#!/usr/bin/env python3
"""Générateur du site SigNature (même principe et même feuille de style qu'EMC Studio, accent bleu ciel).

python3 _atelier/build.py <racine du dépôt> <dossier de sortie>

Sources :
  site/scripts.yaml   description des scripts (résumé, entrées, sorties, messages OSC, notes)
  site/pages/*.md     pages de texte (démarrer, conventions, tests, patch)
  touchdesigner/*.py  le tableau des réglages de chaque script est lu dans onSetupParameters
"""
import ast, html, math, hashlib, re, shutil, sys
from pathlib import Path
import markdown, yaml

ROOT = Path(sys.argv[1]); OUT = Path(sys.argv[2])
ASSETS = ROOT / '_atelier' / 'assets'
REPO = 'https://github.com/projet-signature/projet-signature.github.io'
esc = lambda s: html.escape(str(s), quote=True)
md = lambda s: markdown.markdown(re.sub(r'(^|\n)([^|\n][^\n]*)\n(- |\d+\. |\|)', r'\1\2\n\n\3', s), extensions=['fenced_code', 'tables', 'attr_list'])
mdi = lambda s: re.sub(r'^<p>|</p>$', '', md(str(s)).strip())
RATE = {'continu': 'en continu', 'donnee': 'à chaque donnée', 'evenement': 'par événement'}
NAV = [('apropos', 'À propos'), ('oeuvres', 'Œuvres'), ('evenements', 'Événements'), ('framework', 'Framework')]
FW = {'demarrer', 'scripts', 'osc', 'conventions', 'tests', 'patch', 'framework'}
LIC = (f'Code <a href="{REPO}/blob/main/LICENSE">MIT</a> · textes '
       '<a href="https://creativecommons.org/licenses/by/4.0/deed.fr">CC BY 4.0</a>')

# ---------- habillage ----------

def trace(seed, W=1152, H=180):
    h = int(hashlib.md5(seed.encode()).hexdigest()[:8], 16)
    k = 9 + h % 7; m = 1.5 + (h >> 4) % 5 * 0.5; ph = (h >> 8) % 100 / 100 * math.pi
    f = lambda x: H/2 - H*0.34 * (0.3 + 0.7*math.sin(math.pi*x/W)) * math.sin(x/W*math.pi*k + ph) * math.cos(x/W*math.pi*m)
    return ''.join(('L' if x else 'M') + f'{x} {f(x):.1f}' for x in range(0, W+1, 3))

def trace_f(seed, W=1152, H=180):
    h = int(hashlib.md5(seed.encode()).hexdigest()[:8], 16)
    k = 9 + h % 7; m = 1.5 + (h >> 4) % 5 * 0.5; ph = (h >> 8) % 100 / 100 * math.pi
    return lambda x: H/2 - H*0.34 * (0.3 + 0.7*math.sin(math.pi*x/W)) * math.sin(x/W*math.pi*k + ph) * math.cos(x/W*math.pi*m)

def scope_signature(ntabs, label='40 ms / div'):
    """La forme d'onde de l'accueil : la trace écrit « SigNature » d'un seul trait (voir signature.py)."""
    import json as _j
    g = _j.loads((ROOT / '_atelier' / 'signature.json').read_text())
    W, H = 1152, 180
    def y_at(x):   # le point le plus bas de la trace autour de x : le trait des rubriques part du bas des lettres
        ys = [py for px, py in g['pts'] if abs(px - x) < 4]
        return max(ys) if ys else H / 2
    marks = ''
    for i in range(ntabs):
        x = i * W / ntabs + 18; y = y_at(x)
        l = f'calc({i*100/ntabs:.4f}% + 18px)'; tp = f'{y/H*100:.2f}%'
        marks += f'<span class="tap" style="left:{l};top:{tp}"></span><span class="dot" style="left:{l};top:{tp}"></span>'
    extra = ''.join(f'<path class="tr" d="{e}"/>' for e in g.get('extra', [])) + ''.join(f'<circle class="tr" cx="{x}" cy="{y}" r="{r}"/>' for x, y, r in g.get('circles', [])) + ''.join(f'<path class="ink" d="{p}"/>' for p in g.get('ink', []))
    return (f'<div class="scope sig" aria-label="SigNature, écrit à la main dans la forme d\u2019onde"><div class="axis"></div>'
            f'<svg viewBox="0 0 {W} {H}" preserveAspectRatio="xMidYMid meet"><path class="tr" d="{g["d"]}"/>{extra}'
            f'</svg>{marks}<span class="div">{label}</span></div>')

def logo_svg():
    """La signature en trait fin, pour le logo en haut de chaque page (lignes médianes de la signature manuscrite)."""
    import json as _j
    g = _j.loads((ROOT / '_atelier' / 'signature.json').read_text())
    xs = [float(v) for c in g['center'] for v in re.findall(r'(-?[\d.]+) -?[\d.]+', c)]
    ys = [float(v) for c in g['center'] for v in re.findall(r'-?[\d.]+ (-?[\d.]+)', c)]
    x0, x1, y0, y1 = min(xs) - 3, max(xs) + 3, min(ys) - 3, max(ys) + 3
    paths = ''.join(f'<path d="{c}"/>' for c in g['center'])
    cx, cy, r = g['circles'][0] if g.get('circles') else (0, 0, 0)
    return (f'<svg class="logo" viewBox="{x0:.0f} {y0:.0f} {x1-x0:.0f} {y1-y0:.0f}" role="img" aria-label="SigNature">'
            f'{paths}<circle cx="{cx}" cy="{cy}" r="{r}"/></svg>')

def scope(seed, H=180, label='40 ms / div', taps=(), ntabs=0):
    f = trace_f(seed, H=H)
    if ntabs:   # traits alignés sur des colonnes : i/n de la largeur + 18 px (comme le texte des colonnes)
        pos = [(f'calc({i*100/ntabs:.4f}% + 18px)', i * 1152 / ntabs + 18) for i in range(ntabs)]
    else:
        pos = [(f'{x/1152*100:.3f}%', x) for x in taps]
    marks = ''.join(f'<span class="tap" style="left:{l};top:{f(x):.1f}px"></span>'
                    f'<span class="dot" style="left:{l};top:{f(x):.1f}px"></span>' for l, x in pos)
    return (f'<div class="scope" style="--h:{H}px" aria-hidden="true"><div class="axis"></div>'
            f'<svg viewBox="0 0 1152 {H}" preserveAspectRatio="none"><path class="tr" d="{trace(seed, H=H)}"/></svg>'
            f'{marks}<span class="div">{label}</span></div>')

def shell(title, depth, here, body):
    r = '../' * depth
    cur = 'framework' if here in FW else here
    nav = ''.join(f'<a class="nl" href="{r}{k}/index.html"{" aria-current=page" if k == cur else ""}>{v}</a>' for k, v in NAV)
    crumb = (f'<span class="crumb">›</span><a class="crumb" href="{r}framework/index.html">Framework</a>'
             if here in FW and here != 'framework' else '')
    return f'''<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(title)}</title>
<link rel="stylesheet" href="{r}assets/sig.css">
</head>
<body>
<div class="wrap">
<header class="top"><span class="home"><a href="{r}index.html">{LOGO}</a>{crumb}</span><nav class="topnav">{nav}</nav></header>
{body}
<footer><span>SigNature · composition gestuelle · Gilbert Nouno</span><span>{LIC}</span></footer>
</div>
<script>
document.querySelectorAll('button.copy').forEach(b=>b.addEventListener('click',()=>{{
 const t=b.closest('.code').querySelector('pre').innerText;navigator.clipboard.writeText(t).then(()=>{{b.textContent='Copié';setTimeout(()=>b.textContent='Copier',1200)}})}}));
</script>
</body>
</html>
'''

def write(rel, text):
    p = OUT / rel; p.parent.mkdir(parents=True, exist_ok=True); p.write_text(text)

# ---------- lecture des réglages dans onSetupParameters ----------

def _lit(node):
    try:
        return ast.literal_eval(node)
    except Exception:
        return ast.unparse(node)

def read_params(path):
    """Liste de dicts {page, name, label, kind, default, range, choices} dans l'ordre du panneau."""
    try:
        tree = ast.parse(path.read_text())
    except Exception:
        return []
    fn = next((n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'onSetupParameters'), None)
    if fn is None:
        return []
    out, page, var = [], '', {}
    KIND = {'_float': 'nombre', '_int': 'entier', '_toggle': 'case', '_str': 'texte', '_menu': 'menu',
            '_dat': 'DAT', '_chop': 'CHOP'}
    APP = {'appendFloat': 'nombre', 'appendInt': 'entier', 'appendToggle': 'case', 'appendStr': 'texte',
           'appendMenu': 'menu', 'appendDAT': 'DAT', 'appendCHOP': 'CHOP', 'appendOP': 'opérateur',
           'appendPulse': 'bouton', 'appendTOP': 'TOP', 'appendXY': 'nombres', 'appendRGB': 'couleur'}

    def call_of(node):
        if isinstance(node, ast.Subscript):
            node = node.value
        return node if isinstance(node, ast.Call) else None

    def handle_call(c, target=None):
        nonlocal page
        f = c.func
        fname = f.id if isinstance(f, ast.Name) else (f.attr if isinstance(f, ast.Attribute) else '')
        if fname == 'appendCustomPage' and c.args:
            page = _lit(c.args[0]); return
        if fname in KIND and len(c.args) >= 3:
            a = c.args
            d = dict(page=page, name=_lit(a[1]), label=_lit(a[2]), kind=KIND[fname], default='', range='', choices='')
            if fname == '_menu' and len(a) >= 6:
                d['default'] = _lit(a[5]); labs = _lit(a[4]); names = _lit(a[3])
                if isinstance(labs, list) and isinstance(names, list) and isinstance(d['default'], str) and d['default'] in names:
                    d['default'] = labs[names.index(d['default'])]
                d['choices'] = ' / '.join(labs) if isinstance(labs, list) else ''
            elif len(a) >= 4:
                d['default'] = _lit(a[3])
            if fname == '_float' and len(a) >= 6:
                d['range'] = f'{_lit(a[4])} – {_lit(a[5])}'
            out.append(d); return
        if fname in APP and c.args:
            label = next((_lit(k.value) for k in c.keywords if k.arg == 'label'), '')
            d = dict(page=page, name=_lit(c.args[0]), label=label, kind=APP[fname], default='', range='', choices='')
            out.append(d)
            if target:
                var[target] = d

    def visit(stmts):
        for s in stmts:
            if isinstance(s, (ast.For, ast.If, ast.With)):
                visit(s.body); visit(getattr(s, 'orelse', []))
                continue
            if isinstance(s, ast.Expr):
                c = call_of(s.value)
                if c: handle_call(c)
            elif isinstance(s, ast.Assign):
                t = s.targets[0]
                c = call_of(s.value)
                if c and isinstance(t, ast.Name):
                    handle_call(c, t.id)
                elif isinstance(t, ast.Attribute) and isinstance(t.value, ast.Name) and t.value.id in var:
                    d = var[t.value.id]
                    if t.attr == 'default': d['default'] = _lit(s.value)
                    elif t.attr == 'normMin': d['_lo'] = _lit(s.value)
                    elif t.attr == 'normMax': d['_hi'] = _lit(s.value)
                    elif t.attr == 'menuLabels':
                        v = _lit(s.value); d['choices'] = ' / '.join(v) if isinstance(v, list) else ''
                    if '_lo' in d and '_hi' in d:
                        d['range'] = f"{d['_lo']} – {d['_hi']}"
    visit(fn.body)
    for d in out:
        if d['kind'] == 'case' and isinstance(d['default'], bool):
            d['default'] = 'oui' if d['default'] else 'non'
        if d['kind'] == 'case' and d['default'] in (0, 1):
            d['default'] = 'oui' if d['default'] else 'non'
    return out

# ---------- tableaux OSC ----------

def value_rows(o):
    rows, i, total_ok = [], 0, True
    for n, name, desc in o['values']:
        if isinstance(n, int):
            idx = str(i) if n == 1 else f'{i}–{i+n-1}'
            i += n
        else:
            idx = f'{i}…'; total_ok = False
        rows.append((idx, name, desc))
    if total_ok and isinstance(o.get('n'), int) and i != o['n']:
        raise SystemExit(f"scripts.yaml : {o['addr']} annonce {o['n']} valeurs, la liste en donne {i}")
    return rows

def osc_block(o, ports, link=None):
    dat = o.get('dat', '')
    port = ports.get(dat, {}).get('port', '')
    head = f'<a href="{link}">{esc(o["addr"])}</a>' if link else esc(o['addr'])
    via = f' · via <code>{esc(o["via"])}</code>' if o.get('via') else ''
    sep = ' · un message par valeur' if o.get('separate') else ''
    rows = ''.join(f'<tr><td class="n">{esc(a)}</td><td class="m">{esc(b)}</td><td>{mdi(c)}</td></tr>'
                   for a, b, c in value_rows(o))
    first = 'Adresse' if o.get('separate') else 'Valeur'
    return (f'<div class="addr"><span class="a">{head}</span><span class="k">{esc(o.get("n", ""))} valeur{"s" if o.get("n") != 1 else ""}</span>'
            f'<span class="r">{RATE.get(o.get("rate"), "")} · <code>{esc(dat)}</code> port {port}{via}{sep}</span></div>'
            f'<div class="wide"><table class="tbl v"><thead><tr><th>#</th><th>{first}</th><th>Sens</th></tr></thead><tbody>{rows}</tbody></table></div>')

def params_table(params):
    if not params:
        return '<p class="empty">Pas de réglages dans le panneau : les réglages sont en tête du code.</p>'
    rows, cur = '', None
    for d in params:
        if d['page'] != cur:
            cur = d['page']; rows += f'<tr class="grp"><td colspan="4">Page {esc(cur)}</td></tr>'
        extra = d['range'] or d['choices']
        dv = d['default'] if d['default'] not in ('', None) else ('—' if d['kind'] != 'bouton' else 'bouton')
        rows += (f'<tr><td>{esc(d["label"])}</td><td class="m">{esc(d["name"])}</td>'
                 f'<td class="m">{esc(dv)}</td><td class="n">{esc(extra)}</td></tr>')
    return (f'<div class="wide"><table class="tbl p"><thead><tr><th>Réglage</th><th>Nom</th><th>Défaut</th>'
            f'<th>Plage / choix</th></tr></thead><tbody>{rows}</tbody></table></div>')

# ---------- pages ----------

def script_page(s, ports, by_slug):
    params = read_params(ROOT / s['file']) if s.get('file') else []
    osc = ''.join(osc_block(o, ports) for o in s.get('osc', [])) or '<p class="empty">Rien n\'est envoyé en OSC.</p>'
    meta = [f'<span>{esc(s["id"])}</span>', f'<span>dans le patch : {esc(s["patch"])}</span>']
    if s.get('file'):
        meta.append(f'<a href="{REPO}/blob/main/{s["file"]}">{esc(s["file"])}</a>')
    notes = ''.join(f'<div class="note"><span class="k">{"Côté Max" if k == "max" else "À savoir"}</span><div><p>{mdi(t)}</p></div></div>'
                    for k, t in ([('n', n) for n in s.get('notes', [])] + ([('max', s['max'])] if s.get('max') else [])))
    body = (f'<div class="shead"><span class="meta">{"".join(meta)}</span><h1>{esc(s["title"])}</h1>'
            f'<p class="lead">{mdi(s["summary"])}</p></div>'
            f'<section class="s" style="padding-top:24px"><h2>Ce qu\'il envoie</h2>{osc}</section>'
            f'<section class="s"><h2>Entrées et sorties</h2><div class="notes">'
            f'<div class="note"><span class="k">Entrées</span><div><p>{mdi(s["inputs"])}</p></div></div>'
            f'<div class="note"><span class="k">Sorties CHOP</span><div><p>{mdi(s["chop"])}</p></div></div></div></section>'
            f'<section class="s"><h2>Réglages</h2>{params_table(params)}'
            f'<p style="font-size:14px;color:var(--mut)">Lu dans le code du script (panneau de paramètres, après Setup Parameters).</p></section>'
            + (f'<section class="s"><h2>Notes</h2><div class="notes">{notes}</div></section>' if notes else ''))
    write(f'scripts/{s["slug"]}/index.html', shell(f'{s["id"]} · {s["title"]} · SigNature', 2, 'scripts', body))

def overview(spec, depth):
    r = '../' * depth
    rows, gtitle = '', {g['id']: g['title'] for g in spec['groups']}
    for g in spec['groups']:
        ss = [s for s in spec['scripts'] if s['group'] == g['id'] and s.get('osc')]
        if not ss:
            continue
        rows += f'<tr class="grp"><td colspan="5">{esc(g["title"])}</td></tr>'
        for s in ss:
            for j, o in enumerate(s['osc']):
                port = spec['ports'].get(o.get('dat'), {}).get('port', '')
                name = f'<a href="{r}{s["slug"]}/index.html"><b>{esc(s["id"])}</b> {esc(s["title"])}</a>' if j == 0 else ''
                rows += (f'<tr><td>{name}</td><td class="m">{esc(o["addr"])}</td><td class="n">{esc(o.get("n", ""))}</td>'
                         f'<td class="n">{RATE.get(o.get("rate"), "")}</td><td class="n">{port}</td></tr>')
    return (f'<div class="wide"><table class="tbl"><thead><tr><th>Script</th><th>Adresse</th><th>Valeurs</th>'
            f'<th>Cadence</th><th>Port</th></tr></thead><tbody>{rows}</tbody></table></div>')

def chain_svg():
    W, H = 1152, 150
    boxes = [(0, 'Caméra', 'NDI 1280×720'), (230, 'MediaPipe', 'pose, mains (JSON)'),
             (460, 'Scripts TD', 'Script CHOP'), (690, 'Max', 'reconnaissance'), (920, 'Son', 'et déclenchements')]
    w, h, y = 200, 64, 30
    s = ''
    for x, t, sub in boxes:
        s += f'<rect class="bx" x="{x+1}" y="{y}" width="{w-2}" height="{h}"/><text x="{x+16}" y="{y+28}">{t}</text><text class="s" x="{x+16}" y="{y+48}">{sub}</text>'
    for x, _, _ in boxes[:-1]:
        x0, x1 = x + w, x + 230
        s += f'<path class="ln" d="M{x0} {y+h/2}H{x1-6}"/><path class="hd" d="M{x1} {y+h/2}l-8 -4v8z"/>'
    s += '<text class="s" x="610" y="22">OSC 10301 · 10004</text>'
    s += f'<path class="ln back" d="M790 {y+h}V{y+h+30}H560V{y+h+6}"/><path class="hd" d="M560 {y+h}l-4 8h8z"/>'
    s += f'<text class="s" x="586" y="{y+h+26}">retour /text · 10303</text>'
    return f'<svg class="chain" viewBox="0 0 {W} {H}" role="img" aria-label="Chaîne : caméra, MediaPipe, scripts TouchDesigner, Max, son ; retour de Max vers TouchDesigner">{s}</svg>'

TABS = [('apropos', 'À propos', 'Le projet, l\u2019équipe, les partenaires.'),
        ('oeuvres', 'Œuvres', 'Les pièces écrites avec SigNature.'),
        ('evenements', 'Événements', 'Résidences, journées d\u2019étude, ateliers, concerts.'),
        ('framework', 'Framework', 'Les outils : scripts, messages OSC, réglages.')]
FW_TABS = [('demarrer', 'Démarrer', 'Installer, ouvrir le patch, premier essai, ports.'),
           ('scripts', 'Scripts', 'Une fiche par script, et ce que chacun envoie.'),
           ('osc', 'OSC', 'Toutes les adresses, par port, valeur par valeur.'),
           ('conventions', 'Conventions', 'La chaîne, les repères, les mains, le miroir.'),
           ('tests', 'Tests', 'Résultats et réglages retenus.'),
           ('patch', 'Patch', 'Les zones du patch, travail et distribution.')]

def tabs_html(tabs, r, desc=True):
    cls = 'tabs many' if len(tabs) > 4 else 'tabs'
    cols = ''.join(f'<a class="tab" href="{r}{k}/index.html"><span class="t">{t}</span>' + (f'<span class="p">{p}</span>' if desc else '') + '</a>' for k, t, p in tabs)
    return f'<nav class="{cls}" style="--n:{len(tabs)}" aria-label="Rubriques">{cols}</nav>'

def next_event(r):
    evs = yaml.safe_load((ROOT / 'site' / 'events.yaml').read_text()) or []
    rows = ''
    for e in sorted(evs, key=lambda e: e['start']):
        rows += (f'<a class="row" data-end="{e["end"]}" href="{r}evenements/index.html#{e["anchor"]}">'
                 f'<span class="d">{esc(e["dates"])}</span><span class="t">{esc(e["title"])}</span><span class="c">{esc(e["place"])} →</span></a>')
    if not rows:
        return ''
    return (f'<section class="latest" id="next"><p class="label">Prochain événement</p>{rows}</section>'
            '<script>(()=>{const d=new Date().toISOString().slice(0,10);let n=0;'
            'document.querySelectorAll("#next .row").forEach(a=>{if(a.dataset.end<d)a.remove();else n++});'
            'if(!n)document.getElementById("next").remove()})();</script>')

def home(spec):
    body = (f'<div class="hero"><h1 class="giant" style="font-size:clamp(72px,12vw,168px)">SigNature</h1>'
            f'<div class="sub"><i></i><p>Composition gestuelle</p><span style="font-size:14px;color:var(--mut)">Gilbert Nouno · CIMME, HEM Genève</span></div></div>'
            + scope_signature(len(TABS)) + tabs_html(TABS, '', desc=False) + next_event(''))
    write('index.html', shell('SigNature · composition gestuelle', 0, '', body))

def framework_hub():
    body = (f'<div class="ctitle"><h1>Framework</h1><p class="lead" style="max-width:62ch">Les outils de SigNature : détection du geste avec MediaPipe dans TouchDesigner, '
            f'envoi en OSC vers Max. Ce qu\u2019ils mesurent, ce qu\u2019ils envoient, comment les installer et les régler.</p></div>'
            + scope('signature-framework', ntabs=len(FW_TABS), label='') + tabs_html(FW_TABS, '../'))
    write('framework/index.html', shell('Framework · SigNature', 1, 'framework', body))

def scripts_index(spec):
    cells = ''
    for g in spec['groups']:
        lis = ''.join(f'<li><a href="{s["slug"]}/index.html"><span>{esc(s["id"])}</span>{esc(s["title"])}</a></li>'
                      for s in spec['scripts'] if s['group'] == g['id'])
        cells += f'<div><h3>{esc(g["title"])}</h3><ul>{lis}</ul></div>'
    body = (f'<div class="ctitle"><h1>Scripts</h1><p class="lead" style="max-width:62ch">Chaque script se colle dans le DAT de callbacks d\'un Script CHOP, puis Setup Parameters. '
            f'Une fiche par script : ce qu\'il envoie, ses entrées et sorties, ses réglages.</p></div>'
            + scope('signature-scripts', H=120, label='') + f'<section class="s" style="padding-top:48px"><div class="groups">{cells}</div></section>'
            + f'<section class="s"><h2>Ce que chaque script envoie</h2>'
              f'<p style="color:var(--mut)">Cliquer sur un script pour le détail des valeurs. Le port est celui de la version de travail.</p>'
              f'{overview(spec, 0)}</section>')
    write('scripts/index.html', shell('Scripts · SigNature', 1, 'scripts', body))

def osc_index(spec):
    out = ''
    for dat, info in spec['ports'].items():
        blocks = ''
        for s in spec['scripts']:
            for o in s.get('osc', []):
                if o.get('dat') == dat:
                    blocks += f'<p class="label" style="margin:44px 0 0">{esc(s["id"])} · {esc(s["title"])}</p>' + osc_block(o, spec['ports'], f'../scripts/{s["slug"]}/index.html')
        if dat == 'oscin2':
            blocks = ('<div class="notes"><div class="note"><span class="k">/text &lt;info&gt;</span><div><p>Écrit dans <code>table1</code> et affiché dans <code>text5</code> '
                      '(nom de posture reconnue, ou toute autre information). Toute autre adresse reçue est aussi écrite dans <code>table1</code>.</p></div></div></div>')
        if dat == 'oscout1':
            blocks = ('<div class="notes"><div class="note"><span class="k">Ancienne chaîne</span><div><p>Encore présente dans la version de travail : '
                      '<code>/p2:hand_distance</code>, <code>/l_w:x</code>… (à 0), <code>/pinkys_distance</code>, <code>/h1:open_closed_status</code>… (doublons du 07). '
                      'À ne plus utiliser.</p></div></div></div>')
        out += f'<section class="s" id="{dat}"><h2>Port {info["port"]} <span style="color:var(--mut)">· {esc(dat)}</span></h2><p style="color:var(--mut)">{esc(info["role"])}</p>{blocks}</section>'
    jump = ''.join(f'<a href="#{d}">{i["port"]} · {d}</a>' for d, i in spec['ports'].items())
    body = (f'<div class="ctitle"><h1>Référence OSC</h1><p class="lead" style="max-width:62ch">Tous les messages, par port, avec leurs valeurs dans l\'ordre. '
            f'Le bouton « Afficher les noms OSC » de chaque script imprime la liste exacte dans le Textport.</p></div>'
            + scope('signature-osc', H=120, label='') + f'<div class="jump" style="margin-top:28px">{jump}</div>' + out)
    write('osc/index.html', shell('Référence OSC · SigNature', 1, 'osc', body))

def text_page(name):
    src = (ROOT / 'site' / 'pages' / f'{name}.md').read_text()
    m = re.match(r'# ([^\n]+)\n+(.*?)(?=\n## |\Z)', src, re.S)
    title, lead = m.group(1).strip(), m.group(2).strip()
    rest = src[m.end():]
    body = (f'<div class="ctitle"><h1>{esc(title)}</h1>' + (f'<p class="lead" style="max-width:62ch">{mdi(lead)}</p>' if lead else '') + '</div>'
            + scope(f'signature-{name}', H=120, label='') + f'<div class="doc">{md(rest).replace("<!-- chaine -->", chain_svg())}</div>')
    write(f'{name}/index.html', shell(f'{title} · SigNature', 1, name, body))

def main():
    global LOGO
    LOGO = logo_svg()
    spec = yaml.safe_load((ROOT / 'site' / 'scripts.yaml').read_text())
    if OUT.exists():
        shutil.rmtree(OUT)
    shutil.copytree(ASSETS, OUT / 'assets')
    by_slug = {s['slug']: s for s in spec['scripts']}
    for s in spec['scripts']:
        script_page(s, spec['ports'], by_slug)
    home(spec); framework_hub(); scripts_index(spec); osc_index(spec)
    for p in ('demarrer', 'conventions', 'tests', 'patch', 'apropos', 'oeuvres', 'evenements'):
        text_page(p)
    (OUT / '.nojekyll').write_text('')
    print('site construit :', sum(1 for _ in OUT.rglob('*.html')), 'pages dans', OUT)

main()
