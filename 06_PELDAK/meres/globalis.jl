# Globális változóval és függvényben: ugyanaz az összeg.
#resz ket
osszeg = 0.0

function globalis(x)
    global osszeg = 0.0
    for a in x
        global osszeg += a
    end
    return osszeg
end

function helyi(x)
    osszeg = 0.0
    for a in x
        osszeg += a
    end
    return osszeg
end
#vege

if abspath(PROGRAM_FILE) == @__FILE__
    x = rand(5_000_000)
    globalis(x), helyi(x)
    for f in (globalis, helyi), _ in 1:5
        t = @timed f(x)
        println(f, "  ", round(1000 * t.time; digits = 1), " ms  ", t.bytes, " bájt  ", Base.gc_alloc_count(t.gcstats), " foglalás")
    end
end
