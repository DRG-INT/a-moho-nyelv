# Mintamunka: ami itt lefut, annak a gépi kódja a csomag mellé kerül.

#resz minta
@setup_workload begin
    idoszak = Date(1990, 1, 1):Day(1):Date(1992, 12, 31)
    sorok = [string(Dates.format(d, "yyyymmdd"), ";", 10 + Dates.value(d) % 7, ".5;EOR") for d in idoszak]
    minta = join(["nap;fok"; sorok], '\n')
    @compile_workload begin
        s = olvas(IOBuffer(minta))
        n = normal(s, 1991:1992)
        sor(s, tryparse(Date, "1991-05-04"), n)
        trend([1, 2, 3], [t.c for (_, t) in evi_kozep(s)])
        hosegek(s)
        csikok(devnull, evi_kozep(s); alap = 1990:1992)
    end
end
precompile(main, (Vector{String},))
#vege
