# Units

```@meta
CurrentModule = Microelectronics
DocTestSetup = :(using Microelectronics)
```

Values carry their units, with [Unitful](https://juliaphysics.github.io/Unitful.jl/stable/):
`2.2u"kΩ"`, `10u"nF"`, `5u"V"`. To type Ω in a notebook, enter `\ohm` and press Tab; for μ,
enter `\mu`.

## Converting units

Use `|>` to convert, and `ustrip` to get a plain number in the unit you name:

```jldoctest
julia> 2200u"Ω" |> u"kΩ"
11//5 kΩ

julia> 2200.0u"Ω" |> u"kΩ"
2.2 kΩ

julia> ustrip(u"mA", 0.0025u"A")
2.5
```

## Results in familiar units

Unitful keeps the units a calculation happened to use, and turns whole numbers into fractions.
[`tidy`](@ref) puts a result in standard electrical units:

```jldoctest
julia> I = 5u"V" / 2u"kΩ"
2.5 V kΩ^-1

julia> tidy(I)
2.5 mA

julia> tidy(500u"mV" |> u"V")
0.5 V
```

To show every result that way, put this at the top of a notebook:

```julia
using Microelectronics
show_tidy_units()
```

| Calculation | Usual display | With tidy units |
|:--|:--|:--|
| `5u"V" / 2u"kΩ"` | `2.5 V kΩ^-1` | `2.5 mA` |
| `2*100u"μA" / 0.2u"V"` | `1000.0 μA V^-1` | `1.0 mS` |
| `1u"V" / 20u"mV"` | `0.05 V mV^-1` | `50.0` |
| `500u"mV" \|> u"V"` | `1//2 V` | `0.5 V` |

- Values are shown to five significant digits. Only the display changes: later calculations use
  the full values.
- A value in a single unit keeps it, so a unit chosen with `|>` stays.
- `1/(R*C)` is shown in s⁻¹, because it could be an angular frequency. Use [`Hz`](@ref) or
  [`rad`](@ref) to say which you want: `Hz(1/(R*C))` divides by 2π.
- `show_tidy_units(false)` goes back to Unitful's display. Nothing changes until you ask for it.

[`@table`](@ref) and [`report`](@ref) always use tidy units, with the prefix that suits each
value's size. [`scale_quantity`](@ref) does the same for one value.

Both functions come from [TidyUnits.jl](https://github.com/cjwinstead/TidyUnits.jl), which
MicroelectronicsProblems.jl also uses, so labs and homework show the same units.

```@docs
tidy
show_tidy_units
```
