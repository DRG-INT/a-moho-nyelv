# Típusstabilitás: öt gyakori lassító és a javításuk.
#resz ures
# a változó egészként indul, törtként folytatja
function átlag_rossz(v)
    s = 0
    for x in v
        s += x
    end
    return s / length(v)
end

function átlag_jó(v)
    s = zero(eltype(v)) / 1
    for x in v
        s += x
    end
    return s / length(v)
end
#vege

#resz mezo
struct Mérés_rossz
    érték::Real
end

struct Mérés_jó{T <: Real}
    érték::T
end

négyzetek(L) = sum(m -> m.érték^2, L)
#vege

#resz gat
# a szótárban bármi lehet: a fordító csak annyit tud, hogy `Any`
function egyben(adat)
    t = 0.0
    for x in adat["mérés"]
        t += x * x
    end
    return t
end

function mag(v)
    t = 0.0
    for x in v
        t += x * x
    end
    return t
end

gáttal(adat) = mag(adat["mérés"])
#vege

#resz doboz
# a belső függvény átírja a külső változót: az dobozba kerül
function számláló_rossz(v)
    n = 0
    foreach(x -> x > 0.5 && (n += 1), v)
    return n
end

számláló_jó(v) = count(>(0.5), v)
#vege
