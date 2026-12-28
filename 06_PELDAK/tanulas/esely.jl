# Mennyi az esélye, hogy 1981 óta évtizedenként fél foknál gyorsabban melegszik Budapest?
using Homero, Random, StaticArrays, Statistics

#resz modell
const ÉV = 1981:2025
const T = [t.c for (é, t) in evi_kozep(budapest()) if é in ÉV]

"Mennyire illenek az adatokhoz a számok: `a` a közép, `b` az évtizedes emelkedés, `s` a szórás logaritmusa."
function logvalószínűség((a, b, s))
    q = sum((t - a - b * (é - 2003) / 10)^2 for (é, t) in zip(ÉV, T))
    return -length(T) * s - q / (2 * exp(2s))
end
#vege

#resz metropolis
"Metropolis módszere: véletlen lépés; ha jobb helyre visz, megteszem, ha rosszabbra, néha akkor is."
function metropolis(logp, x, lépés, n)
    l = logp(x)
    lánc = [x]
    for _ in 2:n
        új = x + lépés .* randn(typeof(x))
        lúj = logp(új)
        if log(rand()) < lúj - l
            x, l = új, lúj
        end
        push!(lánc, x)
    end
    return lánc
end
#vege
