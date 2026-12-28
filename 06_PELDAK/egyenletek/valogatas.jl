# Hány vágány kell a kocsicsoportoknak, ha egy csoport nem vágható ketté?
using HiGHS, JuMP

#resz moho
"Mohó módszer: minden csoport az első olyan vágányra megy, ahová még befér."
function mohó(hossz, hely)
    vágány, szabad = Int[], Int[]
    for h in hossz
        j = findfirst(>=(h), szabad)
        if j === nothing
            push!(szabad, hely)
            j = length(szabad)
        end
        szabad[j] -= h
        push!(vágány, j)
    end
    return vágány
end
#vege

#resz jump
function legkevesebb(hossz, hely; k = maximum(mohó(hossz, hely)))
    m = Model(HiGHS.Optimizer)
    set_silent(m)
    n = length(hossz)
    @variable(m, x[1:n, 1:k], Bin)                 # az i-edik csoport a j-edik vágányon áll
    @variable(m, y[1:k], Bin)                      # kell-e a j-edik vágány
    @constraint(m, [i in 1:n], sum(x[i, :]) == 1)
    @constraint(m, [j in 1:k], sum(hossz .* x[:, j]) <= hely * y[j])
    @objective(m, Min, sum(y))
    optimize!(m)
    assert_is_solved_and_feasible(m)
    return [findfirst(j -> value(x[i, j]) > 0.5, 1:k) for i in 1:n]
end
#vege
