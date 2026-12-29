# Changelog

Version 1 continues, with fixes only, on the `v1.x.x` branch.

## 2.0.0 (unreleased)

See [Moving from version 1](docs/src/migration.md) for how to update notebooks.

### Changed

- `=>` no longer converts units; use `|>`. It was deprecated in version 1.
- Plots, Interpolations, LaTeXStrings and Markdown are no longer dependencies. Results are drawn
  with recipes: `using Microelectronics, Plots`, then `plot(signals("in", "out"))`.
- Element objects and the SPICE text functions share one implementation and the same defaults.
- Angular frequencies are converted to Hz only where SPICE expects a frequency.
- `distortion` works out harmonics from the waveform, not from the FFT's bins.
- Failed analyses, measurements after the wrong analysis, and quantities given as nodes are errors.
- `scale_quantity`, `@table` and `report` also handle power, charge, inductance, energy and slew
  rate, show transconductance in siemens, and never show fractions such as `3//2 V`.

### Added

- `show_tidy_units()` shows results in standard electrical units, such as `2.5 mA` instead of
  `2.5 V kΩ^-1`, and `tidy(x)` converts one value. Both come from the new TidyUnits package.
- `signals`, `SpiceLine` and `be_verbose`; `simulate(:tran; maxstep=...)`.
- Netlists take SPICE text mixed with element objects, and names are chosen when none is given.
