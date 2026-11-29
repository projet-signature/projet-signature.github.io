# archiver.py
# Range les anciennes parties du patch dans un Base COMP « archives », bloc par bloc,
# sans rien perdre : chaque bloc garde ses câbles internes et reçoit une note.
#
# Utilisation :
#   1. Enregistrer d'abord une copie du projet (File › Save As…, nouveau numéro de version).
#   2. Coller ce code dans un Text DAT de /project1, puis clic droit › Run Script.
#      Avec SIMULATION = True, rien ne bouge : le Textport affiche ce qui serait fait.
#   3. Relire le rapport, ajuster BLOCS si besoin, mettre SIMULATION = False, relancer.
#   Annulable avec Cmd+Z ; sinon rouvrir la copie enregistrée.
#
# Ce que fait le script :
#   - vérifie qu'aucun opérateur actif ne dépend d'un opérateur à archiver
#     (câble ou paramètre qui le désigne) ; s'il en trouve, il s'arrête et les liste ;
#   - copie chaque bloc dans « archives » (copyOPs garde les câbles entre opérateurs copiés),
#     puis range les blocs les uns sous les autres, avec une note (Annotate) par bloc ;
#   - les câbles qui venaient de la partie active (MediaPipe, filter9…) ne peuvent pas
#     traverser le bord d'un COMP : ils sont remplacés par des Select (« de_… », en rouge)
#     qui désignent la source par son chemin, et listés dans la table « liens_coupes » ;
#   - une entrée de Switch non sélectionnée qui venait d'un bloc archivé reçoit un Constant gris
#     (« ancienne_entree_… ») : le numéro des entrées et l'index du Switch ne changent pas ;
#   - note la position d'origine de chaque opérateur (table « positions ») ;
#   - désactive « archives » (Allow Cooking = Off : plus aucun calcul), supprime les originaux,
#     et peut enregistrer « archives » en .tox à côté du projet.
# Pour réactiver un bloc plus tard : le recopier dans /project1 et rebrancher ses entrées
# d'après liens_coupes (les chemins relatifs dans les scripts, ex. 'MediaPipe/hand_results',
# ne marchent qu'au niveau de /project1).

import datetime

SIMULATION = True             # True : rapport seulement ; False : archiver pour de vrai
RESEAU = '/project1'
NOM_ARCHIVES = 'archives'
EXPORTER_TOX = True           # enregistre aussi archives_<date>.tox dans le dossier du projet
ECART_BLOCS = 400             # espace vertical entre deux blocs dans « archives »

# Blocs gardés actifs (décision du 30.11.2026) : frappes_v1 (frappes du bras par rebroussement,
# /hit1 /hit7 sur oscout3) et leur visualisation (comp2, comp6, comp7).
BLOCS = {
	'anciennes_versions': (
		'Anciennes versions désactivées (bypass), remplacées par 02_body_local_feat et 09_baguette_stroke.',
		[
			'script_local_coord_v2', 'script_local_coord_v2_callbacks',
			'script_coordonees_locales_dynamiques', 'script_coordonees_locales_dynamiques_callbacks',
			'script_percu_strokes', 'script_percu_strokes_callbacks', 'select12', 'trail2',
		]),
	'osc_out_1': (
		"Chaîne « OSC OUT 1 » (OSC Out CHOP, port 10101) issue de l'exemple de Torin Blankensmith : poignets relatifs, mains ouvertes/fermées (distance bout-MCP), vitesses. Remplacée par les scripts 07, 08 et 11.",
		[
			'relative_wrists_pos', 'pose_normalized_data', 'switch2', 'from_pose', 'pose_helpers',
			'hand_speed_distance', 'merge1', 'merge2', 'newz_h1_open_closed_status_finger_tips',
			'newz_h2_open_closed_status_finger_tips', 'annotate1', 'select2', 'null6', 'null32', 'null10',
			'oscout1', 'comment28', 'point_render1', 'null9', 'from_relative_wrist', 'comp1', 'null16',
		]),
	'exemple_torin': (
		"Conteneurs hand_tracking et pose_tracking de l'exemple du plugin MediaPipe (Torin Blankensmith). Les scripts actuels lisent directement hand_results et pose_results.",
		[
			'hand_tracking', 'pose_tracking', 'null_hands_all_channels',
		]),
	'mains_coord_image': (
		'Points des mains en coordonnées image (premier essai) et leur visualisation ; remplacé par 08_hands_points_feat.',
		[
			'script_hands_en_coord_image', 'script_hands_en_coord_image_callbacks', 'annotate12', 'select4',
			'select5', 'visualise_points_in_green4', 'visualise_points_in_green5', 'comp4', 'comp8',
			'null3', 'select6', 'shuffle1', 'rename1', 'select9', 'select10', 'null5', 'math3', 'math4',
			'h1_names', 'execute1',
		]),
	'verifications_et_divers': (
		'Vérifications du JSON MediaPipe (désactivées), mesures sur le fichier vidéo, essais sans suite. (Le retour Max → TD, oscin2 port 10303 → table1, reste actif.)',
		[
			'check_hands_data1', 'check_pose_data', 'info_realtime_detection',
			'info1', 'select7', 'select8', 'math7', 'select18', 'shuffle3',
			'math10',
		]),
}

SELECT_TYPE = {'CHOP': selectCHOP, 'TOP': selectTOP, 'DAT': selectDAT, 'SOP': selectSOP}
SELECT_PAR = {'CHOP': 'chops', 'TOP': 'top', 'DAT': 'dat', 'SOP': 'sop'}


def famille_entree(dest, i):
	if dest.isCOMP:
		try:
			return dest.inputConnectors[i].inOP.family
		except Exception:
			return None
	return dest.family


def chemin_source(src, k):
	if src.isCOMP:
		try:
			return src.outputConnectors[k].outOP.path
		except Exception:
			pass
	return src.path


def designe(v, chemins):
	try:
		p = v.path
	except Exception:
		return None
	for c in chemins:
		if p == c or p.startswith(c + '/'):
			return p
	return None


def switch_non_selectionnee(o, i):
	# entrée d'un Switch qui n'est pas celle choisie par son index : on peut la remplacer
	if o.OPType not in ('switchCHOP', 'switchTOP', 'switchDAT', 'switchSOP'):
		return False
	try:
		return int(o.par.index.eval()) != i
	except Exception:
		return False


def archiver():
	reseau = op(RESEAU)
	if reseau is None:
		print('archiver : réseau introuvable :', RESEAU)
		return

	# 1. opérateurs à archiver
	ops_bloc, manquants = {}, []
	for bloc, (note, noms) in BLOCS.items():
		ops_bloc[bloc] = []
		for n in noms:
			o = reseau.op(n)
			if o is None or o.parent() != reseau:
				manquants.append(n)
			else:
				ops_bloc[bloc].append(o)
	tous = [o for l in ops_bloc.values() for o in l]
	chemins = set(o.path for o in tous)

	# 2. dépendances de la partie active vers les archives (interdites)
	conflits, remplacables = [], []
	for o in reseau.children:
		if o.path in chemins or o.name == NOM_ARCHIVES:
			continue
		for c in o.inputConnectors:
			for k in c.connections:
				if k.owner.path in chemins:
					if switch_non_selectionnee(o, c.index):
						remplacables.append((o, c.index, k.owner))
					else:
						conflits.append(o.name + ' ← câble de ' + k.owner.name)
		for p in o.pars():
			try:
				cible = designe(p.eval(), chemins)
			except Exception:
				cible = None
			if cible:
				conflits.append(o.name + '.' + p.name + ' → ' + cible)

	# 3. câbles qui entrent dans les archives depuis la partie active
	entrees = []
	for o in tous:
		for c in o.inputConnectors:
			for k in c.connections:
				if k.owner.path not in chemins:
					entrees.append((o.name, c.index, k.owner, k.index, famille_entree(o, c.index)))

	# rapport
	print('=' * 60)
	print('archiver :', 'SIMULATION' if SIMULATION else 'ARCHIVAGE', '·', RESEAU, '→', NOM_ARCHIVES)
	for bloc, l in ops_bloc.items():
		print('  %-26s %3d opérateurs' % (bloc, len(l)))
	print('  total : %d opérateurs à archiver, %d restent actifs' % (len(tous), len(reseau.children) - len(tous)))
	if manquants:
		print('  introuvables (ignorés) :', ', '.join(manquants))
	print('  câbles entrants remplacés par des Select :')
	for nom, i, src, k, fam in entrees:
		print('    %s (entrée %d) ← %s  [%s]' % (nom, i, chemin_source(src, k), fam))
	if remplacables:
		print('  entrées de Switch non sélectionnées, remplacées par un Constant gris :')
		for o, i, src in remplacables:
			print('    %s (entrée %d, index du Switch = %s) ← %s' % (o.name, i, o.par.index.eval(), src.name))
	if conflits:
		print('  ARRÊT : la partie active dépend de ces opérateurs à archiver :')
		for c in conflits:
			print('    ' + c)
		print('  Retirer ces opérateurs de BLOCS (ou débrancher la dépendance), puis relancer.')
		return
	print('  aucune dépendance de la partie active vers les archives : OK')
	if SIMULATION:
		print('  Rien n\'a été modifié. Mettre SIMULATION = False pour archiver.')
		return

	arch = reseau.op(NOM_ARCHIVES)
	if arch is None:
		arch = reseau.create(baseCOMP, NOM_ARCHIVES)
		restants = [o for o in reseau.children if o.path not in chemins and o != arch]
		arch.nodeX = min(o.nodeX for o in restants)
		arch.nodeY = min(o.nodeY for o in restants) - 400
	deja = [o.name for o in tous if arch.op(o.name) is not None]
	if deja:
		print('  ARRÊT : déjà présents dans', arch.path, ':', ', '.join(deja))
		return

	try:
		ui.undo.startBlock('Archiver les anciennes parties')
	except Exception:
		pass
	try:
		# positions d'origine (pour pouvoir restaurer un bloc à sa place)
		positions = arch.create(tableDAT, 'positions')
		positions.clear()
		positions.appendRow(['operateur', 'bloc', 'x', 'y'])
		for bloc, l in ops_bloc.items():
			for o in l:
				positions.appendRow([o.name, bloc, o.nodeX, o.nodeY])
		positions.nodeX, positions.nodeY = -400, -200

		arch.copyOPs(tous)

		# entrées de Switch non sélectionnées : un Constant à la place, même numéro d'entrée
		remp = arch.create(tableDAT, 'entrees_remplacees')
		remp.clear()
		remp.appendRow(['switch', 'entree', 'source_archivee', 'remplacant'])
		remp.nodeX, remp.nodeY = -400, -400
		for o, i, src in remplacables:
			typ = {'CHOP': constantCHOP, 'TOP': constantTOP, 'DAT': textDAT, 'SOP': nullSOP}[o.family]
			ph = reseau.create(typ, 'ancienne_entree_' + o.name + '_' + str(i))
			ph.nodeX = o.nodeX - 220
			ph.nodeY = o.nodeY - 80 * i
			ph.color = (0.35, 0.35, 0.35)
			ph.comment = 'remplace ' + src.name + ' (archivé) ; entrée non utilisée par ' + o.name
			ph.outputConnectors[0].connect(o.inputConnectors[i])
			remp.appendRow([o.name, i, src.name, ph.name])

		# ranger les blocs les uns sous les autres, en gardant leur disposition interne
		haut = 0
		membres = {}
		for bloc, l in ops_bloc.items():
			m = [arch.op(o.name) for o in l if arch.op(o.name) is not None]
			membres[bloc] = m
			if not m:
				continue
			x0 = min(o.nodeX for o in m)
			y1 = max(o.nodeY + o.nodeHeight for o in m)
			for o in m:
				o.nodeX -= x0
				o.nodeY += haut - y1
			haut = min(o.nodeY for o in m) - ECART_BLOCS

		# remplacer les câbles entrants par des Select
		table = arch.create(tableDAT, 'liens_coupes')
		table.clear()
		table.appendRow(['operateur', 'entree', 'source', 'famille'])
		selects = {}
		bloc_de = {o.name: b for b, l in ops_bloc.items() for o in l}
		for nom, i, src, k, fam in entrees:
			dest = arch.op(nom)
			chemin = chemin_source(src, k)
			table.appendRow([nom, i, chemin, fam])
			if dest is None or fam not in SELECT_TYPE:
				continue
			cle = (chemin, fam, bloc_de.get(nom))
			sel = selects.get(cle)
			if sel is None:
				nom_sel = 'de_' + src.name + ('_' + str(k) if src.isCOMP else '')
				sel = arch.create(SELECT_TYPE[fam], nom_sel)
				getattr(sel.par, SELECT_PAR[fam]).val = chemin
				sel.nodeX = dest.nodeX - 250
				sel.nodeY = dest.nodeY
				sel.color = (0.75, 0.3, 0.3)
				sel.comment = 'remplace le câble venant de ' + chemin
				selects[cle] = sel
				membres.setdefault(bloc_de.get(nom), []).append(sel)
			sel.outputConnectors[0].connect(dest.inputConnectors[i])

		# une note par bloc
		for bloc, (note, noms) in BLOCS.items():
			m = membres.get(bloc) or []
			if not m:
				continue
			x0 = min(o.nodeX for o in m) - 80
			x1 = max(o.nodeX + o.nodeWidth for o in m) + 80
			y0 = min(o.nodeY for o in m) - 80
			y1 = max(o.nodeY + o.nodeHeight for o in m) + 160
			a = arch.create(annotateCOMP, 'note_' + bloc)
			a.par.Titletext = bloc.replace('_', ' ')
			a.par.Bodytext = note
			a.nodeX, a.nodeY = x0, y0
			a.nodeWidth, a.nodeHeight = x1 - x0, y1 - y0

		date = datetime.date.today().isoformat()
		lisez = arch.create(textDAT, 'LISEZMOI')
		lisez.text = (
			'Archives du patch, rangées le ' + date + ' par archiver.py.\n'
			'Rien ici ne calcule (Allow Cooking = Off sur ce COMP).\n'
			'Chaque bloc a une note qui dit ce qu\'il faisait et ce qui l\'a remplacé.\n'
			'Les Select rouges « de_… » remplacent les câbles qui venaient de la partie active ;\n'
			'la table liens_coupes les liste tous.\n'
			'Pour réutiliser un bloc : le recopier dans ' + RESEAU + ', rebrancher ses entrées.\n')
		lisez.nodeX, lisez.nodeY = -400, 200
		table.nodeX, table.nodeY = -400, 0

		arch.allowCooking = False
		arch.comment = 'Anciennes parties du patch (archiver.py, ' + date + '). Ne calcule pas.'

		# (le DAT de callbacks d'un Script est supprimé avec lui : vérifier avant chaque suppression)
		for o in tous:
			if o.valid:
				o.destroy()

		if EXPORTER_TOX:
			chemin_tox = project.folder + '/archives_' + date + '.tox'
			arch.save(chemin_tox)
			print('  archives enregistrées aussi dans', chemin_tox)
		print('  terminé :', len(tous), 'opérateurs rangés dans', arch.path)
	finally:
		try:
			ui.undo.endBlock()
		except Exception:
			pass


archiver()
