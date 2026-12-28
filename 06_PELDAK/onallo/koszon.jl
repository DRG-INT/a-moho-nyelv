# A legkisebb önálló program. Fordítás: juliac --output-exe koszon --trim=safe --bundle ki koszon.jl
function (@main)(args)
    név = isempty(args) ? "világ" : args[1]
    println(Core.stdout, "Szia, ", név, "!")
    return 0
end
