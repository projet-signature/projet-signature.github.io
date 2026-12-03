# SigNature · MediaPipe · TouchDesigner · Max — état au 03.12.2026

Détection du corps, de la tête et des mains avec MediaPipe dans TouchDesigner, envoi en OSC vers Max/MSP, pour des pièces de musique étendue (geste, reconnaissance de postures et de tracés, frappes, capteurs virtuels).

Ce document résume les conventions, les scripts, les réglages trouvés par les tests et les pistes en cours. Les fichiers du dossier sont la référence : en cas de doute, c'est le code qui fait foi.

## 1. Chaîne technique

- **Machine** : macOS, TouchDesigner (dernière version), Max 9.
- **MediaPipe** : composant de Torin Blankensmith dans TouchDesigner (DAT `MediaPipe/pose_results` et `MediaPipe/hand_results`, en JSON).
- **Source vidéo** : NDI, via NDI Virtual Input, image 1280×720 (16:9).
- **Cadence mesurée** : 21 à 25 nouvelles données par seconde (script `mp_rate`). Les scripts sont écrits pour fonctionner aussi à 60 Hz (seuils en unités physiques, temps réel entre deux données).
- **Latence totale** geste → son : environ 250 à 400 ms (surtout la chaîne vidéo). Les scripts n'ajoutent que 20 à 50 ms.
- **OSC** : chaque script qui envoie choisit son **OSC Out DAT** dans son panneau de paramètres (page OSC). Pas de port dans les scripts : le routage se fait dans Max.
  - Dans le patch : `oscout2` (port 10301) pour tous les scripts récents ; `oscout3` (port 10004) pour l'état des mains (07, via `script_envoie_vers_oscout3`) et les frappes v1 (`/hit1`, `/hit7`) ; `oscout1` (OSC Out CHOP, port 10101), ancienne chaîne, à ne plus utiliser.
  - **Paramètres des scripts (pont, depuis le 01.12.2026)** : Max → TD sur le port **10305** (`bridge_oscin`), TD → Max sur le port **10306** (`bridge_oscout`), ports réservés au pont `00_bridge.py` et à l'interface `max/td-params/`.
  - **Retour Max → TD** : `oscin2` (port 10303) écrit chaque adresse reçue dans `table1` ; `/text <texte>` s'affiche dans `text5` (n'importe quelle information envoyée par Max).
  - Après **Setup Parameters**, rechoisir `oscout2` dans « DAT OSC Out » (la valeur par défaut du code est encore `oscout1`, sauf pour le script 12).
- **Garder les scripts actifs** : un CHOP Execute DAT vide (Value Change activé) qui surveille chaque script, sinon un CHOP sans viewer ne cuit plus et n'envoie plus d'OSC.

## 2. Conventions communes

- **Données MediaPipe** : `landmarks` = coordonnées image normalisées (origine en haut à gauche, x en fraction de la largeur, y de la hauteur, z relatif). `worldLandmarks` = 3D en mètres ; pose centrée sur les hanches, **main centrée sur la main** (inutilisable pour une distance entre les deux mains). La `visibility` des mains vaut toujours 0 (non calculée) : utiliser le score de `handedness`.
- **Coordonnées image corrigées** (utilisées partout) : `x` inchangé, `y = (1 − y) × 720/1280`. Donc x ∈ [0, 1], y ∈ [0, 0.5625], origine en bas à gauche, même unité sur les deux axes. Caméra orthographique : Ortho Width 1, Translate (0.5, 0.28125).
- **Repère du corps 2D** (body_local_feat) : origine = moyenne des épaules et des hanches, unité = moyenne des deux diagonales du tronc (lissée). Miroir de x : **coupé** dans la version de travail (`Mirrorx` = 0, réglage validé en test ; la valeur par défaut du code est encore 1).
- **Repère du tronc 3D** (body3d_feat) : X vers la gauche de la personne, Y vers le haut le long du buste, Z vers l'avant ; gauche/droite anatomiques.
- **Mains** : MediaPipe range les mains dans un ordre qui change ; on trie par `handedness`. h1 = main gauche, h2 = main droite. Vérifier une fois avec la main droite seule ; sinon cocher « Inverser gauche/droite ».
- **Miroir** : ne plus le changer une fois des modèles enregistrés (postures, tracés), car il inverse le sens des gestes.
- **En-tête des scripts (depuis le 02.12.2026)** : chaque script (Python de TD, JS de Max) commence par « Version du JJ.MM.AAAA HH:MM » suivi d'un **historique** daté, une ligne par changement (ce qui change, et s'il faut refaire Setup Parameters). Les JS de Max affichent aussi leur numéro de version dans la fenêtre Max à chaque rechargement (`vimu_voice.js` : message `version`, `dump`).
- **Ordre des 33 points de la pose** : fixé par MediaPipe (0 nez … 11/12 épaules, 13/14 coudes, 15/16 poignets, 23/24 hanches …). Mains : 0 poignet, puis 4 points par doigt (pouce 1-4 … auriculaire 17-20).

## 3. Scripts TouchDesigner (dossier `touchdesigner/`)

Chaque fichier se colle dans le DAT de callbacks d'un Script CHOP (ou DAT), puis **Setup Parameters** si le script a des paramètres. Setup Parameters remet les valeurs par défaut, sauf pour 10, 14 et 15 (depuis le 03.12.2026) qui **gardent les réglages** : seuls les nouveaux paramètres prennent leur défaut (la première fois, c'est l'ancien code qui tourne : régler encore une fois). À généraliser aux autres scripts. Les paramètres sont sauvegardés avec le projet `.toe`.

| Fichier | Nom dans le patch (version de travail) | Rôle | OSC |
|---|---|---|---|
| 00_bridge.py | script_bridge | pont des paramètres : expose à Max les paramètres de tous les scripts qui ont un alias (table `bridge_alias`) et des paramètres natifs (table `bridge_extra`, seuils de MediaPipe), applique les réglages venus de Max, renvoie ce qui change dans TD ; crée lui-même ses tables et ses OSC DAT ; modes perform / journal / simulation | ports 10305 / 10306 (voir §4) |
| 01_pose_image.py | script_pose_en_coord_image | 33 points en coordonnées image corrigées ; suivi d'un Filter One Euro (Filter per Sample = On) | — |
| 02_body_local_feat.py | script_coordonnees_locales_dyn_and_features | repère du corps 2D + features de posture (8 points + 6 angles) | `/body` (134), `/body/feat` (30) |
| 03_body3d_feat.py | script_body3d_features (ajouter un CHOP Execute) | repère du tronc 3D, 24 features (directions des bras, poignets, distances, inclinaison, torsion), One Euro par axe | `/body3d/feat` (25) |
| 04_body3d_axes.py | (pas dans le patch) | extrémités des axes du repère du tronc pour les dessiner sur l'image | — |
| 05_head_pose.py | script_head_yaw_pitch_roll | yaw / pitch / roll de la tête, états à hystérésis, calibration, seuils réglables | `/head` (8) |
| 06_body_profile.py | (pas dans le patch) | orientation du corps : yaw, profile, facing | — |
| 07_hands_open.py | script_hands_status_with_pinky_dist | ouverture des mains (angles 3D), fermée/ouverte avec hystérésis, distance des auriculaires | via `script_envoie_vers_oscout3` : `/left_open` `/left_closed` … `/pinky_dist` (port 10004) |
| 08_hands_points_feat.py | script_hands_points_and_features | points des deux mains (132) + 35 features de forme par main (70) | `/hands` (132), `/hands/feat` (70) |
| 09_baguette_stroke.py | baguette_stroke | frappes de poignet : intensité, type de coup, prise, rejet des rotations, déclenchement anticipé | `/stroke`, `/stroke/type`, `/percu` |
| 10_draw_stroke.py | script_draw_stroke | tracés pour l'unistroke ; geste de dessin au choix : poing fermé, main ouverte (mieux suivie) ou index tendu (point = bout de l'index) ; relais par le poignet de la pose quand la main est perdue ; main verrouillée pendant le tracé ; durée max ; raison des annulations dans le Textport | `/draw/start`, `/draw/point`, `/draw/stroke`, `/draw/cancel côté raison` |
| 11_virtual_imu.py | script_virtual_imu | 4 capteurs virtuels (paume et index, deux mains) : vitesse, accélération, gyroscope, enveloppe et indice de rotation | `/<ID>/raw` (R-IoT BITalino, 22), `/vimu/<capteur>`, `/vimu/hit` |
| 12_body_still.py | (nouveau) | mouvement du corps (vitesse sur une fenêtre de 150 ms) et arrêts, même brefs (hystérésis, maintien 100 ms, validation ~0,3 s après l'arrêt) ; bouton « Calibrer le repos » ; valide la posture reconnue dans Max | `/body/motion` motion still (continu), `/body/still` state motion durée |
| 14_unistroke.py | script_unistroke | reconnaissance $1 des tracés dans TD (même calcul que unistroke.js) ; pièces `<dossier>/<pièce>.json` (dossier par défaut `gestes/` à côté du `.toe`, pièce OpenWork), Enregistrer / Enregistrer sous ; lexique `<dossier>/lexique/<geste>.json` (exporter, ajouter, retirer, renommer) ; **gestes actifs** (vide ou * = tous, réglables depuis Max, dans les presets), gestes connus, lexique et tracés en attente en lecture seule ; mode d'apprentissage Non / À valider (file d'attente) / Tout apprendre ; import par nom ; export FluCoMa | `/unistroke/result` côté nom score écart meilleur, `/top`, `/stroke`, `/vector`, `/learned`, `/models`, `/queue`, `/known`, `/active`, `/lexicon` |
| 15_points_out.py | script_points_out | tous les points : pose (33) et deux mains (21 + 21), x y z à la suite, longueur fixe (valid + zéros), à chaque nouvelle donnée ; repère image corrigée (défaut), corps ou monde 3D (mains recollées aux poignets) ; visibilité / score à la fin ; lissage One Euro en option | `/points/pose` (133), `/points/hand/l`, `/points/hand/r` (65), ou `/points/all` |
| (pas encore dans le dépôt) | script_detecte_farppe_main_droite / script_detecte_frappe_main_gauche | frappes v1 du bras : rebroussement de la vitesse du poignet, frappes vers l'extérieur (référence : nez), 11 descripteurs ; à reprendre en `13_arm_strike` | `/hit1` (droite), `/hit7` (gauche), port 10004 |
| outils/mp_rate.py | script2 | cadence réelle de MediaPipe | — |
| outils/hands_table.py | script1 (Script DAT) | hand_results en tableau | — |
| outils/json_table.py | script2_generic_view_of_a_json (Script DAT) | n'importe quel JSON en tableau, avec filtre | — |
| outils/print_helpers.py | (Execute DATs) | impressions périodiques dans le Textport | — |
| outils/export_patch.py | (Text DAT, Run Script) | exporte la structure du patch (`_export/patch_export.json`, `patch_plan.txt`) pour analyse | — |
| outils/nettoyer.py | (Text DAT, Run Script) | nettoie le patch d'après une liste de ce qu'on garde (167 opérateurs pour la version de travail du 02.12) ; le reste va dans `archives` (désactivé, copie `.tox`) ; simulation et contrôle des dépendances d'abord | — |
| outils/vue_unistroke.py | (Text DAT, Run Script) | construit ou complète la vue de unistroke : trait dans `comp2` (avant le miroir `flip1`), texte dans `comp7` ; couleurs : blanc dessin, vert reconnu, orange inconnu, rouge annulé, bleu appris, violet en attente | — |
| outils/archiver.py, archiver_terminer.py | (Text DAT, Run Script) | range des blocs d'opérateurs dans un COMP `archives` désactivé (simulation d'abord) | — |

Chaque script qui envoie de l'OSC a un bouton **Afficher les noms OSC** qui imprime l'ordre exact des valeurs.

### Détails utiles

- **/head** : yaw pitch roll (float), yaw_state pitch_state roll_state (−1/0/1), ok, calibrated. Recalibrer en début de session. Yaw ≈ ±0.3 à 0.5 vers 45°, ±0.7 à 0.9 de profil.
- **/body/feat** : pour un classifieur, utiliser les 22 valeurs x, y et angles, **sans les visibilités**.
- **/hands/feat** : forme seule = les 28 premières valeurs de chaque main ; avec orientation = les 34 ; `valid` n'est pas une feature.
- **/draw/cancel** : `côté raison` (perte, court, petit, long). **/unistroke/result** : `côté nom score écart meilleur` (nom = unknown, ambiguous ou none quand le geste n'est pas retenu).
- **/stroke** : `side(0 g, 1 d) vel_norm vel_deg pre_amp grip`. **/stroke/type** : `side type(0 full, 1 down, 2 tap, 3 up) pre_amp post_amp`, environ 120 ms après la frappe.
- **virtual_imu, format R-IoT** : 0-2 acc (g, gravité incluse, repère de la main), 3-5 gyro (°/s ÷ 1000), 6-8 mag fictif, 9 temp, 10 bouton 1 = main fermée, 11 bouton 2 = déclenchement, 12 analog 1 = enveloppe de rotation, 13 analog 2 = indice de rotation (0 translation, 1 rotation), 14-17 quaternion, 18-21 angles. ID par défaut : 11 12 21 22 (l_paume l_index r_paume r_index).
- **Retrouver les points d'une main en 21 échantillons** : Select `h1:*:x h1:*:y h1:*:z` → Shuffle « Sequence Every N Channels » N = 21 → Rename `* → x y z`.

## 4. Max (dossier `max/`)

- **unistroke.js** (`[jsui]` ou `[v8ui]`) : reconnaissance $1 des tracés, dessin, apprentissage.
  - messages : `learn <nom>`, `undo`, `forget <nom>`, `clear`, `erase`, `rotate 0|1`, `npoints n`, `reject s`, `minmargin m`, `params`, `dump`, `info`, `savedict` / `loaddict`, `dumpdataset k`, `augmentparams …`, `view cx cy r`, `mbegin`, `mpoint x y`, `mstroke n x1 y1 …`.
  - sorties : 0 vecteur normalisé (N×2) pour FluCoMa · 1 `nom score` (ou `unknown`, `ambiguous`) · 2 infos · 3 `top …`, `margin …`, `example …`.
  - patch de liaison avec draw_stroke : `[route /draw/start /draw/point /draw/stroke /draw/cancel]` → `mbegin` / `[zl slice 1]`→`[prepend mpoint]` / `[zl slice 1 @zlmaxsize 4096]`→`[prepend mstroke]` / `erase` ; `[loadbang]`→`view 0 0 2`.
- **Reconnaissance de posture** (patch FluCoMa, à verser dans le dépôt) : reçoit `/body/feat` (22 valeurs x, y et angles, sans les visibilités), `fluid.mlpclassifier~ @hiddenlayers 16 8 @activation 1 @learnrate 0.05 @maxiter 1000` ; renvoie le nom de la posture à TD par `/text` (port 10303). Avec le script 12 : classer en continu, garder la dernière classe stable (2 ou 3 fois de suite), la valider sur `/body/still 1` (petit arrêt) ; la durée envoyée avec `/body/still 0` distingue un petit arrêt d'une pose tenue ; `/body/motion` permet aussi de décider dans Max (point de passage ou arrêt marqué).
- Ancien mécanisme (archivé dans `relative_wrists_pos`, ne cuisait plus) : immobilité en dB par image → `/pose_delta` (28 valeurs) → Max → `/text` → `text5`, fondu par un Trigger CHOP (release 2 s) sur la Font Alpha.
- **td-params/** (interface des paramètres, voir `max/td-params/LISEZMOI.md`) : `sig_tdparams.maxpat` + `sig_tdparams.js` (`[v8ui]`), avec le pont `00_bridge.py`. Construit automatiquement l'interface de tous les scripts exposés (liste des scripts, pages en onglets, barres de LED, valeurs en 7 segments alignées sur la virgule, textes en matrice de points, thèmes ambre / vert / cyan, luminosité, glow 0 à 7). Réglages dans les deux sens sans écho ; messages à la spat5 (`/head_ypr/yawon 0.4`, `get`, `ramp`, `default`, `lock`…) par `[s to_sig_interface]` ; verrous ; coupure de l'envoi OSC d'un script ; presets de page, de script ou globaux dans `presets/sig_presets_<pièce>.json` (enregistrés aussitôt), numéros facultatifs à une décimale (`/preset/recall 21.5`, `/preset/next`), annulation du dernier rappel, contrôle après rappel (`/td/check`) ; mode concert (réglages bloqués à la souris, numéro + Entrée, Espace / flèches). Versions du 01.12.2026 : interface 0.3.7, pont 0.1.7, patch 05.
  - Alias des scripts : `pose_img`, `body_feat_local`, `body3d`, `head_ypr`, `hands_status`, `hands_feat`, `baguette_stroke`, `draw_stroke`, `vimu`, `frappesv1_d`, `frappesv1_g`, `body_still`, et `mediapipe` (6 seuils de confiance). `pose_img`, `hands_status` et les frappes v1 n'ont pas encore de paramètres dans la version de travail (code plus ancien que le dépôt).
- **vimu-sampler/** (3 fichiers dans le même dossier, ouvrir `vimu-sampler.maxpat`, version de Gilbert du 24.11 versée le 03.12) : glisser un dossier de sons ; chaque main joue un son avec la rotation, modes 1 main-bouton, 2 archet, 3 déclenchement. Entrée : `[route /vimu/l_palm /vimu/r_palm]` ou `[r vimu_l_palm]` / `[r vimu_r_palm]` (envoyés par le patch de réception OSC), un `live.gain~` par main (−12 dB au chargement), moniteurs des 22 valeurs.
  - Version publiée le 03.12.2026 : `vimu-sampler 04` de Gilbert (sous-patch `readme` avec les réglages essayés, chargement récursif des sons par `sons_recursif.js` : un dossier et ses sous-dossiers ; menu des sons vidé dans la copie publiée, chemins personnels retirés).
  - Réglages notés dans le readme (mode 1, main ouverte qui joue, fixe 1, inertie 200 ms, courbe oct, rotmax 360) : main droite vmax 1, lâcher 20 ms ; main gauche vmax 2, lâcher 10 ms (« bien pour la manipulation du son »).
  - **vimu_voice.js 0.4** (03.12.2026) : `porte` vaut aussi pour le mode 1 (main qui joue : 2 = ouverte, le poing coupe) ; `relance` aussi en mode 1 (début du son à chaque prise) ; `vmin` / `vmax` (bornes de vitesse) ; `courbe oct|lin` + `rotmax` (vitesse régulière en hauteur de dead à dead + rotmax) ; `inertie <ms>` (lissage en hauteur) ; `arret volume|vitesse` (arrêt sans transposition) ; `hyst` (le son démarre au-dessus de dead, s'arrête sous dead × hyst) ; messages `version` et `dump`.
  - Indices utiles de `/vimu/<capteur>` (à partir de 0) : 14 rotation (°/s), 15 enveloppe, 17 ouverture, 18 fermée, 21 valide ; toutes les valeurs arrivent en float.
  - Le mode 1 lit la rotation brute (réglages Max : dead, hyst, courbe, rotmax, vmin, vmax, inertie ; TD : Lissage du gyroscope, Rotation gardée en geste rapide) ; les modes 2 et 3 lisent l'enveloppe (TD : Bruit de rotation au repos, Rotation pour enveloppe = 1, montée, descente ; Max : onset, seuil).

## 5. Résultats des tests et décisions

### Frappes (frappes_test1 à 5)
- Le signal le plus fiable est l'**inclinaison du pouce** (posture de jeu : doigts repliés, pouce tendu posé dessus, prise hybride, mains nues).
- Réglages retenus : descente 30 °/s, vitesse min 100 °/s, amplitude min 12°, intervalle min 120 ms, arrêt relatif 0.25, intensité 1 à 800 °/s, tolérance de perte 300 ms.
- La main est souvent perdue au point le plus rapide (flou) : améliorer l'éclairage et la vitesse d'obturation.
- Le pouce ne se mesure pas bien pour la posture (pliure, distance) : posture = pliure des doigts seulement, maintenue 300 ms.
- Rotations de la main : rejet par cohérence paume/pouce (≥ 0.3) et redressement de la paume (≤ 20°). La rotation autour de l'avant-bras n'est **pas** discriminante (elle varie aussi dans les vraies frappes) : réglée à 180 = ignorée.
- Déclenchement anticipé possible (gain 50 à 200 ms), au prix d'une intensité sous-estimée.
- Pour du jeu rythmique serré, la caméra reste trop lente : combiner avec un capteur rapide (piézo, R-IoT) pour l'instant de frappe, MediaPipe pour qualifier le geste.

### Reconnaissance de tracés et de formes
- $1 (unistroke) : son score n'est pas une probabilité ; un bon tracé donne 0.90 à 0.95. Seuils : `reject` ≈ 0.88, `minmargin` ≈ 0.05.
- MLP FluCoMa : très sûr de lui même sur des gestes inconnus (un 4 reconnu « 1 » à 98 %). **$1 sert de garde-fou** (le geste est-il connu ?), le MLP choisit la classe (score ≥ 0.75 sur le vecteur normalisé ; un score ≥ 0.75 implique un écart ≥ 0.5). Pas de classe `rien` pour l'instant.
- Le vecteur de probabilités s'obtient en transférant les poids du classifieur dans un `fluid.mlpregressor~`.
- Écart 1er − 2e (≥ 0.3) = critère simple « au-dessus et seul ». L'entropie ne correspond pas au critère ; l'asymétrie et le kurtosis voient la solitude mais pas la hauteur.
- Pour 20 à 30 gestes : gestes très distincts, sous-ensembles de 4 à 8 actifs par section, ou combinaisons tracé d'une main × posture de l'autre ; ~10 tracés réels par geste + variantes ; MLP `64 32` ; mesurer une matrice de confusion tôt.
- Postures du corps (MLP) : standardiser (`fluid.robustscale~` ou `fluid.standardize~`) et retirer les visibilités du dataset.
- `npoints` : 32, ou 48 à 64 pour des figures complexes ; plus n'apporte rien à 25 Hz.

### Tracés dans l'air et reconnaissance dans TD (02.12.2026)
- **MediaPipe perd souvent la main fermée** (poing vu de face ou de dessus, flou du mouvement : plus de paume visible, le suivi lâche et la détection de paume échoue). Sur un premier test, 46 % des tracés étaient annulés pour perte de la main.
- **Relais par le poignet de la pose** : la pose suit le poignet en continu. Pertes : 51 → 28 → **0** ; les trois quarts des tracés acceptés ont des points venus de la pose. Un tracé que seule la pose porte jusqu'au bout est annulé (c'est presque toujours une main sortie du suivi).
- **Erreurs d'étiquette gauche/droite** (surtout poing fermé) : des traits sautaient d'une main à l'autre ; corrigé par le verrouillage sur le poignet de la pose et le garde-fou des sauts (0,15 de la largeur).
- **Main ouverte vue par la tranche** : l'ouverture mesurée reste basse (doigts superposés) ; fin du tracé aussi par écart d'ouverture (0,3 au-dessus du poing).
- Réglages retenus en test : main qui dessine Droite (Les deux crée des tracés involontaires de la main au repos), score min 0,3, tolérance de perte 800 ms, longueur min 0,2, durée max 5 s. Reconnaissance : score minimal à baisser vers 0,75 (la caméra donne des tracés moins réguliers que la souris).
- **Validation pendant une vidéo de test** : mode À valider (file d'attente) ; on trie les tracés à son rythme sans arrêter la vidéo.

### vimu-sampler, mode 1 (02.12.2026)
- La vitesse de lecture linéaire (rotation ÷ ref) était difficile à contrôler (l'octave grave deux fois plus sensible) : courbe en octaves, bornes, inertie.
- Les transpositions à vitesse fixe venaient des passages sous dead (glissé vers 0), des inversions de sens et du lâcher : arrêt par le volume, hystérésis, « toujours lire en avant ».
- La rotation, et non la translation, déclenche dans les trois modes ; `/vimu/hit` (frappe par translation) n'est pas utilisé par le patch.
- Deux définitions de « main fermée » coexistent (script vimu sans lissage, script 07 lissé) : ajouter le lissage de l'ouverture au script vimu.

### Pont TD ↔ Max et interface des paramètres (01.12.2026)
- **UDP saturé** si on envoie ~160 messages d'un coup (surtout avec la vidéo) : le pont envoie le schéma par paquets de 12 messages par image ; Max envoie au plus 16 messages par tour de 33 ms ; au rappel d'un preset, seules les valeurs qui changent partent.
- **FullPacket** : `spat5.osc.udpreceive` sort les bundles OSC sous la forme `FullPacket <taille> <adresse>` ; les dégrouper avec `[routepass FullPacket]` → `[spat5.osc.iter]`.
- **Contrôle du schéma** : TD annonce le nombre de scripts et de paramètres ; s'il en manque, l'interface garde l'ancien schéma et redemande (bouton RELIRE).
- **Horloges et `.toe`** : la mémoire d'un opérateur (`storage`) est sauvegardée avec le projet, mais `absTime` repart de zéro à chaque lancement de TD ; une heure enregistrée paraît alors « dans le futur » et bloquait les pings. Le pont l'oublie maintenant au démarrage.
- **Délais `run()`** : compter en images, rattachés à `op.TDResources`, plutôt qu'en millisecondes.
- **`key`** est un message réservé du `[v8ui]` : les touches arrivent par `[key]` → `[prepend typed]`.
- **Glow sur les textes** essayé puis retiré : des milliers de petits points dessinés plusieurs fois bloquaient Max.
- Les liens en pointillés autour de `bridge_oscin` dans TD sont les dépendances Python du dernier calcul ; ils disparaissent quand aucun message n'arrive, sans conséquence.

## 6. Composition

- Documents : « Composer avec le geste » (vocabulaire, six stratégies, œuvres de référence) — https://claude.ai/artifact/SgTmUBkTsV1PBeuKHaJRvX ; « Sine : sonorités et adaptation » — https://claude.ai/artifact/MP3Q19EwkfwdYwutPCgozS.
- Tableur `composition/composition_gestes.xlsx` : vocabulaire gestuel, stratégies (A à H), références, modèle de partition. Cases jaunes à compléter.
- Principe : la forme repose sur les gestes sûrs (postures, tête, main ouverte/fermée, flux), l'expression sur les gestes imparfaits (frappe, tracé) ; transitions doublement confirmées ; sortie de secours ; écrire avec le retard.
- **Sine** (pièce gestuelle, 24 figures, mains nues, poing fermé = son) : rouge = main droite, bleu = gauche, magenta = point commun aux deux mains ; ordre fixé, durées libres ; tracé projetable. Pistes : deux sinus dont le battement suit la distance des mains (fusion au point magenta), trait lu comme une bande, suivi de partition plutôt que reconnaissance libre.

## 7. Pistes en cours (à reprendre)

- **Organisation** : une **version de travail** complète du `.toe` (rien n'est supprimé) et une **version à distribuer** fabriquée par script à partir d'une liste de ce qu'on garde (vérification des dépendances, scripts identiques au dépôt, chemins personnels retirés), publiée sur GitHub (https://projet-signature.github.io, dépôt `projet-signature/projet-signature.github.io`). Le 30.11.2026 : archivage d'essai (copie « workshop ») de 63 opérateurs ; à refaire en script de distribution. Corrections à faire dans la version de travail : CHOP Execute pour `script_body3d_features`, Font Alpha de `text5`, seuils de détection des mains de MediaPipe (0,1 → 0,3 à 0,5), plugin en v0.4.3.
- **Patchs Max** : rassembler, mettre au propre et verser dans le dépôt (reconnaissance de posture FluCoMa, réception des ports 10004, 10101, 10301) ; la documentation doit lister les traitements faits dans Max.

1. **Relations entre les deux mains** (pour Sine) : distance normalisée, rencontre avec hystérésis, mouvement parallèle ou contraire, synchronie, vitesse relative ; + petit patch Max de deux sinus qui battent.
2. **vimu-sampler** : mode 1 fait le 02.12 (courbe en octaves, bornes, inertie, arrêt par le volume, main ouverte qui joue). Reste : mode archet (variantes A : le son n'avance que pendant le geste ; B : vitesse de rotation = vitesse de lecture ; C : sans boucle), hauteur pilotée par l'angle de la main (plus stable que la vitesse de rotation), `@timestretch` de groove~, réarmement et intervalle du mode 3 réglables, déclenchement par frappe (`/vimu/hit`) en option du mode 3, lissage de l'ouverture dans 11_virtual_imu.
3. **virtual_imu** : vérifier avec de vraies données (bruit au repos, sens des axes, 1 g au repos, fausses rotations en geste rapide).
4. **Mode test** de la reconnaissance (maintenant dans 14_unistroke) : matrice de confusion automatique.
5. **Gestes à écrire** : quantité de mouvement, contraction du corps (immobilité : script 12, à tester).
6. **body3d_feat** : vérifier les signes (bras sur le côté, devant), comparer au modèle 2D dans le classifieur ; un `valid` par bras.

## 8. Dépôt GitHub et site

- **Dépôt** : `projet-signature/projet-signature.github.io` (organisation GitHub `projet-signature`). Licences : code MIT, textes CC BY 4.0. `composition/` et `_export/` restent hors du dépôt (`.gitignore`).
- **Site** : https://projet-signature.github.io, construit et publié par GitHub Actions à chaque dépôt (`.github/workflows/pages.yml`, Settings › Pages › Source = GitHub Actions). Après une mise à jour, recharger avec Cmd+Maj+R (cache de 10 min).
- **Générateur** : `_atelier/build.py` (même principe et même feuille de style qu'EMC Studio, accent bleu ciel, `_atelier/assets/sig.css`).
  - `site/scripts.yaml` : une entrée par script (résumé, entrées, sorties, messages OSC valeur par valeur, notes) ; les totaux sont vérifiés.
  - Les tableaux de réglages sont lus dans le code des scripts (`onSetupParameters`).
  - `site/pages/*.md` : À propos, Œuvres, Événements, Démarrer, Conventions (avec le schéma de la chaîne : `<!-- chaine -->`), Tests, Patch, Interface (guide du musicien ; ses onglets sont générés) et Interface_reference (le tableau des alias à la place de `<!-- parametres -->`).
  - `site/guide.yaml` : textes courts pour le musicien, par script (onglet, but, réglages importants et fins, symptômes, exemple), pour `interface/<alias>/`.
  - `site/params.yaml` : explications détaillées des paramètres par alias (et `communs`), pour `interface/reference/<alias>/` ; les tableaux sont lus dans le code (`onSetupParameters`, ou réglages en tête du code pour 01 et 07). `site/images/` : images des pages.
  - `site/events.yaml` : événements ; l'accueil affiche « Prochain événement » jusqu'à la date de fin.
  - Signature manuscrite de l’accueil : la vraie signature de Gilbert, vectorisée depuis `_atelier/signature/photo.jpg` (squelette du trait, courbes de Bézier, épaisseur de plume, signal 7 + 9 oscillations) ; voir `_atelier/signature/LISEZMOI.md`.
  - Logo : la même signature en trait fin, en haut à gauche de chaque page (`logo_svg()` dans `build.py`).
  - Décisions du 01.12.2026 : signature fixe (l'écriture animée a été essayée puis écartée : « cela fait trop ») ; ondes des autres pages fixes, sans tirage au hasard ; sous-titre « Composition gestuelle » conservé.
- **Structure du site** : accueil (À propos · Œuvres · Événements · Framework, suspendus à la forme d'onde) ; Framework = carrefour technique (Démarrer, Scripts avec le tableau « Ce que chaque script envoie », OSC, Interface → ses sous-pages et la Référence, Conventions, Tests, Patch). Deux publics : le musicien (Interface) et le développeur (Référence, OSC, Scripts). Version anglaise prévue plus tard.
- **Travail sur le dossier** : le dossier local `projet-mediapipe-td` est la copie de travail du dépôt. Claude dépose sur GitHub depuis son espace de travail (accès par l'application Claude installée sur l'organisation), puis remet à jour le `.git` du dossier local (`git fetch origin main:refs/remotes/origin/main` puis `git reset` sur ce commit ; git doit pouvoir effacer ses fichiers `.lock` : Claude demande une fois par conversation l'autorisation de supprimer dans le dossier). Dire « publie » après une modification. Le site se vérifie avant publication : `python3 _atelier/build.py . /tmp/site` (avertissements affichés) et contrôle des liens internes.

## 9. À reprendre (au 03.12.2026)

0. **Séance du 02.12 (soir) au 03.12.2026** :
   - **Nettoyage du patch** : `outils/nettoyer.py` prêt (167 gardés, 92 rangés, d'après l'export de « Signature Motion Tracking 2026-nov-30 work.7.toe »), pas encore lancé. Décisions : on garde l'affichage `comp7`, on range les petites vues de contrôle, on garde les outils au premier niveau et la fausse caméra (`ndiout1` + `moviefilein1`, éteintes), on supprime `only_changed_oscout3`. Proposé, en attente de réponses : modes `travail` / `minimal` (concert) / `distribution`, vue de contrôle légère en minimal, archives nommées par mode, création automatique des CHOP Execute manquants (scripts qui ne cuisent que si comp7 les regarde : frappes v1, body_feat_local, body3d).
   - **Tracés** : 10_draw_stroke revu (relais pose, verrouillage, écart d'ouverture, durée max, raisons), 14_unistroke et la vue installés et testés dans la version de travail ; la reconnaissance fonctionne. Suites : geste « index tendu » au choix (mieux suivi que le poing), alias `unistroke` dans `bridge_alias` pour l'interface Max (boutons Accepter / Refuser depuis Max), enregistrer les gestes d'OpenWork (5 à 10 exemples par geste), régler le score minimal, matrice de confusion.
   - **Site** : ajouter dans `site/params.yaml` et `site/guide.yaml` les nouveaux paramètres de draw_stroke (openrel, maxdur, verbose, posefallback, relaymax, posevis, locklabel, maxjump) et ceux de unistroke (le générateur le signale) ; pages Max de vimu-sampler.
   - `max/td-params/presets/sig_presets_defaut.json` modifié dans le dossier local, non publié (presets de jeu).
   - **03.12.2026** : trois gestes de dessin (poing, main ouverte, index tendu) ; unistroke : pièces et lexique, gestes actifs (vocabulaire à la carte, ex. « un » reconnu → Max active « deux trois »), Enregistrer sous, nombre de tracés en attente ; `15_points_out` ; Setup Parameters garde les réglages (10, 14, 15). La reconnaissance fonctionne en jeu, des deux mains (« Les deux » dans draw_stroke **et** unistroke).
   - **Suites** : vimu_voice.js dans une nouvelle conversation (relier les dossiers `projet-mediapipe-td` et `vimu sampler`) ; régler l'index tendu (canaux ibend / obend) ; vocabulaire d'OpenWork ; fiches du site pour les nouveaux paramètres de 10, 14 et 15 (le générateur en signale 22) ; généraliser « Setup Parameters garde les réglages » aux autres scripts.

1. **Interface des paramètres (td-params)** : faite le 01.12.2026. Suites possibles : page moniteur (sorties des scripts en LED, envoyées par le pont à cadence réduite), apprentissage MIDI pour l'OXI (16 encodeurs), bypass commandé depuis Max, comparaison A/B. Page « Interface » du site : faite le 02.12.2026 (voir 9 et 10).
2. **Scripts sans paramètres dans la version de travail** : remplacer `script_pose_en_coord_image` et `script_hands_status_with_pinky_dist` par les versions du dépôt (01, 07) ; reporter dans le code les valeurs de référence (preset « reference ») et `oscout2` comme OSC Out par défaut, pour qu'un Setup Parameters ne casse rien.
3. **Vérifier la cadence** de la caméra et de MediaPipe (doute sur le fps réel).
4. **Patchs Max** : rassembler et mettre au propre (reconnaissance de posture FluCoMa, réceptions des ports 10004 / 10101 / 10301, from_TD_OscOut1 et OscOut3), les verser dans `max/`, et documenter côté site (reçoit / traite / renvoie) ; interaction avec TouchDesigner (retour `/text`, validation de posture par `/body/still`).
5. **Script 12** (body_still) installé ; à tester dans la version de travail (calibrer le repos, régler maintien et seuils).
6. **Version de travail** : CHOP Execute pour `script_body3d_features`, seuils de détection des mains de MediaPipe (0,1 → 0,3 à 0,5), « Only Changed » sur `script_envoie_vers_oscout3`, Font Alpha de `text5` reliée à `still` par un Trigger.
7. **Frappes du bras v1** → script `13_arm_strike` aux conventions du dépôt (une version pour les deux mains, réglages dans le panneau, adresses parlantes).
8. **Script de distribution** : fabriquer la version à distribuer à partir d'une liste de ce qu'on garde (vérification des dépendances, scripts identiques au dépôt, chemins personnels retirés), publiée en « release » GitHub.
9. Site : page **Interface** publiée le 02.12.2026, en deux niveaux. **Interface** (`/interface/`, `site/pages/interface.md`) : pour le musicien (en deux minutes, l'écran, gestes de base, presets, concert, un message Max, si rien ne s'affiche), avec ses sous-pages accrochées à la forme d'onde : une par script (`/interface/<alias>/`, textes dans `site/guide.yaml` : à quoi ça sert, avant de jouer, réglages importants, pour aller plus loin, « si ça ne réagit pas comme prévu », un message Max), puis **Référence** en dernier (`/interface/reference/`, `site/pages/interface_reference.md` : pont, installation, protocole OSC, dépannage ; une page par alias `/interface/reference/<alias>/`, générée depuis le code + `site/params.yaml`, avec un extrait Max à copier). Framework garde 7 onglets. Navigation : fil d'Ariane cliquable (Framework › Interface › Référence) et, en haut de chaque sous-page, une rangée de boutons vers les pages sœurs (page courante encadrée) ; pas de lien vers les fichiers .py côté musicien. `build.py` signale les paramètres sans explication (params.yaml) et ceux absents du guide (guide.yaml).
10. **Site, suite (à reprendre dans la conversation du site)** :
   - relire les explications marquées « à confirmer » dans la référence (lissages calculés à chaque image de TD dans head et body_feat, gain des yeux, prises allemande / américaine / française, beta de baguette_stroke, seuils de bruit du vimu) et les textes du guide ;
   - essayer l'extrait Max (JSON de patch) des pages de la référence en le collant dans Max 9 ; s'il n'est pas accepté, passer au format « copy compressed » ;
   - capture annotée de l'interface (numéros sur l'écran) pour « En deux minutes » ;
   - pages côté Max : verser les patchs mis au propre (travail en cours dans une autre conversation) et faire une fiche « reçoit / traite / renvoie » par patch, téléchargeable, avec le même principe à deux niveaux (musicien / référence) ;
   - quand 01 et 07 auront leurs paramètres dans le panneau : retirer la note « provisoire » et ajouter leurs textes dans guide.yaml (le générateur le signalera) ;
   - recherche dans le site, version anglaise.

**Principes du site retenus le 02.12.2026** : deux publics. Le musicien (même utilisateur de synthé, sans envie de développer) trouve une seule page Interface, directe, orientée vers l'effet de chaque réglage et le dépannage par symptômes, avec au plus un message Max ; le développeur trouve la Référence, en dernière sous-page, et les rubriques Scripts et OSC. On doit toujours pouvoir naviguer (remonter, passer à une page sœur, sauter de la page du musicien à la référence du même script) sans perdre de vue où l'on cherche l'information.

## 10. Reprendre le travail dans une nouvelle conversation

1. Ouvrir une nouvelle conversation **dans le Projet Claude « SigNature TD MediaPipe »** (ce document y est à jour).
2. Relier le dossier `projet-mediapipe-td` à la conversation : menu **+** › Ajouter un dossier (c'est un lien, pas une copie).
3. Dire sur quoi on travaille (par exemple : « on reprend avec la photo de la signature » ou « on passe aux patchs Max »). Claude relie le dépôt GitHub à la conversation pour pouvoir publier.
4. Pour une analyse du patch : relancer `export_patch` dans la version de travail et préciser de quel `.toe` il vient.
