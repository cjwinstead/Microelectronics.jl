# Moving from version 1

```@meta
CurrentModule = Microelectronics
```

Version 2 loads faster and has far fewer dependencies, and the element objects and the SPICE text
functions now always write the same netlist. Some code written for version 1 needs changes. The
most common ones come first.

To keep using version 1, install it with `pkg> add Microelectronics@1`.

## Changes most notebooks need

**Converting units.** `=>` no longer converts units. Use `|>`:

| Version 1 | Version 2 |
|:--|:--|
| `I => u"mA"` | `I \|> u"mA"` |
| `ustrip(I => u"mA")` | `ustrip(u"mA", I)` |
| `5 => u"V"` | `5u"V"` |
| `x => u"V"`, where `x` is a plain number | `x*u"V"` |

!!! warning "Old conversions don't give an error"
    `I => u"mA"` is still valid Julia, but it makes a pair, which is displayed as
    `2.5 V kΩ^-1 => mA`. The error comes later, where the value is used. Search for `=> u"` in old
    notebooks. The latest version 1 release gives a warning wherever `=>` converts a unit.

**Plotting.** Plots.jl is no longer loaded for you. Add `using Plots`, and wrap signal names in
[`signals`](@ref):

| Version 1 | Version 2 |
|:--|:--|
| `using Microelectronics` | `using Microelectronics, Plots` |
| `plot("in", "out")` | `plot(signals("in", "out"))` |
| `plot(Vector[v1, v2])` | `plot(tran_time(), [v1, v2])` |

`bode("out")` is unchanged once Plots is loaded. Voltages and currents plotted together now go on
separate panels, not on two y axes.

**Packages loaded for you.** Version 1 also loaded LaTeXStrings, Interpolations and Markdown. If a
notebook uses `L"..."`, `linear_interpolation` or `md"..."`, install and load those packages.

## Changes in results

- **Angular frequencies in parameters.** Version 1 converted every value in rad/s to Hz.
  Version 2 does that only where SPICE expects a frequency, such as `frequency=1u"krad/s"` in a
  sine source. In a parameter, `1u"krad/s"` is written as 1000. If it is used as a frequency, write
  `Hz(ω)`.
- **Pulse sources.** `Vpulse` and `Ipulse` now have the same defaults as `vpulse`: 10 ns delay and
  edges, and 490 ns width. In version 1 the objects had no delay, 1 ns edges and 499 ns width.
- **Distortion.** [`distortion`](@ref) and [`Spectrum`](@ref) work out each harmonic from the
  waveform over whole periods, instead of reading it from the FFT, so values differ slightly.
- **Tables.** [`@table`](@ref) and [`report`](@ref) show transconductance in siemens (`2 mS`, not
  `2 mA V^-1`) and write other combinations as `μA/V²`.

## New errors

These went unnoticed in version 1, and now stop with an explanation:

- An analysis that ngspice couldn't run, for example a sweep of a source that isn't in the circuit.
  Version 1 went on with the results of the analysis before it.
- A measurement that needs another kind of analysis, such as `measure(:cutoff; ...)` after a
  transient. Version 1 returned `nothing`.
- A quantity where a node belongs, as in `Vdc(1, 0, 5u"V")`, where the name is missing.

## Netlist text

- Objects now write aligned columns, as the text functions do: `R1    1     2     1000`. DC and AC
  values come before the waveform. This matters only if you compare or search netlist text.
- The SPICE prefix is added only when it is missing: `VCVS(name="E1", ...)` is `E1`, where
  version 1 wrote `EE1`.
- The first argument of [`build_netlist`](@ref) without a keyword is the title. Pass SPICE text as
  `components`.
