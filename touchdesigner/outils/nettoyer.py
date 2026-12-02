# nettoyer.py
# Nettoie /project1 à partir d'une liste de ce qu'on GARDE : tout le reste est rangé
# dans un Base COMP « archives » (désactivé), enregistré aussi en .tox à côté du projet.
# On peut ensuite supprimer « archives » à la main : le .tox reste comme filet de sécurité.
#
# Utilisation :
#   1. File › Save As… : enregistrer d'abord une copie du projet (nouveau nom).
#   2. Coller ce code dans un Text DAT de /project1 (par exemple text_nettoyer),
#      puis clic droit › Run Script. Avec SIMULATION = True, rien ne bouge :
#      le Textport affiche ce qui serait fait.
#   3. Relire le rapport, mettre SIMULATION = False, relancer.
#   Annulable avec Cmd+Z ; sinon rouvrir la copie enregistrée.
#
# Sécurités :
#   - s'arrête si un opérateur gardé dépend d'un opérateur à ranger (câble sur une entrée
#     utilisée, paramètre qui le désigne, op('…') dans un code ou une expression) ;
#   - une entrée de Switch NON sélectionnée qui vient d'un opérateur rangé reçoit un Constant gris
#     (« ancienne_entree_… ») : le numéro des entrées et l'index du Switch ne changent pas ;
#   - le DAT de callbacks d'un Script CHOP disparaît avec lui : on vérifie avant chaque suppression.
#
# Liste établie le 02.12.2026 d'après l'export de « Signature Motion Tracking 2026-nov-30 work.7.toe ».

import datetime
import re

SIMULATION = True
RESEAU = '/project1'
NOM_ARCHIVES = 'archives'
EXPORTER_TOX = True
ETEINDRE_FAUSSE_CAMERA = True   # ndiout1 inactif, moviefilein1 en pause (gardés, mais éteints)

GARDER = {
	'scripts': [
		'script_bridge', 'script_bridge_callbacks',
		'script_pose_en_coord_image', 'script_pose_en_coord_image_callbacks',
		'script_coordonnees_locales_dyn_and_features', 'script_coordonnees_locales_dyn_and_features_callbacks',
		'script_body3d_features', 'script_body3d_features_callbacks',
		'script_head_yaw_pitch_roll', 'script_head_yaw_pitch_roll_callbacks',
		'script_hands_status_with_pinky_dist', 'script_hands_status_with_pinky_dist_callbacks',
		'script_envoie_vers_oscout3', 'script_envoie_vers_oscout3_callbacks',
		'script_hands_points_and_features', 'script_hands_points_and_features_callbacks',
		'baguette_stroke', 'baguette_stroke_callbacks',
		'script_draw_stroke', 'script_draw_stroke_callbacks',
		'script_virtual_imu', 'script_virtual_imu_callbacks',
		'script_body_still', 'script_body_still_callbacks',
		'script_detecte_farppe_main_droite', 'script_detecte_farppe_main_droite_callbacks',
		'script_detecte_frappe_main_gauche', 'script_detecte_frappe_main_gauche_callbacks',
	],
	'source': [
		'MediaPipe', 'ndiin1', 'ndiin1_grouptable', 'filter9', 'name_pose_data',
	],
	'osc_et_pont': [
		'oscout2', 'oscout3', 'bridge_oscin', 'bridge_oscout', 'bridge_alias', 'bridge_extra',
		'oscin2', 'oscin2_callbacks', 'table1',
	],
	'garder_actifs': [
		'chopexec1', 'chopexec1_cook_it', 'chopexec1_cook_it1', 'chopexec2', 'chopexec3',
		'chopexec4', 'chopexec5', 'chopexec_cook_head',
	],
	'references_frappes_v1': [
		'sel_rw_screen_coord', 'sel_lw_screen_coord', 'sel_nose_screen_coord',
		'switch1', 'switch4', 'switch_noze_ref', 'wrist', 'lwrist', 'ref',
	],
	'affichage_comp7': [
		'comp7', 'flip1', 'comp2', 'comp6', 'add5', 'add6_move_and_hit', 'rendered_points',
		'visualise_points_in_green8', 'rename2', 'shuffle4_groupexyz', 'sel_poignets_xyz',
		'null22_pose_tracking', 'switch6', 'null1', 'lev_background', 'mpView',
		'visualise_points_in_green6', 'math5', 'select11', 'fps_infos', 'null31',
		'text2', 'text3', 'text4', 'text5', 'perform1', 'trigger1', 'select21',
		'circle1', 'circle3', 'circle2_left_wrist_move', 'circle4_left_wrist_hold_hit',
		'sel_rwx', 'sel_rwy', 'sel_lwx', 'sel_lwy', 'math1', 'math2', 'math8', 'math9',
		'math14', 'math15', 'math16', 'math17', 'null17', 'null20', 'null23', 'null24',
		'null26', 'null27', 'null28', 'null29', 'hold4', 'hold5', 'hold6', 'hold7',
		'select13', 'null21_detect_main_droite', 'trail15', 'sel_hit_left_hand',
		'lev_metrics_lw', 'lev_metrics_rw', 'comp3', 'comp5', 'constant2', 'constant3',
		'over2', 'over3', 'level3', 'level5', 'blur1', 'blur2', 'opview1', 'opview2',
		'trail8', 'trail9', 'select3', 'select17', 'select26', 'select27',
	],
	'fausse_camera': [
		'moviefilein1', 'transform1', 'ndiout1', 'ndiout1_grouptable',
	],
	'outils': [
		'text_export_patch_pour_analyse', 'script2', 'script2_callbacks',
		'script1', 'script1_callbacks', 'null4',
		'script2_generic_view_of_a_json', 'script2_generic_view_of_a_json_callbacks',
	],
	'notes': [
		'annotate20', 'annotate13', 'annotate19', 'annotate17', 'annotate16', 'annotate15',
		'annotate9', 'annotate10', 'annotate11', 'annotate8', 'annotate5', 'annotate6',
		'annotate4', 'annotate7', 'annotate2', 'annotate18',
	],
}

SWITCHS = ('switchCHOP', 'switchTOP', 'switchDAT', 'switchSOP')
PLACEHOLDER = {'CHOP': constantCHOP, 'TOP': constantTOP, 'DAT': textDAT, 'SOP': nullSOP}


def switch_non_selectionnee(o, i):
	if o.OPType not in SWITCHS:
		return False
	try:
		return int(o.par.index.eval()) != i
	except Exception:
		return False


def chemin_de(v):
	try:
		return v.path
	except Exception:
		return None


def nettoyer():
	reseau = op(RESEAU)
	if reseau is None:
		print('nettoyer : réseau introuvable :', RESEAU)
		return
	garder = set(n for l in GARDER.values() for n in l)
	garder.add(me.name)                     # ce DAT lui-même
	if reseau.op(NOM_ARCHIVES) is not None:
		print('nettoyer : ARRÊT, un COMP « %s » existe déjà dans %s.' % (NOM_ARCHIVES, RESEAU))
		return

	enfants = list(reseau.children)
	noms = set(o.name for o in enfants)
	manquants = sorted(garder - noms)
	a_ranger = [o for o in enfants if o.name not in garder]
	chemins = set(o.path for o in a_ranger)
	noms_ranges = set(o.name for o in a_ranger)
	gardes = [o for o in enfants if o.name in garder]

	def designe(chemin):
		if not chemin:
			return None
		for c in chemins:
			if chemin == c or chemin.startswith(c + '/'):
				return c
		return None

	motif = re.compile(r"""op\(\s*['"]([A-Za-z0-9_]+)['"]""")

	def dans_texte(t):
		return sorted(set(m for m in motif.findall(t or '') if m in noms_ranges))

	conflits, remplacables = [], []
	for o in gardes:
		# câbles
		for c in o.inputConnectors:
			for k in c.connections:
				if k.owner.path in chemins:
					if switch_non_selectionnee(o, c.index):
						remplacables.append((o, c.index, k.owner))
					else:
						conflits.append('%s ← câble de %s' % (o.name, k.owner.name))
		# paramètres (l'opérateur gardé et, pour un COMP, ses enfants ; MediaPipe exclu)
		a_voir = [o]
		if o.isCOMP and o.name != 'MediaPipe':
			a_voir += o.findChildren()
		for x in a_voir:
			for p in x.pars():
				try:
					cible = designe(chemin_de(p.eval()))
				except Exception:
					cible = None
				if cible:
					conflits.append('%s.%s → %s' % (x.path, p.name, cible))
				try:
					if p.mode == ParMode.EXPRESSION:
						for n in dans_texte(p.expr):
							conflits.append("%s.%s : op('%s') dans l'expression" % (x.path, p.name, n))
				except Exception:
					pass
		# code des DAT gardés
		if o.family == 'DAT' and o.isText:
			for n in dans_texte(o.text):
				conflits.append("%s : op('%s') dans le code" % (o.name, n))

	print('=' * 64)
	print('nettoyer :', 'SIMULATION' if SIMULATION else 'NETTOYAGE', '·', RESEAU)
	print('  %d opérateurs gardés, %d à ranger dans « %s »' % (len(gardes), len(a_ranger), NOM_ARCHIVES))
	for bloc, l in GARDER.items():
		absents = [n for n in l if n not in noms]
		print('  %-24s %3d gardés%s' % (bloc, len(l) - len(absents),
			('   (absents : ' + ', '.join(absents) + ')') if absents else ''))
	print('  à ranger :')
	ligne = '    '
	for n in sorted(noms_ranges):
		if len(ligne) + len(n) > 96:
			print(ligne)
			ligne = '    '
		ligne += n + '  '
	print(ligne)
	if remplacables:
		print('  entrées de Switch non sélectionnées, remplacées par un Constant gris :')
		for o, i, src in remplacables:
			print('    %s (entrée %d, index = %s) ← %s' % (o.name, i, o.par.index.eval(), src.name))
	if conflits:
		print('  ARRÊT : des opérateurs gardés dépendent d\'opérateurs à ranger :')
		for c in conflits:
			print('    ' + c)
		print('  Ajouter ces opérateurs à GARDER (ou débrancher la dépendance), puis relancer.')
		return
	print('  aucune dépendance des opérateurs gardés vers ceux à ranger : OK')
	if SIMULATION:
		print('  Rien n\'a été modifié. Mettre SIMULATION = False pour nettoyer.')
		return

	try:
		ui.undo.startBlock('Nettoyer le patch')
	except Exception:
		pass
	try:
		arch = reseau.create(baseCOMP, NOM_ARCHIVES)
		arch.nodeX = min(o.nodeX for o in gardes)
		arch.nodeY = min(o.nodeY for o in gardes) - 400
		arch.copyOPs(a_ranger)

		# entrées de Switch : un Constant gris à la place, même numéro d'entrée
		for o, i, src in remplacables:
			ph = reseau.create(PLACEHOLDER[o.family], 'ancienne_entree_' + o.name + '_' + str(i))
			ph.nodeX = o.nodeX - 220
			ph.nodeY = o.nodeY - 80 * i
			ph.color = (0.35, 0.35, 0.35)
			ph.comment = 'remplace ' + src.name + ' (rangé) ; entrée non utilisée par ' + o.name
			ph.outputConnectors[0].connect(o.inputConnectors[i])

		date = datetime.date.today().isoformat()
		lisez = arch.create(textDAT, 'LISEZMOI')
		lisez.text = (
			'Opérateurs retirés de ' + RESEAU + ' le ' + date + ' par nettoyer.py.\n'
			'Rien ici ne calcule (Allow Cooking = Off). Ce COMP peut être supprimé :\n'
			'une copie est enregistrée dans archives_nettoyage_' + date + '.tox, à côté du projet.\n')
		arch.allowCooking = False
		arch.comment = 'Opérateurs retirés par nettoyer.py le ' + date + '. Ne calcule pas.'

		for o in a_ranger:
			if o.valid:
				o.destroy()

		if ETEINDRE_FAUSSE_CAMERA:
			for nom, par, val in (('ndiout1', 'active', False), ('moviefilein1', 'play', False)):
				o = reseau.op(nom)
				if o is not None and hasattr(o.par, par):
					getattr(o.par, par).val = val
					print('  %s.%s = %s' % (nom, par, val))

		if EXPORTER_TOX:
			chemin_tox = project.folder + '/archives_nettoyage_' + date + '.tox'
			arch.save(chemin_tox)
			print('  copie enregistrée :', chemin_tox)
		print('  terminé : %d opérateurs rangés dans %s, %d restent dans %s'
			% (len(a_ranger), arch.path, len(reseau.children) - 1, RESEAU))
		print('  Vérifier que tout tourne, puis supprimer « %s » si on le souhaite.' % NOM_ARCHIVES)
	finally:
		try:
			ui.undo.endBlock()
		except Exception:
			pass


nettoyer()
