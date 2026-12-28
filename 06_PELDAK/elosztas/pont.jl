# Egy harmadik fél kiegészítése: új típus a régi művelethez, új művelet a régi típusokhoz.
#resz bovites
struct Pont <: Alakzat
    x::Float64
    y::Float64
end

érintkezik(p::Pont, k::Kör) = érintkezik(Kör(p.x, p.y, 0), k)
érintkezik(p::Pont, t::Téglalap) = érintkezik(Kör(p.x, p.y, 0), t)
érintkezik(p::Pont, q::Pont) = p == q

terület(k::Kör) = π * k.r^2
terület(t::Téglalap) = t.széles * t.magas
terület(::Pont) = 0.0
#vege
