# A leghosszabb Collatz-sorozat a megadott határig: Julia.
#resz fuggvenyek
function lepesek(n)
    k = 0
    while n != 1
        n = iseven(n) ? n ÷ 2 : 3n + 1
        k += 1
    end
    return k
end

function leghosszabb(hatar)
    jo, rekord = 1, 0
    for n in 1:hatar
        k = lepesek(n)
        if k > rekord
            jo, rekord = n, k
        end
    end
    return jo, rekord
end
#vege

println(join(leghosszabb(parse(Int, ARGS[1])), " "))
