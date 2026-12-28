# Harmincnapos csúszó átlag háromféleképpen. A bemenet közönséges számsor.
using Statistics: mean

#resz csuszo
csúszó_másol(v, k) = [mean(v[(i - k + 1):i]) for i in k:length(v)]

csúszó_nézet(v, k) = [mean(@view v[(i - k + 1):i]) for i in k:length(v)]

function csúszó_gördül(v, k)
    ki = similar(v, length(v) - k + 1)
    s = sum(@view v[1:k])
    ki[1] = s / k
    for i in 2:length(ki)
        s += v[i + k - 1] - v[i - 1]  # bejön egy nap, kimegy egy nap
        ki[i] = s / k
    end
    return ki
end
#vege

#resz helyben
hűl(x) = 0.9 .* x .+ 2.0
hűl!(x) = (x .= 0.9 .* x .+ 2.0)

function száz_kör(x)
    for _ in 1:100
        x = hűl(x)
    end
    return x
end

function száz_kör!(x)
    for _ in 1:100
        hűl!(x)
    end
    return x
end
#vege

#resz pont
struct Pont3
    x::Float64
    y::Float64
    z::Float64
end

mutable struct VáltozóPont3
    x::Float64
    y::Float64
    z::Float64
end
#vege
