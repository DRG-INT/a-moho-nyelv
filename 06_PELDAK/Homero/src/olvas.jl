# A Meteorológiai Adattár fájlja: fejléc, utána soronként nap; érték;EOR. A nap nyolc számjegy.

#resz hiba
"Hibás sor az adatfájlban: hányadik, mi állt benne, és mi vele a baj."
struct Adathiba <: Exception
    hol::Int
    sor::String
    baj::String
end

function Base.showerror(io::IO, h::Adathiba)
    return print(io, "Adathiba, ", h.hol, ". sor: ", h.baj, ". A sor: ", repr(h.sor))
end
#vege

#resz olvas
"""
    olvas(io) -> Sorozat

Napi sorozat olvasása. `Adathiba` a vége, ha hiányzik egy nap, vagy egy sor nem olvasható.
"""
function olvas(io::IO)
    readline(io)  # fejléc
    elso = Date(0)
    ertek = Hofok{Float64}[]
    for (i, sor) in enumerate(eachline(io))
        isempty(sor) && continue
        r = szetszed(sor)
        r === nothing && throw(Adathiba(i + 1, sor, "nem `nap;fok;EOR` alakú"))
        d, x = r
        isempty(ertek) && (elso = d)
        vart = elso + Day(length(ertek))
        d == vart || throw(Adathiba(i + 1, sor, "itt $vart következne"))
        push!(ertek, Hofok(x))
    end
    return Sorozat(elso, ertek)
end

"A sor napja és értéke, vagy `nothing`, ha a sor nem érthető."
function szetszed(sor)
    i = findfirst(';', sor)
    i === nothing && return nothing
    j = findnext(';', sor, i + 1)
    j === nothing && return nothing
    n, x = tryparse(Int, SubString(sor, 1, i - 1)), tryparse(Float64, SubString(sor, i + 1, j - 1))
    (n === nothing || x === nothing) && return nothing
    e, h, nap = n ÷ 10000, n ÷ 100 % 100, n % 100
    return Dates.validargs(Date, e, h, nap) === nothing ? (Date(e, h, nap), x) : nothing
end
#vege

olvas(ut::AbstractString) = open(olvas, ut)

const ADAT = joinpath(@__DIR__, "..", "..", "adat")

"Budapest napi középhőmérséklete, 1870–2025. Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt."
budapest() = varos("Budapest")

"A négy hosszú sorozat egyike: Budapest, Szeged, Sopron vagy Nyiregyhaza."
varos(nev) = olvas(joinpath(ADAT, "t_h_$(nev)_18702025.csv"))
