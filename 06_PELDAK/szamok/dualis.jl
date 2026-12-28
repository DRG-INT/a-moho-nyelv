# Duális szám: érték és derivált együtt utazik. ε*ε = 0, ezért a szorzás a szorzatszabály.
#resz dualis
struct Duális{T <: Real} <: Real
    x::T
    d::T
end
Duális{T}(x::Real) where {T} = Duális{T}(x, 0)  # állandó: nem változik

Base.:+(a::Duális, b::Duális) = Duális(a.x + b.x, a.d + b.d)
Base.:-(a::Duális, b::Duális) = Duális(a.x - b.x, a.d - b.d)
Base.:*(a::Duális, b::Duális) = Duális(a.x * b.x, a.d * b.x + a.x * b.d)
Base.:/(a::Duális, b::Duális) = Duális(a.x / b.x, (a.d * b.x - a.x * b.d) / b.x^2)
Base.promote_rule(::Type{Duális{T}}, ::Type{<:Real}) where {T} = Duális{T}

derivált(f, x) = f(Duális(float(x), 1.0)).d
#vege

#resz heron
"Négyzetgyök Hérón módszerével: egyetlen szó sincs benne deriváltról."
function hérón(a; lépés = 8)
    x = (a + 1) / 2
    for _ in 1:lépés
        x = (x + a / x) / 2
    end
    return x
end
#vege
