# A hátsó előzék rajza: Budapest összes napja 1870-től 2025-ig, csomagok nélkül, egyetlen képfájlba írva.
# Használat: julia elozek.jl kimenet.ppm
using Dates, Statistics

const ELSO, UTOLSO = 1870, 2025
const HIDEG = [(236, 231, 220), (149, 172, 214), (58, 93, 176), (28, 45, 98)]
const MELEG = [(236, 231, 220), (240, 176, 96), (201, 78, 44), (120, 20, 44)]

"A nap sorszáma szökőévre számítva, így március 1. minden évben ugyanabba az oszlopba kerül."
oszlop(d::Date) = dayofyear(Date(2000, month(d), day(d)))

function beolvas(ut)
    fok = fill(NaN, UTOLSO - ELSO + 1, 366)
    for sor in Iterators.drop(eachline(ut), 1)
        mezo = split(sor, ';')
        d = Date(strip(mezo[1]), dateformat"yyyymmdd")
        fok[year(d) - ELSO + 1, oszlop(d)] = parse(Float64, mezo[2])
    end
    return fok
end

"Az 1961 és 1990 közötti évek átlaga minden naptári napra, tizenöt napos ablakkal."
function szokasos(fok)
    ablak = view(fok, (1961:1990) .- (ELSO - 1), :)
    return [mean(filter(!isnan, ablak[:, mod1.((n - 7):(n + 7), 366)])) for n in 1:366]
end

"Az eltérés színe; tizenkét foknál telik be a skála."
function szin(elteres)
    isnan(elteres) && return (251, 249, 244)
    skala = elteres < 0 ? HIDEG : MELEG
    x = min(abs(elteres) / 12, 1) * (length(skala) - 1)
    i = min(floor(Int, x) + 1, length(skala) - 1)
    return round.(Int, skala[i] .+ (x - i + 1) .* (skala[i + 1] .- skala[i]))
end

function kiir(ut, elteres; szel = 8, mag = 12)
    evek, napok = size(elteres)
    return open(ut, "w") do ki
        print(ki, "P6\n", napok * szel, " ", evek * mag, "\n255\n")
        for ev in 1:evek
            sor = UInt8[]
            for nap in 1:napok, _ in 1:szel
                append!(sor, szin(elteres[ev, nap]))
            end
            foreach(_ -> write(ki, sor), 1:mag)
        end
    end
end

fok = beolvas(joinpath(@__DIR__, "..", "adat", "t_h_Budapest_18702025.csv"))
elteres = fok .- szokasos(fok)'
kiir(ARGS[1], elteres)

van = filter(!isnan, elteres)
for (nev, hely) in (("legmelegebb", argmax(replace(elteres, NaN => -Inf))), ("leghidegebb", argmin(replace(elteres, NaN => Inf))))
    nap = Date(2000) + Day(hely[2] - 1)
    println(nev, " eltérés: ", round(elteres[hely]; digits = 1), " fok, ", ELSO + hely[1] - 1, ". ", month(nap), ". ", day(nap), ".")
end
println("napok: ", length(van), "; szórás: ", round(std(van); digits = 2))
for evek in (1870:1899, 1996:2025)
    r = filter(!isnan, elteres[evek .- (ELSO - 1), :])
    println(evek, ": a napok ", round(Int, 100 * count(>(0), r) / length(r)), " százaléka melegebb a szokásosnál")
end
