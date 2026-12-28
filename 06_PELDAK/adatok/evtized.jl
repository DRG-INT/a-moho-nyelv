# Évtizedek középhőmérséklete a nyers fájlból, CSV és DataFrames csomaggal.
#resz evtized
using CSV, DataFrames, Dates, Statistics

ut = joinpath(@__DIR__, "..", "adat", "t_h_Budapest_18702025.csv")
t = CSV.read(
    ut, DataFrame; delim = ';', header = ["nap", "fok", "vege"], skipto = 2,
    select = [1, 2], types = Dict(:nap => String), stripwhitespace = true
)
t.evtized = parse.(Int, first.(t.nap, 3)) .* 10
atlag = combine(groupby(t, :evtized), :fok => mean => :atlag, nrow => :napok)
#vege
println(first(atlag, 3))
