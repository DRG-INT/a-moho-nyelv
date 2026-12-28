# Két saját makró.
#resz probal
"Lefuttatja a kifejezést legfeljebb `n` alkalommal, amíg hiba nélkül le nem fut."
macro próbál(n, kif)
    return quote
        local eredmény, siker = nothing, false
        for k in 1:$(esc(n))
            try
                eredmény = $(esc(kif))
                siker = true
                break
            catch hiba
                k == $(esc(n)) && rethrow()
                println("  ", k, ". próba: ", sprint(showerror, hiba))
            end
        end
        eredmény
    end
end
#vege

#resz szoveg
"Magyar szám a forrásban: `hu\"1 234,5\"`. Fordításkor alakul számmá."
macro hu_str(s)
    return parse(Float64, replace(s, " " => "", "\u00a0" => "", "," => "."))
end
#vege
