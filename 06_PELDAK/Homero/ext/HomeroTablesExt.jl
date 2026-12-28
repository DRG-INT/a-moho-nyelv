# Betöltődik, ha a Homero és a Tables is jelen van. Utána a sorozatból bárki táblázatot csinálhat.

#resz bovites
module HomeroTablesExt

using Homero: Hofok, Sorozat, napok
using Tables: Tables

Tables.istable(::Type{<:Sorozat{<:Hofok}}) = true
Tables.columnaccess(::Type{<:Sorozat{<:Hofok}}) = true
Tables.columns(s::Sorozat{<:Hofok}) = (nap = napok(s), fok = [t.c for t in s])

end
#vege
