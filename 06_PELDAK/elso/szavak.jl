# Szógyakoriság szótárral.
const VERS = """
Még nyílnak a völgyben a kerti virágok,
Még zöldel a nyárfa az ablak előtt,
De látod amottan a téli világot?
Már hó takará el a bérci tetőt."""

#resz szamol
function számol(szöveg)
    d = Dict{String, Int}()
    for szó in eachsplit(lowercase(szöveg), !isletter; keepempty = false)
        d[szó] = get!(d, szó, 0) + 1
    end
    return d
end
#vege
