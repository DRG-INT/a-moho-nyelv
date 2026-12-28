# Összegzés és társai: mikor számol a processzor egyszerre többel?
#resz osszeg
function összeg(v)
    s = zero(eltype(v))
    for x in v
        s += x
    end
    return s
end

function összeg_simd(v)
    s = zero(eltype(v))
    @simd for x in v
        s += x
    end
    return s
end
#vege

#resz skalar
function skalár(a, b)
    s = 0.0
    for i in eachindex(a, b)  # egyszer ellenőrzi, hogy egyforma hosszúak
        s += a[i] * b[i]
    end
    return s
end

function skalár_gyors(a, b)
    s = 0.0
    @simd for i in eachindex(a, b)
        s = muladd(a[i], b[i], s)
    end
    return s
end
#vege

#resz szorzas
function szoroz!(C, A, B)
    fill!(C, 0)
    for j in axes(B, 2), k in axes(A, 2), i in axes(A, 1)
        C[i, j] += A[i, k] * B[k, j]
    end
    return C
end
#vege
