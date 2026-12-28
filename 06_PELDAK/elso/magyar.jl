# Rendezés a magyar ábécé szerint. Az a és az á egy betűnek számít, csak döntetlennél különböznek; a cs, gy, sz külön betű.
#resz abece
const ÁBÉCÉ = split("a b c cs d dz dzs e f g gy h i j k l ly m n ny o ö p q r s sz t ty u ü v w x y z zs")
const HELY = Dict(b => i for (i, b) in enumerate(ÁBÉCÉ))
const RÖVID = Dict('á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ő' => 'ö', 'ú' => 'u', 'ű' => 'ü')

"Rendezési kulcs: előbb a betűk helye az ábécében, döntetlennél maga a szó."
function kulcs(szó)
    s = map(c -> get(RÖVID, c, c), lowercase(szó))
    betűk = [m.match for m in eachmatch(r"dzs|cs|dz|gy|ly|ny|sz|ty|zs|.", s)]
    return [get(HELY, b, 0) for b in betűk], szó
end
#vege
