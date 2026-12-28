# Milyen idő lesz holnap Budapesten? Négy város adataiból, egyre okosabb módszerekkel.
using Dates, Homero, LinearAlgebra, Random, Statistics

#resz adat
"Naponkénti eltérés az 1870–1999 közötti átlagtól, fokban."
function eltérések(s)
    n = normal(s, 1870:1999)
    return [elteres(s, d, n).k for d in napok(s)]
end

const E = stack(eltérések.(Homero.varos.(["Budapest", "Szeged", "Sopron", "Nyiregyhaza"])); dims = 1)
const NAP = napok(budapest())

"Amit ma este tudunk: évszak, a négy város mai és tegnapi eltérése."
function jellemzők(i)
    φ = 2π * dayofyear(NAP[i]) / 365.25
    return [1; sin(φ); cos(φ); E[:, i]; E[:, i - 1]]
end

const X = stack(jellemzők, 2:(length(NAP) - 1))      # oszloponként egy nap
const y = E[1, 3:end]                                # a másnapi budapesti eltérés
const RÉGI = findall(<(Date(2000)), NAP[2:(end - 1)])
const ÚJ = findall(>=(Date(2000)), NAP[2:(end - 1)])

hiba(jóslat) = sqrt(mean(abs2, jóslat .- y[ÚJ]))
#vege

#resz halo
"Egy rejtett réteg. A `W` soraiban lakik, mire figyel az egyes sejt."
háló(p, X) = vec(p.v' * tanh.(p.W * X))

"Lépések a meredekség mentén lefelé, véletlen adagokon."
function tanul!(p, X, y; körök = 30, adag = 128, η = 0.01)
    for k in 1:körök, r in Iterators.partition(shuffle(eachindex(y)), adag)
        x = X[:, r]
        h = tanh.(p.W * x)
        δ = (p.v' * h .- y[r]') ./ length(r)         # mennyit tévedett, naponként
        dv = h * δ'
        dW = (p.v * δ .* (1 .- h .^ 2)) * x'         # a láncszabály
        p.v .-= η / k .* dv
        p.W .-= η / k .* dW
    end
    return p
end
#vege
