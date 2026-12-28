# A C-ben írt mozgóátlag Juliából. Futtatás: julia c.jl (egy C-fordító kell hozzá)
using Libdl

#resz epit
const KÖNYVTÁR = joinpath(mktempdir(), "libatlag." * Libdl.dlext)
run(`cc -O2 -shared -fPIC -o $KÖNYVTÁR $(joinpath(@__DIR__, "atlag.c"))`)

function mozgóátlag(x::Vector{Float64}, w)
    ki = similar(x)
    @ccall KÖNYVTÁR.mozgoatlag(x::Ptr{Float64}, ki::Ptr{Float64}, length(x)::Csize_t, w::Csize_t)::Cvoid
    return ki
end
#vege

#resz vissza
hasonlít(a, b) = Cint(cmp(a, b))

"A C `qsort` függvénye, amely Julia-függvénnyel hasonlít."
function rendez!(x::Vector{Float64})
    mutató = @cfunction(hasonlít, Cint, (Ref{Float64}, Ref{Float64}))
    @ccall qsort(x::Ptr{Float64}, length(x)::Csize_t, sizeof(Float64)::Csize_t, mutató::Ptr{Cvoid})::Cvoid
    return x
end
#vege

if abspath(PROGRAM_FILE) == @__FILE__
    println(mozgóátlag([1.0, 2, 3, 4, 5], 3))
    println(rendez!([3.0, -1, 2]))
end
