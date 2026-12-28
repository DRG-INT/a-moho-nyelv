function (@main)(args)
    nev = length(args) >= 1 ? args[1] : "világ"
    hanyszor = length(args) >= 2 ? parse(Int, args[2]) : 1
    for _ in 1:hanyszor
        println("Szia, $(nev)!")
    end
    return 0
end
