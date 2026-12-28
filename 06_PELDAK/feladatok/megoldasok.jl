# Az F függelék feladatainak megoldása. Futtatás a 06_PELDAK mappából:
#   julia -t 4 --project=konyv feladatok/megoldasok.jl
# Minden eredmény próba is: ha a könyvbe írt szám nem jön ki, a program hibával áll meg.

using Dates, Random, Statistics, Test
using BenchmarkTools, ForwardDiff, Homero

# 6. Kő, papír, olló: a hazai pálya a típus, nem az if.
struct Kő end
struct Papír end
struct Olló end
üti(a, b) = false
üti(::Papír, ::Kő) = true
üti(::Kő, ::Olló) = true
üti(::Olló, ::Papír) = true

# 7. A Fibonacci-számok bejárója: az állapot a következő két szám.
struct Fibonacci end
Base.iterate(::Fibonacci, (a, b) = (1, 2)) = (a, (b, a + b))
Base.IteratorSize(::Type{Fibonacci}) = Base.IsInfinite()
Base.eltype(::Type{Fibonacci}) = Int

# 8. Tömb, amelynek a vége után újra az eleje jön.
struct Körbe{T} <: AbstractVector{T}
    v::Vector{T}
end
Base.size(k::Körbe) = size(k.v)
Base.getindex(k::Körbe, i::Int) = k.v[mod1(i, length(k.v))]
Base.checkbounds(::Type{Bool}, ::Körbe, ::Int) = true

# 9. Két egyformán szűk metódus.
melyik(::Int, _) = "első"
melyik(_, ::Int) = "második"

# 12. Részösszegek az eredeti tömbbe írva.
function részösszeg!(v)
    for i in eachindex(v)[2:end]
        v[i] += v[i - 1]
    end
    return v
end

# 13. Minden darabnak saját, számozott véletlenforrása van, ezért a szálak száma nem változtat az eredményen.
function pí(n; darab)
    m = n ÷ darab
    feladatok = map(1:darab) do k
        Threads.@spawn begin
            r = Xoshiro(k)
            count(_ -> rand(r)^2 + rand(r)^2 <= 1, 1:m)
        end
    end
    return 4 * sum(fetch, feladatok) / (m * darab)
end

# 14. Az elemi művelet nem engedi, hogy két szál ugyanazt az értéket olvassa ki.
function számol_zárral(n)
    db = Threads.Atomic{Int}(0)
    Threads.@threads for _ in 1:n
        Threads.atomic_add!(db, 1)
    end
    return db[]
end

# 16. Saját kivétel, amely megmondja, mit tehetsz.
struct RosszÉv <: Exception
    év::Int
end
Base.showerror(io::IO, h::RosszÉv) = print(io, "RosszÉv: ", h.év, " nincs az adatokban, 1870–2025 kell")
ellenőriz(év) = év in 1870:2025 ? év : throw(RosszÉv(év))

# 19. Newton módszere automatikus deriválttal.
function köbgyök(a; x = 1.0)
    f(x) = x^3 - a
    for _ in 1:50
        lépés = f(x) / ForwardDiff.derivative(f, x)
        x -= lépés
        abs(lépés) < 1.0e-12 && return x
    end
    error("nem ért célba")
end

# 21. Fizetés a legkevesebb érmével: mohón, és minden lehetőséget végiggondolva.
function mohó(n, érmék)
    db = 0
    for é in érmék
        db += n ÷ é
        n %= é
    end
    return db
end

function legkevesebb(n, érmék)
    db = fill(n + 1, n + 1)  # db[k + 1]: ennyi érme kell k forinthoz
    db[1] = 0
    for k in 1:n, é in érmék
        é <= k && (db[k + 1] = min(db[k + 1], db[k - é + 1] + 1))
    end
    return db[n + 1]
end

@testset verbose = true "Feladatok" begin

    # ---------------------------------------------------------------- Alapok
    @testset "1. a legnagyobb faktoriális" begin
        @test factorial(20) == 2_432_902_008_176_640_000
        @test_throws OverflowError factorial(21)
        @test prod(1:21) < 0  # a szorzás szó nélkül körbefordul
    end

    @testset "2. tízszer egy tized" begin
        ciklus = foldl(+, fill(0.1, 10))
        @test ciklus == 0.9999999999999999
        @test sum(fill(1 // 10, 10)) == 1
        @test ciklus ≈ 1
    end

    @testset "3. palindróma" begin
        betűk(s) = filter(isletter, lowercase(s))
        palindróma(s) = betűk(s) == reverse(betűk(s))
        @test palindróma("Indul a görög aludni.")
        @test !palindróma("Indul a görög enni.")
    end

    @testset "4. szorzótábla egy sorban" begin
        tábla = (1:10) .* (1:10)'
        @test size(tábla) == (10, 10)
        @test sum(tábla) == 55^2 == 3025
        @test sum(tábla[i, i] for i in 1:10) == 385
    end

    @testset "5. hány nullfokos nap" begin
        s = budapest()
        @test count(==(0.0°C), s) == 86
    end

    # ---------------------------------------------------------------- Az elosztó
    @testset "6. kő, papír, olló" begin
        @test üti(Papír(), Kő()) && üti(Kő(), Olló()) && üti(Olló(), Papír())
        @test !üti(Kő(), Papír()) && !üti(Kő(), Kő())
        @test length(methods(üti)) == 4
    end

    @testset "7. páros Fibonacci-számok" begin
        kicsik = Iterators.takewhile(<(4_000_000), Fibonacci())
        @test sum(filter(iseven, collect(kicsik))) == 4_613_732
    end

    @testset "8. körbeérő tömb" begin
        k = Körbe([10, 20, 30])
        @test k[4] == 10 && k[0] == 30 && k[-1] == 20
        @test sum(k) == 60 && k .+ 1 == [11, 21, 31]
    end

    @testset "9. kétértelmű hívás" begin
        @test_throws MethodError melyik(1, 2)
        @eval melyik(::Int, ::Int) = "mindkettő"
        @test invokelatest(melyik, 1, 2) == "mindkettő"
    end

    # ---------------------------------------------------------------- A motor
    @testset "10. instabil vágás" begin
        rossz(x) = x > 0 ? x : 0
        jó(x) = x > 0 ? x : zero(x)
        @test Base.infer_return_type(rossz, (Float64,)) == Union{Float64, Int}
        @test Base.infer_return_type(jó, (Float64,)) == Float64
    end

    @testset "11. foglalás nélkül" begin
        v = randn(Xoshiro(1), 10_000)
        @test @ballocated(sum(abs.($v))) > 80_000
        @test @ballocated(sum(abs, $v)) == 0
        @test sum(abs.(v)) ≈ sum(abs, v)
    end

    @testset "12. részösszegek helyben" begin
        v = collect(1.0:100.0)
        @test részösszeg!(v)[end] == 5050
        @test @ballocated(részösszeg!(w), setup = (w = ones(100)), evals = 1) == 0
    end

    # ---------------------------------------------------------------- Sok kéz
    @testset "13. pí dobálással" begin
        a = pí(10_000_000; darab = 64)
        @test a == pí(10_000_000; darab = 64)
        @test abs(a - π) < 0.002
        println("    13. feladat: π ≈ ", a, " ", Threads.nthreads(), " szálon")
    end

    @testset "14. versenyhelyzet" begin
        @test számol_zárral(100_000) == 100_000
    end

    # ---------------------------------------------------------------- A műhely
    @testset "15. bájt és betű" begin
        @test (@ccall strlen("mohó"::Cstring)::Csize_t) == 5
        @test length("mohó") == 4
    end

    @testset "16. saját hiba" begin
        @test sprint(showerror, RosszÉv(1492)) == "RosszÉv: 1492 nincs az adatokban, 1870–2025 kell"
        @test_throws RosszÉv ellenőriz(1492)
    end

    # ---------------------------------------------------------------- A munka
    @testset "17. melyik hónap melegedett a legjobban" begin
        s = budapest()
        havi(h, évek) = mean(s[d].c for d in napok(s) if month(d) == h && year(d) in évek)
        δ = [havi(h, 1991:2020) - havi(h, 1961:1990) for h in 1:12]
        println("    17. feladat: ", round.(δ; digits = 2))
        @test argmax(δ) == 8 && round(δ[8]; digits = 2) == 1.88
        @test argmin(δ) == 10 && round(δ[10]; digits = 2) == 0.27
    end

    @testset "18. a leghosszabb fagy" begin
        s = budapest()
        f = argmax(x -> x.hossz, futamok(<(0.0°C), s))
        @test (f.elso, f.hossz) == (Date(1929, 1, 7), 50)
    end

    @testset "19. köbgyök Newton módszerével" begin
        @test köbgyök(2.0) ≈ cbrt(2.0)
    end

    @testset "20. születésnap" begin
        pontos(n) = 1 - prod((365 - k) / 365 for k in 0:(n - 1))
        @test round(100 * pontos(23); digits = 1) == 50.7
        próba = mean(!allunique(rand(Xoshiro(m), 1:365, 23)) for m in 1:20_000)
        println("    20. feladat: ", próba)
        @test abs(próba - pontos(23)) < 0.01
    end

    @testset "21. a mohó pénztáros" begin
        @test mohó(6, [4, 3, 1]) == 3
        @test legkevesebb(6, [4, 3, 1]) == 2
        magyar = [200, 100, 50, 20, 10, 5]
        @test all(mohó(n, magyar) == legkevesebb(n, magyar) for n in 5:5:1000)
    end
end
