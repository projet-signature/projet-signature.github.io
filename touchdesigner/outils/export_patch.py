# export_patch.py
# Exporte la structure d'un réseau TouchDesigner en fichiers lisibles :
#   patch_export.json : tous les opérateurs, paramètres modifiés, connexions, textes des DAT
#   patch_plan.txt    : plan indenté du réseau (vue d'ensemble rapide)
#
# Utilisation : coller ce code dans un Text DAT (nommé par exemple export_patch),
# régler RACINE et DOSSIER ci-dessous, puis clic droit sur le DAT › Run Script
# (ou dans le Textport : op('/project1/export_patch').run()).
# Le script ne modifie rien dans le projet : il ne fait que lire.

import json
import os
import datetime

RACINE = '/project1'                  # réseau à exporter
DOSSIER = project.folder + '/_export' # dossier de sortie (créé si besoin)

# Composants dont on note l'existence sans entrer dedans (plugin MediaPipe…).
# Mettre [] pour tout explorer.
NE_PAS_EXPLORER = ['MediaPipe']

MAX_TEXTE = 20000      # caractères gardés par DAT (scripts, tables)
MAX_TEXTE_JSON = 1500  # pour les DAT qui contiennent du JSON (résultats MediaPipe…)
MAX_CANAUX = 40        # noms de canaux gardés par CHOP


def simple(v):
	if v is None or isinstance(v, (bool, int, float, str)):
		return v
	try:
		return v.path
	except Exception:
		return str(v)


def parametres(o):
	res = {}
	for p in o.pars():
		try:
			if p.isPulse or p.isMomentary:
				continue
			mode = p.mode
			if mode == ParMode.CONSTANT and p.isDefault and not p.isCustom:
				continue
			e = {}
			if mode == ParMode.EXPRESSION:
				e['expr'] = p.expr
			elif mode == ParMode.BIND:
				e['bind'] = p.bindExpr
			elif mode == ParMode.EXPORT:
				e['export'] = True
			try:
				e['val'] = simple(p.eval())
			except Exception as err:
				e['erreur'] = str(err)
			if p.isCustom:
				e['page'] = p.page.name
			res[p.name] = e['val'] if list(e.keys()) == ['val'] else e
		except Exception:
			pass
	return res


def connexions(o):
	res = []
	for c in o.inputConnectors:
		for k in c.connections:
			res.append({'entree': c.index, 'de': k.owner.path, 'sortie': k.index})
	if o.isCOMP:
		try:
			for c in o.inputCOMPConnectors:
				for k in c.connections:
					res.append({'entree_comp': c.index, 'de': k.owner.path})
		except Exception:
			pass
	return res


def infos(o):
	d = {}
	try:
		f = o.family
		if f == 'CHOP':
			d['canaux'] = o.numChans
			d['echantillons'] = o.numSamples
			d['noms'] = [c.name for c in o.chans()[:MAX_CANAUX]]
		elif f == 'TOP':
			d['resolution'] = [o.width, o.height]
		elif f == 'SOP':
			d['points'] = o.numPoints
		elif f == 'DAT':
			d['taille'] = [o.numRows, o.numCols]
			t = o.text
			lim = MAX_TEXTE_JSON if t.lstrip()[:1] in ('{', '[') else MAX_TEXTE
			d['texte'] = t if len(t) <= lim else t[:lim] + '\n… (' + str(len(t)) + ' caractères en tout)'
	except Exception:
		pass
	return d


def drapeaux(o):
	d = {}
	for nom in ('bypass', 'lock', 'display', 'render', 'viewer', 'allowCooking'):
		try:
			v = getattr(o, nom)
			if isinstance(v, bool):
				d[nom] = v
		except Exception:
			pass
	return d


def decrire(o):
	d = {
		'chemin': o.path,
		'type': o.OPType,
		'famille': o.family,
		'pos': [o.nodeX, o.nodeY],
	}
	if o.comment:
		d['commentaire'] = o.comment
	d['drapeaux'] = drapeaux(o)
	pars = parametres(o)
	if pars:
		d['parametres'] = pars
	cx = connexions(o)
	if cx:
		d['connexions'] = cx
	inf = infos(o)
	if inf:
		d['infos'] = inf
	try:
		err = o.errors()
		if err:
			d['erreurs'] = err
		war = o.warnings()
		if war:
			d['avertissements'] = war
	except Exception:
		pass
	return d


def parcourir(comp, liste, plan, niveau):
	for o in sorted(comp.children, key=lambda x: (x.nodeY * -1, x.nodeX)):
		d = decrire(o)
		liste.append(d)
		ligne = '  ' * niveau + o.name + '  [' + o.OPType + ']'
		if d['drapeaux'].get('bypass'):
			ligne += '  (bypass)'
		cx = d.get('connexions', [])
		if cx:
			ligne += '  ← ' + ', '.join(op(k['de']).name for k in cx)
		if o.comment:
			ligne += '  # ' + o.comment.replace('\n', ' ')
		plan.append(ligne)
		if o.isCOMP:
			if any(n.lower() in o.name.lower() for n in NE_PAS_EXPLORER):
				try:
					d['non_explore'] = len(o.findChildren())
				except Exception:
					d['non_explore'] = True
				plan.append('  ' * (niveau + 1) + '… contenu non exploré')
			else:
				parcourir(o, liste, plan, niveau + 1)


def exporter():
	racine = op(RACINE)
	if racine is None:
		print('export_patch : réseau introuvable :', RACINE)
		return
	liste, plan = [], []
	parcourir(racine, liste, plan, 0)
	meta = {
		'projet': project.name,
		'dossier_projet': project.folder,
		'racine': RACINE,
		'date': datetime.datetime.now().isoformat(timespec='seconds'),
		'touchdesigner': app.version + '.' + str(app.build),
		'operateurs': len(liste),
		'non_explores': NE_PAS_EXPLORER,
	}
	os.makedirs(DOSSIER, exist_ok=True)
	with open(os.path.join(DOSSIER, 'patch_export.json'), 'w', encoding='utf-8') as f:
		json.dump({'meta': meta, 'operateurs': liste}, f, ensure_ascii=False, indent=1, default=str)
	with open(os.path.join(DOSSIER, 'patch_plan.txt'), 'w', encoding='utf-8') as f:
		f.write(project.name + ' · ' + RACINE + ' · ' + meta['date'] + '\n\n')
		f.write('\n'.join(plan) + '\n')
	print('export_patch :', len(liste), 'opérateurs exportés dans', DOSSIER)


exporter()
