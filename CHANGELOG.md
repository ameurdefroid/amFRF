# Changelog

## [v1.3.0] - 2026-11-26

### Added
- `amBlack` environment — Black–Nichols chart (dB gain vs phase), with
  `abaque=true` drawing the Nichols grid (iso-gain/iso-phase contours of
  the closed loop T=L/(1+L)) computed **analytically** in expl3 —
  **no gnuplot, no `-shell-escape`, no external data tables**.
- `amNyquist` environment — Im(L) vs Re(L): `unit circle`, critical
  point (−1,0), `grid db` M-circles of the closed loop (0 dB = line
  Re=−1/2), `mirror` conjugate branch.
- `\amBlackSetup` / `\amNyquistSetup` (same pattern as `\amBodeSetup`).
- `\amPlotSystem[arrows]` — direction arrows along the curve
  (`arrow pos`, `arrow tip`); tangent-chord implementation robust to
  near-coincident samples; `mirror arrows` key for the conjugate branch.
- `\amPlotSystem[omega marks={...}]` — markers + ω labels at exact
  frequencies on every axis type.
- `omega min`/`omega max` frequency-sweep keys on `amBlack`/`amNyquist`
  (`xmin`/`xmax` are display limits there).
- Doc rewritten in the `amSysML` format (FR + EN) under `doc/` ;
  examples split into `examples/` standalones ; curated test suite with
  `run-tests.bat`.

### Changed
- **`bodegraph` (CTAN) superseded**: `amFRF` rewrites the features of the
  gnuplot-based `bodegraph` package in pure pgfplots/expl3. A local
  modified copy is archived in `legacy/` —
  `amBlack[abaque=true]` replaces the last feature that required gnuplot.
- Nyquist `grid db` labels now sit at the top of positive-dB circles and
  at the bottom of negative-dB ones (were: mid-figure on the real axis,
  off-window for negative dB).
- Version numbering switched to semver (`1.3` → `1.3.0`).

### Fixed
- Mirror-branch arrows pointed along the ω>0 branch direction instead of
  the increasing-ω′ traversal (chord emitted reversed).
- expl3 catcode issues on `:` in `axis cs:`/`domain=0:360` (worked
  around via plain coordinates and `samples at={0,3,...,360}`).

## [v1.2] - 2026-10-28
- Fix: PI/PID-series asymptotic gain anchor (was shifted 20·log10(Ti)).

## [v1.1]
- New blocks: `\amSecondOrder`, `\amIntegrator`, `\amDelay`, `\amPI`,
  `\amPD`, `\amPIDseries`, `\amPIDparallel`, `\amLeadLag`, `\amTF`.
- `mode=real|asymptotic|both`, `symbolic` axes, `\amAbaqueTRsecond`.

## [v1.0]
- First stable release: `amBode`, `amGainAxis`, `amPhaseAxis`,
  `amAxis`, `\amSystem`, `\amPlotSystem`, `\amBodeSetup`.
