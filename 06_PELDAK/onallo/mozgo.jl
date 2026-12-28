# Közönséges megosztott könyvtár Julia-kódból. A hívónak nem kell Julia.
# juliac --output-lib libmozgo --compile-ccallable --trim=safe --bundle ki mozgo.jl
module Mozgo

#resz konyvtar
Base.@ccallable function mozgoatlag(be::Ptr{Cdouble}, ki::Ptr{Cdouble}, n::Csize_t, w::Csize_t)::Cvoid
    x, y = unsafe_wrap(Array, be, n), unsafe_wrap(Array, ki, n)
    s = 0.0
    for i in eachindex(x, y)
        s += x[i]
        i > w && (s -= x[i - w])
        y[i] = s / min(i, w)
    end
    return nothing
end
#vege

end
