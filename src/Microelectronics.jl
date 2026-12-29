module Microelectronics

using Reexport
@reexport using OrderedCollections,Unitful,Printf

# Plotting is done with recipes; see Plotting.jl
import RecipesBase

# The unitless string macros (ng"", real"", imag"", magnitude"", vec"") come
# from NgHerb and are re-exported; node"", i"", dB"" and phase"" are below.
import NgHerb
using NgHerb: @ng_str, @real_str, @imag_str, @magnitude_str, @vec_str

import Base.show
import Base.print
import Base.=>
    
include("Objects.jl")

function  parallel(args...)
    uconvert(u"Ω",1.0/sum(1.0./[args...]))
end

function scale_resistor(r::Quantity)
    res = uconvert(u"Ω",r)
    if abs(r) >= 1u"MΩ"
        return uconvert(u"MΩ",r)
    elseif abs(r) >= 1u"kΩ"
        return uconvert(u"kΩ",r)
    else
        return r
    end
end


function scale_Hz(f::Quantity)
    if abs(f) >= 1u"GHz"
        return uconvert(u"GHz", f)
    elseif abs(f) >= 1u"MHz"
        return uconvert(u"MHz", f)
    elseif abs(f) >= 1u"kHz"
        return uconvert(u"kHz", f)
    elseif abs(f) >= 1u"Hz"
        return uconvert(u"Hz", f)
    elseif abs(f) >= 1u"mHz"
        return uconvert(u"mHz", f)
    end

    return f
end

function scale_s(s::Quantity)
    if abs(s) >= 1u"s"
        return uconvert(u"s", s)
    elseif abs(s) >= 1u"ms"
        return uconvert(u"ms", s)
    elseif abs(s) >= 1u"μs"
        return uconvert(u"μs", s)
    elseif abs(s) >= 1u"ns"
        return uconvert(u"ns", s)
    elseif abs(s) >= 1u"ps"
        return uconvert(u"ps", s)
    elseif abs(s) >= 1u"fs"
        return uconvert(u"fs", s)
    end

    return s
end

function scale_rad(f::Quantity)
    if abs(f) >= 1u"Grad/s"
        return uconvert(u"Grad/s", f)
    elseif abs(f) >= 1u"Mrad/s"
        return uconvert(u"Mrad/s", f)
    elseif abs(f) >= 1u"krad/s"
        return uconvert(u"krad/s", f)
    elseif abs(f) >= 1u"rad/s"
        return uconvert(u"rad/s", f)
    elseif abs(f) >= 1u"mrad/s"
        return uconvert(u"mrad/s", f)
    end

    return f
end



function scale_capacitor(c::Quantity)
    if abs(c) >= 1u"μF"
        return uconvert(u"μF", c)
    elseif abs(c) >= 1u"nF"
        return uconvert(u"nF", c)
    elseif abs(c) >= 1u"pF"
        return uconvert(u"pF", c)
    elseif abs(c) >= 1u"fF"
        return uconvert(u"fF", c)
    else
        return c
    end
end


function scale_current(i::Quantity)
    if abs(i) >= 1u"MA"
        return uconvert(u"MA", i)
    elseif abs(i) >= 1u"kA"
        return uconvert(u"kA", i)
    elseif abs(i) >= 1u"A"
        return uconvert(u"A", i)
    elseif abs(i) >= 1u"mA"
        return uconvert(u"mA", i)
    elseif abs(i) >= 1u"μA"
        return uconvert(u"μA", i)
    elseif abs(i) >= 1u"nA"
        return uconvert(u"nA", i)
    elseif abs(i) >= 1u"pA"
        return uconvert(u"pA", i)
    elseif abs(i) >= 1u"fA"
        return uconvert(u"fA", i)
    else
        return i
    end
end

function scale_voltage(v::Quantity)
    if abs(v) >= 1u"MV"
        return uconvert(u"MV", v)
    elseif abs(v) >= 1u"kV"
        return uconvert(u"kV", v)
    elseif abs(v) >= 1u"V"
        return uconvert(u"V", v)
    elseif abs(v) >= 1u"mV"
        return uconvert(u"mV", v)
    elseif abs(v) >= 1u"μV"
        return uconvert(u"μV", v)
    elseif abs(v) >= 1u"nV"
        return uconvert(u"nV", v)
    elseif abs(v) >= 1u"pV"
        return uconvert(u"pV", v)
    elseif abs(v) >= 1u"fV"
        return uconvert(u"fV", v)
    else
        return v
    end
end


function scale_transconductance(g::Quantity)
    if abs(g) >= 1u"A/V"
        return uconvert(u"A/V", g)
    elseif abs(g) >= 1u"mA/V"
        return uconvert(u"mA/V", g)
    elseif abs(g) >= 1u"μA/V"
        return uconvert(u"μA/V", g)
    elseif abs(g) >= 1u"nA/V"
        return uconvert(u"nA/V", g)
    end
    
    return g
end


# A plain number has no unit to choose a prefix for
scale_quantity(x::Number) = x

function scale_quantity(x::Quantity)
    if dimension(x) == NoDims && !(israd(x) || is°(x))
        return uconvert(NoUnits, x)          # a ratio such as kΩ/Ω is a plain number
    elseif isradps(x)
        return scale_rad(x)
    elseif isHz(x)
        return scale_Hz(x)
    elseif iss(x)
        return scale_s(x)
    elseif isresistor(x)
        return scale_resistor(x)
    elseif iscapacitor(x)
        return scale_capacitor(x)
    elseif isvoltage(x)
        return scale_voltage(x)
    elseif iscurrent(x)
        return scale_current(x)
    elseif istransconductance(x)
        return scale_transconductance(x)
    end
    return x
end
        

function model_library()
    joinpath(pkgdir(Microelectronics),"model_library.sp")
end
export parallel, scale_rad, scale_quantity, scale_resistor, scale_Hz, scale_capacitor, model_library, scale_s

"Hide ngspice's messages (the default in notebooks)."
function be_quiet()
    NgHerb.be_quiet()
end

"Show ngspice's messages, e.g. to see why an analysis failed."
function be_verbose()
    NgHerb.be_verbose()
end

function dumpbuffer()
    NgHerb.dumpbuffer()
end
export be_quiet,be_verbose,dumpbuffer

# `x => u"mA"` converts units in version 1. Version 2 doesn't have it: there, `=>` is only
# Julia's pair operator. (These are plain warnings because Julia hides Base.depwarn by default.)
function (=>)(x::Quantity,s::Unitful.FreeUnits)
    @warn """Converting units with `=>` is deprecated and will not work in Microelectronics 2.
        Use `|>` instead: write `x |> u"mA"`, not `x => u"mA"`.""" maxlog=1
    uconvert(s,x)
end

function (=>)(x::Number,s::Unitful.FreeUnits)
    @warn """Adding a unit to a number with `=>` is deprecated and will not work in Microelectronics 2.
        Multiply instead: write `x*u"mA"`, not `x => u"mA"`.""" maxlog=1
    s*x
end


#================= GLOBAL VARIABLES ==================#
#=
device_species -- dictionary of SPICE devices
- key is the SPICE instance prefix
- value is a Symbol naming the device class
=#

device_species = Dict{String,String}(
        "V"=>"vsource",
        "I"=>"isource",
        "R"=>"resistor",
        "C"=>"capacitor",
        "L"=>"inductor",
        "D"=>"diode",
        "M"=>"mosfet",
        "X"=>"subckt",
        "Q"=>"bjt",
        "J"=>"jfet",
        "F"=>"cccs",
        "H"=>"ccvs",
        "G"=>"vccs",
        "E"=>"vcvs"
        )

device_prefixes = OrderedDict{String,String}(val=>key for (key,val) in device_species)

#=
counts -- used for auto-named instances
=#
counts = Dict{String,Int}()



#============== Convenience Functions ==============#

"""
    hasall(args,k)

Return true if `args` has all keys specified by `k`. Usually
`args` is a Dict or NamedTuple and `k` is a Vector.
"""
function hasall(args,k)
    all(map(x->haskey(args,x),k))
end

"""
    hasany(args,k)

Return true if `args` has any of the keys specified by `k`.
Usually `args` is a Dict or NamedTuple and `k` is a Vector.
"""
function hasany(args,k)
    any(map(x->haskey(args,x),k))
end


#=========== Functions Manipulating Units ==============#

"""
    dB20(x)

Convert `x` to decibels using 20*log10(x).
The argument `x` can be a scalar or a collection of
Numbers.

# Examples

```jldoctest
julia> dB20(1000)
60.0

julia> a=[1,10,100];b=[.1,.01,.001];

julia> dB20(a)
3-element Vector{Float64}:
  0.0
 20.0
 40.0

julia> dB20.([a,b])
2-element Vector{Vector{Float64}}:
 [0.0, 20.0, 40.0]
 [-20.0, -40.0, -60.0]
```
"""
function dB20(x)
    20.0.*log10.(x)
end
export dB20


function isradps(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"rad/s") && contains(string(x),"rad")
end

function israd(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"rad") && contains(string(x),"rad")
end

function iss(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"s")
end

function isHz(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"Hz") && contains(string(x),"Hz")
end

function is°(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"°") && contains(string(x),"°")
end


function isresistor(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"Ω") 
end

function iscapacitor(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"F") 
end


function isvoltage(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"V") 
end


function iscurrent(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"A") 
end


function istransconductance(x::Quantity)
    Unitful.dimension(x) == Unitful.dimension(1u"A/V") 
end



"""
    rad(x::Number)

Given an angular Quantity `x`, return the representation of
`x` in radians or radians per second. If `x` is given in
degrees or Hz, then the output is scaled and converted to
radians or radians/sec, respectively. If `x` has no units,
then it is annotated with u"rad" to confirm it is in radians.
If `x` has some other units that reduce to dimension s^-1,
then the units are stripped and replaced with u"rad". 
"""
function rad(x::Quantity)
    if contains(string(x),r".*Hz$")
        return uconvert(u"rad/s",x*2π)
    elseif unit(x) == u"°"
        return uconvert(u"rad",x)
    elseif unit(upreferred(x)) == u"s^-1"
        return uconvert(u"rad/s",x)
    elseif unit(upreferred(x)) == 1
        return uconvert(u"rad",x)
    else
        return x
    end
end
function rad(x::Number)
    x*u"rad"
end
export rad, israd, isradps, isHz, is°, isvoltage, iscurrent, isresistor, iscapacitor, istransconductance, iss


"""
    °(x::Quantity)

Given an angular Quantity `x`, return the representation of
`x` in degrees or Hz. If `x` is given in radians or rad/s,
then it is converted to degrees or Hz, respectively. If `x`
has no units, then it is annotated with u"°" to confirm it
is in degrees. If `x` has some other units that reduce to
dimension s^-1, then the units are stripped and replaced
with u"°".
"""
function °(x::Quantity)
    if unit(x) == u"rad*s^-1"
        return uconvert(u"Hz",x/2π)
    elseif unit(x) == u"rad"
        return uconvert(u"°",x)
    elseif unit(upreferred(x)) == u"s^-1"
        return uconvert(u"Hz",x)
    elseif !(typeof(upreferred(x)) <: Quantity)
        return upreferred(x)*u"°"
    else
        return x
    end
end
function °(x::Number)
    return x*u"°"
end
export °



"""
    Hz(x::Quantity)

Given angular Quantity `x` with units rad/s or
dimension s^-1, scale `x` by `1/2π` and replace
the units with u"Hz". If `x` does not meet one of
these conditions, it is returned unaltered.
"""
function Hz(x::Quantity)
    if contains(string(x),r".*Hz$")
        return uconvert(u"Hz",x)
    elseif unit(x) == u"rad*s^-1"
        return uconvert(u"Hz",x/2π)
    elseif unit(upreferred(x)) == u"s^-1"
        return uconvert(u"Hz",x/2π)
    else
        return x
    end
end
export Hz


#========= Printing and Reporting Functions ===========#


"""
    report(s::String)

Print `s` within horizontal lines for emphasis. The lines
are made using '-' characters, and are auto-sized to match
the width of the text in `s`.

# Example

```jldoctest
julia> report("hello there")
-----------
hello there
-----------

```
"""
function report(s::String)
    maxwidth=0
    for l in eachsplit(s,"\n")
        if length(l) > maxwidth
            maxwidth = length(l)
        end
    end
    println('-'^maxwidth)
    println(s)
    println('-'^maxwidth)
end


"Significant digits shown by report()."
const REPORT_DIGITS = 4

# A number with at most REPORT_DIGITS significant digits: 0.6667, 159.2, 1.5e+07
report_number(x::Bool) = string(x)
report_number(x::Real) = @sprintf("%.*g", REPORT_DIGITS, float(x))
report_number(x::Complex) = report_number(real(x)) * (imag(x) < 0 ? " - " : " + ") *
                            report_number(abs(imag(x))) * "im"

# Value and unit text for one row of a report() table. Quantities get a
# readable prefix (4.7 mA); a combination of units with no prefix rule, such
# as kΩ^-1 μF^-1, is first reduced to SI units (s^-1).
function report_cell(val)
    val isa Quantity || return (val isa Number ? report_number(val) : string(val)), ""
    x = scale_quantity(val)
    if unit(x) == unit(val) && occursin(r"[ ^]", string(unit(val)))
        x = scale_quantity(upreferred(val))
    end
    return report_number(ustrip(x)), string(unit(x))
end


"""
    ParameterTable

A table of parameter names and values, as made by [`@table`](@ref). It is an
ordered dictionary from names (`String`) to values: entries keep the order
they were given in, and it works like any `AbstractDict`:

```jldoctest
julia> t = @table R=1u"kΩ" C=1u"μF";

julia> t["R"]
1 kΩ

julia> t["fc"] = Hz(1/(t["R"]*t["C"]));

julia> collect(keys(t))
3-element Vector{String}:
 "R"
 "C"
 "fc"
```

It is displayed, printed and interpolated as a [`report`](@ref) table;
`repr` gives `ParameterTable("R" => 1 kΩ, ...)`.
"""
struct ParameterTable <: AbstractDict{String,Any}
    dict::OrderedDict{String,Any}
    ParameterTable(d::OrderedDict{String,Any}) = new(d)
end
ParameterTable(ps::Pair...) = ParameterTable(OrderedDict{String,Any}(string(k) => v for (k, v) in ps))
ParameterTable(d::AbstractDict) = ParameterTable(OrderedDict{String,Any}(string(k) => v for (k, v) in d))
export ParameterTable

Base.length(t::ParameterTable) = length(t.dict)
Base.iterate(t::ParameterTable, s...) = iterate(t.dict, s...)
Base.getindex(t::ParameterTable, k::AbstractString) = t.dict[k]
Base.get(t::ParameterTable, k, default) = get(t.dict, k, default)
Base.get(f::Base.Callable, t::ParameterTable, k) = get(f, t.dict, k)
Base.haskey(t::ParameterTable, k) = haskey(t.dict, k)
Base.keys(t::ParameterTable) = keys(t.dict)
Base.values(t::ParameterTable) = values(t.dict)
Base.setindex!(t::ParameterTable, v, k::AbstractString) = (t.dict[k] = v; t)
Base.delete!(t::ParameterTable, k) = (delete!(t.dict, k); t)
Base.empty!(t::ParameterTable) = (empty!(t.dict); t)
Base.copy(t::ParameterTable) = ParameterTable(copy(t.dict))
Base.empty(::ParameterTable) = ParameterTable()

# A parameter table is shown and printed as a report table, so that
# `@table R C` in a notebook, `print(t)` and "$t" all give the table.
Base.show(io::IO, ::MIME"text/plain", t::ParameterTable) = report(io, t)
Base.print(io::IO, t::ParameterTable) = report(io, t)


"""
    report(io::IO=stdout, p::AbstractDict)
    report(p::NamedTuple)

Print the table `p` (e.g. from [`@table`](@ref)) in Markdown format on `io`.

# Examples

```jldoctest
julia> report(stdout,(A=1u"ms",B=1u"V"))
| Parameter  |  Value        | Unit        |
|------------|---------------|-------------|
|A           |              1|           ms|
|B           |              1|            V|


julia> report(@table A=1u"ms" B=1u"V")
| Parameter  |  Value        | Unit        |
|------------|---------------|-------------|
|A           |              1|           ms|
|B           |              1|            V|

```
"""
function report(io::IO,p::AbstractDict)
    print(io,"| Parameter  |  Value        | Unit        |\n")
    print(io,"|------------|---------------|-------------|\n")
    for k in keys(p)
        value, unit_text = report_cell(p[k])
        print(io,@sprintf("|%-12s|%15s|%13s|\n",k,value,unit_text))
    end
end


report(io::IO, n::NamedTuple) =
    report(io, ParameterTable(OrderedDict{String,Any}(string(k) => v for (k, v) in pairs(n))))
report(n::NamedTuple) = report(stdout, n)


report(p::AbstractDict)=report(stdout,p)
export report

"""
    SpiceText

SPICE text, as returned by `build_netlist`, `spice_parameters` and the
element functions (`resistor`, `vdc`, `mosfet`, ...). It is an
`AbstractString`, so it works anywhere a string does: compare it, `split`
or `replace` it, interpolate it, or pass it to `load_netlist`. It differs
only in how it is displayed, one line per row and without quotes, and so
does a vector of them:

```julia-repl
julia> build_netlist(; sources=[vdc("V1",1,0,1u"V")], components=[resistor("R1",1,0,1u"kΩ")])
* circuit
.include .../model_library.sp
V1    1     0      DC 1
R1    1     0     1000
.end
```

`repr` and `string` give ordinary strings.
"""
struct SpiceText <: AbstractString
    text::String
    SpiceText(s::AbstractString) = new(String(s))
end
export SpiceText

Base.String(t::SpiceText) = t.text
Base.ncodeunits(t::SpiceText) = ncodeunits(t.text)
Base.codeunit(t::SpiceText) = codeunit(t.text)
Base.codeunit(t::SpiceText, i::Integer) = codeunit(t.text, i)
Base.isvalid(t::SpiceText, i::Integer) = isvalid(t.text, i)
Base.iterate(t::SpiceText, i::Integer=1) = iterate(t.text, i)
Base.print(io::IO, t::SpiceText) = print(io, t.text)

# Displayed one line per row, without quotes (show(io, t) still quotes, like any string)
Base.show(io::IO, ::MIME"text/plain", t::SpiceText) = print(io, chomp(t.text))

# Vectors of SPICE text (e.g. a list of components) display and print one item
# per line, so "$components" can be interpolated into a netlist.
function Base.show(io::IO, ::MIME"text/plain", v::AbstractVector{SpiceText})
    for (i, t) in enumerate(v)
        print(io, chomp(t.text))
        i < length(v) && println(io)
    end
end
Base.print(io::IO, v::AbstractVector{SpiceText}) = foreach(t -> println(io, chomp(t.text)), v)

# Write netlist content: text, or (nested) vectors of text, one item per line
function print_lines(io::IO, x)
    if x isa AbstractVector
        foreach(y -> print_lines(io, y), x)
    else
        println(io, x)
    end
end







#=========== SPICE String Conversions ================#

#=
"""
    device_species(d)

Returns a Symbol indicating the device species that corresponds to
SPICE prefix `d`. The prefix can be a String, Char, Symbol, or
other type that can be converted to a single-character String.

# Examples
```jldoctest
julia> device_species("R")
:resistor
```

```jldoctest
julia> device_species(:C)
:capacitor
```
"""
function device_species(d)
    device_species[String(d)]
end
export device_species
=#

function device_prefix(d)
    device_prefixes[String(d)]
end
export device_prefix


"""
    spice_value(q::Quantity)

Convert a `Unitful` quantity to a stripped numerical value
in preferred (SI) units. Useful to print values in SPICE netlists.

Angular frequencies are not changed: `spice_value(1u"krad/s")` is 1000, as
it is for any other value in SI units. Where SPICE expects a frequency in Hz
(a sine source's frequency, an AC sweep), Microelectronics converts with
[`Hz`](@ref) first, so `frequency=1u"krad/s"` gives 159.2 Hz there. A
`.param` value has no known meaning, so convert it yourself if it is used
as a frequency: `@table fs=Hz(ω)`.
"""
function spice_value(q::Quantity)
    Float64(ustrip(upreferred(q)))
end

# A value for a SPICE field that is a frequency in Hz: angular frequencies
# (rad/s, or 1/s as from 1/(R*C)) are converted with Hz().
freq_str(f) = f isa Quantity ? qstr(Hz(f)) : qstr(f)
export spice_value


"""
    qstr(q)

Convert quantity `q` to a String to use in SPICE. If `q` is
already a String, it's returned unaltered. If `q` is a Unitful
quantity, then the stripped version `spice_value(q)` is returned.
If `q` is a Symbol, then the NgSpice parameter string `{q}` is
returned.  If `q` is any other type, its string representation is
returned.

# Examples

```jldoctest
julia> qstr(:Rval)
"{Rval}"

julia> qstr("1k")
"1k"

julia> qstr(1u"nF")
"1e-09"
```
"""
function qstr(q)
    if typeof(q)<:String
        new_str=q
    elseif typeof(q)<:Quantity
        new_str=@sprintf("%g",spice_value(q))
    elseif typeof(q)<:Symbol
        new_str=@sprintf("{%s}",string(q))
    else
        new_str=string(q)
    end
    return new_str
end
export qstr


#=
The functions below are the only place SPICE text for waveforms and
parameters is written. Both the object API (`print` methods in Objects.jl)
and the older string-returning functions call them, so the two APIs always
produce the same netlist.
=#

"Default arguments for sinusoidal sources (shared by both APIs)."
const SIN_DEFAULTS = (offset=0u"V", amplitude=5u"mV", frequency=1u"kHz", phase=0u"°")

"Default arguments for pulse sources (shared by both APIs)."
const PULSE_DEFAULTS = (low=0u"V", high=5u"V", delay=10u"ns", risetime=10u"ns",
                        falltime=10u"ns", width=490u"ns", period=1u"ms", pulses="")

# ngspice expects the SIN phase in degrees. Angle quantities are converted;
# plain numbers are taken to be degrees; Symbols become {parameters}.
phase_degrees(p::Quantity) = @sprintf("%g", ustrip(u"°", p))
phase_degrees(p) = qstr(p)

"""
    sin_string(offset,amplitude,frequency,phase=0)

Return a SPICE string representing a sinusoidal source. Can be
appended to voltage or current sources.

The `phase` is an angle: `90u"°"` and `(π/2)u"rad"` are equivalent, and a
plain number is taken to be in degrees, as in ngspice. A nonzero phase is
written to the PHASE field of ngspice's `SIN(VO VA FREQ TD THETA PHASE)`.

# Examples

```jldoctest
julia> sin_string(0u"V", 1u"V", 1u"kHz")
" SIN (0,1,1000,0) "

julia> sin_string(0u"V", 1u"V", 1u"kHz", 90u"°")
" SIN (0,1,1000,0,0,90) "
```
"""
function sin_string(offset,amplitude,frequency,phase=0)
    args = (qstr(offset), qstr(amplitude), freq_str(frequency))
    if phase isa Number && iszero(phase)
        return @sprintf(" SIN (%s,%s,%s,0) ", args...)
    else
        return @sprintf(" SIN (%s,%s,%s,0,0,%s) ", args..., phase_degrees(phase))
    end
end
export sin_string


"""
    pwl_string(points::Vector)

Returns a SPICE-formatted string for a Piecewise Linear independent
source using data provided in `points`. Each element of `points` is
a `Point` or a Tuple indicating (time,value). The time and value can be
Unitful Quantities or unitless numbers, in which case they are assumed to be
(s,V) or (s,A) depending on the source species. Generally speaking, the
`points` should be ascending in time. It is not necessary to use the
same units for each point.

# Examples

```jldoctest
julia> points = [(0, 0), (1u"ms", 2u"mV")];

julia> pwl_string(points)
"PWL ( 0 0 0.001 0.002)"
```
"""
function pwl_string(points::AbstractVector)
    s=IOBuffer()
    print(s,"PWL (")
    for p in points
        t, v = p isa Point ? (p.time, p.value) : (p[1], p[2])
        print(s," ",qstr(t)," ",qstr(v))
    end
    print(s,")")
    return String(take!(s))
end
export pwl_string


"""
    pulse_string(;low=0u"V",high=5u"V",delay=10u"ns",risetime=10u"ns",falltime=10u"ns",width=490u"ns",period=1u"ms",pulses="")

Returns a SPICE-formatted string for a PULSE independent source. The
`low` parameter is the initial value, and `high` is the "pulsed" value.
Unspecified arguments take the values in `PULSE_DEFAULTS`; other keyword
arguments are ignored. `pulses` limits the number of pulses (blank means
unlimited).
"""
function pulse_string(;args...)
    p = merge(PULSE_DEFAULTS, (k=>v for (k,v) in pairs(args) if haskey(PULSE_DEFAULTS,k)))
    pulses = isnothing(p.pulses) ? "" : p.pulses
    @sprintf(" PULSE (%s %s %s %s %s %s %s %s )",
             qstr.((p.low, p.high, p.delay, p.risetime, p.falltime,
                    p.width, p.period, pulses))...)
end
export pulse_string


"""
    nextname(prefix)

Increment the counter for device prefix `prefix` and return the next
automatic device name. Used when an element is created without a name.

# Examples
```jldoctest; setup = :(empty!(Microelectronics.counts))
julia> Microelectronics.nextname("R")
"R1"

julia> Microelectronics.nextname("R")
"R2"
```
"""
function nextname(s)
    if !haskey(counts,s)
        counts[s] = 1
    end
    name=@sprintf("%s%d",s,counts[s])
    counts[s] += 1
    return name
end


# One `.param` line; used by spice_parameters and by Netlist printing.
param_line(name,value) = @sprintf(".param %5s=%s",name,qstr(value))

"""
spice_parameters(p::AbstractDict,[keys...])
spice_parameters(v::Vector{Parameter})

Return a String of SPICE parameter declarations using entries
in dictionary `p`. If additional arguments are specified,
then lines are output only for the specified keys.

# Examples

```jldoctest
julia> d = @table a=1u"V"  b=4u"ms";

julia> spice_parameters(d)
.param     a=1
.param     b=0.004

julia> spice_parameters(d,"a")
.param     a=1
```
"""
function spice_parameters(p::AbstractDict,vars...)
    SpiceText(join(param_line(var,p[var])*"\n" for var in vars))
end

spice_parameters(p::AbstractDict) = spice_parameters(p,Tuple(keys(p))...)
spice_parameters(v::AbstractVector{Parameter}) = SpiceText(join(param_line(x.name,x.value)*"\n" for x in v))
export spice_parameters



#============= Instantiate Bipole Devices ===============#

"""
    bipole(species,nplus,nminus,value)

Return a String declaring a SPICE instance of a two-terminal bipole
device of the specified `species`, connected between nodes
`nplus` and `nminus`, with an automatically assigned device name.
The `species` is usually a Symbol or String equalling one of R, C,
L, D, V, or I, but no checking is done. The nodes `nplus` and `nminus`
are String or Int, and the `value` is a Float, Unitful Quantity, String,
or model name.

# Examples

```jldoctest; setup = :(empty!(Microelectronics.counts))
julia> bipole(:d, 2, 1, "1N4004")
D1    2     1     1N4004

julia> bipole(:C, 2, 3, 1u"nF")
C1    2     3     1e-09
```
"""
function bipole(species,nplus,nminus,value)
    bipole(species,nothing,nplus,nminus,value)
end
export bipole


"""
    bipole(species,name,nplus,nminus,value)

Return a String declaring a SPICE instance of a two-terminal bipole
device of the specified `species`, connected between nodes
`nplus` and `nminus`, with the given instance name. The `species`
is usually one of R, C, L, or D, but no checking is done. Usually the
`species` is a String or Symbol, the nodes `nplus` and `nminus` are
String or Int, and the `value` is a Float, Unitful Quantity, String,
or model name. If the `name` does not have the expected SPICE prefix,
it is inserted.

# Examples

```jldoctest; setup = :(empty!(Microelectronics.counts))
julia> bipole(:d, "d1", 2, 1, "1N4004")
d1    2     1     1N4004

julia> bipole(:C, 1, 2, 3, 1u"nF")
C1    2     3     1e-09
```
"""
function bipole(species,name,nplus,nminus,value)
    p = uppercase(string(species))
    SpiceText(string(Component(;name,prefix=p,species=get(device_species,p,""),
                     nodes=(nplus,nminus),value)))
end


function subckt_instance(;name,terminals,model)
    nodes = terminals isa AbstractString ? split(terminals) : collect(terminals)
    SpiceText(string(Subckt(name,nodes,string(model))))
end
export subckt_instance


#=
searchfile(path,key)=filter(x->occursin(key,x),readdir(path))
    
function add_model!(models::Vector{String},device::String)

    modelstr   = Regex(device,"i")
    modelfiles = Vector{String}
    
    for pathstr in [ realpath(pwd()),
                     realpath(pwd()*"/models"),
                     realpath(dirname(pathof(@__MODULE__))*"../models")
                     ]
        push!(modelfiles,searchfile(pathstr,modelstr))
    end

    push!(models,".include $(modelfiles[1])")    
end


function verify_device_model(models::Union{String,Vector{String}},device::String)
    rx = Regex(device,"i")
    if typeof(models) == String
        mvec = split(models,"\n")
    else
        mvec = models
    end
    for m in mvec
        if occursin(basename(m),rx)
            return true
        end
    end
    return false
end
=#

#====== Build and Load Netlists ===========#

"""
    build_netlist([title]; title="circuit", parameters, models, sources, components)

Construct a `Netlist`, load it into ngspice, and return its text:

```
* <title>
.include <model library>
<models>
<parameters>
<sources>
<components>
.end
```

The title can be given positionally, `build_netlist("My circuit"; ...)`, or
as the `title` keyword. `globals` names nets shared by the whole circuit,
including inside subcircuit definitions, e.g. `globals=["vdd"]` writes
`.global vdd`. The other keywords accept element objects
(`Resistor`, `Vsin`, ...), Strings from the string-returning functions
(`resistor`, `vsin`, ...), raw SPICE text, `@table` dictionaries (for
parameters), or vectors mixing any of these. All arguments are optional.

# Example

```julia-repl
julia> sources=[vdc("V1",1,0,1u"V")];
julia> components=[resistor("R1",1,2,1u"kΩ"), Resistor("R2",2,0,1u"kΩ")];
julia> print(build_netlist("Example Circuit";sources,components))
* Example Circuit
.include .../model_library.sp
V1    1     0     DC 1
R1    1     2     1000
R2    2     0     1000
.end
```
"""
function build_netlist(s=nothing;title=something(s,"circuit"),parameters="",models="",sources="",components="",globals=String[])
    n = Netlist(;title,parameters,models,sources,components,globals)
    netlist = SpiceText(string(n))
    load_netlist(netlist)
    netlist
end

export build_netlist



"""
    load_netlist(n)

Load netlist `n` into ngspice, replacing any circuit loaded before. `n` is a
[`Netlist`](@ref) or SPICE text, such as the result of
[`build_netlist`](@ref) or a netlist file read with `read(file, String)`.
Run an analysis on it with [`simulate`](@ref).
"""
function load_netlist(n::AbstractString)
    register_mosfets(n)                 # see Transistors.jl
    # BSIM3 models (ami06N/ami06P) would otherwise write a parameter-check log
    # (b3v33check.log) into the working directory whenever an instance has, say,
    # no PD/PS given
    NgHerb.cmd("set ng_nomodcheck")
    NgHerb.load_netlist(String(n))      # NgHerb takes a String (n may be SpiceText)
end
export load_netlist




#=========== Standard Electrical Elements ==============#

"""
    opamp(;name,nplus,nminus,out,model="ideal_opamp",params="")

Instantiate a three-terminal op amp subcircuit. There are
no positional arguments. Mandataory keyword arguments are:

- `name` -- 'X' is prefixed
- `nplus` -- non-inverting input terminal
- `nminus` -- inverting input terminal
- `out`    -- output terminal

Optional keyword arguments:
- `model`  -- name of subcircuit model (`ideal_opamp` is default)
- `params` -- a string with additional subcircuit parameters

The `model` must be the name of a three-terminal op amp
subcircuit that has been defined or included in the netlist.
Any `params` are specific to the model, but may include things
like the power rails, slew rate, current limit, etc.

# Example

```jldoctest
julia> opamp(;name="OA1", nplus=0, nminus=2, out=3, model="my_opamp")
XOA1  0     2     3     my_opamp
```
"""
function opamp(;name,nplus,nminus,out,model="ideal_opamp")
    SpiceText(string(Opamp(name,nplus,nminus,out,string(model))))
end
export opamp

             



"""
    independent_source(species;args...)

Instantiate an independent Voltage or Current source.
`species` is "V" or "I".

# Keyword arguments

All instances must have the positive and negative
terminals assigned via `nplus` and `nminus`.

Optionally, a `name` can be given.

Remaining keyword arguments are specific to the desired source
species.

  - DC source:
    - `dc` specifies the desired voltage or current
  - AC source:
    - `ac` specifies the AC magnitude (usually 1)
  - SIN source:
    - `offset`    
    - `amplitude` 
    - `frequency` 
    - `phase`     
  - PWL source:
    - `points`
  - PULSE source
    - `high`
    - `low`
    - `width`
    - `period`

If no keyword arguments are given, a zero-value source is instantiated.
"""
function independent_source(species;args...)
    hasall(args,[:nplus,:nminus]) ||
        throw(ArgumentError("an independent source needs `nplus` and `nminus` nodes"))
    p = uppercase(string(species))
    waveforms = Waveform[]
    if hasany(args,[:dc,:dctype])
        push!(waveforms,Waveform(:dc,get(args,:dc,0)))
    end
    if haskey(args,:ac)
        push!(waveforms,Waveform(:ac,args[:ac]))
    end
    if hasany(args,[:sintype,:offset,:frequency,:amplitude,:phase])
        push!(waveforms,Waveform(:sin;args...))
    elseif haskey(args,:points)
        push!(waveforms,Waveform(:pwl,args[:points]))
    elseif hasany(args,[:high,:low,:period,:width,:risetime,:falltime])
        push!(waveforms,Waveform(:pulse;args...))
    end
    if haskey(args,:value)
        push!(waveforms,Waveform(:raw,args[:value]))
    end
    SpiceText(string(Source(;species=lowercase(p)*"source",prefix=p,name=get(args,:name,nothing),
                  nplus=args[:nplus],nminus=args[:nminus],waveforms)))
end
export independent_source


"""
    dependent_source(kind::Symbol; name, nplus, nminus, control, gain=1)

Return a SPICE line for a controlled source. `kind` is `:vcvs`, `:vccs`,
`:ccvs` or `:cccs`. For voltage-controlled sources `control` is a pair of
nodes; for current-controlled sources it names the voltage source whose
current is sensed. Equivalent to `string(VCVS(...))` etc.
"""
function dependent_source(s::Symbol;name,nplus,nminus,control,gain=1)
    T = Dict(:cccs=>CCCS, :ccvs=>CCVS, :vccs=>VCCS, :vcvs=>VCVS)[s]
    ctrl = T <: Union{VCCS,VCVS} ? node_names(control) : node_name(control)
    SpiceText(string(T(;name=string(name),nplus=node_name(nplus),nminus=node_name(nminus),
             control=ctrl,gain)))
end
export dependent_source


#============== Aliases for Independent Source ============#
for u in ("v","i")
    s="""
$(u)sin(;amplitude=5u"mV",offset=0u"V",frequency=1u"kHz",phase=0u"°",args...) = independent_source("$u";amplitude,offset,frequency,phase,args...)         
$(u)dc(;dc=0,args...) = independent_source("$u";dc,args...)
$(u)ac(;ac=1,args...) = independent_source("$u";ac,args...)
$(u)pulse(;period=1u"ms",args...) = independent_source("$u";period,args...)
$(u)pwl(;points=[(0,0),(1,1)],args...)=independent_source("$u";points,args...)
"""
    eval.(Meta.parse.(eachsplit(s,"\n")))

    # Positional formats
    for w in ("dc","ac","sin","pulse","pwl")
        s="""
          $u$w(name;args...) = $u$w(;name,args...)
          $u$w(name,nplus,nminus;args...) = $u$w(name;nplus,nminus,args...)
          export $u$w
    """
        eval.(Meta.parse.(eachsplit(s,"\n")))
    end

    # Special formats
    s="""
      $(u)sin(name,nplus,nminus,offset,amplitude,frequency;args...) = $(u)sin(name,nplus,nminus;offset,amplitude,frequency,args...)    
      $(u)dc(name,nplus,nminus,dc;args...) = $(u)dc(name,nplus,nminus;dc,args...)    
      $(u)ac(name,nplus,nminus,ac;args...) = $(u)ac(name,nplus,nminus;ac,args...)    
    """
    eval.(Meta.parse.(eachsplit(s,"\n")))
end


#======== Aliases for Passive Bipoles =============#
for c in ("R","L","C","D")
    eval(quote
            function $(Symbol(device_species[c]))(nplus,nminus,value) 
                bipole($c,nplus,nminus,value)
            end
            function $(Symbol(device_species[c]))(name,nplus,nminus,value)
                bipole($c,name,nplus,nminus,value)
            end
            function $(Symbol(device_species[c]))(;name,nplus,nminus,value)
                bipole($c,name,nplus,nminus,value)
            end
            export $(Symbol(device_species[c]))
        end)
end




#============= Simulation Interface =============#

"""
    simulate(analysis::Symbol; kwargs...)

Run an ngspice analysis on the loaded netlist (see [`load_netlist`](@ref)
and [`build_netlist`](@ref)). Values can be quantities or plain SI numbers.

| Analysis | Keywords | Meaning |
|:-------- |:-------- |:------- |
| `:op`    |          | operating point |
| `:tran`  | `tstep`  | output time step |
|          | `tmax`   | end time |
|          | `maxstep` | (optional) largest internal time step |
| `:dc`    | `device` | source (or resistor) to sweep |
|          | `start`, `stop`, `step` | sweep values |
|          | `sweep2` | (optional) outer sweep `(device, start, stop, step)`, for a family of curves |
| `:ac`    | `start`, `stop` | frequency range (Hz, or rad/s converted to Hz) |
|          | `mode`   | `:dec` (default), `:oct` or `:lin` |
|          | `steps`  | points per decade or octave, or in total for `:lin` (default 10) |

Read the results with [`signals`](@ref), `node"..."`, `i"..."`,
[`device_values`](@ref) and the other result functions.

# Examples

```julia-repl
julia> simulate(:ac; start=10u"kHz",stop=1u"MHz",steps=10)
```
"""
function simulate(s::Symbol;args...)
    save_mosfet_quantities()            # see Transistors.jl
    before = latest_plot()
    simulate(Val(s);args...)
    if latest_plot() == before
        error("ngspice did not complete the :$s analysis, so the results still come ",
              "from the previous analysis. Check the netlist and any names given ",
              "(such as the swept device). Run be_verbose() to see ngspice's messages.")
    end
    return nothing
end

#=
ngspice converts names in the netlist to lowercase, and its commands only
recognize the lowercase forms. Names given by the user (nodes, sources,
swept devices) are therefore lowercased before being sent in a command,
and matched against result vectors without regard to case.
=#
spice_name(x) = lowercase(string(x))

# Name of the latest result set ("op1", "tran2", ...), or nothing if none yet.
latest_plot() = try NgHerb.curplot() catch; nothing end

"""
    analysis_kind()

Return the kind of the latest analysis as a Symbol: `:op`, `:dc`, `:ac`,
`:tran`, `:spec` (after `fft`), or `:none` if nothing has been simulated.
"""
function analysis_kind()
    pl = latest_plot()
    isnothing(pl) ? :none : Symbol(replace(pl, r"\d+$" => ""))
end
export analysis_kind

# Throw a helpful error unless the latest analysis is of the given kind.
function require_analysis(kinds, what)
    k = analysis_kind()
    k in kinds && return nothing
    want = join(string.(":", kinds), " or ")
    throw(ArgumentError("$what needs results from a $want analysis, but the latest " *
                        "analysis is :$k. Run simulate(:$(first(kinds)); ...) first."))
end


function simulate(::Val{:tran};tstep,tmax,maxstep=nothing)
    transient(;tstep,tmax,maxstep)
end

function simulate(::Val{:dc};device,start,stop,step,sweep2=nothing)
    dc(;device,start,stop,step,sweep2)
end

function simulate(::Val{:ac};start,stop,mode=:dec,steps=10)
    ac(;start,stop,mode,steps)
end

function simulate(::Val{:op})
    NgHerb.cmd("op")
end

export simulate


function transient(;tstep,tmax,maxstep=nothing)
    s="tran $(qstr(tstep)) $(qstr(tmax))"
    isnothing(maxstep) || (s *= " 0 $(qstr(maxstep))")   # limit ngspice's internal step
    NgHerb.cmd(s)
end
export transient


"""
    dc(; device, start, stop, step, sweep2=nothing)

Run a DC sweep of `device` (a voltage or current source, or a resistor).
With `sweep2 = (device2, start2, stop2, step2)`, the first sweep is repeated
for each value of `device2`, giving a family of curves.
"""
function dc(;device,start,stop,step,sweep2=nothing)
    s="dc $(spice_name(device)) $(qstr(start)) $(qstr(stop)) $(qstr(step))" * outer_sweep_command(sweep2)
    NgHerb.cmd(s)
end
export dc


"""
    ac(;start,stop,mode,points)

Run an AC simulation with parameters:

  * `start` = initial (low) frequency
  * `stop`  = final (high) frequency
  * `mode` =
    - `lin` for linear
    - `dec` for logarithmic across decades
    - `oct` for logarithmic across octaves
  * `steps` = number of frequency steps per interval
"""
function ac(;start,stop,mode,steps)
    s="ac $(string(mode)) $(qstr(steps)) $(freq_str(start)) $(freq_str(stop)) "
    NgHerb.cmd(s)
end
export ac



"""
    fft(node; frequency=1u"kHz", N=20, D=50)

Simulate `N` periods of `frequency` with `D` time steps per period, then
return the spectrum of the voltage at `node` from ngspice's FFT (`f`, `mag`,
`phase`, `db`), together with the evenly sampled waveform (`t`, `v`) that
[`distortion`](@ref) uses.
"""
function fft(node; frequency=1u"kHz", N=20, D=50)
    T = 1/Hz(frequency) => u"s"
    tstep = T/D
    simulate(:tran; tstep, tmax=N*T, maxstep=tstep)   # resolve every period finely
    NgHerb.cmd("linearize")                           # resample on an even tstep grid
    t = NgHerb.getrealvec("time")
    v = NgHerb.getrealvec(string(node))
    NgHerb.cmd("fft v($(spice_name(node)))")
    f = NgHerb.getrealvec("frequency")
    phase = NgHerb.getphasevec(string(node))
    mag = NgHerb.getmagnitudevec(string(node))
    db  = dB20.(mag)
    return (;fundamental=frequency,f,mag,phase,db,t,v)
end
export fft


"""
    distortion(spectrum; nh=10)

Add the harmonics and total harmonic distortion to the result of
[`fft`](@ref). `harmonics` holds `(amplitude, phase)` for harmonics 1 to `nh`
(phase in radians, relative to a cosine), and `thd` is the RMS of
harmonics 2 to `nh` relative to the fundamental.

Each harmonic is evaluated exactly at k·f₀ over the whole periods of the
waveform, so the result doesn't depend on the FFT's bin spacing.
"""
function distortion(spectrum::NamedTuple; nh=10)
    f0 = ustrip(u"Hz", spectrum.fundamental)
    t, v = spectrum.t, spectrum.v
    dt = t[2] - t[1]
    periods = floor(Int, (t[end] - t[1])*f0 + 1e-6)
    keep = t .> t[end] - periods/f0 + dt/2              # exactly `periods` whole periods
    t, v = t[keep], v[keep]
    nh = min(nh, floor(Int, 1/(2*dt*f0)) - 1)           # stay below the Nyquist frequency
    harmonics = map(1:nh) do k
        z = 2/length(t) * sum(v .* cis.(-2π*k*f0 .* t))
        (abs(z), angle(z))
    end
    thd = sqrt(sum(h[1]^2 for h in harmonics[2:end]))/harmonics[1][1]
    return (; spectrum..., harmonics, thd)
end
export distortion


"""
    tran_time()

Returns the `time` vector from NGSpice.
"""
function tran_time()
    t=NgHerb.getrealvec("time").*u"s"
    tmax=maximum(t)
    for u in (u"s",u"ms",u"μs",u"ns",u"ps")
        if tmax > 1*u
            return uconvert.(u,t)
        end
    end    
end
export tran_time

"""
    dc_sweep()

Returns a vector of sweep values used in a DC simulation.

# Example

```julia-repl
julia> build_netlist(;sources=[vdc("v1",1,0,0)])
Circuit: * circuit
Parse: 12.5%
* circuit


v1    1     0      DC 0


.end

julia> simulate(:dc;device="v1",start=0,stop=1,step=0.5)
Parse
Doing analysis at TEMP = 27.000000 and TNOM = 27.000000
Using SPARSE 1.3 as Direct Linear Solver
 Reference value :  0.00000e+00
--ready--
--ready--
No. of Data Rows : 3
0

julia> dc_sweep()
3-element Vector{Quantity{Float64, 𝐋^2 𝐌 𝐈^-1 𝐓^-3, Unitful.FreeUnits{(V,), 𝐋^2 𝐌 𝐈^-1 𝐓^-3, nothing}}}:
 0.0 V
 0.5 V
 1.0 V

```
"""
function dc_sweep()
    pl=NgHerb.curplot()
    vecs=NgHerb.listallvecs(pl)
    for v in vecs[pl]
        if occursin("-sweep",v)
            data = NgHerb.getvec(v)
            if data[2]=="voltage"
                return data[3].*1u"V"
            elseif data[2]=="current"
                return data[3].*1u"A"
            else
                return data[3]
            end
        end
    end    
end
export dc_sweep


"""
    ac_freq()

Return a vector of frequency values used in an AC
simulation.

# Example

```julia-repl
julia> build_netlist(;sources=[vac("v1",1,0,1)])
Source Deck
Circuit: * circuit
* circuit

v1    1     0      AC 1

.end

julia> simulate(:ac;start=10,stop=50)
Parse
Doing analysis at TEMP = 27.000000 and TNOM = 27.000000
Using SPARSE 1.3 as Direct Linear Solver
Note: v1: has no value, DC 0 assumed
 Reference value :  1.00000e+01
No. of Data Rows : 7
0

julia> ac_freq()
7-element Vector{Float64}:
 10.0
 13.076604860118305
 17.09975946676697
 22.360679774997894
 29.240177382128657
 38.23622456658649
 49.99999999999999

```
"""
function ac_freq()
    NgHerb.getrealvec("frequency")
end
export ac_freq


"""
    nodes(args...)

Return a Vector of Vectors corresponding to the given
node names. Each sub-vector contains voltages at the
indicated node, corresponding to the most recent
simulation.

# Example

```julia-repl
julia> build_netlist(components=[vdc("v1",1,0,1u"V"),resistor("R1",1,2,1u"kΩ"),resistor("R2",2,0,1u"kΩ")]);
Note: No compatibility mode selected!
Circuit: * circuit

julia> simulate(:dc;device="v1",start=0,stop=1,step=0.5);
Parse
Doing analysis at TEMP = 27.000000 and TNOM = 27.000000
Using SPARSE 1.3 as Direct Linear Solver
 Reference value :  0.00000e+00
--ready--
--ready--
No. of Data Rows : 3

julia> nodes(1,2)
2-element Vector{Vector{Float64}}:
 [0.0, 0.5, 1.0]
 [0.0, 0.25, 0.5]

```
"""
function nodes(args...)
    [ NgHerb.getrealvec(string(i)) for i in args ]
end
export nodes



"""
    find_vec(name; node=true, branch=true)

Return the name of the result vector for a node voltage, a source current or
a MOSFET drain current in the latest analysis. `name` is a node name
(`"out"`, `2`), a voltage source, whose current is the vector
`"<name>#branch"`, or a MOSFET, whose drain current is `"@<name>[id]"`.
Case doesn't matter. With `branch=false` only node voltages are matched;
with `node=false` only currents. Throws an `ArgumentError` listing the
available names if there is no match.
"""
function find_vec(s; node=true, branch=true)
    name = spice_name(s)
    vecs = NgHerb.listcurvecs()
    candidates = [(node ? [name, "v($name)"] : String[]);
                  (branch ? ["$name#branch"; something(mosfet_current_vector(name), String[])] : String[])]
    for candidate in candidates
        i = findfirst(v -> lowercase(v) == candidate, vecs)
        isnothing(i) || return vecs[i]
    end
    shown = sort(filter(v -> !occursin(r"^(time|frequency)$|-sweep$|^@", lowercase(v)), vecs))
    append!(shown, collect(keys(LOADED_MOSFETS)))
    what = node && branch ? "node, source or MOSFET" : node ? "node" : "voltage source or MOSFET"
    throw(ArgumentError("there is no $what named \"$s\" in the latest analysis " *
                        "(:$(analysis_kind())). Available: $(join(shown, ", "))"))
end

find_vecs(args...) = [find_vec(s) for s in args]

"True if `name` is a node voltage in the latest analysis."
isvoltage(name::AbstractString) = signal_data(find_vec(name))[1] == "voltage"

"True if `name` is a source or MOSFET current in the latest analysis."
iscurrent(name::AbstractString) = signal_data(find_vec(name))[1] == "current"


"""
    magnitudes(args...)

Return a Vector of magnitude Vectors corresponding to
the given node names. Each sub-vector contains voltage
magnitudes at the indicated node, corresponding to the
most recent AC simulation.

# Example

```julia-repl
julia> build_netlist(components=[vac("v1",1,0,1),resistor("R1",1,2,1u"kΩ"),capacitor("C1",2,0,1u"nF")]);
Source Deck
Note: No compatibility mode selected!
Circuit: * circuit

julia> simulate(:ac;start=10u"kHz",stop=10u"MHz",steps=1)

Doing analysis at TEMP = 27.000000 and TNOM = 27.000000
Using SPARSE 1.3 as Direct Linear Solver
Note: v1: has no value, DC 0 assumed
 Reference value :  1.00000e+04
--ready--
No. of Data Rows : 4
0

julia> magnitudes(1,2)
2-element Vector{Vector{Float64}}:
 [1.0, 1.0, 1.0, 1.0]
 [0.998031904503645, 0.8467330159648305, 0.1571767254775899, 0.015913478971147702]

```
"""
function magnitudes(args...)
    [ NgHerb.getmagnitudevec(string(i)) for i in args ]
end


function magnitudes(v::Vector)
    [ NgHerb.getmagnitudevec(string(i)) for i in v ]
end
export magnitudes
    

"""
    phases(args...)

Return a Vector of Phase Vectors corresponding to the given
node names. Each sub-vector contains voltages at the
indicated node, corresponding to the most recent AC
simulation.

# Example

```julia-repl
julia> build_netlist(components=[vac("v1",1,0,1),resistor("R1",1,2,1u"kΩ"),capacitor("C1",2,0,1u"nF")]);
Source Deck
Note: No compatibility mode selected!
Circuit: * circuit

julia> simulate(:ac;start=10u"kHz",stop=10u"MHz",steps=1)

Doing analysis at TEMP = 27.000000 and TNOM = 27.000000
Using SPARSE 1.3 as Direct Linear Solver
Note: v1: has no value, DC 0 assumed
 Reference value :  1.00000e+04
--ready--
No. of Data Rows : 4
0

julia> phases(1,2)
2-element Vector{Vector{Float64}}:
 [0.0, 0.0, 0.0, 0.0]
 [-3.5952737798681755, -32.14190763534206, -80.95693892096232, -89.08818633038616]


```
"""
function phases(args...)
    (180/π).*[ NgHerb.getphasevec(string(i)) for i in args ]
end
export phases


function simx()
    require_analysis((:tran,:dc,:ac), "plotting")
    k = analysis_kind()
    k == :tran ? tran_time() : k == :dc ? dc_sweep() : ac_freq()
end

function simxlabel()
    require_analysis((:tran,:dc,:ac), "plotting")
    k = analysis_kind()
    k == :tran ? "Time [$(unit(tran_time()[1]))]" :
    k == :dc   ? "Sweep [$(unit(dc_sweep()[1]))]" : "Frequency [Hz]"
end






"""
    measure(s::Symbol;args...)

Measure a property of the latest simulation:

| Measurement | Call | Analysis |
|:----------- |:---- |:-------- |
| voltage gain (peak-to-peak ratio) | `measure(:Av; in, out)`, nodes `in` and `out` | transient |
| transconductance | `measure(:Gm; in, out)`, `out` a voltage source | transient |
| slew rate | `measure(:slew; node)` | transient |
| cutoff frequency (-3 dB point) | `measure(:cutoff; name)` | AC |

Names are not case sensitive. An `ArgumentError` is thrown if the latest
analysis is not of the kind the measurement needs.

"""
function measure(s::Symbol;args...)
    measure(Val(s);args...)
end



function measure(::Val{:Gm};in,out)
    require_analysis((:tran,), "measure(:Gm)")
    NgHerb.cmd("meas tran iopp pp i($(spice_name(out)))")
    NgHerb.cmd("meas tran vipp pp v($(spice_name(in)))")
    iopp=NgHerb.getrealvec("iopp")[1]*u"A"
    vipp=NgHerb.getrealvec("vipp")[1]*u"V"
    return iopp/vipp
end


function measure(::Val{:Av};in,out)
    require_analysis((:tran,), "measure(:Av)")
    NgHerb.cmd("meas tran vopp pp v($(spice_name(out)))")
    NgHerb.cmd("meas tran vipp pp v($(spice_name(in)))")
    vopp=NgHerb.getrealvec("vopp")[1]
    vipp=NgHerb.getrealvec("vipp")[1]
    return vopp/vipp
end


function measure(::Val{:slew};node)
    require_analysis((:tran,), "measure(:slew)")
    NgHerb.cmd("let slew=maximum(deriv(v($(spice_name(node)))))")
    deriv=NgHerb.getrealvec("slew")*1e-6u"V/μs"
    return deriv[1]
end

function measure(::Val{:cutoff};name)
    require_analysis((:ac,), "measure(:cutoff)")
    vname = find_vec(name)
    mag = dB20.(magnitudes(vname)[1])
    cutoff_mag = maximum(mag) - 3.0
    NgHerb.cmd("meas ac fc when vdb($vname)=$cutoff_mag")
    return NgHerb.getrealvec("fc")[1]*u"Hz"
end


export measure


#============= Table of Parameters =========================#
"""
    @table(p1, p2, ...)

    @table p1 p2 ...

    @table(p1=val1, p2=val2, ...)

 Define a table of parameter names and values, a [`ParameterTable`](@ref).
 Names are taken from variables or from the left of `=`; the table keeps
 their order and is displayed as a [`report`](@ref) table.
"""
macro table(vars...)
    expr = Expr(:call, :ParameterTable)
    for var in vars
        q=var
        t=typeof(q)
        if t == Symbol
            n=String(q)
            push!(expr.args,:($(n) => $(esc(q))))
        elseif t == Expr
            if q.head == :(=)
                n=String(q.args[1])
                push!(expr.args,:($(n) => $(esc(q.args[2]))))
            end
        else
            println("Possible error: strange parameter format")
        end
                
    end
    return expr
end


# pwl"" parses a list of PWL points in tabular format
macro pwl_str(s)
    points = Vector{Tuple{Number,Number}}()
    for line in eachsplit(s,"\n")
        p = split(line)
        if length(p) == 2
            push!(points,(uparse(p[1]),uparse(p[2])))
        end
    end
    points
end


#================ Special Strings =====================#
#=
ng"", real"", imag"", magnitude"" and vec"" come from NgHerb. node"", i"",
dB"" and phase"" are defined here because they return values with units
(V, A, dB, °). All of them expand to function calls, so they read the
latest simulation each time the code runs, also inside loops and functions.
=#

# Scale a vector of quantities to the first unit in `units` (largest first)
# that its largest magnitude reaches.
function scaled(v, units)
    vmax = isempty(v) ? zero(first(units)) : maximum(abs.(v))
    for u in units
        vmax >= 1*u && return uconvert.(u,v)
    end
    return v
end

"Voltage at node `name` in the latest simulation, scaled to a readable unit."
node_voltage(name) = scaled(NgHerb.getrealvec(string(name)) .* u"V",
                            (u"kV",u"V",u"mV",u"μV",u"nV",u"pV"))

"Current in voltage source `name` in the latest simulation, scaled to a readable unit."
source_current(name) = scaled(NgHerb.getrealvec(string(name)*"#branch") .* u"A",
                              (u"A",u"mA",u"μA",u"nA",u"pA"))

"Magnitude of vector `name` in decibels (20 log10)."
signal_dB(name) = 20.0 .* log10.(NgHerb.getmagnitudevec(string(name))) .* u"dB"

"Phase of vector `name` in degrees."
signal_phase(name) = (180/π) .* NgHerb.getphasevec(string(name)) .* u"°"

export node_voltage, source_current, signal_dB, signal_phase

# node"" retrieves the voltage at the indicated node, relative to ground
macro node_str(s)
    :(node_voltage($s))
end

# i"" retrieves the current in the indicated voltage source
macro i_str(s)
    :(source_current($s))
end

# dB"" retrieves a magnitude vector and converts to dB20
macro dB_str(s)
    :(signal_dB($s))
end

# phase"" retrieves a phase vector and converts to degrees
macro phase_str(s)
    :(signal_phase($s))
end


export @ng_str, @real_str, @imag_str, @node_str, @i_str, @magnitude_str, @dB_str, @phase_str, @vec_str


export @table
export @pwl_str

include("Transistors.jl")
include("Plotting.jl")
include("docs.jl")

end
