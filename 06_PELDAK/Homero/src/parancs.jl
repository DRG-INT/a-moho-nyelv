# A parancssori program: homero 1956-10-23

#resz parancs
"Egy nap hőmérséklete és eltérése a sokévi átlagtól, egy sorban."
sor(s, d, n) = string(d, "  ", s[d], "  ", @sprintf("%+.1f", elteres(s, d, n).k), " fok az 1991–2020-as átlaghoz képest")

"A parancs maga. A választ a `ki`, a panaszt a `baj` csatornára írja, és a kilépési kódot adja vissza."
function futtat(ki::IO, baj::IO, args, s)
    d = length(args) == 1 ? tryparse(Date, args[1]) : nothing
    if d === nothing
        println(baj, "használat: homero ÉÉÉÉ-HH-NN")
        return 2
    elseif d ∉ napok(s)
        println(baj, "erről a napról nincs adat; az első ", first(napok(s)), ", az utolsó ", last(napok(s)))
        return 1
    end
    println(ki, sor(s, d, normal(s, 1991:2020)))
    return 0
end

(@main)(args) = futtat(stdout, stderr, args, budapest())
#vege
