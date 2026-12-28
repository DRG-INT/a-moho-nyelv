# Négy város napi középhőmérséklete egy táblában, 1870–2025.
using CSV, DataFrames, Dates, Statistics, Unicode

#resz beolvas
function beolvas(város)
    név = Unicode.normalize(város; stripmark = true)    # a fájlnévben nincs ékezet
    ut = joinpath(@__DIR__, "..", "adat", "t_h_$(név)_18702025.csv")
    t = CSV.read(
        ut, DataFrame; delim = ';', header = ["nap", "fok", "vége"], skipto = 2, select = [1, 2],
        types = Dict(:nap => Date), dateformat = "yyyymmdd", stripwhitespace = true
    )
    t.város .= város
    return t
end

napok = reduce(vcat, beolvas.(["Budapest", "Szeged", "Sopron", "Nyíregyháza"]))
#vege

#resz evek
napok.év = year.(napok.nap)
évek = combine(
    groupby(napok, [:város, :év]),
    :fok => mean => :közép,
    :fok => (x -> count(>=(25), x)) => :meleg
)
#vege
