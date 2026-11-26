# amFRF — Frequency Response Framework en LaTeX / in LaTeX

![version](https://img.shields.io/badge/version-1.3.0-blue)
![license](https://img.shields.io/badge/license-LPPL%201.3c-green)
![LaTeX](https://img.shields.io/badge/LaTeX-pgfplots-orange)
![gnuplot-free](https://img.shields.io/badge/gnuplot-free-success)
[![download](https://img.shields.io/badge/download-.sty%20v1.3.0-success)](https://github.com/ameurdefroid/amFRF/archive/refs/tags/v1.3.0.zip)

*expl3 + pgfplots LaTeX package to draw **frequency response plots** — Bode, Black–Nichols and Nyquist — directly in your documents, with **no external tool** (no gnuplot, no shell-escape).*

*Package LaTeX en expl3 + pgfplots pour tracer des **réponses fréquentielles** — Bode, Black–Nichols et Nyquist — directement dans vos documents, **sans outil externe** (ni gnuplot, ni shell-escape).*

> [!IMPORTANT]
> **Réécriture de [`bodegraph`](https://ctan.org/pkg/bodegraph)** : ce
> package du CTAN (excellent, mais basé sur gnuplot et souffrant de
> défauts de mise en page) est entièrement réimplémenté ici en
> pgfplots + clés pgfkeys/TikZ. Une copie locale modifiée est archivée
> dans `legacy/` — depuis la v1.3.0, l'abaque de Black–Nichols,
> dernière fonctionnalité qui nécessitait gnuplot, est calculé
> **analytiquement** en expl3 (cercles de Hall). /
> *A rewrite of the CTAN `bodegraph` package (gnuplot-driven): all its
> features reimplemented in pgfplots + pgfkeys/TikZ keys — everything is
> now computed analytically in pure expl3.*

## Table of contents / Sommaire

- [Description](#description)
- [Features / Fonctionnalités](#features--fonctionnalités)
- [Gallery / Galerie](#gallery--galerie)
- [Technologies](#technologies)
- [Installation](#installation)
- [Usage / Utilisation](#usage--utilisation)
- [Documentation](#documentation)
- [Tests](#tests)
- [Roadmap](#roadmap)
- [License / Licence](#license--licence)

## Description

### English
`amFRF` describes a transfer function as a **chain of blocks**
(gain, first/second order, integrator, delay, PI/PD/PID, lead-lag,
arbitrary `\amTF`) declared once with `\amSystem`, then plots it as a
**Bode** plot (real curve, asymptotes or both), a **Black–Nichols**
chart with an analytic Nichols grid, or a **Nyquist** locus with unit
circle, critical point, M-circles, mirror branch, direction arrows and
frequency marks.

### Français
`amFRF` décrit une fonction de transfert comme une **chaîne de blocs**
(gain, 1er/2nd ordre, intégrateur, retard, PI/PD/PID, avance-retard,
`\amTF` quelconque) déclarée une fois via `\amSystem`, puis la trace en
**Bode** (courbe réelle, asymptotes ou les deux), en **Black–Nichols**
avec abaque analytique, ou en **Nyquist** (cercle unité, point
critique, cercles M, branche miroir, flèches de parcours et marques de
fréquence).

## Features / Fonctionnalités

- `amBode` : axes `amGainAxis` / `amPhaseAxis` empilés — `mode=real|asymptotic|both`, axes `symbolic` pédagogiques
- `amBlack` : gain dB vs phase ° — `abaque=true` : grille de Nichols **analytique** (iso-gain/iso-phase de T=L/(1+L))
- `amNyquist` : `unit circle`, point critique (−1,j0), `grid db` **cercles M** (0 dB = droite Re=−1/2), `mirror` conjugué
- `arrows` : flèches de parcours ω croissants (aussi sur la branche miroir) ; `omega marks={...}` : marques aux ω exacts
- Blocs : `\amGain` `\amFirstOrder` `\amSecondOrder` `\amIntegrator` `\amDelay` `\amPI` `\amPD` `\amPIDseries` `\amPIDparallel` `\amLeadLag` `\amTF`
- `\amBodeSetup` / `\amBlackSetup` / `\amNyquistSetup` : défauts globaux, clés pgfplots transmises
- `\amAbaqueTRsecond` : abaque temps de réponse 5 % du second ordre
- **Zéro dépendance** : tout est calculé en expl3 — pas de gnuplot, pas de `-shell-escape`, pas de fichiers temporaires

## Gallery / Galerie

> [!TIP]
> Cliquez sur une image pour la voir en pleine résolution. Cliquez sur le lien pour voir le code source.

- [Nyquist type Scilab](./examples/nyquist-dr4.tex) — cercles M, miroir, flèches, marques ω (FTBO agrégation 2022)

[<img src="./examples/nyquist-dr4-1.png" height="260"/>](./examples/nyquist-dr4-1.png)

- [Black–Nichols avec abaque](./examples/black-abaque.tex) — grille iso-gain/iso-phase analytique

[<img src="./examples/black-abaque-1.png" height="300"/>](./examples/black-abaque-1.png)

- [Second ordre](./examples/bode-second-order.tex) — comparaison des amortissements ξ

[<img src="./examples/bode-second-order-1.png" height="300"/>](./examples/bode-second-order-1.png)

- [Réel + asymptotes](./examples/bode-asymptotes.tex) — `mode=both`, une seule entrée de légende

[<img src="./examples/bode-asymptotes-1.png" height="300"/>](./examples/bode-asymptotes-1.png)

- [Axes symboliques](./examples/bode-symbolic.tex) — figure pédagogique annotée (20·log K, 1/τ, −3 dB)

[<img src="./examples/bode-symbolic-1.png" height="300"/>](./examples/bode-symbolic-1.png)

- [Retard pur](./examples/bode-delay.tex) — phase exacte sans dépliage

[<img src="./examples/bode-delay-1.png" height="300"/>](./examples/bode-delay-1.png)

- [Bode minimal](./examples/bode-minimal.tex) — premier ordre

[<img src="./examples/bode-minimal-1.png" height="300"/>](./examples/bode-minimal-1.png)

- [Correcteur de phare — marges](./examples/bode-marges.tex) — FTBO, ω_0dB, marge de phase M_φ

[<img src="./examples/bode-marges-1.png" height="260"/>](./examples/bode-marges-1.png)

- [Abaque temps de réponse](./examples/abaque-tr2.tex) — second ordre, t_r·ωₙ = f(ξ)

[<img src="./examples/abaque-tr2-1.png" height="260"/>](./examples/abaque-tr2-1.png)

- [Abaque de dépassement](./examples/abaque-depassement.tex) — D = f(ξ), encart temporel

[<img src="./examples/abaque-depassement-1.png" height="260"/>](./examples/abaque-depassement-1.png)

- [FTBO](./examples/bode-ftbo.tex) — intégrateur + premier ordre, légende

[<img src="./examples/bode-ftbo-1.png" height="260"/>](./examples/bode-ftbo-1.png)

- [Antirésonance](./examples/bode-antiresonance.tex) — pôle vs zéro 2ᵉ ordre

[<img src="./examples/bode-antiresonance-1.png" height="260"/>](./examples/bode-antiresonance-1.png)

- → tous les exemples : [examples/](./examples/)

## Technologies

- LaTeX **expl3** (`xparse`, `l3keys2e`, `fp` exact) + **pgfplots** (compat 1.18)
- `siunitx` pour les labels d'axes par défaut
- Distribution testée : MiKTeX (Windows)

## Installation

[![download](https://img.shields.io/badge/download-.sty%20v1.3.0-success)](https://github.com/ameurdefroid/amFRF/archive/refs/tags/v1.3.0.zip)

Copy `amFRF.sty` into your local texmf tree (e.g. `<texmf>/tex/latex/amFRF/`) and refresh the file name database — or simply put it next to your `.tex` file.

Copier `amFRF.sty` dans votre arborescence texmf (par exemple `<texmf>/tex/latex/amFRF/`), puis rafraîchir la base des noms de fichiers — ou simplement le placer à côté de votre `.tex`.

## Usage / Utilisation

```latex
\usepackage{amFRF}
\usepackage{siunitx}

\amSystem[name=G]{\amIntegrator[K=1]\amLeadLag[T1=12,T2=1.2]}

% --- Bode ---
\begin{amBode}[xmin=0.01, xmax=100]
  \begin{amGainAxis}\amPlotSystem[name=G, mode=both]\end{amGainAxis}
  \begin{amPhaseAxis}\amPlotSystem[name=G]\end{amPhaseAxis}
\end{amBode}

% --- Black-Nichols + abaque (analytique, sans gnuplot) ---
\begin{amBlack}[xmin=-360, xmax=0, abaque=true]
  \amPlotSystem[name=G, ultra thick]
\end{amBlack}

% --- Nyquist : cercles M, miroir, fleches, marques omega ---
\begin{amNyquist}[unit circle, grid db, mirror=true]
  \amPlotSystem[name=G, ultra thick, arrows, omega marks={0.5,1,2}]
\end{amNyquist}
```

## Documentation

- [`doc/amFRF.pdf`](./doc/amFRF.pdf) — documentation complète (français)
- [`doc/amFRF_english.pdf`](./doc/amFRF_english.pdf) — full documentation (English)
- [CHANGELOG.md](./CHANGELOG.md)

## Tests

```
cd tests && run-tests.bat
```

Copie `amFRF.sty` dans `tests/` puis compile chaque `test-*.tex` avec
pdflatex (sortie 0 si tout passe).

## Roadmap

- Parallel branches (`\amParallel`) — sum of sub-chains instead of product
- `amNichols` alias for `amBlack` (terminology)
- N-circles (iso-phase closed loop) overlay on `amNyquist`
- Publication CTAN

## License / Licence

[LPPL 1.3c](./LICENSE) — LaTeX Project Public License.
