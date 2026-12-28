# Érintkezik-e két alakzat? A választ a két típus együtt dönti el.
#resz tipusok
abstract type Alakzat end

struct Kör <: Alakzat
    x::Float64
    y::Float64
    r::Float64
end

struct Téglalap <: Alakzat  # (x, y) a bal alsó sarok
    x::Float64
    y::Float64
    széles::Float64
    magas::Float64
end
#vege

#resz metodusok
érintkezik(a::Kör, b::Kör) = hypot(a.x - b.x, a.y - b.y) <= a.r + b.r

function érintkezik(a::Téglalap, b::Téglalap)
    return a.x <= b.x + b.széles && b.x <= a.x + a.széles &&
        a.y <= b.y + b.magas && b.y <= a.y + a.magas
end

function érintkezik(k::Kör, t::Téglalap)
    dx = k.x - clamp(k.x, t.x, t.x + t.széles)
    dy = k.y - clamp(k.y, t.y, t.y + t.magas)
    return hypot(dx, dy) <= k.r
end

érintkezik(a::Alakzat, b::Alakzat) = érintkezik(b, a)  # fordított sorrend
#vege
