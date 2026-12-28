# Önálló program a Homero csomagból, a táblázattal együtt.
# juliac --project=. --output-exe homero --trim=safe --bundle ki homero.jl
using Homero: Homero, olvas

#resz onallo
const TÁBLA = read(joinpath(@__DIR__, "..", "adat", "t_h_Budapest_18702025.csv"))

(@main)(args) = Homero.futtat(Core.stdout, Core.stderr, args, olvas(IOBuffer(TÁBLA)))
#vege
