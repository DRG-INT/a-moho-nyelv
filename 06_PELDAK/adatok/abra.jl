# Négy város tízéves átlaga egy ábrán, a Plots csomaggal. A Plots nem része ennek a környezetnek: ] add Plots
include("varosok.jl")
using Plots

#resz abra
simít(x; w = 10) = [mean(@view x[(i - w + 1):i]) for i in w:length(x)]

ábra = plot(; ylabel = "tízéves átlag, °C", guidefontsize = 9, legend = false, xlims = (1879, 2054), xticks = 1880:20:2020)
színek = ["#941a45", "#e0a62f", "#2f9468", "#3a5db0"]
for (g, szín) in zip(groupby(évek, :város), színek)
    y = simít(g.közép)
    plot!(ábra, g.év[10:end], y; color = szín, linewidth = 2)
    annotate!(ábra, 2027, y[end], text(g.város[1], 8, :left))
end
savefig(ábra, "varosok.svg")
#vege
