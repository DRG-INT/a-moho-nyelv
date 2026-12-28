# Ugyanannak a fájlnak három olvasója.
using Dates

#resz elso
function olvasó_első(út)
    nap, fok = Date[], Float64[]
    for sor in readlines(út)[2:end]
        d, x = split(replace(sor, " " => ""), ";")
        push!(nap, Date(d, "yyyymmdd"))
        push!(fok, parse(Float64, x))
    end
    return nap, fok
end
#vege

#resz masodik
const NAPFORMA = dateformat"yyyymmdd"

function olvasó_második(út)
    nap, fok = Date[], Float64[]
    for sor in Iterators.drop(eachline(út), 1)
        d, x = eachsplit(sor, ';')
        push!(nap, Date(d, NAPFORMA))
        push!(fok, parse(Float64, x))
    end
    return nap, fok
end
#vege
