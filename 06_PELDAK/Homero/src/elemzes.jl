# Átlagok, trend, hőségek.

#resz evi
"Évi középhőmérsékletek: év => hőmérséklet."
evi_kozep(s::Sorozat{<:Hofok}) = [y => kozep(ev(s, y)) for y in teljes_evek(s)]
#vege

#resz normal
"""
    normal(s, evek) -> Vector

Az év 366 napjának sokévi átlaga. A február 29. csak a szökőévekből számol.
"""
function normal(s::Sorozat{<:Hofok}, evek::AbstractUnitRange)
    osszeg, darab = zeros(366), zeros(Int, 366)
    for y in evek, d in Date(y, 1, 1):Day(1):Date(y, 12, 31)
        i = napszam(d)
        osszeg[i] += s[d].c
        darab[i] += 1
    end
    return Hofok.(osszeg ./ darab)
end

"A nap sorszáma egy szökőévben: március 1. mindig a 61."
napszam(d::Date) = Dates.dayofyear(Date(2000, month(d), day(d)))
#vege

"Mennyivel volt melegebb a nap a sokévi átlagnál?"
elteres(s::Sorozat, d::Date, n::AbstractVector) = s[d] - n[napszam(d)]

#resz trend
"""
    trend(x, y) -> (metszet, meredekség)

Legkisebb négyzetes egyenes. Bármilyen számmal működik, amelynek van `+`, `-`, `*`, `/` művelete.
"""
function trend(x, y)
    length(x) == length(y) || throw(DimensionMismatch("x és y hossza eltér"))
    xk, yk = sum(x) / length(x), sum(y) / length(y)
    m = sum((a - xk) * (b - yk) for (a, b) in zip(x, y)) / sum(abs2(a - xk) for a in x)
    return yk - m * xk, m
end
#vege

#resz futamok
"Egymást követő napok: mikor kezdődött, hány napig tartott, mennyi volt a legtöbb."
struct Futam{T}
    elso::Date
    hossz::Int
    csucs::T
end

"Azok a leghosszabb szakaszok, ahol minden nap teljesül a feltétel, és legalább `nap` napig tartanak."
function futamok(feltetel, s::Sorozat{T}; nap = 1) where {T}
    ki = Futam{T}[]
    kezdet = 0
    for i in 1:(length(s) + 1)
        be = i <= length(s) && feltetel(s[i])
        if be && kezdet == 0
            kezdet = i
        elseif !be && kezdet > 0
            h = i - kezdet
            h >= nap && push!(ki, Futam(s.elso + Day(kezdet - 1), h, maximum(@view s[kezdet:(i - 1)])))
            kezdet = 0
        end
    end
    return ki
end

"Hőségek: legalább `nap` napon át `kuszob` vagy melegebb napi középhőmérséklet."
hosegek(s::Sorozat{<:Hofok}; kuszob = 25°C, nap = 3) = futamok(>=(kuszob), s; nap)
#vege
