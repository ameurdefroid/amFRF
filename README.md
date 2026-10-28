# amFRF — A Frequency Response Framework for LaTeX

Package LaTeX pour tracer des diagrammes de Bode (gain + phase) à partir
de blocs fonctionnels, avec calcul interne via expl3/fp et rendu PGFPlots.

---

## Fichiers principaux

| Fichier | Rôle |
|---|---|
| `amFRF.sty` | Package principal — version courante v1.3 |
| `amFRF-doc.tex` / `.pdf` | Documentation complète (clés, blocs, galerie d'exemples) |
| `amFRF_v0_4.sty` | Archive v0.4 |
| `amFRF_v0_2.sty` | Archive v0.2 |
| `amFRF_v0_1.sty` | Archive v0.1 (version initiale) |
| `amBodegraph.sty` | Package tiers (gnuplot) — référence pour Black/Nyquist |
| `exemple_v1_0.tex` | Document d'exemples complet (20 exemples, v1.0) |
| `tests/test-symbolic.tex` | Fichier de développement rapide — exemple symbolique seul |
| `tests/test-amBodeSetup-full.tex` | Test de persistance complète des clés `\amBodeSetup` |
| `angiographie/` | TD converti de `amBodegraph` vers `amFRF` (cas réel, comparaisons côte à côte) |

**Important** : `amFRF.sty` est aussi copié dans `tests/` et `angiographie/`
(MiKTeX/l'IDE ne remontent pas dans le dossier parent). Après toute
modification de `amFRF.sty` à la racine, **recopier** vers ces deux
dossiers avant de recompiler quoi que ce soit là-dedans.

---

## API publique (v1.2 — Bode) ; nouveautés v1.3 plus bas

### Environnement principal

```latex
\begin{amBode}[options]
  ...
\end{amBode}
```

**Options `\amBode`** :

| Clé | Défaut | Description |
|---|---|---|
| `xmin` | `0.01` | Limite gauche de l'axe fréquence (rad/s) |
| `xmax` | `100` | Limite droite |
| `samples` | `100` | Nombre de points calculés |
| `width` | `9cm` | Largeur totale de la figure |
| `height axis` | `5.5cm` | Hauteur de chaque axe |
| `left padding` | `2cm` | Espace à gauche pour les labels y |
| `xlabel` | `$\omega$ (rad/s)` | Label de l'axe fréquence |
| `gain ylabel` | `Gain (dB)` | Label y de `amGainAxis` (`={}` pour le retirer) |
| `phase ylabel` | `Phase (°)` | Label y de `amPhaseAxis` (`={}` pour le retirer) |
| `axis sep` | `1cm` | Espacement vertical entre gain et phase |
| `symbolic` | `false` | Supprime les labels numériques sur les deux axes |

### Axes

```latex
\begin{amGainAxis}[options PGFPlots]  ...  \end{amGainAxis}
\begin{amPhaseAxis}[options PGFPlots] ...  \end{amPhaseAxis}
\begin{amAxis}[options PGFPlots]      ...  \end{amAxis}
```

Les options PGFPlots inconnues sont transmises directement à `\begin{axis}[...]`.
La clé `symbolic` est aussi disponible sur chaque axe individuellement.

### Systèmes et blocs

```latex
\amSystem[name=G, reset=false]{
  \amGain[K=10]
  \amFirstOrder[type=pole, tau=0.2]
  \amFirstOrder[type=zero, tau=1]
  \amSecondOrder[type=pole, omega=100, xi=0.5]
  \amIntegrator[K=1, n=1]
  \amDelay[T=0.01]
  \amPI[K=1, Ti=1]
  \amPD[K=1, Td=0.1]
  \amPIDseries[K=1, Ti=1, Td=0.1]
  \amPIDparallel[Kp=1, Ki=1, Kd=0.1]
  \amLeadLag[K=1, T1=1, T2=0.1]
  \amTF[num={1,1}, den={1,2,1}]
}
```

### Tracé

```latex
\amPlotSystem[
  name=G,
  mode=real,          % real (défaut) | asymptotic | both
  asymptotic style={blue, dashed},
  asymptotic legend=false,   % true|false|{texte} -- un texte donne
                              % une légende distincte à l'asymptote
  legend entry={$G(j\omega)$},
  red, thick, ...     % options TikZ/PGFPlots directes
]
```

### Utilitaires

```latex
\amBodeSetup{options}   % pré-configure durablement TOUTES les clés
                        % de niveau amBode (width, height axis, left
                        % padding, xlabel, xmin, xmax, samples, axis
                        % sep, symbolic) pour tous les amBode suivants
logten(x)               % fonction log10 disponible dans toutes les
                        % expressions PGFPlots (= ln(x)/ln(10))
```

**Portée d'`\amBodeSetup`** : les valeurs persistent jusqu'à
surcharge explicite. Une clé donnée directement dans
`\begin{amBode}[width=8cm]` ne s'applique qu'à **cette figure** (portée
locale — l'environnement forme un groupe TeX) ; les valeurs globales
définies par `\amBodeSetup` sont restaurées pour le `\amBode` suivant.

```latex
\amBodeSetup{width=\linewidth, height axis=6cm, axis sep=1cm}
\begin{amBode} ... \end{amBode}            % hérite de tout
\begin{amBode}[width=8cm] ... \end{amBode} % surcharge LOCALE
\begin{amBode} ... \end{amBode}            % de nouveau \linewidth
```

### Abaque temps de réponse du 2\textsuperscript{e} ordre

```latex
\amAbaqueTRsecond[options PGFPlots]
```

Trace l'abaque classique coefficient d'amortissement $\xi$ (abscisse,
log) contre temps de réponse réduit $t_{r,5\%}\cdot\omega_0$ (ordonnée,
log). Taille par défaut : `\linewidth` $\times$ `8cm`.
Les options PGFPlots permettent de surcharger taille, labels, grille,
couleur de courbe, etc.

```latex
\amAbaqueTRsecond
\amAbaqueTRsecond[width=9cm, height=6cm, red, title={Abaque réduit}]
```

### Abaque de dépassement

```latex
\amAbaqueDepassement[options PGFPlots]
```

Trace l'abaque classique dépassement $D_N$ (ordonnée, log) en fonction
du coefficient d'amortissement $\xi$ (abscisse, log), pour les
dépassements successifs $N=1,\dots,8$ de la réponse à un échelon d'un
système du 2\textsuperscript{e} ordre. Un encart reproduit, comme dans
l'abaque d'origine `\AbaqueDepassement` d'`amBodegraph`, la réponse
temporelle réduite pour $\xi=0{,}2$ avec les dépassements $D_1$ à $D_4$
repérés. Taille par défaut : `\linewidth` $\times$ `10cm`.

```latex
\amAbaqueDepassement
\amAbaqueDepassement[width=9cm, height=7cm]
```

---

## Exemple pédagogique type (symbolic)

```latex
\colorlet{amColorGreen}{green!50!black}
\def\K{10}
\def\to{1}

\begin{amBode}[xmin=0.01, xmax=100, samples=200, symbolic,
    axis sep=1cm, width=\linewidth]
  \amSystem[name=H]{
    \amGain[K=\K]
    \amFirstOrder[type=pole, tau=\to]
  }
  \begin{amGainAxis}[ymin=-20, ymax=30, clip=false]
    \amPlotSystem[name=H, red, thick, mode=both,
      asymptotic style={blue, thick}]

    % Annotations avec coordonnées nommées (cm réels)
    \coordinate (P1) at (axis cs:2, {20*logten(\K)});
    \draw[<-,>=latex]
      (P1) -- ([xshift=0.8cm,yshift=1cm]P1)
           -- ([xshift=2.2cm,yshift=1cm]P1)
      node[right,blue,fill=white,opacity=0.5,text opacity=1,font=\small]
        {Diagramme asymptotique};
    ...
  \end{amGainAxis}
  \begin{amPhaseAxis}[ymin=-90, ymax=0, clip=false]
    \amPlotSystem[name=H, red, thick]
    ...
  \end{amPhaseAxis}
\end{amBode}
```

**Point clé** : dans PGFPlots avec axe x logarithmique,
`--++(dx,dy)` n'est PAS en cm. Pour des déplacements en cm réels,
définir un `\coordinate` puis utiliser `[xshift=...,yshift=...]`.

---

## Ce qui est fait (v1.2)

- [x] `\amAbaqueTRsecond` : abaque temps de réponse du 2\textsuperscript{e}
      ordre, tracée avec PGFPlots (axes log-log), issue de l'abaque
      `\AbaqueTRsecond` d'`amBodegraph`
- [x] Taille par défaut `\linewidth` x `8cm`, labels en français,
      virgule comme séparateur décimal sur les ticks
- [x] `\amAbaqueDepassement` : abaque de dépassement $D_N$
      ($N=1,\dots,8$) en fonction de $\xi$, tracée avec PGFPlots
      (axes log-log), avec encart de la réponse temporelle réduite,
      issue de l'abaque `\AbaqueDepassement` d'`amBodegraph`

## Ce qui est fait (v1.0)

- [x] Blocs : gain, premier ordre, second ordre, intégrateur, retard,
      PI, PD, PID série, PID parallèle, lead/lag, FT arbitraire
- [x] `mode=real/asymptotic/both` sur `\amPlotSystem`
- [x] `asymptotic style`, `asymptotic legend`
- [x] `symbolic` (suppression labels numériques) sur `\amBode`,
      `\amGainAxis`, `\amPhaseAxis`
- [x] `axis sep=` au niveau `\amBode`
- [x] `logten(x)` disponible dans toutes les expressions PGFPlots
- [x] Propagation correcte des options via `scantokens` + `\coordinate`
- [x] Exemples complets dans `exemple_v1_0.tex` (20 exemples)
- [x] Fichier de test rapide `tests/test-symbolic.tex`
- [x] `tests/.latexmkrc` + `tests/amFRF.sty` (copie) pour l'IDE
- [x] `marker=` retiré de `\amPlotSystem` (redondant avec `mark=` natif PGFPlots)
- [x] Grille par défaut adoucie (`gray!50` majeure / `gray!15` mineure)
- [x] `\amBodeSetup{width=...}` corrigé (n'avait aucun effet avant : routait
      uniquement vers `/amfrf/axis`, qui ne connaît pas `width`)
- [x] `gain ylabel=`/`phase ylabel=` ajoutées (persistantes via `\amBodeSetup`,
      `={}` pour supprimer le label ; auparavant codées en dur, non surchargeables
      globalement)
- [x] `asymptotic legend=` : le défaut câblé en dur (`"false"`) empêchait le
      comportement dépendant du mode documenté en commentaire (légende visible
      par défaut en `mode=asymptotic`) ; corrigé
- [x] `asymptotic legend=` accepte maintenant un texte (pas seulement
      `true`/`false`), pour donner à l'asymptote sa propre entrée de légende,
      distincte de `legend entry=`, en un seul appel `mode=both`
- [x] `\amBodeSetup{axis sep=..., symbolic}` corrigé (effacé silencieusement
      par le `\amBode` suivant avant le fix ; persiste maintenant comme les
      autres clés)
- [x] `amFRF-doc.tex` : documentation complète (API, galerie d'exemples,
      portée d'`\amBodeSetup`, etc.)
- [x] TD `angiographie/` converti de `amBodegraph` vers `amFRF` (comparaisons
      diagrammes vierges + réponses, anciennes et nouvelles versions côte à côte)

---

## Ce qui reste à faire

- [ ] **Diagramme de Black-Nichols** (`\amBlack`) :
  - Axe x = phase (degrés), axe y = gain (dB)
  - Courbe paramétrée en ω
  - Abaque de Black optionnelle (données ISOM/ISOA copiées de `amBodegraph.sty`)
  - Commande similaire à `\amBode` : `\begin{amBlack}[options]...\end{amBlack}`

- [ ] **Documentation utilisateur** (PDF séparé) :
  - Décrire chaque bloc et ses paramètres
  - Exemples minimaux compilables
  - Section "annotations pédagogiques" avec le pattern `\coordinate`

- [ ] **Diagramme de Nyquist** (étude de faisabilité) :
  - Axe x = Re(H), axe y = Im(H)
  - Plus complexe car nécessite un axe cartésien standard

- [ ] **Installation propre dans MiKTeX** :
  - Copier `amFRF.sty` dans l'arborescence texmf locale
  - `initexmf --update-fndb` pour éviter la copie manuelle dans `tests/`

- [ ] **Script de tests automatisés** :
  - Recréer un `run_tests.ps1` qui compile tous les tests clés
    depuis la racine (avec `-output-directory tests`)
  - Tests de non-régression sur les 7 fichiers principaux

---

## Notes techniques

### Pourquoi `scantokens` ?
Les fonctions expl3 (`\cs_new_protected:Npn`) reçoivent leurs arguments
avec les catcodes expl3 (espaces ignorés, `_` et `:` actifs). Les clés
pgfkeys avec espaces (`axis sep`, `height axis`) nécessitent des espaces
significatifs — d'où l'utilisation de `\scantokens` pour restaurer les
catcodes standard avant `\pgfkeys{...}`.

### Pourquoi `\coordinate` pour les annotations ?
Dans PGFPlots avec axe x logarithmique, `--++(dx,dy)` ajoute `dx` et `dy`
aux coordonnées **transformées** (pas en cm). Pour des déplacements en cm
réels depuis un point `axis cs:`, il faut nommer le point avec `\coordinate`
puis utiliser `[xshift=Xcm,yshift=Ycm]` dans les segments suivants.

### Gestion de `symbolic`
La clé `symbolic` est définie dans `/amfrf/bode` et `/amfrf/axis`.
Au niveau bode, elle remplit `\g__amfrf_bode_sym_tl` avec
`xticklabels=\empty,yticklabels=\empty,` qui est injectée dans
`\l__amfrf_axis_sym_tl` lors de l'assemblage des options de chaque axe,
**indépendamment** du mécanisme `.unknown` (pour éviter l'écrasement
par `\amfrfIfEmpty\amfrfAxisUnknown`).

## Nouveautés v1.3 — Black (-Nichols) et Nyquist

Deux nouveaux environnements de tracé, réutilisant la même machine
d'évaluation exacte que le Bode (`\amSystem`, `\amPlotSystem` inchangés).
Le balayage en fréquence se règle par les clés **`omega min`** /
**`omega max`** (échelle logarithmique, `samples` points) ;
`xmin`/`xmax`/`ymin`/`ymax` restent les **limites d'affichage**.

### `amBlack` — abaque de Black(-Nichols)

Courbe du gain en dB en fonction de la phase en degrés, paramétrée par
ω. L'option `abaque=true` dessine la grille de Nichols en arrière-plan
(contours iso-gain et iso-phase de la boucle fermée T = L/(1+L),
calculés analytiquement — pas de gnuplot ni de tables stockées).

```latex
\amSystem[name=sys]{\amIntegrator[K=1]\amLeadLag[T1=12,T2=1.2]}
\begin{amBlack}[xmin=-360, xmax=0, ymin=-30, ymax=20,
               omega min=0.01, omega max=100, abaque=true]
    \amPlotSystem[name=sys, ultra thick]
\end{amBlack}
```

**Clés `amBlack`** : `width`, `height`, `xmin`/`xmax` (phase °),
`ymin`/`ymax` (gain dB), `xtick distance`, `ytick distance`,
`omega min`/`omega max`, `samples`, `xlabel`/`ylabel`, et :

| Clé | Défaut | Rôle |
|-----|--------|------|
| `abaque` | `false` | grille de Nichols |
| `abaque gains` | `-20,-12,-6,-3,0,2,3,4,5,6,8,10` | contours iso-gain (dB) |
| `abaque phases` | `-350,...,-10` | contours iso-phase (°) |
| `abaque samples` | `240` | points par contour |
| `abaque gain style` | `gray!60,very thin,densely dashed` | style contours gain |
| `abaque phase style` | `gray!60,very thin` | style contours phase |
| `abaque labels` | `true` | étiquettes des contours |
| `abaque label style` | petit, fond blanc | style des étiquettes |

### `amNyquist` — lieu de Nyquist

Im(L) en fonction de Re(L), `axis equal image` pour des cercles vrais.

```latex
\begin{amNyquist}[xmin=-2, xmax=1, ymin=-2, ymax=1,
                 unit circle=true, grid db=true, mirror=true]
    \amPlotSystem[name=sys, ultra thick, arrows,
                  omega marks={0.5,1,2}]
\end{amNyquist}
```

**Clés `amNyquist`** : mêmes dimensions/limites que `amBlack`, plus :

| Clé | Défaut | Rôle |
|-----|--------|------|
| `unit circle` | `false` | cercle unité (style `unit circle style`) |
| `critical point` | `true` | croix rouge sur (-1,0) (`critical point style`) |
| `critical point label` | `true` | étiquette `(-1,j0)` |
| `grid db` | `false` | cercles M de T = L/(1+L) en dB |
| `grid db values` | `-20,...,20` | valeurs dB des cercles M |
| `grid db style` | `gray!50,very thin,densely dashed` | style cercles M |
| `grid db labels` | `true` | étiquettes sur l'axe réel |
| `mirror` | `false` | branche conjuguée ω<0 (`mirror style`) |

### Nouvelles clés `\amPlotSystem`

| Clé | Défaut | Rôle |
|-----|--------|------|
| `arrows` | `false` | flèches de parcours (ω croissants), sur tous les types d'axes ; sur la branche miroir aussi si `mirror=true` |
| `arrow pos` | `0.25,0.55,0.85` | positions fractionnaires sur la courbe |
| `arrow tip` | `latex` | type de pointe |
| `mirror arrows` | `true` | flèches aussi sur la branche conjuguée (sens des ω' croissants) ; `false` = branche ω>0 seulement |
| `omega marks` | (vide) | liste d'ω : point rouge + étiquette de la valeur sur la courbe, exact (phase déroulée pour Black) |
| `omega mark style` | `red,mark=*,mark size=2pt` | style des marques |
| `omega label style` | `above right,\scriptsize` | style des étiquettes |
| `omega mark labels` | `true` | affiche les valeurs d'ω |

```latex
\amPlotSystem[name=sys, arrows, arrow pos={0.3,0.7},
              omega marks={0.5,1,2}]
```

### Configurations globales

```latex
\amBlackSetup{options}    % même pattern que \amBodeSetup
\amNyquistSetup{options}  % clés connues persistantes + clés axes
                          % inconnues conservées comme défauts
```
