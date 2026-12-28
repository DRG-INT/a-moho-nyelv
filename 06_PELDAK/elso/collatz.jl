# Bejárható Collatz-sorozat.
#resz bejar
struct Collatz
    n::Int
end

Base.iterate(c::Collatz) = c.n, c.n
Base.iterate(::Collatz, n) = n == 1 ? nothing : (k = iseven(n) ? n ÷ 2 : 3n + 1; (k, k))
Base.IteratorSize(::Type{Collatz}) = Base.SizeUnknown()
Base.eltype(::Type{Collatz}) = Int
#vege
