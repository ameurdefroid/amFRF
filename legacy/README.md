# legacy/ — copie locale de `bodegraph` (déprécié)

Le fichier `.sty` de ce dossier (v1.01) est une **copie locale légèrement
modifiée du package [`bodegraph`](https://ctan.org/pkg/bodegraph) du
CTAN** — tracé de diagrammes de Bode / Black / Nyquist basé sur
**gnuplot** en arrière-plan (shell-escape requis, fichiers
`.gnuplot`/`.table` générés à la compilation). Le nom du fichier diffère
de l'original conformément à la LPPL (toute version modifiée doit être
renommée).

## Migration → amFRF ≥ v1.3.0

**Ne plus utiliser `bodegraph`.** Depuis `amFRF` v1.3.0 :

- les diagrammes de Bode sont couverts par `amBode` / `amGainAxis` /
  `amPhaseAxis` (déjà depuis v1.0, en pur expl3/pgfplots) ;
- l'abaque de Black–Nichols est couvert par l'environnement `amBlack`
  avec `abaque=true` — calculé **analytiquement** (cercles de Hall
  paramétrés en expl3) : **plus besoin de gnuplot**, ni de
  `-shell-escape`, ni de fichiers externes ;
- le lieu de Nyquist est couvert par `amNyquist` (cercle unité, point
  critique, cercles M `grid db`, branche miroir, flèches de parcours).

Un seul `\usepackage{amFRF}` remplace `bodegraph` et supprime toute
dépendance externe. Ce fichier n'est conservé que pour compiler
d'anciens documents ; il n'est plus maintenu.
