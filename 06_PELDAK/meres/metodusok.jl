# Hány metódusa van a Base függvényeinek? Ugyanaz a három mutató, mint Muschevici és mások 2008-as cikkében.
exportalt = unique(f for f in (getglobal(Base, n) for n in names(Base) if isdefined(Base, n)) if f isa Function)
minden = Set{Any}()
for m in (Base, Core), n in names(m; all = true)
    isdefined(m, n) || continue
    x = getglobal(m, n)
    x isa Function && push!(minden, x)
end

specializalt(m) = count(T -> T !== Any && !(T isa TypeVar && T.ub === Any), Base.unwrap_unionall(m.sig).parameters[2:end])

function mutatok(F)
    n = [length(methods(f)) for f in F]
    n = filter(>(0), n)
    M = [m for f in F for m in methods(f)]
    return (fuggveny = length(n), metodus = sum(n), DR = sum(n) / length(n), CR = sum(abs2, n) / sum(n), DoS = sum(specializalt, M) / length(M))
end
println("exportált: ", mutatok(exportalt))
println("minden:    ", mutatok(minden))
println("műveletek: ", mutatok(unique([+, -, *, /, \, ÷, %, ^, ==, !=, <, <=, >, >=, ===, isequal, &, |, ⊻, ~, !, <<, >>, >>>, getindex, setindex!, hcat, vcat, hvcat, adjoint, (:), ∈, ∩, ∪, ⊆, ∘, ≈])))
n = [length(methods(f)) for f in minden]
for (a, b) in ((1, 1), (2, 2), (3, 4), (5, 8), (9, 16), (17, 32), (33, 64), (65, 128), (129, 10^6))
    println(a, "–", b, ": ", count(x -> a <= x <= b, n))
end
println(first(sort([(length(methods(f)), string(f)) for f in minden]; rev = true), 12))
