# A típusok fája, ahogy egy frissen indított Julia felsorolja. Kimenet: szülő, gyerek, mélység, elvont-e.
using InteractiveUtils

function bejar(ki, T, m, volt)
    for U in subtypes(T)
        (U === T || U in volt) && continue
        push!(volt, U)
        push!(ki, (T, U, m))
        bejar(ki, U, m + 1, volt)
    end
    return ki
end

elek = bejar(Tuple{Any, Any, Int}[], Any, 1, Set{Any}([Any]))
fv = count(e -> e[2] <: Function, elek)
println(stderr, "típus: ", length(elek) + 1, ", függvényé: ", fv, ", a többi: ", length(elek) + 1 - fv)
nev(T) = replace(string(Base.unwrap_unionall(T) isa DataType ? nameof(T) : T), ";" => ",")
println("szulo;gyerek;melyseg;elvont")
for (T, U, m) in elek
    U <: Function && U !== Function && continue
    println(objectid(T), ";", objectid(U), ";", m, ";", isabstracttype(U) ? 1 : 0, ";", nev(U), ";", parentmodule(Base.unwrap_unionall(U)))
end
