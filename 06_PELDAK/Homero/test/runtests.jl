using Aqua, Dates, Homero, JET, OffsetArrays, Random, Tables, Test

#resz mintak
"Kis fájl a memóriában, az Adattár formájában."
fájl(sorok...) = IOBuffer(join(["nap;fok"; sorok...], '\n'))

"Véletlen sorozat, `n` napos."
véletlen(rng, n) = Sorozat(Date(2000, 1, 1), Hofok.(round.(20 .+ 10 .* randn(rng, n); digits = 1)))
#vege

@testset "Homero" begin
    #resz egyseg
    @testset "pont és távolság" begin
        @test 21.5°C - 20.0°C ≈ 1.5fok
        @test 20.0°C + 1.5fok ≈ 21.5°C
        @test_throws MethodError 20.0°C + 20.0°C   # két hőmérséklet összege értelmetlen
        @test (3fok) / (2fok) === 1.5              # távolságok aránya puszta szám
    end
    #vege

    #resz olvasas
    @testset "olvasás" begin
        s = olvas(fájl("19000101;-1.5;EOR", "19000102;0.0;EOR"))
        @test length(s) == 2 && s[Date(1900, 1, 1)] == -1.5°C
        @test_throws "itt 1900-01-02 következne" olvas(fájl("19000101;1.0;EOR", "19000103;1.0;EOR"))
        for rossz in ["ez nem adat", "19000101;1,5;EOR", "19001301;1.5;EOR", "19000101;1.5"]
            @test_throws Adathiba olvas(fájl(rossz))
        end
        @test_throws BoundsError s[Date(1901, 1, 1)]
    end
    #vege

    #resz futam
    @testset "hőségek" begin
        s = Sorozat(Date(2024, 7, 1), Hofok.([24, 25, 26, 25, 24, 30, 30]))
        @test [(f.elso, f.hossz) for f in hosegek(s)] == [(Date(2024, 7, 2), 3)]
        @test length(hosegek(s; nap = 2)) == 2       # a sorozat végén futó hőség is számít

        rng = Xoshiro(1870)
        for n in rand(rng, 0:60, 300)              # háromszáz véletlen sorozat, köztük üres is
            v = véletlen(rng, n)
            @test sum(f -> f.hossz, futamok(>=(25°C), v); init = 0) == count(>=(25°C), v)
        end
    end
    #vege

    #resz altalanos
    @testset "trend" begin
        x, y = 1:50, 3 .+ 2 .* (1:50)
        @test all(trend(x, y) .≈ (3, 2))
        @test trend(OffsetArray(collect(x), -25), OffsetArray(collect(y), 7)) == trend(x, y)
        @test trend(big.(x), y) == (3, 2)          # pontos számokkal pontos az eredmény
        @test_throws DimensionMismatch trend(1:3, 1:4)
    end
    #vege

    @testset "évek és ábra" begin
        s = Sorozat(Date(1999, 12, 30), fill(10.0°C, 2 + 366 + 365 + 1))
        @test first.(evi_kozep(s)) == 2000:2001
        @test normal(s, 2000:2001)[61] == 10.0°C
        @test count("<rect", sprint(io -> csikok(io, [1961 => 9.0°C, 1962 => 11.0°C]; alap = 1961:1962))) == 2
    end

    @testset "parancssor" begin
        s, ki, baj = budapest(), IOBuffer(), IOBuffer()
        @test Homero.futtat(ki, baj, ["holnap"], s) == 2
        @test Homero.futtat(ki, baj, ["1848-03-15"], s) == 1
        @test position(ki) == 0 && count('\n', String(take!(baj))) == 2
        @test Homero.futtat(ki, baj, ["1956-10-23"], s) == 0
        @test startswith(String(take!(ki)), "1956-10-23  13.1°C") && position(baj) == 0
        @test redirect_stdout(() -> Homero.main(["1956-10-23"]), devnull) == 0
    end

    #resz bovitmeny
    @testset "táblázat" begin
        s = Sorozat(Date(2024, 1, 1), [1.0°C, 2.0°C])
        @test Tables.istable(s)
        @test Tables.columntable(s).fok == [1.0, 2.0]
    end
    #vege

    #resz minoseg
    @testset "minőség" begin
        Aqua.test_all(Homero)
        JET.test_package(Homero; target_modules = (Homero,))
    end
    #vege
end
