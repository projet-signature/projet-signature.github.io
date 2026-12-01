# La signature de l'accueil

`photo.jpg` : « SigNature » écrit à la main par Gilbert Nouno (crayon vert).

1. `python3 1_squelette.py` : photo → ligne médiane du trait → `branches.json` (déjà calculé).
2. `python3 2_signature.py` : branches → traits continus, courbes de Bézier, plume, signal → `../signature.json`.
3. Reconstruire le site : `python3 _atelier/build.py . _site` (ou déposer sur GitHub).

Les réglages sont en tête de `2_signature.py` : choix des traits (`CHAINS`, `DROP`), lissage (`SIG`, `SIGC`),
tolérance des Bézier (`ERR`), plume (`NIB`, `WMIN`, `WMAX`), signal (`wave(..., 7, ...)` et `wave(..., 9, ...)`).
