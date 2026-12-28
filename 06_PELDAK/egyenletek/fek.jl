# Mekkora fékezés kell, hogy a kocsi megadott sebességgel érjen a már ott álló szerelvényhez?
using ForwardDiff, OrdinaryDiffEqTsit5

#resz egyenlet
const g = 9.81
esés(x) = x < 30 ? 0.045 : x < 130 ? 0.012 : 0.001       # a pálya esése, méter méterenként

"""
A sebesség négyzetének változása méterenként. `μ`: gördülési, `c`: légellenállás,
`b`: fékezés m/s² egységben, az `e` méternél kezdődő 25 méteren.
"""
változás(w, p, x) = 2 * (g * (esés(x) - p.μ) - p.b * (p.e <= x < p.e + 25) - p.c * w)
#vege

#resz gurul
"A sebesség négyzete az út mentén, 1,4 m/s kezdősebességgel."
function gurul(b; μ = 0.003, c = 2.0e-4, e = 40, tol = 1.0e-9)
    f = ODEProblem(változás, 1.4^2 + zero(b), (0.0, 400.0), (; μ, c, b, e))
    return solve(f, Tsit5(); reltol = tol, abstol = tol, tstops = [30, e, e + 25, 130])
end

vég(b; kw...) = gurul(b; kw...).u[end]
#vege

#resz newton
"Newton módszere: ahol az érintő metszi a nullát, onnan folytatja."
function gyök(f, x; tűrés = 1.0e-6)
    for lépés in 1:50
        d = f(x) / ForwardDiff.derivative(f, x)
        x -= d
        abs(d) < tűrés && return (; x, lépés)
    end
    error("ötven lépés után sincs meg")
end
#vege

#resz lepes
"Egy Runge–Kutta-lépés. Az `u` bármi lehet, amit össze lehet adni és számmal szorozni."
function lépés(f, u, x, h)
    k1 = f(u, x)
    k2 = f(u + h / 2 * k1, x + h / 2)
    k3 = f(u + h / 2 * k2, x + h / 2)
    k4 = f(u + h * k3, x + h)
    return u + h / 6 * (k1 + 2k2 + 2k3 + k4)
end
#vege
