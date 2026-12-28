# Hőmérsékletcsíkok: évenként egy függőleges sáv, a színe az átlagtól való eltérést mutatja. Tiszta SVG, csomag nélkül.

#resz csikok
"Szín kéktől a fehéren át a vörösig, ha `x` a -1 és 1 közötti tartományban mozog."
function szin(x)
    x = clamp(x, -1, 1)
    vege = x < 0 ? (8, 48, 107) : (103, 0, 13)
    c = round.(Int, 247 .+ (vege .- 247) .* abs(x)^0.8)
    return "#" * join(string.(c; base = 16, pad = 2))
end

"""
    csikok(io, evek; alap=1961:1990)

Az `evek` elemei `év => hőmérséklet` párok, mint az [`evi_kozep`](@ref) eredményében.
"""
function csikok(io::IO, evek; alap = 1961:1990, w = 600, h = 120)
    k = kozep([t for (y, t) in evek if y in alap])
    d = [(t - k) / 1fok for (_, t) in evek]
    m, b = maximum(abs, d), w / length(d)
    println(io, """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $w $h">""")
    for (i, x) in enumerate(d)
        println(io, """<rect x="$(round((i - 1) * b; digits = 2))" width="$(round(b + 0.3; digits = 2))" height="$h" fill="$(szin(x / m))"/>""")
    end
    return println(io, "</svg>")
end
#vege

csikok(ut::AbstractString, evek; kw...) = open(io -> csikok(io, evek; kw...), ut, "w")
