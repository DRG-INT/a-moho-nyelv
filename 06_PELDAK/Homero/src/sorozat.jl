# Napi adatsor: olyan vektor, amelyet nappal is lehet címezni.

#resz tipus
"Naponként egy érték, az első naptól kihagyás nélkül."
struct Sorozat{T, V <: AbstractVector{T}} <: AbstractVector{T}
    elso::Date
    ertek::V
end
#vege

#resz felulet
Base.size(s::Sorozat) = size(s.ertek)
Base.IndexStyle(::Type{<:Sorozat}) = IndexLinear()
Base.@propagate_inbounds Base.getindex(s::Sorozat, i::Int) = s.ertek[i]
#vege

#resz nappal
"Hányadik elem a megadott nap?"
sorszam(s::Sorozat, d::Date) = Dates.value(d - s.elso) + 1

Base.getindex(s::Sorozat, d::Date) = s[sorszam(s, d)]

function Base.getindex(s::Sorozat, r::StepRange{Date, Day})
    step(r) == Day(1) || throw(ArgumentError("csak egynapos lépésköz lehet"))
    I = sorszam(s, first(r)):sorszam(s, last(r))
    checkbounds(s, I)
    return Sorozat(first(r), view(s.ertek, I))
end
#vege

"A sorozat napjai."
napok(s::Sorozat) = s.elso:Day(1):(s.elso + Day(length(s) - 1))

"Egy év, másolás nélkül."
ev(s::Sorozat, y::Integer) = s[Date(y, 1, 1):Day(1):Date(y, 12, 31)]

"Azok az évek, amelyeknek minden napja megvan."
function teljes_evek(s::Sorozat)
    a, b = first(napok(s)), last(napok(s))
    return (year(a) + (monthday(a) != (1, 1))):(year(b) - (monthday(b) != (12, 31)))
end
