# Ugyanaz az újramintavételezés külön folyamatokban. Futtatás: julia --project=../konyv folyamatok.jl
#resz folyamatok
using Distributed
addprocs(4; exeflags = "--project=$(Base.active_project())")

@everywhere include($(joinpath(@__DIR__, "ujraminta.jl")))

# egy adag próba: ez utazik el a dolgozóhoz, és csak az eredmény jön vissza
@everywhere function adag(x, y, sorszámok; b = 5)
    a, m = trend(x, y)
    egyenes = a .+ m .* x
    maradék, puffer = y .- egyenes, similar(y)
    return [meredekség(x, múlt!(puffer, Xoshiro(k), egyenes, maradék, b)) for k in sorszámok]
end

próbák_folyamatban(x, y, N) = reduce(vcat, pmap(r -> adag(x, y, r), Iterators.partition(1:N, cld(N, 16))))
#vege

if abspath(PROGRAM_FILE) == @__FILE__
    évek = evi_kozep(budapest())
    x, y, N = Float64[é for (é, _) in évek], [t.c for (_, t) in évek], 200_000
    próbák_folyamatban(x, y, 100)
    e = @elapsed A = próbák(x, y, N)
    t = minimum((@elapsed próbák_folyamatban(x, y, N)) for _ in 1:5)
    println("egy folyamat ", round(1000e; digits = 1), " ms, négy dolgozó ", round(1000t; digits = 1), " ms, egyforma: ", A == próbák_folyamatban(x, y, N))
    v = rand(10^7)
    remotecall_fetch(sum, 2, v)
    println("80 MB oda: ", round(1000 * minimum((@elapsed remotecall_fetch(sum, 2, v)) for _ in 1:5); digits = 1), " ms, helyben ", round(1000 * minimum((@elapsed sum(v)) for _ in 1:5); digits = 1), " ms")
    println("üres hívás: ", round(1.0e6 * minimum((@elapsed remotecall_fetch(myid, 2)) for _ in 1:200); digits = 1), " μs")
    println("memória dolgozónként: ", [round(Int, remotecall_fetch(() -> Sys.maxrss() / 1.0e6, p)) for p in workers()], " MB")
end
