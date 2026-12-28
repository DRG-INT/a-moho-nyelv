# Szám, amely a saját bizonytalanságát is viszi: érték ± hiba.
#resz tipus
struct Mért{T <: AbstractFloat} <: Number
    x::T  # érték
    h::T  # egyszeres szórás
end

const ± = Mért
Base.show(io::IO, m::Mért) = print(io, round(m.x; sigdigits = 6), " ± ", round(m.h; sigdigits = 2))
#vege

#resz szabalyok
# független hibák, elsőrendű közelítés: a hibák négyzete adódik össze
Base.:+(a::Mért, b::Mért) = Mért(a.x + b.x, hypot(a.h, b.h))
Base.:-(a::Mért, b::Mért) = Mért(a.x - b.x, hypot(a.h, b.h))
Base.:*(a::Mért, b::Mért) = Mért(a.x * b.x, hypot(a.h * b.x, a.x * b.h))
Base.:/(a::Mért, b::Mért) = Mért(a.x / b.x, hypot(a.h / b.x, a.x * b.h / b.x^2))
#vege

#resz eloleptetes
Mért{T}(x::Real) where {T} = Mért{T}(x, 0)
Base.promote_rule(::Type{Mért{T}}, ::Type{S}) where {T, S <: Real} = Mért{T}
#vege
