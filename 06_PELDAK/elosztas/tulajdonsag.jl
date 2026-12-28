# Elosztás tulajdonság szerint, nem családfa szerint.
#resz jel
struct VanBelseje end
struct NincsBelseje end

belseje(::Type{<:Alakzat}) = VanBelseje()
belseje(::Type{Pont}) = NincsBelseje()

festék(a::Alakzat) = festék(belseje(typeof(a)), a)
festék(::VanBelseje, a) = "$(round(terület(a) / 8; digits = 2)) liter"
festék(::NincsBelseje, a) = "nincs mit festeni"
#vege
