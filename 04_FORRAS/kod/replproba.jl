# A könyv parancssori példáinak lefuttatása: a ~~~jl| blokkok bemenetét kiértékeli, és összeveti a kimenettel.
#   julia --project=06_PELDAK/konyv replproba.jl ell 04 05   összevetés, eltérésnél 1-es kilépési kód
#   julia --project=06_PELDAK/konyv replproba.jl ir 04       a valódi kimenet beírása a szövegbe
# Egy fejezet blokkjai egymás után, ugyanabban a munkamenetben futnak, a 06_PELDAK mappából.
#   julia --project=06_PELDAK/konyv replproba.jl mer 05      a mérések (~~~jlm| blokkok) kimenetének beírása
# A ~~~jlm| blokkot az első két mód nem futtatja újra, mert minden futás más számot ad. Ha a kimenet utolsó sora egy magában álló ⋮, csak az előtte álló sorok számítanak.

using InteractiveUtils  # a parancssorban is mindig be van töltve

module Proba  # külön modulban, hogy a példák Main modulja üres maradjon

    using REPL

    const SZOVEG = joinpath(@__DIR__, "..", "szoveg")
    const BLOKK = r"^~~~(jlm?)\|(.*?)\n(.*?)\n~~~$"ms
    const KERET = (:limit => true, :displaysize => (24, 76), :module => Main)

    "A blokk bemenetei és a könyvbe írt kimenetük. A folytatósor hét szóközzel beljebb áll."
    function parok(blokk)
        ki = Tuple{String, Vector{String}}[]
        folytat = false
        for sor in split(blokk, '\n')
            if startswith(sor, "julia> ")
                push!(ki, (chopprefix(sor, "julia> "), String[]))
                folytat = true
            elseif startswith(sor, "help?> ")
                push!(ki, ("?" * chopprefix(sor, "help?> "), String[]))
                folytat = false
            elseif folytat && (startswith(sor, "       ") || isempty(sor)) && befejezetlen(ki[end][1])
                ki[end] = (ki[end][1] * "\n" * chopprefix(sor, "       "), String[])
            else
                folytat = false
                isempty(ki) && error("a blokk nem bemenettel kezdődik: ", sor)
                push!(ki[end][2], sor)
            end
        end
        return ki
    end

    befejezetlen(s) = Meta.isexpr(Meta.parse("begin\n$s\nend"; raise = false), :incomplete) || Meta.isexpr(Meta.parse(s; raise = false), :incomplete)

    const SORSZAM = Ref(0)

    "Egy bemenet kiértékelése a Main modulban; a kiírt szöveg és az érték úgy, ahogy a parancssor mutatná."
    function futtat(be)
        if startswith(be, "?")
            md = Core.eval(Main, REPL.helpmode(devnull, be[2:end]))
            return rstrip(sprint(show, MIME"text/plain"(), md; context = :displaysize => (24, 76)))
        end
        SORSZAM[] += 1
        fajl, io = mktemp()
        hiba = ertek = nothing
        redirect_stdio(; stdout = io, stderr = io) do
            pushdisplay(TextDisplay(IOContext(io, KERET...)))
            try
                for ex in Meta.parseall(be; filename = "REPL[$(SORSZAM[])]").args
                    ex isa LineNumberNode && continue
                    ertek = task_local_storage(() -> Core.eval(Main, REPL.softscope(ex)), :SOURCE_PATH, nothing)  # az include a munkamappából olvas
                end
                Core.eval(Main, :(ans = $(QuoteNode(ertek))))
            catch e
                hiba = e
            finally
                popdisplay()
            end
            flush(stdout)
        end
        close(io)
        szoveg = read(fajl, String)
        if hiba !== nothing
            hiba isa LoadError && (hiba = hiba.error)
            return rstrip(szoveg * "ERROR: " * Base.invokelatest(sprint, showerror, hiba; context = IOContext(stdout, KERET...)))
        end
        (ertek === nothing || REPL.ends_with_semicolon(be)) && return rstrip(szoveg)
        return rstrip(szoveg * Base.invokelatest(sprint, show, MIME"text/plain"(), ertek; context = IOContext(stdout, KERET...)))
    end

    "A példamappa és a telepített Julia hosszú útja helyett rövid út áll a könyvben."
    rovid(s) = replace(s, contractuser(realpath(joinpath(@__DIR__, "..", "..", "06_PELDAK"))) => "~/peldak", contractuser(realpath(Sys.STDLIB)) => "~/julia/stdlib")

    "A teljes blokk újra, a valódi kimenettel."
    function ujra(blokk)
        R = String[]
        for (be, volt) in parok(blokk)
            L = rstrip.(split(rovid(futtat(be)), '\n'))
            while !isempty(volt) && isempty(volt[end])
                pop!(volt)
            end
            if !isempty(volt) && volt[end] == "⋮" && length(L) >= length(volt)
                L = [L[1:(length(volt) - 1)]; "⋮"]
            end
            ki = join(L, "\n")
            jel = startswith(be, "?") ? "help?> " * be[2:end] : "julia> " * replace(be, "\n" => "\n       ")
            push!(R, jel * (isempty(ki) ? "" : "\n" * ki))
        end
        return join(replace.(R, r"\n {7}\n" => "\n\n"), "\n\n")
    end

    "A világ kora munkamenetenként más szám, az összevetésnél nem számít."
    kortalan(s) = replace(s, r"(world age |world is )\d+" => s"\1…")

    function fejezet(nev, mod)
        ut = joinpath(SZOVEG, nev * ".md")
        s = read(ut, String)
        hibak = 0
        uj = replace(
            s, BLOKK => function (m)
                fajta, cim, blokk = match(BLOKK, m).captures
                fajta == "jlm" && mod != "mer" && return m
                jo = ujra(blokk)
                fajta == "jl" && mod == "mer" && return m
                if kortalan(jo) != kortalan(blokk) && mod == "ell"
                    hibak += 1
                    println("ELTÉRÉS: $nev | $cim\n--- a könyvben\n$blokk\n--- valójában\n$jo\n")
                end
                return "~~~$fajta|$cim\n$jo\n~~~"
            end
        )
        mod != "ell" && uj != s && write(ut, uj)
        println(nev, ": ", length(collect(eachmatch(BLOKK, s))), " blokk, ", hibak, " eltérés")
        return hibak
    end

    "Néhány fejezet példái saját környezetben futnak."
    const KORNYEZET = Dict("29" => "adatok", "30" => "egyenletek")
    kornyezet(n) = haskey(KORNYEZET, n) ? joinpath(@__DIR__, "..", "..", "06_PELDAK", KORNYEZET[n]) : Base.active_project()

    function fo(mod, nevek)
        if length(nevek) == 1
            cd(joinpath(@__DIR__, "..", "..", "06_PELDAK"))
            return fejezet(nevek[1], mod) > 0 ? 1 : 0
        end
        # több fejezet: mindegyik külön, friss munkamenetben
        return count(n -> !success(pipeline(`$(Base.julia_cmd()) --startup-file=no --project=$(kornyezet(n)) --threads=4,1 $(@__FILE__) $mod $n`; stdout, stderr)), nevek) > 0 ? 1 : 0
    end

end

exit(Proba.fo(ARGS[1], ARGS[2:end]))
