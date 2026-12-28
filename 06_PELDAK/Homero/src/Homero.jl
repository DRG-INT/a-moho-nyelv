"""
    Homero

Napi hőmérsékletek olvasása és elemzése. A példaadat Budapest napi középhőmérséklete 1870-től.

# Példa

```julia
using Homero, Dates
s = budapest()
s[Date(1956, 10, 23)]
```
"""
module Homero

using Dates: Dates, Date, Day, day, month, monthday, year
using PrecompileTools: @compile_workload, @setup_workload
using Printf: @sprintf
using Statistics: mean

export Hofok, Kulonbseg, °C, fok
export Sorozat, napok, olvas, budapest, Adathiba
export evi_kozep, normal, elteres, trend, Futam, hosegek, futamok
export csikok

include("fok.jl")
include("sorozat.jl")
include("olvas.jl")
include("elemzes.jl")
include("abra.jl")
include("parancs.jl")
include("elokeszit.jl")

end
