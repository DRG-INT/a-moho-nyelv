# Két külön típus: a hőmérséklet egy pont a skálán, a különbség egy távolság.

#resz tipusok
"Hőmérséklet Celsius-fokban."
struct Hofok{T <: Real}
    c::T
end

"Két hőmérséklet különbsége."
struct Kulonbseg{T <: Real}
    k::T
end
#vege

#resz egysegek
struct CelsiusJel end
struct FokJel end

"Hőmérséklet írása: `21.5°C`."
const °C = CelsiusJel()

"Különbség írása: `2.5fok`."
const fok = FokJel()

Base.:*(x::Real, ::CelsiusJel) = Hofok(x)
Base.:*(x::Real, ::FokJel) = Kulonbseg(x)
#vege

#resz muveletek
Base.:-(a::Hofok, b::Hofok) = Kulonbseg(a.c - b.c)
Base.:+(a::Hofok, b::Kulonbseg) = Hofok(a.c + b.k)
Base.:+(a::Kulonbseg, b::Hofok) = b + a
Base.:-(a::Hofok, b::Kulonbseg) = Hofok(a.c - b.k)

Base.:+(a::Kulonbseg, b::Kulonbseg) = Kulonbseg(a.k + b.k)
Base.:-(a::Kulonbseg, b::Kulonbseg) = Kulonbseg(a.k - b.k)
Base.:-(a::Kulonbseg) = Kulonbseg(-a.k)
Base.:*(x::Real, d::Kulonbseg) = Kulonbseg(x * d.k)
Base.:*(d::Kulonbseg, x::Real) = x * d
Base.:/(d::Kulonbseg, x::Real) = Kulonbseg(d.k / x)
Base.:/(a::Kulonbseg, b::Kulonbseg) = a.k / b.k
#vege

#resz rendezes
Base.isless(a::Hofok, b::Hofok) = isless(a.c, b.c)
Base.isless(a::Kulonbseg, b::Kulonbseg) = isless(a.k, b.k)
Base.zero(::Type{Kulonbseg{T}}) where {T} = Kulonbseg(zero(T))
Base.zero(d::Kulonbseg) = zero(typeof(d))
#vege

Base.isapprox(a::Hofok, b::Hofok; kw...) = isapprox(a.c, b.c; kw...)
Base.isapprox(a::Kulonbseg, b::Kulonbseg; kw...) = isapprox(a.k, b.k; kw...)

# a pontszerű művelet (.+, .-) egy értéknek tekinti őket
Base.broadcastable(x::Union{Hofok, Kulonbseg}) = Ref(x)

#resz kiiras
Base.show(io::IO, t::Hofok) = print(io, t.c, "°C")
Base.show(io::IO, d::Kulonbseg) = print(io, d.k, "fok")
#vege

"Hőmérsékletek átlaga: a pontokat nem lehet összeadni, a nulla foktól mért távolságukat igen."
kozep(L) = Hofok(mean(t -> t.c, L))
