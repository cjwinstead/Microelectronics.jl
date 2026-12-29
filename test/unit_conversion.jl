# Converting units with `=>` still works in version 1, with a warning. Version 2 removes it.
@testset "=> for units is deprecated" begin
    @test (@test_logs (:warn, r"Use `\|>` instead") 500u"mV" => u"V") == 0.5u"V"
    @test (@test_logs (:warn, r"Multiply instead") 5 => u"V") == 5u"V"
    @test_logs (:warn,) [1u"V" => u"mV", 2u"V" => u"mV"]              # once, not every time
    @test (@test_logs "a" => 1u"V") isa Pair                         # ordinary pairs are unaffected
    @test (500u"mV" |> u"V") == 0.5u"V"

    # the package itself doesn't use it
    redirect_stdout(devnull) do
        build_netlist(sources=[Vsin("in", "in", 0; amplitude=1u"V", frequency=1u"kHz")],
                      components=[Resistor("R1", "in", 0, 1u"kΩ")])
    end
    spectrum = @test_logs min_level=Base.CoreLogging.Warn redirect_stdout(() -> distortion(fft("in")), devnull)
    @test spectrum.thd < 0.1
    s = redirect_stdout(() -> Spectrum("in", 1u"kHz"), devnull)
    @test (@test_logs min_level=Base.CoreLogging.Warn plot(s)) isa Microelectronics.Plots.Plot
end
