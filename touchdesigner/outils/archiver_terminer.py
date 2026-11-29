# archiver_terminer.py
# À lancer une seule fois si archiver.py s'est arrêté pendant la suppression des originaux
# (« Invalid OP object »). Supprime dans /project1 les opérateurs déjà copiés dans archives,
# d'après la table archives/positions, puis enregistre archives en .tox.
import datetime

reseau = op('/project1')
arch = reseau.op('archives')
noms = [r[0].val for r in arch.op('positions').rows()[1:]]
n = 0
for nom in noms:
	o = reseau.op(nom)
	if o is not None and o.valid and arch.op(nom) is not None:
		o.destroy()
		n += 1
print('archiver_terminer :', n, 'originaux supprimés dans', reseau.path)
chemin = project.folder + '/archives_' + datetime.date.today().isoformat() + '.tox'
arch.save(chemin)
print('archiver_terminer : archives enregistrées dans', chemin)
