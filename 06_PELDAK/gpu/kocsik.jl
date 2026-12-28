# Egymillió vasúti kocsi gurul le a dombról, mindegyik más ellenállással. Ugyanaz a mag fut a processzoron és a grafikus kártyán.
#resz mag
const g = 9.81f0

"A pálya esése a dombtetőtől mért távolságban: méter esés méterenként."
esés(x) = x < 30 ? 0.045f0 : x < 130 ? 0.012f0 : 0.001f0

"""
Meddig jut és mennyi idő alatt ér 400 méterre a kocsi? `μ`: gördülési, `c`: légellenállás.
Ha előbb megáll, az idő végtelen.
"""
function legurul(μ, c; v = 1.4f0, h = 0.05f0)
    x, t = 0.0f0, 0.0f0
    while x < 400
        v += h * (g * (esés(x) - μ) - c * v * v)
        v <= 0 && return Inf32
        x += h * v
        t += h
    end
    return t
end
#vege

#resz ketto
ellenállás(n) = 0.001f0 .+ 0.005f0 .* rand(Float32, n)
#vege

#resz adagban
"Ugyanaz a mozgás egyszerre egy adag kocsival. A belső ciklusban nincs elágazás, így a processzor négyesével számolhat."
function legurulnak!(t, μ, c; h = 0.05f0)
    x, v = zero(t), fill!(similar(t), 1.4f0)
    fill!(t, 0)
    úton = length(t)
    while úton > 0
        úton = 0
        @inbounds @simd for i in eachindex(t, μ, x, v)
            megy = (x[i] < 400) & (v[i] > 0)
            u = v[i] + h * (g * (esés(x[i]) - μ[i]) - c * v[i]^2)
            v[i] = ifelse(megy, u, v[i])
            x[i] += ifelse(megy & (u > 0), h * u, 0.0f0)
            t[i] += ifelse(megy, h, 0.0f0)
            úton += megy
        end
    end
    @. t = ifelse(x < 400, Inf32, t)
    return t
end

function legurulnak(μ, c; adag = 256)
    t = similar(μ)
    Threads.@threads for r in collect(Iterators.partition(eachindex(μ), adag))
        legurulnak!(view(t, r), view(μ, r), c)
    end
    return t
end
#vege
