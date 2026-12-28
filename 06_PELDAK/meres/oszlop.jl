# Mátrix bejárása oszloponként és soronként.
#resz ketto
function oszloponként(A)
    s = 0.0
    for j in axes(A, 2), i in axes(A, 1)
        s += A[i, j]
    end
    return s
end

function soronként(A)
    s = 0.0
    for i in axes(A, 1), j in axes(A, 2)
        s += A[i, j]
    end
    return s
end
#vege
