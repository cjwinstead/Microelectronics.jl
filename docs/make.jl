using Microelectronics
using Documenter

DocMeta.setdocmeta!(Microelectronics, :DocTestSetup, :(using Microelectronics); recursive=true)

# tidy and show_tidy_units come from TidyUnits, so their "source" links go to its repository
const TidyUnits = Microelectronics.TidyUnits
const TIDY_SOURCE = pkgdir(TidyUnits) =>
    (Documenter.Remotes.GitHub("cjwinstead", "TidyUnits.jl"), "v$(pkgversion(TidyUnits))")

makedocs(;
    modules=[Microelectronics, TidyUnits],
    checkdocs_ignored_modules=[TidyUnits],
    remotes=Dict(TIDY_SOURCE),
    authors="Chris Winstead <chris.winstead@usu.edu> and contributors",
    sitename="Microelectronics.jl",
    format=Documenter.HTML(;
        canonical="https://cjwinstead.github.io/Microelectronics.jl",
        edit_link="main",
        assets=String[],
        size_threshold_warn=200 * 2^10,     # the reference page is long
        size_threshold=400 * 2^10,
    ),
    pages=[
        "Home" => "index.md",
        "Guide" => [
            "Building netlists" => "netlists.md",
            "Units" => "units.md",
            "Simulations and results" => "simulations.md",
            "Plots and reports" => "plots.md",
            "Transistors" => "transistors.md",
            "SPICE text functions" => "text.md",
        ],
        "Moving from version 1" => "migration.md",
        "Reference" => "reference.md",
        "Internals" => "internals.md",
    ],
    checkdocs=:exports,     # every exported name needs a docstring in the manual
)

# Releases are published under /stable and /vX.Y, and the latest commit on main under /dev. The
# v1.x.x branch publishes its releases only. Both branches list the same versions, so the
# version menu stays the same whichever one deployed last.
deploydocs(;
    repo="github.com/cjwinstead/Microelectronics.jl",
    devbranch="main",
    versions=["stable" => "v^", "v#.#", "dev" => "dev"],
)
