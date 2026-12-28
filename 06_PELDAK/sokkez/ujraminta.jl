# A trend bizonytalansága: tízezer lehetséges múlt, darabokból összerakva.
using Homero, Random, Statistics

#resz minta
"Egy lehetséges múlt: az egyeneshez `b` évnyi egybefüggő maradékok kerülnek, véletlen helyről."
function múlt!(y, rng, egyenes, maradék, b)
    n = length(maradék)
    for i in 1:b:n
        k = rand(rng, 1:(n - b + 1))
        for j in 0:min(b - 1, n - i)
            y[i + j] = egyenes[i + j] + maradék[k + j]
        end
    end
    return y
end

meredekség(x, y) = trend(x, y)[2]
#vege

#resz egyszalon
function próbák(x, y, N; b = 5)
    a, m = trend(x, y)
    egyenes = a .+ m .* x
    maradék = y .- egyenes
    ki, puffer = zeros(N), similar(y)
    for k in 1:N
        rng = Xoshiro(k)  # minden próbának saját, sorszámozott véletlene van
        ki[k] = meredekség(x, múlt!(puffer, rng, egyenes, maradék, b))
    end
    return ki
end
#vege

#resz tobbszalon
function próbák_szálon(x, y, N; b = 5, darab = 4 * Threads.nthreads())
    a, m = trend(x, y)
    egyenes = a .+ m .* x
    maradék = y .- egyenes
    ki = zeros(N)
    @sync for adag in Iterators.partition(1:N, cld(N, darab))
        Threads.@spawn begin
            puffer = similar(y)  # feladatonként egy, nem szálanként
            for k in adag
                ki[k] = meredekség(x, múlt!(puffer, Xoshiro(k), egyenes, maradék, b))
            end
        end
    end
    return ki
end
#vege

#resz pazarlo
"Ugyanez, de minden próba új tömböket foglal."
function próbák_pazarló(x, y, N; b = 5)
    a, m = trend(x, y)
    egyenes = a .+ m .* x
    maradék = y .- egyenes
    ki = zeros(N)
    Threads.@threads for k in 1:N
        új = múlt!(similar(y), Xoshiro(k), egyenes, maradék, b)
        ki[k] = meredekség(copy(x), új .+ 0 .* új)
    end
    return ki
end
#vege
