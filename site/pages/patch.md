# Le patch

Le patch TouchDesigner, et les patchs Max qui jouent avec ce qu'il envoie.

## Deux versions

- **La version de travail** : complète, rien n'en est supprimé. Les anciennes parties y restent, comme historique.
- **La version distribuée** : fabriquée à partir de la version de travail par un script, d'après une liste de ce qu'on garde. Les dépendances sont vérifiées, les scripts sont identiques à ceux du dépôt, les chemins personnels sont retirés.

## Les zones de la version de travail

| Zone | Contenu |
|---|---|
| Entrée vidéo | NDI (caméra) ou rejeu d'une session (`moviefilein` → `ndiout` « TD2 ») |
| MediaPipe | plugin de Torin Blankensmith, sorties `pose_results` et `hand_results` |
| Corps | 01 + `filter9`, 02, 03, 12 |
| Tête | 05 |
| Mains | 07 (+ `script_envoie_vers_oscout3`), 08 |
| Gestes | 09, 10, 11, frappes du bras v1 et leur visualisation |
| OSC | `oscout2` (10301), `oscout3` (10004), `oscout1` (10101) |
| Retour Max → TD | `oscin2` (10303) → `table1` → `text5` |
| Outils | `mp_rate`, tables, `export_patch`, `archiver` |

## Outils d'analyse

- `export_patch` écrit la structure du patch dans `_export/` : c'est ce qui permet d'en vérifier l'état.
- `archiver` range des blocs d'opérateurs dans un COMP `archives` désactivé (simulation d'abord).

## Patchs Max

| Patch | Ce qu'il fait | Reçoit |
|---|---|---|
| [vimu-sampler](vimu-sampler/index.html) | chaque main joue un son avec sa rotation : trois modes, banque de sons, presets ; version mono, ou version à grilles de sons placées devant soi ([référence](vimu-sampler/reference/index.html)) | `/vimu/<capteur>` ([11](../scripts/11-virtual-imu/index.html)), `/body3d/feat` ([03](../scripts/03-body3d-feat/index.html), grilles) |
| [interface des paramètres](../interface/index.html) (`max/td-params`) | régler les scripts TouchDesigner depuis Max, presets, mode concert | le pont `00_bridge.py` (ports 10305 / 10306) |
