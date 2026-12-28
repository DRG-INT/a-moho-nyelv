#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "A mohó nyelv", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[A mohó nyelv])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 60pt, weight: 800)[A mohó\ #text(fill: bor)[nyelv]]))
#v(8mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 18pt, hyphenate: false, style: "italic")[Könyv a Julia programnyelvről]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, zold, [biztos]), (1, okker, [valószínű]), (2, bor, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 35 fejezet #h(4mm) 199 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*A mohó nyelv* \ Könyv a Julia programnyelvről

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok és a számítógépes jelenetek: © Lizicska Péter Pál, 2026

Független kiadvány. Nem a Julia-projekt, a NumFOCUS vagy a JuliaHub kiadványa, nem az ő megbízásukból készült, és nem ők hagyták jóvá. A terméknevek a jogosultjaik védjegyei lehetnek; a szöveg csak megnevezésre használja őket.

A könyvben álló programok az MIT-licenc feltételeivel szabadon felhasználhatók. Szavatosság nélkül, úgy, ahogy vannak. A parancssori példák kimenete valódi, a Julia 1.13.5 írta ki.

A meteorológiai adatok forrása: Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. Az ábrák adatainak forrása a képjegyzék végén áll.

A verziószámok, mérések és hibajegyek 2026. decemberi állapotukban szerepelnek.

Betűtípus: Konyv Serif, a Source Serif 4 (Adobe) átnevezett metszete, valamint Recursive Sans és Recursive Mono (Arrow Type). Mind SIL Open Font License.

A belső címképen: játék rendező pályaudvar, számítógépes jelenet.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(font: sans, size: 25pt, weight: 800)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: bor, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: zold)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Alapok])
#s("fej-1", [1], [Miért mohó?])
#s("fej-2", [2], [Négy ember és egy levél])
#s("fej-3", [3], [Az első nap])
#s("fej-4", [4], [Számok])
#s("fej-5", [5], [Nevek, ciklusok, hatókörök])
#s("fej-6", [6], [Szöveg])
#s("fej-7", [7], [Tömbök])
#s("fej-8", [8], [Szótárak és bejárók])
#r("resz-2", [Második rész], [Az elosztó])
#s("fej-9", [9], [Függvények és metódusok])
#s("fej-10", [10], [A típusok fája])
#s("fej-11", [11], [Többszörös elosztás])
#s("fej-12", [12], [Saját típusok])
#s("fej-13", [13], [Szerződések, papír nélkül])
#s("fej-14", [14], [Makrók])
#r("resz-3", [Harmadik rész], [A motor])
#s("fej-15", [15], [Forrásból gépi kód])
#s("fej-16", [16], [Az első hívás ára])
#s("fej-17", [17], [Típusstabilitás])
#s("fej-18", [18], [Memória])
#s("fej-19", [19], [Mérni, nem hinni])
#s("fej-20", [20], [A processzor mélye])
#r("resz-4", [Negyedik rész], [Sok kéz])
#s("fej-21", [21], [Feladatok és szálak])
#s("fej-22", [22], [Folyamatok és gépek])
#s("fej-23", [23], [A grafikus kártya])
#r("resz-5", [Ötödik rész], [A műhely])
#s("fej-24", [24], [Csomagok és környezetek])
#s("fej-25", [25], [Saját csomag])
#s("fej-26", [26], [Hibák])
#s("fej-27", [27], [Hidak])
#s("fej-28", [28], [Önálló program])
#r("resz-6", [Hatodik rész], [A munka])
#s("fej-29", [29], [Táblázat és ábra])
#s("fej-30", [30], [Egyenletek])
#s("fej-31", [31], [Esély és tanulás])
#s("fej-32", [32], [Ki használja, és mire])
#r("resz-7", [Hetedik rész], [Mérleg])
#s("fej-33", [33], [Helyes-⁠e?])
#s("fej-34", [34], [Mikor ne válaszd])
#s("fej-35", [35], [Hová tart])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: zold)[Függelék])
#s("fug-A", [A], [Puskalap])
#s("fug-B", [B], [Átállás])
#s("fug-C", [C], [Hibaüzenetek])
#s("fug-D", [D], [Szójegyzék])
#s("fug-E", [E], [Mérések és a gép])
#s("fug-F", [F], [Feladatok])
#s("fug-G", [G], [Tételek jegyzéke])
#s("fug-H", [H], [Források])
#s("fug-I", [I], [Képjegyzék])
#s("fug-J", [J], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
A borítón játék pályaudvar áll. A mozdony kis dombra tolja a kocsikat, onnan maguktól gurulnak tovább, és váltók terelik őket a párhuzamos vágányok egyikére. A dombnak egyetlen neve van, vágányból sok van, és mindig a kocsi rakománya dönti el, melyikre jut. Így dolgozik a Julia. Egy függvénynek egy neve van és sok vágánya, a váltót pedig az argumentumok típusa állítja.

Erről a váltóról szól a könyv. Aki érti, annak a nyelv többi része összeáll körülötte: miért gyors, miért lassú az első hívás, miért illeszkednek egymáshoz olyan csomagok, amelyeknek a szerzői sosem beszéltek egymással, és miért lesz ebből néha olyan hiba, amelyet senki sem követett el külön.

Annak készült, aki írt már programot, bármilyen nyelven. Annak, aki Pythonban, R-ben vagy MATLAB-ban számol, és unja, hogy a gyors rész mindig máshol van. Annak is, aki már Juliázik, működnek a programjai, de nem tudja, miért olyan gyorsak vagy olyan lassúak, amilyenek. Matematikából a középiskola elég; ahol több kell, ott a szöveg elmondja.

Hét részből áll. Az első az alapokat adja. A második a váltó: függvények, típusok, elosztás. A harmadik a motor, vagyis az út a forrásszövegtől a gépi kódig. A negyedik a párhuzamos munka, az ötödik a műhely csomagokkal, próbákkal, önálló programmal. A hatodikban a nyelv dolgozik: adat, ábra, egyenlet, statisztika. A hetedik mérleget készít, és nem hallgat a hibákról. A függelékben puskalap, átállási táblázatok, hibaüzenetek, szójegyzék és feladatok vannak.

== Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit a forráskód, a hivatalos leírás vagy megismételhető próba igazol.

#strong[Valószínű], amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

#strong[Nyitott], amiről vita van, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak. A számozott tételek a függelékben egy helyen is megvannak.

== A példák

A zöld csíkkal jelölt keretek a Julia parancssorából valók. A #kod("julia>") jel után az áll, amit te írsz, alatta az, amit a gép válaszol. Egyetlen kimenetet sem kézzel gépeltünk: egy program fejezetenként újra lefuttatta az összes bemenetet a Julia 1.13.5 változatával, és összevetette a nyomtatott válasszal. Ahol a hosszú válasz végét levágtuk, ott magában álló #kod("⋮") jelzi, a mappák hosszú útját pedig rövidítettük. A képernyős változatból a teljes keret bemásolható, a parancssor eldobja belőle a #kod("julia>") jeleket és a régi válaszokat.

A szürke keretek fájlokból valók, a fájl neve fölöttük áll. A legtöbb egyetlen kis csomagé, a #emph[Homeróé]. Ez Budapest napi középhőmérsékletét olvassa és elemzi 1870-⁠től 2025-⁠ig, a HungaroMet nyilvános adataiból. A könyv végére lesz benne saját mértékegység, nappal címezhető adatsor, párhuzamos számítás, ábra és önálló program. A teljes forrása a könyv példamappájában van. Ami benne magyarul van elnevezve, az a miénk; ami angolul, az a nyelvé.

== A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026. december 28. A sebesség mindig több futás középértéke. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, és azt sem, hogy a nyelv készítői jóváhagyták. Kilenc szabály köti a szöveget, és ugyanez a kilenc ajánlható annak, aki Juliában dolgozik.

#strong[1\. szabály. A típus váltó, nem kapuőr.] A függvény fejébe azért írj típust, hogy a hívás jó helyre jusson, ne azért, hogy gyorsabb legyen. Gyorsabb nem lesz tőle.

#strong[2\. szabály. Ami gyors legyen, az függvényben legyen.] A fordító függvényeket fordít. A fájl aljára szórt sorokkal nem tud mit kezdeni.

#strong[3\. szabály. A válasz típusa az argumentumok típusából derüljön ki.] Ha az értékük is kell hozzá, a gép futás közben találgat.

#strong[4\. szabály. Idegen függvényt idegen típusra ne bővíts.] A sajátodat bármire, az idegent a saját típusodra. A kettő közül legalább az egyik a tiéd legyen.

#strong[5\. szabály. A másolás is munka.] Minden új tömb idő és hulladék. Előbb nézd meg, hány készül, aztán gyorsíts.

#strong[6\. szabály. Amit nem mértél meg, azt ne állítsd.] Az első hívás mást mér, mint a második, és a gép ügyesebben tüntet el fölösleges munkát, mint gondolnád.

#strong[7\. szabály. Az általános kódot általánosan próbáld ki.] Ha bármilyen tömböt elfogad, kapjon olyat is, amelynek az első sorszáma nem egy.

#strong[8\. szabály. A környezet a program része.] Két fájl írja le, melyik csomag melyik változatával futott. Nélkülük az eredmény nem ismételhető meg.

#strong[9\. szabály. Írd le, mitől változna meg a döntésed.] A nyelv évente kap új kiadást. Egy indok nélkül maradt döntésből két év múlva babona lesz.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Alapok], 1, zold, ((1, [Miért mohó?]), (2, [Négy ember és egy levél]), (3, [Az első nap]), (4, [Számok]), (5, [Nevek, ciklusok, hatókörök]), (6, [Szöveg]), (7, [Tömbök]), (8, [Szótárak és bejárók]),))

#fejezet(1, "Miért mohó?", [2012 Valentin-napján négy ember mindent egyszerre kért egy programnyelvtől. Ez a fejezet megméri, mennyit kaptak meg belőle.], c: zold)
„Röviden: mert mohók vagyunk.” Ezzel a mondattal lépett a Julia 2012. február 14-⁠én a világ elé~#hiv(7). A négy szerző a C sebességét kérte a Ruby lazaságával, a Lisp makróit a MATLAB jelölésével, a statisztikához az R, a szöveghez a Perl, minden máshoz a Python kényelmét. Zárójelben még hozzátették: említettük már, hogy olyan gyors legyen, mint a C?

A kívánságlista mögött hétköznapi bosszúság állt. A tudományos számítás két nyelven folyt. Kitalálni valamit Pythonban, R-ben vagy MATLAB-ban volt jó, éles méretben lefuttatni C-ben vagy Fortranban. Aki az egyiket írta, sokszor nem tudta a másikat, és a két változat között elveszett az idő, néha az eredmény is. Ez a két nyelv problémája, és a Julia erre született.

#kep("/03_KEPEK_RENDEREK/fotok/palyaudvar.jpg", 126mm, "1.1", [A Proviso rendező pályaudvar Chicago mellett, 1942 decemberében. A dombról leguruló kocsikat váltók terelik a helyükre, és a váltót mindig a kocsi úti célja állítja.], vag: 81.0mm)

== Egy feladat, három nyelv

A méréshez olyan feladat kell, amelyen nem segít könyvtár, csak ciklus van benne és egész számok. Ilyen a Collatz-játék. Végy egy számot. Ha páros, felezd meg, ha páratlan, szorozd hárommal, és adj hozzá egyet. Ismételd, amíg egyhez nem érsz. Melyik szám tartja magát a legtovább egymillió alatt?

#kodlap([A feladat Juliában.], [Típus sehol, a #kod("÷") egész osztás, a #kod("3n") szorzás.], "meres/ketnyelv/collatz.jl", false, ((0, (("k", "function "), ("", "lepesek(n)"), )), (4, (("", "    k = "), ("n", "0"), )), (4, (("k", "    while "), ("", "n != "), ("n", "1"), )), (8, (("", "        n = iseven(n) ? n ÷ "), ("n", "2 "), ("", ": "), ("n", "3"), ("", "n + "), ("n", "1"), )), (8, (("", "        k += "), ("n", "1"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "k"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "leghosszabb(hatar)"), )), (4, (("", "    jo, rekord = "), ("n", "1"), ("", ", "), ("n", "0"), )), (4, (("k", "    for "), ("", "n "), ("k", "in "), ("n", "1"), ("", ":hatar"), )), (8, (("", "        k = lepesek(n)"), )), (8, (("k", "        if "), ("", "k > rekord"), )), (12, (("", "            jo, rekord = n, k"), )), (8, (("k", "        end"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "jo, rekord"), )), (0, (("k", "end"), )),))

A válasz 837 799, amely 524 lépés után ér az egyhez. A Python-változat szinte szó szerint ugyanez, a C-változat is, csak ott minden névnek típusa van. Mindhárom ugyanazt számolja, 131 millió lépést, egyetlen magon.

#kep("/02_ILLUSZTRACIOK/ketnyelv.svg", 126.0mm, "1.2", [Az egész program futása, az indulástól a kiírásig. A Julia oszlopának első két szakasza egyszeri költség, az üzemeltetésé és a fordításé.])

A teljes programot mérve a C 136 ezredmásodperc, a Julia 252, a Python 8351. A Julia tehát harmincháromszor gyorsabb a Pythonnál, és közel kétszer lassabb a C-nél. A második szám azonban félrevezető. A Julia idejéből nyolcvan ezredmásodperc az indulás, nagyjából negyven a fordítás, és csak 128 a számolás. Magát a ciklust ugyanolyan gyorsan járja végig, mint a C.

Tízszer nagyobb feladatnál a különbség el is tűnik: 1,52 másodperc a C, 1,64 a Julia. Aki egy pillanatig tartó programot indít naponta ezerszer, az az indulást fizeti meg. Aki órákig számol, az nem veszi észre.

#doboz([Igazságos ez a Pythonnal?], [Részben. Aki Pythonban sokat számol, nem ciklust ír, hanem NumPyt hív, amelynek a belseje C. Ha a feladat ráhúzható a kész műveletekre, a Python is gyors. A Collatz-játék nem húzható rá, mert minden szám más lépésszámig fut. Éppen az ilyen feladatoknál kezdődik a második nyelv.])

== Hogyan lehet egyszerre laza és gyors

A Python értelmező: minden sornál megnézi, mi az #kod("n"), létezik-⁠e hozzá osztás, és hol. A C fordító: előre tudja, hogy az #kod("n") hatvannégy bites egész, mert megírtad neki. A Julia a kettő között áll. Megvárja az első hívást, megnézi, milyen típusú értéket kapott, és pontosan ahhoz a típushoz fordít gépi kódot. A #kod("leghosszabb(1000000)") hívásnál egész számot lát, tehát egész számokhoz való ciklust gyárt, és azt futtatja, most és minden későbbi hívásnál.

Ha ugyanezt a függvényt egyszer #kod("1000000.0") értékkel hívod meg, készül belőle egy második változat, tört számokhoz. Erről a forrásszöveg nem tud, és neked sem kell. Innen jön a nyelv két legfontosabb tulajdonsága. Az egyik, hogy az általánosan megírt kód is gyors lehet. A másik, hogy az első hívás mindig drágább.

== A számla

Semmi sincs ingyen, és a könyv nem fogja elhallgatni az árat.

#tabla([Amit kapsz, és amit fizetsz érte], ([kapod], [fizeted],), (([gyors ciklus, típusok kiírása nélkül], [az első hívás fordít, és ez érezhető (16. fejezet)],), ([egy nyelv az ötlettől az éles futásig], [kisebb közönség és kevesebb kész csomag, mint a Pythonnál (34. fejezet)],), ([idegen csomagok, amelyek együtt is működnek], [senki sem próbált ki minden párosítást (33. fejezet)],), ([parancssor, amelyben azonnal látod az eredményt], [egy üres program is 181 megabájt memóriát kér],), ([minden forrás olvasható, jórészt Juliában], [önálló, kicsi programot készíteni még mindig külön munka (28. fejezet)],),), (53.71, 72.29,), egyben: true)

A közösség maga is így látja. A 2025-⁠ös felmérés 721 válaszadójának nagyjából 85 százaléka a sebességet szereti a legjobban, a leggyakoribb panasz pedig a lassú fordítás és az önálló program hiánya~#hiv(28).

#place.flush()
#biz((("1.1", [A Julia hívásonként és típusonként fordít gépi kódot, a forrásban nem kell hozzá típust kiírni.]), ("1.2", [Egyetlen magon, egész számokkal írt ciklusban ugyanolyan gyors, mint az optimalizált C.]), ("1.3", [Az indulás és az első fordítás ezen a gépen együtt nagyjából százhúsz ezredmásodperc.]),), (("1.4", [A két nyelv problémája ma kisebb, mint 2012-⁠ben, mert a Pythonnak is vannak fordító kiegészítői.]), ("1.5", [A Julia előnye ott a legnagyobb, ahol a számítás nem húzható rá kész könyvtári műveletekre.]),), (("1.6", [Mennyit ér egy csapatnak, ha a kutató és a fejlesztő ugyanazt a kódot olvassa? Erre sok történet van, de ellenőrzött összehasonlítás alig.]),))

#place.flush()
#fejezet(2, "Négy ember és egy levél", [Egy panaszos levélből nyelv lett. Kilenc évig tartott, amíg ki merték írni rá, hogy 1.0.], c: zold)
2009 nyarán Stefan Karpinskinek elege lett. Számításait MATLAB-ban, C-ben és R-ben írta, és minden feladatnál nyelvet kellett váltania. Panaszát megírta barátjának, Viral Shahnak, akit a Santa Barbara-i egyetemről ismert. Shah korábban Alan Edelman cégénél dolgozott együtt Jeff Bezansonnal, aki kedvtelésből írt programnyelveket. Egyetlen levélváltás után belevágtak, augusztusban megszületett az első sor kód~#hiv(47).

A négy ember szerencsésen egészítette ki egymást. Bezanson értett a fordítókhoz, Shah a párhuzamos számításhoz, Edelman a numerikus matematika neves tanára az MIT-n, Karpinski pedig hajtotta az egészet. Az első kód újrahasznosított volt: a szintaxist Bezanson saját Lispje, a FemtoLisp olvasta, és a köröcskékből rajzolt indulókép is egy korábbi hobbinyelvéből maradt meg~#hiv(47).

#kep("/03_KEPEK_RENDEREK/fotok/mit.jpg", 126mm, "2.1", [A Stata Center az MIT-n, Frank Gehry épülete 2004-⁠ből. Itt dolgozik a számítástudományi laboratórium, amelynek Edelman csoportja, a Julia Lab is tagja.], vag: 81.0mm)

== A vita, amely eldöntött mindent

Bezanson javasolta, hogy a függvények minden argumentumuk típusa szerint válasszanak változatot. Ez a többszörös elosztás. Karpinski olvasott már róla, de számítási nyelvben sosem gondolt rá, Shah óvatos volt. Az elképzelés harminc évvel korábbi: 1986-⁠ban írták le a CommonLoops nyelvhez~#hiv(9), ugyanabban az évben mutatta meg Daniel Ingalls, hogyan utánozható két egymás utáni hívással~#hiv(21), és az Apple Dylan nyelve is erre épült. Egyikből sem lett széles körben használt nyelv.

Az ötletet a legunalmasabb feladat mentette meg: mi történjen, ha egész számhoz törtet adnak? A legtöbb nyelvben ezt a leírás hosszú táblázata rögzíti, amelyhez a felhasználó nem férhet hozzá. A négyek hónapokig küzdöttek vele, míg rájöttek, hogy nem kell táblázat. A szabályok lehetnek közönséges függvények, az elosztó pedig kiválasztja közülük a jót~#hiv(47). Így lett a Juliában az összeadás is olyan függvény, amelyet bárki bővíthet.

#doboz([Miért Julia?], [Nincs jó oka. Karpinski 2012-⁠ben azt mondta, hogy egyszerűen szép névnek tűnt~#hiv(52). Emberről nem nevezték el, rövidítésnek sem rövidítés.])

== Valentin-nap, 2012

A bemutatkozó bejegyzést az első napokban nagyjából kétszázezren olvasták. Addig hobbi volt, onnantól terhelés alatt álló nyílt forrású projekt, év végére közel száz közreműködővel~#hiv(47). A bejegyzésnek van egy lábjegyzete, amelyet kevesen vesznek észre. Eredetileg 1.0-⁠s kiadást ígértek benne, aztán kijavították, mert az, mint írják, egy kicsit túl mohó volt~#hiv(7).

Az 1.0 végül 2018. augusztus 8-⁠án jelent meg, a londoni JuliaCon közönsége együtt nyomta meg a gombot. A lényege egy ígéret: ami az 1.0-⁠n működik, az a későbbi 1-⁠essel kezdődő kiadásokon is működni fog~#hiv(23). Ez az ígéret nyolc éve áll, és ezért nem járja a nyelv azt az utat, amelyet a Python a hármas változattal.

#kep("/02_ILLUSZTRACIOK/idovonal.svg", 126.0mm, "2.2", [Tizenöt év a kiadások dátumaival. Az 1.10 az éppen hosszan támogatott változat, 1.13 a mostani.])

#tabla([Amit az egyes kiadások hoztak], ([kiadás], [mikor], [a legfontosabb újdonság],), (([1\.0], [2018\. augusztus], [ígéret a változatlan nyelvre, új csomagkezelő],), ([1\.3], [2019\. november], [egymásba ágyazható szálak],), ([1\.6], [2021\. március], [párhuzamos előfordítás],), ([1\.7], [2021\. november], [új, szálanként független véletlengenerátor],), ([1\.9], [2023\. május], [a lefordított gépi kód megmarad a lemezen],), ([1\.10], [2023\. december], [Juliában írt szintaktikai elemző, hosszan támogatott kiadás],), ([1\.11], [2024\. október], [#kod("public") kulcsszó, #kod("Memory") típus, #kod("@main") belépési pont],), ([1\.12], [2025\. október], [kis önálló programok, újradefiniálható struktúrák],), ([1\.13], [2026\. szeptember], [gyorsabb indulás és előfordítás, színezett parancssor],),), (15.20, 32.02, 78.80,), egyben: true)

Az 1.9 külön említést érdemel. Addig a csomagok betöltésekor a gépi kód nagy része minden indításnál újra elkészült, és egy ábra megrajzolására percekig is várni lehetett. Azóta a kész gépi kód a lemezen marad~#hiv(49). A nyelvről szóló régi panaszok jelentős része ennél a kiadásnál régebbi, ezért minden bírálatnál érdemes megnézni a dátumot.

== Ki dönt?

A Juliának nincs gazdája, és nincs élethossziglani diktátora sem. Nagyjából negyven embernek van joga változtatást beengedni, a vitás kérdéseket rendszeres megbeszélésen viszik előbbre. Egy héttagú testület csak a közösségen belüli panaszokkal foglalkozik, műszaki ügyben nem dönt. Az adományokat a NumFOCUS alapítvány kezeli~#hiv(27). A tár 1743 közreműködőt tart számon.

A szerzők 2015-⁠ben céget is alapítottak, ez a mai JuliaHub. Szolgáltatást és modellező programot árul, a nyelv tíz legszorgalmasabb közreműködőjének fele nála dolgozik, formális beleszólása viszont nincs~#hiv(27). Hogy a valóságban mekkora a súlya, azt nehéz megítélni. A kockázat látható: ha a cég bajba kerülne, több ember állását vesztené, aki ma a fordítót írja.

#tabla([A négy szerző és amit hozott], ([ki], [honnan jött], [mit adott],), (([Jeff Bezanson], [Interactive Supercomputing, majd az MIT doktorandusza], [a fordító, a típusrendszer és a többszörös elosztás ötlete],), ([Stefan Karpinski], [UC Santa Barbara, Etsy], [a levél, a lendület, a szövegkezelés],), ([Viral B. Shah], [UC Santa Barbara, Interactive Supercomputing], [párhuzamos számítás és lineáris algebra],), ([Alan Edelman], [az MIT alkalmazott matematika tanára], [kutatócsoport, a numerikus gondolkodás],),), (21.37, 50.62, 54.01,), egyben: true)

2019-⁠ben Bezanson, Karpinski és Shah megkapta a négyévente kiosztott James H. Wilkinson-díjat, a numerikus programok legnevesebb elismerését~#hiv(52). A nyelvről szóló alapcikk két évvel korábban jelent meg a SIAM Review-ban, a címe #emph[Julia: a numerikus számítás friss szemmel]~#hiv(6).

#place.flush()
#biz((("2.1", [A nyelv 2009-⁠ben indult, 2012. február 14-⁠én lett nyilvános, 1.0-⁠s változata 2018. augusztus 8-⁠án jelent meg.]), ("2.2", [A többszörös elosztást nem a Julia találta fel, legalább 1986 óta ismert.]), ("2.3", [Az 1.0 óta érvényes a visszafelé való összeférhetőség ígérete.]),), (("2.4", [A nyelv sikerében az elosztásnak nagyobb része van, mint a sebességnek: aki a sebességért jön, a szerzők szerint emiatt marad.]),), (("2.5", [Mennyire függ a nyelv jövője a JuliaHubtól? A szabályzat szerint semennyire, az emberek szerint valamennyire.]),))

#place.flush()
#fejezet(3, "Az első nap", [Öt perc a telepítés, és utána a nyelvet a parancssora tanítja. Ez a fejezet megmutatja, hogyan kérdezd.], c: zold)
A Julia hivatalos telepítője a #kod("juliaup"). Nem magát a nyelvet teszi föl, hanem egy kis programot, amely a változatokat kezeli: letölti a legfrissebbet, megtartja a régit, és szól, ha van új. Ez azért jó, mert egy program sokszor egy bizonyos kiadással fut a legbiztosabban.

#kodlap([Telepítés macOS-en és Linuxon, majd Windowson.], [A parancs a Julia letöltési oldaláról való.], "", true, ((0, (("k", "$ "), ("", "curl -fsSL https://install.julialang.org | sh"), )), (0, (("k", "$ "), ("", "winget install --name Julia --id 9NJNWW8PVKMN -e -s msstore"), )),))

#tabla([A juliaup, amennyi elég belőle], ([parancs], [mit tesz],), (([#kod("juliaup status")], [mi van telepítve, és van-⁠e újabb],), ([#kod("juliaup update")], [minden változat frissítése],), ([#kod("juliaup add 1.", "10")], [a hosszan támogatott kiadás a többi mellé],), ([#kod("julia +1.10")], [indítás egy megadott változattal, csak most],), ([#kod("juliaup default 1.", "10")], [ettől kezdve ez indul],), ([#kod("juliaup override set 1.", "10")], [ebben a mappában mindig ez indul],),), (51.71, 74.29,), egyben: true)

Más telepítők és csomagkezelők adhatnak régebbi Juliát is. Ha valami érthetetlenül viselkedik, először azt nézd meg, melyik indul.

== Az első beszélgetés

Írd be a terminálba, hogy #kod("julia"). Megjelenik a zöld #kod("julia>") jel, és onnantól a gép minden sorodra válaszol.

#kodlap([Számológép, amely emlékszik.], [Az #kod("ans") az előző válasz, a sor végi pontosvessző elhallgattatja a kimenetet.], "", false, ((0, (("p", "julia> "), ("n", "2 "), ("", "+ "), ("n", "3 "), ("", "* "), ("n", "4"), )), (0, (("", "14"), )), (0, ()), (0, (("p", "julia> "), ("", "ans / "), ("n", "7"), )), (0, (("", "2.0"), )), (0, ()), (0, (("p", "julia> "), ("", "sugár = "), ("n", "6371"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("n", "4"), ("t", "π "), ("", "* sugár^"), ("n", "2"), )), (0, (("", "5.1006447190978825e8"), )),), repl: true)

Három dolog látszik ennyiből is. A változónak nem kell előre szólni, a neve lehet ékezetes. A #kod("4π") szorzás, jel nélkül, ahogyan a papíron. És a Föld felszíne 510 millió négyzetkilométer.

A #kod("π") jelet nem kell keresgélni: írd be, hogy #kod("\\pi"), és nyomj Tab billentyűt. Ugyanígy lesz a #kod("\\sqrt") szóból #kod("√"), az #kod("\\in") szóból #kod("∈"), az #kod("\\alpha") szóból #kod("α"). Ha egy bemásolt jelről nem tudod, hogyan kell beírni, a súgó megmondja.

#kodlap([Függvény egy sorban, a gyökjel mint művelet, és egy kérdés, amelyre igaz a válasz.], none, "", false, ((0, (("p", "julia> "), ("", "átló(a, b) = √(a^"), ("n", "2 "), ("", "+ b^"), ("n", "2"), ("", ")"), )), (0, (("", "átló (generic function with 1 method)"), )), (0, ()), (0, (("p", "julia> "), ("", "átló("), ("n", "3"), ("", ", "), ("n", "4"), ("", ")"), )), (0, (("", "5.0"), )), (0, ()), (0, (("p", "julia> "), ("n", "5 "), ("", "∈ ["), ("n", "1"), ("", ", "), ("n", "3"), ("", ", "), ("n", "5"), ("", "]"), )), (0, (("", "true"), )),), repl: true)

== Egy ablak, öt üzemmód

A parancssornak több arca van. A sor elején leütött egyetlen jel vált közöttük, a Backspace visszahoz.

#tabla([A parancssor üzemmódjai], ([jel], [üzemmód], [mire jó],), (([nincs], [#kod("julia>")], [bármilyen Julia-kód],), ([#kod("?")], [#kod("help?>")], [súgó egy névhez, vagy keresés a leírásokban idézőjeles szóra],), ([#kod("]")], [#kod("pkg>")], [csomagok telepítése, frissítése, környezetek],), ([pontosvessző], [#kod("shell>")], [a rendszer saját parancsai, például #kod("ls")],), ([Ctrl és R], [keresés], [visszafelé a korábbi sorok között],),), (25.90, 17.57, 82.53,), egyben: true)

A súgó nem weblap, hanem a függvényekhez írt leírás, és a saját függvényeidre is működik.

#kodlap([Súgó a parancssorban: a #kod("?") után egy név vagy egy teljes hívás.], [Itt csak az eleje látszik.], "", false, ((0, (("n", "help?> "), ("", "clamp"), )), (2, (("", "  clamp(x::Integer, r::AbstractUnitRange)"), )), (0, ()), (2, (("", "  Clamp x to lie within range r."), )), (0, ()), (2, (("", "  │ Julia 1.6"), )), (2, (("", "  │"), )), (2, (("", "  │  This method requires at least Julia 1.6."), )), (0, (("", "⋮"), )),), repl: true)

A 24. fejezetig elég ennyi a csomagokról: #kod("]"), aztán #kod("add Data", "Frames"), aztán Backspace.

== A nyelv, amely magáról beszél

A Juliában minden érték tudja, mi ő, és minden függvény tudja, hány változata van. Az első napon ez a négy kérdés többet ér bármelyik könyvnél.

#kodlap([Mi ez?], [Mit lehet vele csinálni? Melyik változat fut le?], "", false, ((0, (("p", "julia> "), ("", "typeof("), ("n", "3.0"), ("", ")"), )), (0, (("", "Float64"), )), (0, ()), (0, (("p", "julia> "), ("", "methods(átló)"), )), (0, (("", "# 1 method for generic function \"átló\" from Main:"), )), (1, (("", " [1] átló(a, b)"), )), (5, (("", "     @ REPL[5]:1"), )), (0, ()), (0, (("p", "julia> "), ("a", "@which "), ("n", "1 "), ("", "+ "), ("n", "2.0"), )), (0, (("", "+(x::Number, y::Number)"), )), (5, (("", "     @ Base promotion.jl:433"), )), (0, ()), (0, (("p", "julia> "), ("", "varinfo("), ("s", "r\"sugár\""), ("", ")"), )), (2, (("", "  name     size summary"), )), (2, (("", "  ––––– ––––––– –––––––"), )), (2, (("", "  sugár 8 bytes Int64"), )),), repl: true)

A harmadik válasz azt mondja, hogy az egész és a tört összeadását a #kod("promotion.jl") 433. sora intézi. Ha ott #kod("@which") helyett #kod("@edit") áll, meg is nyílik az a sor. A nyelv alapkönyvtára Juliában van, tehát ugyanolyan kód, mint a tiéd. Kevés nyelvben lehet két gombnyomással az összeadás forrásához eljutni.

== Az első fájl

A parancssor kísérletezni jó, dolgozni fájlban kell. Mentsd el ezt #kod("koszon.jl") néven:

#kodlap([Program egy belépési ponttal.], [Az #kod("ARGS") a parancssori szavak listája.], "elso/koszon.jl", false, ((0, (("k", "function "), ("", "("), ("a", "@main"), ("", ")(args)"), )), (4, (("", "    nev = length(args) >= "), ("n", "1 "), ("", "? args["), ("n", "1"), ("", "] : "), ("s", "\"világ\""), )), (4, (("", "    hanyszor = length(args) >= "), ("n", "2 "), ("", "? parse("), ("t", "Int"), ("", ", args["), ("n", "2"), ("", "]) : "), ("n", "1"), )), (4, (("k", "    for "), ("", "_ "), ("k", "in "), ("n", "1"), ("", ":hanyszor"), )), (8, (("", "        println("), ("s", "\"Szia, $"), ("", "(nev)"), ("s", "!\""), ("", ")"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("n", "0"), )), (0, (("k", "end"), )),))

#kodlap([Két futtatás a terminálból.], [A második számlálót is kap.], "", true, ((0, (("k", "$ julia koszon.jl"), )), (0, (("", "Szia, világ!"), )), (0, (("k", "$ julia koszon.jl Zsófi 3"), )), (0, (("", "Szia, Zsófi!"), )), (0, (("", "Szia, Zsófi!"), )), (0, (("", "Szia, Zsófi!"), )),))

A #kod("@main") jelzi, hogy ez a fájl program: ha paranccsal indítod, a függvény elindul, ha csak betöltöd, akkor nem. A visszaadott szám a kilépési kód. A kisebb szkriptekhez nem kell, a Julia felülről lefelé végrehajt bármilyen fájlt.

A mindennapi munkához két ablak kell: egy szerkesztő és mellette egy nyitott parancssor. Az #kod("include(\"koszon.", "jl\")") betölti a fájlt, és a függvényei azonnal hívhatók. Ha a Revise csomagot is betöltöd, a mentett változás magától megjelenik, újraindítás nélkül. A 16. fejezetből kiderül, miért éri meg nem kilépni.

#lepesek([Az első délután, sorrendben], ([Telepítsd a #kod("juliaup")-ot, és nézd meg, elindul-e a #kod("julia").], [Írj be tíz sort, amelyről előre megmondod a választ.], [Amelyiknél tévedtél, annál nyomj #kod("?")-et, és írd be a függvény nevét.], [Tegyél föl egy szerkesztőt Julia-kiegészítővel. A VS Code-hoz a hivatalos neve egyszerűen #emph[Julia].], [Mentsd fájlba, ami megmaradt, és futtasd a terminálból.],), tol: 1)

== Amibe az első nap beleütközöl

#kodlap([Négy gyakori hiba.], [Az üzenet első sora mindig megmondja a lényeget.], "", false, ((0, (("p", "julia> "), ("", "["), ("n", "10"), ("", ", "), ("n", "20"), ("", ", "), ("n", "30"), ("", "]["), ("n", "0"), ("", "]"), )), (0, (("e", "ERROR:"), ("", " BoundsError: attempt to access 3-element Vector{Int64} at index [0]"), )), (0, ()), (0, (("p", "julia> "), ("s", "\"alma\" "), ("", "+ "), ("s", "\"fa\""), )), (0, (("e", "ERROR:"), ("", " MethodError: no method matching +(::String, ::String)"), )), (0, (("", "The function `+` exists, but no method is defined for this combination of argument types."), )), (0, (("", "String concatenation is performed with * (See also: https://docs.julialang.org/en/v1/manual/strings/#man-concatenation)."), )), (0, ()), (0, (("", "Closest candidates are:"), )), (2, (("", "  +(::Any, ::Any, !Matched::Any, !Matched::Any...)"), )), (3, (("", "   @ Base operators.jl:653"), )), (2, (("", "  +(!Matched::Bool, !Matched::Complex{Bool})"), )), (3, (("", "   @ Base complex.jl:301"), )), (2, (("", "  +(!Matched::Bool, !Matched::Bool)"), )), (3, (("", "   @ Base bool.jl:169"), )), (2, (("", "  ..."), )), (0, ()), (0, (("p", "julia> "), ("", "'szia'"), )), (0, (("e", "ERROR:"), ("", " ParseError:"), )), (0, (("", "# Error @ REPL[14]:1:2"), )), (0, (("", "'szia'"), )), (0, (("", "#└──┘ ── character literal contains multiple characters"), )), (0, ()), (0, (("p", "julia> "), ("k", "if "), ("n", "1"), )), (7, (("", "       "), ("s", "    \"igaz\""), )), (7, (("", "       "), ("k", "end"), )), (0, (("e", "ERROR:"), ("", " TypeError: non-boolean (Int64) used in boolean context"), )),), repl: true)

Az első: a sorszámozás egytől indul. A második: szöveget a #kod("*") fűz össze, az okát a 6. fejezet mondja el. A harmadik: az aposztróf egyetlen betűé, a szövegé az idézőjel. A negyedik: a feltétel csak igaz vagy hamis lehet, a szám nem az.

#doboz([Bemásolt példák], [Ha egy fórumról vagy ebből a könyvből teljes keretet másolsz a parancssorba, nem kell kitörölnöd a #kod("julia>") jeleket. A parancssor felismeri őket, lefuttatja a bemenetet, és eldobja a régi kimenetet.])

#place.flush()
#biz((("3.1", [A hivatalos telepítő a juliaup, vele több változat él meg egymás mellett.]), ("3.2", [A sorszámozás egytől indul, a feltétel csak #kod("Bool") lehet, a szöveget a #kod("*") fűzi össze.]), ("3.3", [A súgó, a csomagkezelő és a rendszer parancssora ugyanabban az ablakban van.]),), (("3.4", [A nyitva tartott parancssor és a Revise a legtöbb embernek kényelmesebb, mint a program újra meg újra elindítása.]),), (("3.5", [Szerkesztő, Pluto vagy Jupyter? Ízlés dolga, és a csapaté.]),))

#place.flush()
#fejezet(4, "Számok", [Az egész szám körbefordul, a tört kerekít, és mindkettő szándékos. Aki ezt a két mondatot az elején megtanulja, sok éjszakát megspórol.], c: zold)
A Juliában minden szám a hardver száma. Az #kod("Int64") ugyanaz a hatvannégy bit, amellyel a processzor dolgozik, a #kod("Float64") ugyanaz a lebegőpontos szám, amelyet a C #kod("double") néven ismer. Nincs körülötte csomagolás, ezért gyors, és ezért öröklődik át minden szokása.

== Az egész körbefordul

#kodlap([A legnagyobb egész után a legkisebb jön.], [Hibaüzenet nincs.], "", false, ((0, (("p", "julia> "), ("", "typemax("), ("t", "Int"), ("", ")"), )), (0, (("", "9223372036854775807"), )), (0, ()), (0, (("p", "julia> "), ("", "typemax("), ("t", "Int"), ("", ") + "), ("n", "1"), )), (0, (("", "-9223372036854775808"), )), (0, ()), (0, (("p", "julia> "), ("n", "10"), ("", "^"), ("n", "19"), )), (0, (("", "-8446744073709551616"), )), (0, ()), (0, (("p", "julia> "), ("", "big("), ("n", "10"), ("", ")^"), ("n", "19"), )), (0, (("", "10000000000000000000"), )), (0, ()), (0, (("p", "julia> "), ("", "factorial("), ("n", "21"), ("", ")"), )), (0, (("e", "ERROR:"), ("", " OverflowError: 21 is too large to look up in the table; consider using `factorial(big(21))` instead"), )),), repl: true)

A #kod("10^19") válasza negatív, és a gép nem szól. Ez nem hiba a Juliában, hanem döntés: az ellenőrzés minden összeadásnál időbe kerülne. A Python ilyenkor magától nagyobb számra vált, a Rust próba közben leáll, a Julia a C-t követi. A #kod("factorial") kivétel, mert ott a túlcsordulás szinte biztos tévedés.

Három kapaszkodó van. A #kod("big") tetszőleges hosszúságú egészt ad, lassabban. A #kod("Base.", "checked_", "add") és társai hibát dobnak, ha a szám nem fér el. A tört pedig messzebbre lát: a #kod("10.0^19") rendben van, csak nem minden számjegye pontos.

#tabla([A számok, amelyekkel találkozni fogsz], ([típus], [mire való], [példa],), (([#kod("Int64")], [az egész, ha nem mondasz mást, 9,2 trillióig], [#kod("42")],), ([#kod("Int8") … #kod("Int128")], [kisebb vagy nagyobb egész, 8 és 128 bit között], [#kod("Int8(100)")],), ([#kod("UInt8") … #kod("UInt128")], [előjel nélküli egész, bájtokhoz], [#kod("0xff")],), ([#kod("Float64")], [a tört, ha nem mondasz mást, 15–17 értékes jegy], [#kod("2.5"), #kod("1e-3")],), ([#kod("Float32"), #kod("Float16")], [kisebb tört, feleannyi vagy negyedannyi hely], [#kod("2.5f0")],), ([#kod("BigInt"), #kod("BigFloat")], [tetszőleges méret, tetszőleges pontosság], [#kod("big(2)^200")],), ([#kod("Rational")], [pontos tört két egészből], [#kod("1//3")],), ([#kod("Complex")], [komplex szám], [#kod("1 + 2im")],),), (32.43, 70.45, 23.12,), egyben: true)

#kep("/03_KEPEK_RENDEREK/fotok/pascaline.jpg", 126mm, "4.1", [Pascal számológépe a párizsi műszaki múzeumban. Ha egy kerék körbefordul, továbbad egyet a következőnek. Az utolsó keréknek nincs kinek: ugyanez történik az #kod("Int64") végén.], vag: 81.0mm)

== Három osztás

#kodlap([A #kod("/") törtet ad, a #kod("÷") egészet, a #kod("//") pontos hányadost.], none, "", false, ((0, (("p", "julia> "), ("n", "7 "), ("", "/ "), ("n", "2"), ("", ", "), ("n", "7 "), ("", "÷ "), ("n", "2"), ("", ", "), ("n", "7 "), ("", "// "), ("n", "2"), )), (0, (("", "(3.5, 3, 7//2)"), )), (0, ()), (0, (("p", "julia> "), ("n", "1"), ("", "//"), ("n", "3 "), ("", "+ "), ("n", "1"), ("", "//"), ("n", "6"), )), (0, (("", "1//2"), )), (0, ()), (0, (("p", "julia> "), ("", "-"), ("n", "7 "), ("", "% "), ("n", "3"), ("", ", mod(-"), ("n", "7"), ("", ", "), ("n", "3"), ("", ")"), )), (0, (("", "(-1, 2)"), )),), repl: true)

A maradék két változata csak negatív számnál tér el. A #kod("%") a bal oldal előjelét viszi tovább, a #kod("mod") a jobb oldalét. Körbejáró dolgokhoz, órához, naphoz, szöghöz a #kod("mod") kell, sorszámhoz pedig a #kod("mod1"), amely egytől számol.

== A tört kerekít

#kodlap([A tized kettes számrendszerben végtelen szakaszos tört, ezért sosem pontos.], none, "", false, ((0, (("p", "julia> "), ("n", "0.1 "), ("", "+ "), ("n", "0.2"), )), (0, (("", "0.30000000000000004"), )), (0, ()), (0, (("p", "julia> "), ("n", "0.1 "), ("", "+ "), ("n", "0.2 "), ("", "== "), ("n", "0.3"), )), (0, (("", "false"), )), (0, ()), (0, (("p", "julia> "), ("n", "0.1 "), ("", "+ "), ("n", "0.2 "), ("", "≈ "), ("n", "0.3"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "eps("), ("n", "1.0"), ("", "), eps("), ("n", "1e16"), ("", ")"), )), (0, (("", "(2.220446049250313e-16, 2.0)"), )), (0, ()), (0, (("p", "julia> "), ("n", "1e16 "), ("", "+ "), ("n", "1 "), ("", "== "), ("n", "1e16"), )), (0, (("", "true"), )),), repl: true)

Az #kod("eps(x)") megmondja, milyen messze van a következő ábrázolható szám. Egynél ez parányi, tízbilliárdnál már kettő: ott az egyes hozzáadása nyomtalanul eltűnik. Törtet ezért ne hasonlíts össze #kod("==") jellel. A #kod("≈") (#kod("\\approx"), majd Tab) viszonylagos eltérést enged, nagyjából a jegyek felét. Nullához mérve viszont nincs mihez viszonyítania, ott add meg te: #kod("isapprox(x, 0; atol=", "1e-", "9)").

#kodlap([Három különleges érték, és a kerekítés, amely a párosat szereti.], none, "", false, ((0, (("p", "julia> "), ("n", "1 "), ("", "/ "), ("n", "0"), ("", ", -"), ("n", "1 "), ("", "/ "), ("n", "0"), ("", ", "), ("n", "0 "), ("", "/ "), ("n", "0"), )), (0, (("", "(Inf, -Inf, NaN)"), )), (0, ()), (0, (("p", "julia> "), ("t", "NaN "), ("", "== "), ("t", "NaN"), ("", ", isequal("), ("t", "NaN"), ("", ", "), ("t", "NaN"), ("", "), isnan("), ("t", "NaN"), ("", ")"), )), (0, (("", "(false, true, true)"), )), (0, ()), (0, (("p", "julia> "), ("", "round("), ("n", "0.5"), ("", "), round("), ("n", "1.5"), ("", "), round("), ("n", "2.5"), ("", ")"), )), (0, (("", "(0.0, 2.0, 2.0)"), )), (0, ()), (0, (("p", "julia> "), ("", "round("), ("t", "Int"), ("", ", "), ("n", "2.5"), ("", ", "), ("t", "RoundNearestTiesUp"), ("", ")"), )), (0, (("", "3"), )),), repl: true)

A nullával osztás törtnél nem hiba, egésznél az. A #kod("NaN") semmivel sem egyenlő, önmagával sem, ezért kell hozzá #kod("isnan"). A felek kerekítése a legközelebbi párosra megy, mert így sok szám összegében nem gyűlik fel a hiba. Számlán, ahol a törvény mást ír, add meg a módját.

== Pontosabban

#kodlap([Pontos hányados, ötven jegyű tört, és a π, amely nem szám, amíg nem kell annak lennie.], none, "", false, ((0, (("p", "julia> "), ("", "sum("), ("n", "1"), ("", "//n "), ("k", "for "), ("", "n "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "10"), ("", ")"), )), (0, (("", "7381//2520"), )), (0, ()), (0, (("p", "julia> "), ("", "setprecision("), ("t", "BigFloat"), ("", ", "), ("n", "170"), ("", ") "), ("k", "do"), )), (7, (("", "       "), ("", "    big("), ("n", "1"), ("", ") / "), ("n", "3"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "0.33333333333333333333333333333333333333333333333333344"), )), (0, ()), (0, (("p", "julia> "), ("", "typeof("), ("t", "π"), ("", ")"), )), (0, (("", "Irrational{:π}"), )), (0, ()), (0, (("p", "julia> "), ("", "sin("), ("t", "π"), ("", "), sin("), ("n", "1.0"), ("t", "π"), ("", ")"), )), (0, (("", "(0.0, 1.2246467991473532e-16)"), )), (0, ()), (0, (("p", "julia> "), ("t", "BigFloat"), ("", "("), ("t", "π"), ("", "; precision = "), ("n", "170"), ("", ")"), )), (0, (("", "3.1415926535897932384626433832795028841971693993751068"), )),), repl: true)

A #kod("π") külön típus, és csak akkor válik számmá, amikor valamivel találkozik. Olyan pontos lesz, amilyen pontos a másik fél. A #kod("sin(π)") ezért valódi nulla, míg az #kod("1.0π") már kerekített szám, és a szinusza nem egészen az.

== Találkozások

Mi történjen, ha két különböző szám kerül egy műveletbe? A Julia mindkettőt felemeli egy közös típusra, amely mindkét értéket elbírja. Ezt előléptetésnek hívják, és közönséges függvények intézik, tehát a saját számaidat is be lehet kötni.

#kodlap([Előléptetés: a közös típus a két típusból derül ki, nem az értékből.], none, "", false, ((0, (("p", "julia> "), ("", "promote("), ("n", "1"), ("", ", "), ("n", "2.5"), ("", ")"), )), (0, (("", "(1.0, 2.5)"), )), (0, ()), (0, (("p", "julia> "), ("", "promote("), ("n", "1"), ("", "//"), ("n", "2"), ("", ", "), ("n", "0.25f0"), ("", ")"), )), (0, (("", "(0.5f0, 0.25f0)"), )), (0, ()), (0, (("p", "julia> "), ("", "["), ("n", "1"), ("", ", "), ("n", "2.5"), ("", ", "), ("n", "3"), ("", "//"), ("n", "1"), ("", "]"), )), (0, (("", "3-element Vector{Float64}:"), )), (1, (("", " 1.0"), )), (1, (("", " 2.5"), )), (1, (("", " 3.0"), )), (0, ()), (0, (("p", "julia> "), ("t", "Int8"), ("", "("), ("n", "100"), ("", ") + "), ("t", "Int8"), ("", "("), ("n", "100"), ("", ")"), )), (0, (("", "-56"), )), (0, ()), (0, (("p", "julia> "), ("t", "true "), ("", "+ "), ("t", "true"), )), (0, (("", "2"), )),), repl: true)

A negyedik sor a kivétel, amely mutatja a szabályt: két egyforma típusnak nincs mit előléptetni, az eredmény is #kod("Int8"), és körbefordul. Kis típust ezért tárolásra használj, ne számolásra.

#kep("/02_ILLUSZTRACIOK/szamfa.svg", 126.0mm, "4.2", [A számok típusai. A dőlt nevek elvontak, értékük nincs, a félkövérek valódi számok.])

== Írni is lehet szépen

#kodlap([Aláhúzás az ezreseknél, hexadecimális bájt, szorzás jel nélkül.], none, "", false, ((0, (("p", "julia> "), ("n", "1_000_000 "), ("", "== "), ("n", "10"), ("", "^"), ("n", "6"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("n", "0xff"), ("", ", typeof("), ("n", "0xff"), ("", "), "), ("t", "Int"), ("", "("), ("n", "0xff"), ("", ")"), )), (0, (("", "(0xff, UInt8, 255)"), )), (0, ()), (0, (("p", "julia> "), ("", "x = "), ("n", "4"), ("", "; "), ("n", "2"), ("", "x + "), ("n", "1"), )), (0, (("", "9"), )), (0, ()), (0, (("p", "julia> "), ("n", "6"), ("", "/"), ("n", "2"), ("", "("), ("n", "1 "), ("", "+ "), ("n", "2"), ("", ")"), )), (0, (("", "1.0"), )), (0, ()), (0, (("p", "julia> "), ("n", "1"), ("", "/"), ("n", "2"), ("", "x"), )), (0, (("", "0.125"), )),), repl: true)

Az utolsó kettő csapda. A jel nélküli szorzás erősebben köt, mint az osztás, tehát a #kod("6/2(1 + 2)") hat osztva hattal, az #kod("1/2x") pedig egy osztva nyolccal. Ha nem ezt akarod, írd ki a szorzásjelet vagy a zárójelet.

#kodlap([Szövegből szám és vissza.], [A magyar tizedesvesszőt neked kell pontra cserélned.], "", false, ((0, (("p", "julia> "), ("", "parse("), ("t", "Float64"), ("", ", replace("), ("s", "\"21,5\""), ("", ", "), ("s", "',' "), ("", "=> "), ("s", "'.'"), ("", "))"), )), (0, (("", "21.5"), )), (0, ()), (0, (("p", "julia> "), ("", "tryparse("), ("t", "Int"), ("", ", "), ("s", "\"húsz\""), ("", ") === "), ("t", "nothing"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "string("), ("n", "2026"), ("", "; base="), ("n", "2"), ("", "), string("), ("n", "255"), ("", "; base="), ("n", "16"), ("", ")"), )), (0, (("", "(\"11111101010\", \"ff\")"), )), (0, ()), (0, (("p", "julia> "), ("", "round("), ("t", "π"), ("", "; digits="), ("n", "3"), ("", "), round("), ("n", "1234.5"), ("", "; sigdigits="), ("n", "2"), ("", ")"), )), (0, (("", "(3.142, 1200.0)"), )),), repl: true)

#doboz([Pénzhez ne], [Forintot és fillért ne tarts törtben. Számolj a legkisebb egységgel, egész számban, vagy használj erre való típust, például a #kod("Fixed", "Point", "Decimals") csomagét.])

#place.flush()
#biz((("4.1", [Az #kod("Int64") túlcsordulása néma, és körbefordul.]), ("4.2", [A #kod("Float64") nagyjából tizenhat értékes jegyet tárol, a tized nem pontos benne.]), ("4.3", [Az eredmény típusa az argumentumok típusától függ, nem az értéküktől.]), ("4.4", [A jel nélküli szorzás erősebben köt, mint az osztás.]),), (("4.5", [Hétköznapi számításhoz a #kod("Float64") és az #kod("Int64") a jó választás; #kod("Float32") akkor, ha a memória vagy a grafikus kártya kéri.]),), (("4.6", [Kellene-⁠e a túlcsordulásra legalább próbák közben figyelmeztetés? A nyelvben ma nincs ilyen kapcsoló.]),))

#place.flush()
#fejezet(5, "Nevek, ciklusok, hatókörök", [A változó nem doboz, hanem címke. Aki ezt megérti, annak a hatókör furcsaságai sem lesznek rejtélyesek.], c: zold)
A legtöbb tankönyv dobozt rajzol a változónak, amelybe értéket teszünk. A Juliában ez a kép félrevezet. Az érték él valahol a memóriában, a név csak rá van kötve, mint cédula a bőröndre. Egy bőröndön két cédula is lehet.

#kodlap([Két név, egy tömb.], [A #kod("push!") a tömböt változtatja, az #kod("=") csak a cédulát köti át.], "", false, ((0, (("p", "julia> "), ("", "a = ["), ("n", "1"), ("", ", "), ("n", "2"), ("", "]; b = a;"), )), (0, ()), (0, (("p", "julia> "), ("", "push!(b, "), ("n", "3"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "a"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (1, (("", " 3"), )), (0, ()), (0, (("p", "julia> "), ("", "b = ["), ("n", "9"), ("", "]; a"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (1, (("", " 3"), )), (0, ()), (0, (("p", "julia> "), ("", "a === b, a == ["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "]"), )), (0, (("", "(false, true)"), )),), repl: true)

A #kod("==") azt kérdezi, egyenlők-⁠e, a #kod("===") azt, hogy ugyanaz-⁠e a kettő. Ha valóban másolat kell, kérj másolatot: #kod("copy(a)"). Függvényhívásnál sem készül másolat, a függvény ugyanazt a bőröndöt kapja meg. Ezért van szokás a nevekre: ha egy függvény megváltoztatja az argumentumát, a neve felkiáltójelre végződik. A #kod("sort") új tömböt ad, a #kod("sort!") a régit rendezi át. A gép nem ellenőrzi, de mindenki számít rá.

== Elágazás

#kodlap([Az #kod("if") értéket is ad.], [A feltételek láncolhatók, mint a matematikában.], "", false, ((0, (("p", "julia> "), ("", "fok = "), ("n", "27.3"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "riasztás = "), ("k", "if "), ("", "fok >= "), ("n", "27"), )), (7, (("", "       "), ("s", "    \"harmadfokú\""), )), (7, (("", "       "), ("k", "elseif "), ("", "fok >= "), ("n", "25"), )), (7, (("", "       "), ("s", "    \"készültség\""), )), (7, (("", "       "), ("k", "else"), )), (7, (("", "       "), ("s", "    \"nincs\""), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "\"harmadfokú\""), )), (0, ()), (0, (("p", "julia> "), ("n", "25 "), ("", "<= fok < "), ("n", "30"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "fok > "), ("n", "30 "), ("", "? "), ("s", "\"hőség\" "), ("", ": "), ("s", "\"elviselhető\""), )), (0, (("", "\"elviselhető\""), )),), repl: true)

A #kod("&&") és a #kod("||") csak addig értékel, ameddig muszáj, és ebből lett egy szokás, amelyet minden Julia-kódban látni fogsz. Az #kod("x < 0 && return 0") azt jelenti: ha negatív, térj vissza nullával. Az #kod("isempty(L) || rendez(L)") pedig: vagy üres, vagy rendezd.

== Ciklus

#kodlap([Bejárás tartományon, két ciklus egy sorban, és tömb építése leírással.], none, "", false, ((0, (("p", "julia> "), ("k", "for "), ("", "k "), ("k", "in "), ("n", "10"), ("", ":-"), ("n", "3"), ("", ":"), ("n", "0"), )), (7, (("", "       "), ("", "    print(k, "), ("s", "\" \""), ("", ")"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "10 7 4 1"), )), (0, ()), (0, (("p", "julia> "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), ("", ", j "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), )), (7, (("", "       "), ("", "    i + j == "), ("n", "5 "), ("", "&& (println(i, "), ("s", "\" meg \""), ("", ", j); "), ("k", "break"), ("", ")"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "2 meg 3"), )), (0, ()), (0, (("p", "julia> "), ("", "[n^"), ("n", "2 "), ("k", "for "), ("", "n "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "10 "), ("k", "if "), ("", "isodd(n)]"), )), (0, (("", "5-element Vector{Int64}:"), )), (2, (("", "  1"), )), (2, (("", "  9"), )), (1, (("", " 25"), )), (1, (("", " 49"), )), (1, (("", " 81"), )), (0, ()), (0, (("p", "julia> "), ("", "["), ("n", "10"), ("", "i + j "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "2"), ("", ", j "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), ("", "]"), )), (0, (("", "2×3 Matrix{Int64}:"), )), (1, (("", " 11  12  13"), )), (1, (("", " 21  22  23"), )),), repl: true)

A vesszővel egybeírt két ciklusból a #kod("break") mindkettőből kilép, a külön írtakból csak a belsőből. A #kod("continue") a következő körre ugrik, a #kod("while") addig megy, amíg a feltétele igaz. A Juliában a ciklus gyors, tehát nem kell kerülni, és nem kell tömbművelettel helyettesíteni, ha ciklussal világosabb.

== Meddig él egy név

A függvény, a #kod("for"), a #kod("while"), a #kod("let") és a #kod("struct") új hatókört nyit, az #kod("if") és a #kod("begin") nem. Ami a belső hatókörben születik, kívülről nem látszik. Befelé viszont átlátszó: a függvény látja a környezetét.

A legismertebb buktató fájlban jön elő. Ez a négy sor a parancssorban hatot ír ki, fájlból futtatva hibát.

#kodlap([Összegzés a fájl legfelső szintjén.], none, "elso/hatokor.jl", false, ((0, (("", "s = "), ("n", "0"), )), (0, (("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), )), (4, (("", "    s += i"), )), (0, (("k", "end"), )), (0, (("", "println(s)"), )),))

#kodlap([Ugyanez a fájl futtatva.], [A gép nem találja ki, melyik #kod("s") nevet akartad, inkább újat nyit, és szól. A hívási láncot levágtam.], "", true, ((0, (("k", "$ julia hatokor.jl"), )), (0, (("", "┌ Warning: Assignment to `s` in soft scope is ambiguous because a global variable by the same name exists: `s` will be treated as a new local. Disambiguate by using `local s` to suppress this warning or `global s` to assign to the existing global variable."), )), (0, (("", "└ @ hatokor.jl:3"), )), (0, (("", "ERROR: LoadError: UndefVarError: `s` not defined in local scope"), )), (0, (("", "Suggestion: check for an assignment to a local variable that shadows a global of the same name."), )),))

A szabály védelem. Egy hosszú fájlban a ciklusod ne írhassa felül véletlenül azt az #kod("s")-t, amelyet valaki négyszáz sorral feljebb vett föl. A parancssorban viszont mindenki ezt akarja, ezért ott az 1.5-⁠ös kiadás óta a nyelv enged~#hiv(26). A megoldás nem a #kod("global") szó, hanem egy függvény.

== Miért kell minden függvénybe

Ez a könyv második szabálya, és itt az első bizonyíték rá. Ugyanaz a ciklus kétszer, egyszer globális változóval, egyszer függvényben.

#kodlap([Ötmillió szám összege kétféleképpen.], none, "meres/globalis.jl", false, ((0, (("", "osszeg = "), ("n", "0.0"), )), (0, ()), (0, (("k", "function "), ("", "globalis(x)"), )), (4, (("k", "    global "), ("", "osszeg = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "a "), ("k", "in "), ("", "x"), )), (8, (("k", "        global "), ("", "osszeg += a"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "osszeg"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "helyi(x)"), )), (4, (("", "    osszeg = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "a "), ("k", "in "), ("", "x"), )), (8, (("", "        osszeg += a"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "osszeg"), )), (0, (("k", "end"), )),))

#kodlap([A két változat mérése.], [Előbb egy-egy próbahívás, hogy a fordítás ideje ne számítson bele.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"meres/globalis.jl\""), ("", "); adat = rand("), ("n", "5_000_000"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "globalis(adat) == helyi(adat)"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "globalis(adat);"), )), (2, (("", "  0.074004 seconds (10.00 M allocations: 152.588 MiB, 7.48% gc time)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "helyi(adat);"), )), (2, (("", "  0.004515 seconds (1 allocation: 16 bytes)"), )),), repl: true)

A globális #kod("osszeg") típusa bármikor megváltozhat, hiszen bárki bármit köthet a névre. A fordító ezért minden körben megnézi, mi van ott éppen, és az eredményt új dobozba csomagolja. Ezért lett tizenhatszor lassabb, és ezért kért a memóriából tízmilliószor. A függvényben a változó helyi, a típusa végig ugyanaz, és marad a puszta összeadás.

Ha kell egy érték, amely mindenhonnan látszik, írd elé, hogy #kod("const"). A #kod("const LÉPÉS = 0.", "1") típusa nem változhat, a fordító rá is épít. Állítható beállításhoz jó a típusos globális is: #kod("türelem::", "Int = 5").

== Függvény, amely emlékszik

#kodlap([A belső függvény magával viszi a környezetét.], [Minden kör új #kod("i")-t kap, tehát a három függvény három különböző számra emlékszik.], "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "számláló()"), )), (7, (("", "       "), ("", "    n = "), ("n", "0"), )), (7, (("", "       "), ("k", "    return "), ("", "() -> n += "), ("n", "1"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "kattintás = számláló();"), )), (0, ()), (0, (("p", "julia> "), ("", "kattintás(); kattintás(); kattintás()"), )), (0, (("", "3"), )), (0, ()), (0, (("p", "julia> "), ("", "[f() "), ("k", "for "), ("", "f "), ("k", "in "), ("", "[() -> i "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), ("", "]]"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (1, (("", " 3"), )),), repl: true)

Az ilyen függvényt zárványnak nevezik. A Pythonban az utolsó sor három hármast adna, mert ott a ciklus egyetlen #kod("i")-t használ újra. A Julia körönként újat vesz föl, és ez a legtöbbször az, amit vártál.

== A semmi három fajtája

#kodlap([A #kod("nothing") azt jelenti, nincs mit mondani, a #kod("missing") azt, hogy nem tudjuk.], none, "", false, ((0, (("p", "julia> "), ("", "findfirst("), ("s", "'z'"), ("", ", "), ("s", "\"alma\""), ("", ") === "), ("t", "nothing"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("n", "5 "), ("", "+ "), ("t", "missing"), )), (0, (("", "missing"), )), (0, ()), (0, (("p", "julia> "), ("t", "missing "), ("", "== "), ("t", "missing"), )), (0, (("", "missing"), )), (0, ()), (0, (("p", "julia> "), ("t", "true "), ("", "| "), ("t", "missing"), ("", ", "), ("t", "false "), ("", "| "), ("t", "missing"), )), (0, (("", "(true, missing)"), )), (0, ()), (0, (("p", "julia> "), ("", "sum(skipmissing(["), ("n", "1"), ("", ", "), ("t", "missing"), ("", ", "), ("n", "3"), ("", "])), coalesce("), ("t", "missing"), ("", ", "), ("n", "0"), ("", ")"), )), (0, (("", "(4, 0)"), )),), repl: true)

#tabla([Melyik mikor], ([érték], [jelentése], [hogyan kérdezz rá],), (([#kod("nothing")], [nincs eredmény, a kereső nem talált], [#kod("x === nothing"), #kod("isnothing(x)")],), ([#kod("missing")], [van érték, csak nem ismerjük, például kimaradt mérés], [#kod("ismissing(x)")],), ([#kod("NaN")], [a számítás értelmetlen eredményt adott], [#kod("isnan(x)")],),), (16.54, 67.41, 42.05,), egyben: true)

A #kod("missing") ragadós, és ez szándékos. Ha egy mérés hiányzik, az összeg sem ismert, és a gép ezt nem titkolja el. A második válaszpár mutatja, hogy a logika sem adja föl korán: igaz vagy ismeretlen, az igaz.

#place.flush()
#biz((("5.1", [Az #kod("=") nevet köt az értékhez, nem másol.]), ("5.2", [Fájl legfelső szintjén a ciklus új helyi nevet nyit, a parancssorban a meglévőt írja.]), ("5.3", [Típus nélküli globális változó lassú, a függvény helyi változója nem az.]), ("5.4", [A #kod("missing") a legtöbb műveletben továbbterjed.]),), (("5.5", [Rövid, függvényekbe szedett kódban a hatókör szabályai alig jönnek elő.]), ("5.6", [Aki sokat ütközik beléjük, annak túl hosszú a fájlja.]),), (("5.7", [Jó-⁠e, hogy a parancssor és a fájl másképp viselkedik? Az 1.0 egységes volt és szigorú, az 1.5 engedett. A vita azóta elcsendesedett, de nem dőlt el.]),))

#place.flush()
#fejezet(6, "Szöveg", [A szöveg bájtokból áll, és egy betű néha kettőből. Az árvíztűrő tükörfúrógép minden nyelvnek jó próbája.], c: zold)
A Julia szövege UTF-8, vagyis az angol betűk egy bájtot foglalnak, a magyar ékezetesek kettőt, a kínai írásjelek hármat. A nyelv ezt nem rejti el. A sorszám a szövegben nem a betű sorszáma, hanem a bájté, ahol a betű kezdődik.

#kodlap([Huszonkét jel, harmincegy bájt.], [A második bájt egy betű közepe, oda nem lehet mutatni.], "", false, ((0, (("p", "julia> "), ("", "s = "), ("s", "\"árvíztűrő tükörfúrógép\""), )), (0, (("", "\"árvíztűrő tükörfúrógép\""), )), (0, ()), (0, (("p", "julia> "), ("", "length(s), sizeof(s)"), )), (0, (("", "(22, 31)"), )), (0, ()), (0, (("p", "julia> "), ("", "s["), ("n", "1"), ("", "], s["), ("n", "3"), ("", "]"), )), (0, (("", "('á', 'r')"), )), (0, ()), (0, (("p", "julia> "), ("", "s["), ("n", "2"), ("", "]"), )), (0, (("e", "ERROR:"), ("", " StringIndexError: invalid index [2], valid nearby indices [1]=>'á', [3]=>'r'"), )), (0, ()), (0, (("p", "julia> "), ("", "first(s, "), ("n", "5"), ("", "), last(s, "), ("n", "3"), ("", ")"), )), (0, (("", "(\"árvíz\", \"gép\")"), )),), repl: true)

Elsőre bosszantó, másodikra érthető. Ha a gépnek a tizedik betűt kellene kikeresnie, minden alkalommal elölről kellene számolnia. A bájt szerinti sorszám viszont azonnali. A gyakorlatban alig van szükség sorszámra: a kereső függvények sorszámot adnak vissza, és azt vágásnál rögtön föl is lehet használni.

#kodlap([A betűk kezdőbájtjai, keresés, vágás a talált helynél.], [Az utolsó sor az ékezetes betűket számolja.], "", false, ((0, (("p", "julia> "), ("", "[i "), ("k", "for "), ("", "i "), ("k", "in "), ("", "eachindex("), ("s", "\"tűz\""), ("", ")]"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (1, (("", " 4"), )), (0, ()), (0, (("p", "julia> "), ("", "i = findfirst("), ("s", "' '"), ("", ", s)"), )), (0, (("", "14"), )), (0, ()), (0, (("p", "julia> "), ("", "s["), ("n", "1"), ("", ":prevind(s, i)]"), )), (0, (("", "\"árvíztűrő\""), )), (0, ()), (0, (("p", "julia> "), ("", "s[i+"), ("n", "1"), ("", ":"), ("k", "end"), ("", "]"), )), (0, (("", "\"tükörfúrógép\""), )), (0, ()), (0, (("p", "julia> "), ("", "count(∈("), ("s", "\"áéíóöőúüű\""), ("", "), s)"), )), (0, (("", "9"), )),), repl: true)

#lepesek([Három szabály, és nincs több rossz sorszám], ([Betűt ne sorszámmal keress, hanem járd be a szöveget: #kod("for c in s").], [Ha sorszám kell, kérd a szövegtől: #kod("eachindex"), #kod("findfirst"), #kod("nextind"), #kod("prevind").], [Ha az első öt vagy az utolsó három betű kell, arra a #kod("first") és a #kod("last") való.],), tol: 1)

#kep("/03_KEPEK_RENDEREK/fotok/betuszekreny.jpg", 126mm, "6.1", [Nyomdász betűszekrénye. Itt egy betű egy rekesz, akármilyen széles. Az UTF-8 nem ilyen: az ékezetes betű két bájtot foglal.], vag: 68.8mm)

== Összefűzni szorzással

#kodlap([Összefűzés, ismétlés, behelyettesítés.], [A #kod("$") után név vagy zárójeles kifejezés állhat.], "", false, ((0, (("p", "julia> "), ("s", "\"Buda\" "), ("", "* "), ("s", "\"pest\""), )), (0, (("", "\"Budapest\""), )), (0, ()), (0, (("p", "julia> "), ("s", "\"ha\""), ("", "^"), ("n", "3"), )), (0, (("", "\"hahaha\""), )), (0, ()), (0, (("p", "julia> "), ("", "év = "), ("n", "2024"), ("", "; közép = "), ("n", "14.442"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("s", "\"$év átlaga $"), ("", "(round(közép; digits="), ("n", "1"), ("", "))"), ("s", " fok volt\""), )), (0, (("", "\"2024 átlaga 14.4 fok volt\""), )), (0, ()), (0, (("p", "julia> "), ("", "join(["), ("s", "\"tavasz\""), ("", ", "), ("s", "\"nyár\""), ("", ", "), ("s", "\"ősz\""), ("", ", "), ("s", "\"tél\""), ("", "], "), ("s", "\", \""), ("", ", "), ("s", "\" és \""), ("", ")"), )), (0, (("", "\"tavasz, nyár, ősz és tél\""), )),), repl: true)

Miért szorzás, és miért nem összeadás? Mert az összeadásnál mindegy a sorrend, a szorzásnál a matematikában sem mindig, és a szövegnél nagyon nem. A hatványozás ebből már következik: ami szorzás, azt lehet hatványozni. Aki csak kiírna valamit, a #kod("println(a, b)") alakot használja, összefűzés nélkül.

A dollárjel miatt a fájlutakat és a mintákat nyers szövegbe érdemes írni: #kod("raw\"C:\\új\\$1\""). A három idézőjellel nyitott szöveg több soros lehet, és a közös behúzást levágja magáról.

== Ugyanaz a betű kétféleképpen

#kodlap([Két é betű.], [Ránézésre egyformák, a gépnek nem.], "", false, ((0, (("p", "julia> "), ("", "a = "), ("s", "\"é\""), ("", "; b = "), ("s", "\"e"), ("n", "\\u0301"), ("s", "\""), ("", "; a == b"), )), (0, (("", "false"), )), (0, ()), (0, (("p", "julia> "), ("", "length(a), length(b)"), )), (0, (("", "(1, 2)"), )), (0, ()), (0, (("p", "julia> "), ("k", "using "), ("", "Unicode"), )), (0, ()), (0, (("p", "julia> "), ("", "Unicode.normalize(b) == a"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "Unicode.normalize("), ("s", "\"Árvíztűrő\""), ("", "; stripmark="), ("t", "true"), ("", ")"), )), (0, (("", "\"Arvizturo\""), )),), repl: true)

A második é egy e betűből és egy rákerülő vesszőből áll. A macOS régi fájlrendszere ilyenre bontotta a fájlneveket, és ma is érkezhet ilyen szöveg. Ha két név látszólag egyezik, a gép szerint mégsem, először erre gyanakodj. Beolvasás után egyetlen #kod("normalize") hívás megelőzi a bajt.

== A magyar ábécé

#kodlap([A beépített rendezés a jelek kódszáma szerint halad, ezért az ékezetesek a végére kerülnek.], none, "", false, ((0, (("p", "julia> "), ("", "szavak = ["), ("s", "\"zebra\""), ("", ", "), ("s", "\"ábra\""), ("", ", "), ("s", "\"cukor\""), ("", ", "), ("s", "\"csillag\""), ("", ", "), ("s", "\"alma\""), ("", ", "), ("s", "\"ősz\""), ("", ", "), ("s", "\"oszlop\""), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "sort(szavak)"), )), (0, (("", "7-element Vector{String}:"), )), (1, (("", " \"alma\""), )), (1, (("", " \"csillag\""), )), (1, (("", " \"cukor\""), )), (1, (("", " \"oszlop\""), )), (1, (("", " \"zebra\""), )), (1, (("", " \"ábra\""), )), (1, (("", " \"ősz\""), )),), repl: true)

A magyar szabály szerint az #kod("a") és az #kod("á") együtt áll, a #kod("cs") viszont a #kod("c") után jön, külön betűként. Ezt a nyelv nem tudja, és nem is dolga. A #kod("sort") viszont elfogad egy függvényt, amely minden szóhoz kulcsot ad, és a kulcsok szerint rendez.

#kodlap([Tizenkét sor magyar ábécé.], [A minta előbb a hosszabb betűket próbálja, a pont minden mást elfogad.], "elso/magyar.jl", false, ((0, (("k", "const "), ("", "ÁBÉCÉ = split("), ("s", "\"a b c cs d dz dzs e f g gy h i j k l ly m n ny o ö p q r s sz t ty u ü v w x y z zs\""), ("", ")"), )), (0, (("k", "const "), ("", "HELY = "), ("t", "Dict"), ("", "(b => i "), ("k", "for "), ("", "(i, b) "), ("k", "in "), ("", "enumerate(ÁBÉCÉ))"), )), (0, (("k", "const "), ("", "RÖVID = "), ("t", "Dict"), ("", "("), ("s", "'á' "), ("", "=> "), ("s", "'a'"), ("", ", "), ("s", "'é' "), ("", "=> "), ("s", "'e'"), ("", ", "), ("s", "'í' "), ("", "=> "), ("s", "'i'"), ("", ", "), ("s", "'ó' "), ("", "=> "), ("s", "'o'"), ("", ", "), ("s", "'ő' "), ("", "=> "), ("s", "'ö'"), ("", ", "), ("s", "'ú' "), ("", "=> "), ("s", "'u'"), ("", ", "), ("s", "'ű' "), ("", "=> "), ("s", "'ü'"), ("", ")"), )), (0, ()), (0, (("s", "\"Rendezési kulcs: előbb a betűk helye az ábécében, döntetlennél maga a szó.\""), )), (0, (("k", "function "), ("", "kulcs(szó)"), )), (4, (("", "    s = map(c -> get(RÖVID, c, c), lowercase(szó))"), )), (4, (("", "    betűk = [m.match "), ("k", "for "), ("", "m "), ("k", "in "), ("", "eachmatch("), ("s", "r\"dzs|cs|dz|gy|ly|ny|sz|ty|zs|.\""), ("", ", s)]"), )), (4, (("k", "    return "), ("", "[get(HELY, b, "), ("n", "0"), ("", ") "), ("k", "for "), ("", "b "), ("k", "in "), ("", "betűk], szó"), )), (0, (("k", "end"), )),))

#kodlap([Ugyanaz a hét szó a saját kulccsal.], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elso/magyar.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "sort(szavak; by=kulcs)"), )), (0, (("", "7-element Vector{String}:"), )), (1, (("", " \"ábra\""), )), (1, (("", " \"alma\""), )), (1, (("", " \"cukor\""), )), (1, (("", " \"csillag\""), )), (1, (("", " \"oszlop\""), )), (1, (("", " \"ősz\""), )), (1, (("", " \"zebra\""), )),), repl: true)

Két hibája marad. A #emph[község] szóban a zs nem egy betű, hanem kettő, és a kettőzött betűk, mint az ssz, szintén külön szabályt kapnának. Ezt csak szótár tudná. Névsorhoz jó, szótárhoz kevés.

== Minta és szám

#kodlap([Dátum kiszedése mintával, és szám a magyar tizedesvesszős alakból.], none, "", false, ((0, (("p", "julia> "), ("", "m = match("), ("s", "r\"(\\d{4})\\. (\\w+) (\\d+)\\.\""), ("", ", "), ("s", "\"Mérve: 1956. október 23. délben\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "m["), ("n", "1"), ("", "], m["), ("n", "2"), ("", "], parse("), ("t", "Int"), ("", ", m["), ("n", "3"), ("", "])"), )), (0, (("", "(\"1956\", \"október\", 23)"), )), (0, ()), (0, (("p", "julia> "), ("", "split("), ("s", "\"Budapest;13,1;fok\""), ("", ", "), ("s", "';'"), ("", ")"), )), (0, (("", "3-element Vector{SubString{String}}:"), )), (1, (("", " \"Budapest\""), )), (1, (("", " \"13,1\""), )), (1, (("", " \"fok\""), )), (0, ()), (0, (("p", "julia> "), ("", "parse("), ("t", "Float64"), ("", ", replace("), ("s", "\"13,1\""), ("", ", "), ("s", "',' "), ("", "=> "), ("s", "'.'"), ("", "))"), )), (0, (("", "13.1"), )),), repl: true)

A #kod("split") eredménye nem #kod("String"), hanem #kod("SubString"). Nem másolja ki a darabokat, hanem az eredeti szövegre mutat, ezért gyors. Ha viszont egy nagy fájl egyetlen szavát akarod megőrizni, alakítsd át: #kod("String(darab)"), különben a szó az egész fájlt a memóriában tartja.

#kodlap([Igazított kiírás, kétféleképpen.], none, "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Printf"), )), (0, ()), (0, (("p", "julia> "), ("a", "@sprintf"), ("", "("), ("s", "\"%5.1f fok, %+.2f\""), ("", ", "), ("n", "14.442"), ("", ", "), ("n", "1.136"), ("", ")"), )), (0, (("", "\" 14.4 fok, +1.14\""), )), (0, ()), (0, (("p", "julia> "), ("", "println(rpad("), ("s", "\"Szeged\""), ("", ", "), ("n", "10"), ("", ", "), ("s", "'.'"), ("", "), lpad("), ("n", "12.9"), ("", ", "), ("n", "6"), ("", "))"), )), (0, (("", "Szeged....  12.9"), )),), repl: true)

#tabla([A leggyakoribb szövegműveletek], ([hívás], [eredmény],), (([#kod("uppercase(\"ősz\")")], [#kod("\"ŐSZ\"")],), ([#kod("strip(\"  szó \")")], [#kod("\"szó\"")],), ([#kod("startswith(\"Szeged\", \"Sz\")")], [#kod("true")],), ([#kod("occursin(\"víz\", s)")], [#kod("true")],), ([#kod("replace(\"a-", "b-", "c\", \"-\" => \"/\")")], [#kod("\"a/b/c\"")],), ([#kod("chopsuffix(\"adat.", "csv\", \".", "csv\")")], [#kod("\"adat\"")],), ([#kod("repeat(\"=\", 20)")], [húsz egyenlőségjel],), ([#kod("collect(\"tűz\")")], [három #kod("Char") egy tömbben],), ([#kod("codeunits(\"tűz\")")], [négy bájt],),), (71.45, 54.55,), egyben: true)

#doboz([Hibás bájtok], [A Julia szövege hibás UTF-8-⁠at is elvisel: beolvassa, megőrzi, és változatlanul írja vissza. Ellenőrizni az #kod("isvalid") hívással lehet. Így egy sérült fájl sem állítja meg a programot, de neked kell észrevenned.])

#place.flush()
#biz((("6.1", [A szöveg UTF-8, a sorszám a bájté, a #kod("length") a betűké.]), ("6.2", [Az összefűzés jele a #kod("*").]), ("6.3", [A #kod("split") nem másol.]), ("6.4", [A beépített rendezés nem ismeri a magyar ábécét.]),), (("6.5", [A legtöbb szövegfeldolgozáshoz a bejárás és a kereső függvények elegendők, sorszámmal ritkán kell számolni.]),), (("6.6", [A szabványos könyvtárban nincs nyelvenkénti rendezés, és a csomagtár tizenötezer neve között sem találtunk magyar szabályokat ismerő megoldást.]),))

#place.flush()
#fejezet(7, "Tömbök", [Egytől számoz, oszloponként tárol, és egyetlen ponttal elemenként dolgozik. A nyelv legtöbbet használt típusa.], c: zold)
#kodlap([Vektor, mátrix, tartomány.], [A mátrixban a szóköz az új oszlop, a pontosvessző az új sor.], "", false, ((0, (("p", "julia> "), ("", "v = ["), ("n", "3"), ("", ", "), ("n", "1"), ("", ", "), ("n", "2"), ("", "]"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 3"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (0, ()), (0, (("p", "julia> "), ("", "M = ["), ("n", "1 2 3"), ("", "; "), ("n", "4 5 6"), ("", "]"), )), (0, (("", "2×3 Matrix{Int64}:"), )), (1, (("", " 1  2  3"), )), (1, (("", " 4  5  6"), )), (0, ()), (0, (("p", "julia> "), ("", "size(M), length(M), ndims(M), eltype(M)"), )), (0, (("", "((2, 3), 6, 2, Int64)"), )), (0, ()), (0, (("p", "julia> "), ("", "t = "), ("n", "0"), ("", ":"), ("n", "0.25"), ("", ":"), ("n", "1"), )), (0, (("", "0.0:0.25:1.0"), )), (0, ()), (0, (("p", "julia> "), ("", "sizeof("), ("n", "1"), ("", ":"), ("n", "10"), ("", "^"), ("n", "9"), ("", "), sum("), ("n", "1"), ("", ":"), ("n", "10"), ("", "^"), ("n", "9"), ("", ")"), )), (0, (("", "(16, 500000000500000000)"), )),), repl: true)

Az #kod("1:10^9") egymilliárd szám, és tizenhat bájt. Csak a két végét tárolja, és tudja az összegképletet is. A tartomány mégis tömb: mindenhol használható, ahol egy vektor. Ha valóban ki kell írni a memóriába, arra a #kod("collect") való, de ritkán kell.

== Kivágni és belenézni

#kodlap([Sorszám, #kod("end"), egész sor vagy oszlop, feltétel.], none, "", false, ((0, (("p", "julia> "), ("", "v["), ("n", "1"), ("", "], v["), ("k", "end"), ("", "], v["), ("k", "end"), ("", "-"), ("n", "1"), ("", ":"), ("k", "end"), ("", "]"), )), (0, (("", "(3, 2, [1, 2])"), )), (0, ()), (0, (("p", "julia> "), ("", "M["), ("n", "2"), ("", ", :]"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 4"), )), (1, (("", " 5"), )), (1, (("", " 6"), )), (0, ()), (0, (("p", "julia> "), ("", "M[:, "), ("n", "2"), ("", ":"), ("n", "3"), ("", "]"), )), (0, (("", "2×2 Matrix{Int64}:"), )), (1, (("", " 2  3"), )), (1, (("", " 5  6"), )), (0, ()), (0, (("p", "julia> "), ("", "v[v .> "), ("n", "1"), ("", "]"), )), (0, (("", "2-element Vector{Int64}:"), )), (1, (("", " 3"), )), (1, (("", " 2"), )), (0, ()), (0, (("p", "julia> "), ("", "findall(>("), ("n", "1"), ("", "), v)"), )), (0, (("", "2-element Vector{Int64}:"), )), (1, (("", " 1"), )), (1, (("", " 3"), )),), repl: true)

A kivágás másolat. Ha beleírsz, az eredeti nem változik. Nagy tömbnél ez idő és memória, ezért van nézet is: a #kod("@view M[:, 1]") ugyanarra a memóriára mutat, és ha beleírsz, az eredeti is változik.

#doboz([Egytől vagy nullától?], [A matematika és a Fortran egytől számoz, a C és a Python nullától. A Juliában még az is lehet, hogy egy tömb sorszámai máshol kezdődnek, például mínusz tíznél. Az általános kód ezért nem ír #kod("1:length(x)") tartományt, hanem #kod("eachindex(x)") hívást. Hogy ez mennyire nem apróság, azt a 33. fejezet mutatja meg.])

== A pont

A nyelv legrövidebb jele végzi a legtöbb munkát. Ha egy függvény neve után pont áll, elemenként dolgozik. Bármelyik függvénnyel, a sajátoddal is.

#kodlap([Pont a függvény után, pont a művelet előtt, és a #kod("@."), amely mindenhová kiteszi.], none, "", false, ((0, (("p", "julia> "), ("", "gyök(x) = x < "), ("n", "0 "), ("", "? "), ("t", "missing "), ("", ": √x;"), )), (0, ()), (0, (("p", "julia> "), ("", "gyök.(["), ("n", "4"), ("", ", -"), ("n", "1"), ("", ", "), ("n", "9"), ("", "])"), )), (0, (("", "3-element Vector{Union{Missing, Float64}}:"), )), (1, (("", " 2.0"), )), (2, (("", "  missing"), )), (1, (("", " 3.0"), )), (0, ()), (0, (("p", "julia> "), ("n", "2 "), ("", ".* v .+ "), ("n", "1"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 7"), )), (1, (("", " 3"), )), (1, (("", " 5"), )), (0, ()), (0, (("p", "julia> "), ("a", "@. "), ("", "sin(v)^"), ("n", "2 "), ("", "+ cos(v)^"), ("n", "2"), )), (0, (("", "3-element Vector{Float64}:"), )), (1, (("", " 0.9999999999999999"), )), (1, (("", " 1.0"), )), (1, (("", " 1.0"), )), (0, ()), (0, (("p", "julia> "), ("", "("), ("n", "1"), ("", ":"), ("n", "4"), ("", ") .* ("), ("n", "1"), ("", ":"), ("n", "5"), ("", ")'"), )), (0, (("", "4×5 Matrix{Int64}:"), )), (1, (("", " 1  2   3   4   5"), )), (1, (("", " 2  4   6   8  10"), )), (1, (("", " 3  6   9  12  15"), )), (1, (("", " 4  8  12  16  20"), )),), repl: true)

Az utolsó egy szorzótábla. Bal oldalon oszlop áll, jobb oldalon a vessző miatt sor, és a pont kiterjeszti őket egymásra. A szabály egyszerű: ahol az egyiknek a mérete egy, ott megismétlődik.

A pontok össze is olvadnak. A #kod("2 .* v .+ 1") nem csinál előbb egy kétszeres tömböt, aztán egy másikat, hanem egyetlen ciklust, amely minden elemre mindkettőt elvégzi. Ha az eredménynek már van helye, a #kod("y .= 2 .", "* v .+ 1") új tömböt sem készít.

#kep("/02_ILLUSZTRACIOK/olvadas.svg", 126.0mm, "7.1", [Balra a külön lépésekben számoló változat, közben egy ideiglenes tömbbel. Jobbra az összeolvadt pontok: egy ciklus, egy eredmény.])

== Oszlop vagy sor

A memória egyetlen hosszú szalag. A Julia a mátrixot oszloponként fekteti rá, ahogyan a Fortran, a MATLAB és az R. A C és a NumPy soronként teszi. Ez addig mellékes, amíg nagy tömböt nem kell bejárni.

#kodlap([Ugyanaz az összeg kétféle bejárással.], [A #kod("for") utolsó változója jár a leggyorsabban.], "meres/oszlop.jl", false, ((0, (("k", "function "), ("", "oszloponként(A)"), )), (4, (("", "    s = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "j "), ("k", "in "), ("", "axes(A, "), ("n", "2"), ("", "), i "), ("k", "in "), ("", "axes(A, "), ("n", "1"), ("", ")"), )), (8, (("", "        s += A[i, j]"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "soronként(A)"), )), (4, (("", "    s = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("", "axes(A, "), ("n", "1"), ("", "), j "), ("k", "in "), ("", "axes(A, "), ("n", "2"), ("", ")"), )), (8, (("", "        s += A[i, j]"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )),))

#kodlap([Négyezerszer négyezer szám összege.], [A második sorrend minden lépésnél harminckét kilobájtot ugrik.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"meres/oszlop.jl\""), ("", "); A = rand("), ("n", "4000"), ("", ", "), ("n", "4000"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "oszloponként(A) ≈ soronként(A)"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "oszloponként(A);"), )), (2, (("", "  0.014102 seconds (1 allocation: 16 bytes)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "soronként(A);"), )), (2, (("", "  0.033576 seconds (1 allocation: 16 bytes)"), )),), repl: true)

A gép a memóriát nem számonként olvassa, hanem egész sorokban, és előre is betölti, ami következni szokott. Aki oszloponként halad, annak a következő szám már a processzor mellett van. A szabály egy mondat: a belső ciklus az első sorszámot léptesse.

#kep("/02_ILLUSZTRACIOK/oszlop.svg", 126.0mm, "7.2", [A mátrix, ahogyan látod, és ahogyan a memóriában fekszik. Az oszlop szerinti bejárás egyenletesen halad, a soronkénti ugrál.])

== Építeni, bővíteni

#kodlap([Hozzáadás, elvétel, rendezés, szűrés.], [A felkiáltójeles nevek az eredetit változtatják.], "", false, ((0, (("p", "julia> "), ("", "push!(v, "), ("n", "9"), ("", "); append!(v, ["), ("n", "5"), ("", ", "), ("n", "5"), ("", "]); v"), )), (0, (("", "6-element Vector{Int64}:"), )), (1, (("", " 3"), )), (1, (("", " 1"), )), (1, (("", " 2"), )), (1, (("", " 9"), )), (1, (("", " 5"), )), (1, (("", " 5"), )), (0, ()), (0, (("p", "julia> "), ("", "pop!(v), popfirst!(v), v"), )), (0, (("", "(5, 3, [1, 2, 9, 5])"), )), (0, ()), (0, (("p", "julia> "), ("", "sort(v; rev="), ("t", "true"), ("", "), unique(v), filter(isodd, v)"), )), (0, (("", "([9, 5, 2, 1], [1, 2, 9, 5], [1, 9, 5])"), )), (0, ()), (0, (("p", "julia> "), ("", "zeros("), ("n", "2"), ("", "), fill("), ("n", "7"), ("", ", "), ("n", "2"), ("", "), "), ("t", "Float64"), ("", "[], similar(v, "), ("n", "0"), ("", ")"), )), (0, (("", "([0.0, 0.0], [7, 7], Float64[], Int64[])"), )),), repl: true)

Egy tömb elemei egyforma típusúak, és a típus az első értékadásnál eldől. Az üres #kod("[]") ezért csapda. Az elemtípusa #kod("Any"), tehát bármi elfér benne, viszont minden eleme külön dobozba kerül. Egymillió törtnél a #kod("2 .* x .+ 1") így 0,2 helyett 25 ezredmásodpercig tart. Ha tudod, mi lesz a tömbben, írd elé: #kod("Float64[]").

#kodlap([A #kod("fill") egyetlen tömböt tesz háromszor egymás mellé.], [A leírásos alak hármat készít.], "", false, ((0, (("p", "julia> "), ("", "F = fill("), ("t", "Int"), ("", "[], "), ("n", "3"), ("", "); push!(F["), ("n", "1"), ("", "], "), ("n", "1"), ("", "); F"), )), (0, (("", "3-element Vector{Vector{Int64}}:"), )), (1, (("", " [1]"), )), (1, (("", " [1]"), )), (1, (("", " [1]"), )), (0, ()), (0, (("p", "julia> "), ("", "L = ["), ("t", "Int"), ("", "[] "), ("k", "for "), ("", "_ "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "3"), ("", "]; push!(L["), ("n", "1"), ("", "], "), ("n", "1"), ("", "); L"), )), (0, (("", "3-element Vector{Vector{Int64}}:"), )), (1, (("", " [1]"), )), (1, (("", " []"), )), (1, (("", " []"), )),), repl: true)

== Összesítés irány szerint

#kodlap([A #kod("dims") mondja meg, melyik irány tűnjön el.], none, "", false, ((0, (("p", "julia> "), ("", "sum(M), sum(M; dims="), ("n", "1"), ("", "), sum(M; dims="), ("n", "2"), ("", ")"), )), (0, (("", "(21, [5 7 9], [6; 15;;])"), )), (0, ()), (0, (("p", "julia> "), ("", "extrema(M), argmax(M), cumsum(["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "])"), )), (0, (("", "((1, 6), CartesianIndex(2, 3), [1, 3, 6])"), )), (0, ()), (0, (("p", "julia> "), ("k", "using "), ("", "Statistics; mean(M; dims="), ("n", "2"), ("", ")"), )), (0, (("", "2×1 Matrix{Float64}:"), )), (1, (("", " 2.0"), )), (1, (("", " 5.0"), )), (0, ()), (0, (("p", "julia> "), ("", "[maximum(o) "), ("k", "for "), ("", "o "), ("k", "in "), ("", "eachcol(M)]"), )), (0, (("", "3-element Vector{Int64}:"), )), (1, (("", " 4"), )), (1, (("", " 5"), )), (1, (("", " 6"), )),), repl: true)

== Mátrixként is

A pont nélküli művelet a lineáris algebra művelete. A #kod("*") mátrixszorzás, a #kod("\\") egyenletrendszert old meg, az aposztróf transzponál.

#kodlap([Két egyenlet, két ismeretlen, és az ellenőrzés.], none, "", false, ((0, (("p", "julia> "), ("", "A = ["), ("n", "2.0 1.0"), ("", "; "), ("n", "1.0 3.0"), ("", "]; b = ["), ("n", "5.0"), ("", ", "), ("n", "10.0"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "x = A \\ b"), )), (0, (("", "2-element Vector{Float64}:"), )), (1, (("", " 1.0"), )), (1, (("", " 3.0"), )), (0, ()), (0, (("p", "julia> "), ("", "A * x ≈ b"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "A * A == A .* A"), )), (0, (("", "false"), )),), repl: true)

#place.flush()
#biz((("7.1", [A tömbök egytől számozódnak, és oszloponként fekszenek a memóriában.]), ("7.2", [A kivágás másol, a #kod("@view") nem.]), ("7.3", [A pontozott műveletek egyetlen ciklussá olvadnak.]), ("7.4", [Az üres #kod("[]") elemtípusa #kod("Any").]),), (("7.5", [A belső ciklus sorrendje nagy mátrixnál többszörös különbséget okoz, a pontos szorzó a gép gyorsítótárától függ.]),), (("7.6", [Az egytől számozásról szóló vitának nincs mérhető tartalma. Aki két nyelvben dolgozik, mindkét irányban fog tévedni.]),))

#place.flush()
#fejezet(8, "Szótárak és bejárók", [A Juliában a #kod("for") nem a tömbökről szól. Bármi bejárható, ami két kérdésre tud válaszolni: mi az első, és mi jön utána.], c: zold)
A szótár kulcshoz rendel értéket. A #kod("=>") párt készít, a pár önmagában is érték, és a szótár párok gyűjteménye.

#kodlap([Szótár, lekérdezés, hiányzó kulcs.], [A #kod("get") harmadik argumentuma a válasz, ha nincs találat.], "", false, ((0, (("p", "julia> "), ("", "főváros = "), ("t", "Dict"), ("", "("), ("s", "\"Magyarország\" "), ("", "=> "), ("s", "\"Budapest\""), ("", ", "), ("s", "\"Ausztria\" "), ("", "=> "), ("s", "\"Bécs\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "főváros["), ("s", "\"Ausztria\""), ("", "]"), )), (0, (("", "\"Bécs\""), )), (0, ()), (0, (("p", "julia> "), ("", "főváros["), ("s", "\"Románia\""), ("", "]"), )), (0, (("e", "ERROR:"), ("", " KeyError: key \"Románia\" not found"), )), (0, ()), (0, (("p", "julia> "), ("", "get(főváros, "), ("s", "\"Románia\""), ("", ", "), ("s", "\"nem tudom\""), ("", "), haskey(főváros, "), ("s", "\"Ausztria\""), ("", ")"), )), (0, (("", "(\"nem tudom\", true)"), )), (0, ()), (0, (("p", "julia> "), ("", "főváros["), ("s", "\"Románia\""), ("", "] = "), ("s", "\"Bukarest\""), ("", "; length(főváros)"), )), (0, (("", "3"), )),), repl: true)

A #kod("Dict") nem őrzi meg a sorrendet. Ha kell, az OrderedCollections csomag #kod("OrderedDict") típusa megőrzi. A kulcs bármi lehet, aminek az értéke nem változik menet közben. Tömböt ne tegyél kulcsnak, mert ha később beleírsz, a szótár nem találja meg többé.

== Szavak számlálása

A feladat régi próbája a szótáraknak: melyik szó hányszor fordul elő? A szöveg Petőfi #emph[Szeptember végén] című versének első négy sora.

#kodlap([A #kod("get!") előveszi az értéket, és ha nincs, betesz egy nullát.], none, "elso/szavak.jl", false, ((0, (("k", "function "), ("", "számol(szöveg)"), )), (4, (("", "    d = "), ("t", "Dict"), ("", "{"), ("t", "String"), ("", ", "), ("t", "Int"), ("", "}()"), )), (4, (("k", "    for "), ("", "szó "), ("k", "in "), ("", "eachsplit(lowercase(szöveg), !isletter; keepempty = "), ("t", "false"), ("", ")"), )), (8, (("", "        d[szó] = get!(d, szó, "), ("n", "0"), ("", ") + "), ("n", "1"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "d"), )), (0, (("k", "end"), )),))

#kodlap([A leggyakoribb szavak.], [A #kod("last") a pár második tagja, vagyis a darabszám.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elso/szavak.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "d = számol(VERS);"), )), (0, ()), (0, (("p", "julia> "), ("", "sort(collect(d); by=last, rev="), ("t", "true"), ("", ")["), ("n", "1"), ("", ":"), ("n", "4"), ("", "]"), )), (0, (("", "4-element Vector{Pair{String, Int64}}:"), )), (7, (("", "       \"a\" => 5"), )), (5, (("", "     \"még\" => 2"), )), (1, (("", " \"amottan\" => 1"), )), (2, (("", "  \"takará\" => 1"), )), (0, ()), (0, (("p", "julia> "), ("t", "Set"), ("", "("), ("s", "\"alma\""), ("", ") ∩ "), ("t", "Set"), ("", "("), ("s", "\"kalap\""), ("", ")"), )), (0, (("", "Set{Char} with 2 elements:"), )), (2, (("", "  'l'"), )), (2, (("", "  'a'"), )),), repl: true)

A #kod("Set") olyan szótár, amelynek csak kulcsai vannak. A halmazműveletek jelei a matematikából ismerősek: #kod("∪"), #kod("∩"), #kod("⊆"), #kod("∈").

== Kettő, három, néhány érték együtt

#kodlap([Sima és neves ennes.], [A neves mezőit névvel is el lehet kérni.], "", false, ((0, (("p", "julia> "), ("", "hely = ("), ("n", "47.5"), ("", ", "), ("n", "19.05"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "szélesség, hosszúság = hely"), )), (0, (("", "(47.5, 19.05)"), )), (0, ()), (0, (("p", "julia> "), ("", "mérés = (város="), ("s", "\"Szeged\""), ("", ", fok="), ("n", "33.2"), ("", ")"), )), (0, (("", "(város = \"Szeged\", fok = 33.2)"), )), (0, ()), (0, (("p", "julia> "), ("", "mérés.fok, mérés["), ("n", "1"), ("", "]"), )), (0, (("", "(33.2, \"Szeged\")"), )), (0, ()), (0, (("p", "julia> "), ("", "(; város, fok) = mérés; város"), )), (0, (("", "\"Szeged\""), )), (0, ()), (0, (("p", "julia> "), ("", "a, b = "), ("n", "1"), ("", ", "), ("n", "2"), ("", "; a, b = b, a"), )), (0, (("", "(2, 1)"), )),), repl: true)

Az ennes nem változtatható, cserébe nem kerül semmibe: a fordító szétszedi, és a mezőit külön változóként kezeli. Egy függvény ezért nyugodtan adhat vissza két-három értéket. Ha viszont ugyanaz a neves ennes a harmadik függvényben is felbukkan, valójában típust szeretne, arról a 12. fejezet szól.

== Mi történik a for mögött

A #kod("for") két hívásra fordul. Az első megkérdezi, mi az első elem. A többi az előző válasszal kapott állapotot adja vissza, és a következőt kéri. A #kod("nothing") azt jelenti, hogy vége.

#kodlap([A bejárás kézzel, három elemen.], none, "", false, ((0, (("p", "julia> "), ("", "iterate("), ("n", "10"), ("", ":"), ("n", "12"), ("", ")"), )), (0, (("", "(10, 10)"), )), (0, ()), (0, (("p", "julia> "), ("", "iterate("), ("n", "10"), ("", ":"), ("n", "12"), ("", ", "), ("n", "10"), ("", ")"), )), (0, (("", "(11, 11)"), )), (0, ()), (0, (("p", "julia> "), ("", "iterate("), ("n", "10"), ("", ":"), ("n", "12"), ("", ", "), ("n", "12"), ("", ") === "), ("t", "nothing"), )), (0, (("", "true"), )),), repl: true)

Aki ezt a két választ megadja, annak a típusa bejárható lesz, és vele együtt minden, ami a bejárásra épül. Itt az 1. fejezet Collatz-játéka, de most a sorozat maga a tárgy, nem a hossza.

#kodlap([Bejárható sorozat.], [Az utolsó két sor azt mondja meg, hogy a hossza előre nem ismert, az elemei egészek.], "elso/collatz.jl", false, ((0, (("k", "struct "), ("t", "Collatz"), )), (4, (("", "    n::"), ("t", "Int"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "Base.iterate(c::"), ("t", "Collatz"), ("", ") = c.n, c.n"), )), (0, (("", "Base.iterate(::"), ("t", "Collatz"), ("", ", n) = n == "), ("n", "1 "), ("", "? "), ("t", "nothing "), ("", ": (k = iseven(n) ? n ÷ "), ("n", "2 "), ("", ": "), ("n", "3"), ("", "n + "), ("n", "1"), ("", "; (k, k))"), )), (0, (("", "Base.IteratorSize(::"), ("t", "Type"), ("", "{"), ("t", "Collatz"), ("", "}) = Base.SizeUnknown()"), )), (0, (("", "Base.eltype(::"), ("t", "Type"), ("", "{"), ("t", "Collatz"), ("", "}) = "), ("t", "Int"), )),))

#kodlap([Négy sornyi munka ára: gyűjtés, legnagyobb elem, összeg, sorszámozás, szűrés, mind működik.], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elso/collatz.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "collect(Collatz("), ("n", "6"), ("", "))"), )), (0, (("", "9-element Vector{Int64}:"), )), (2, (("", "  6"), )), (2, (("", "  3"), )), (1, (("", " 10"), )), (2, (("", "  5"), )), (1, (("", " 16"), )), (2, (("", "  8"), )), (2, (("", "  4"), )), (2, (("", "  2"), )), (2, (("", "  1"), )), (0, ()), (0, (("p", "julia> "), ("", "maximum(Collatz("), ("n", "27"), ("", ")), count(isodd, Collatz("), ("n", "27"), ("", "))"), )), (0, (("", "(9232, 42)"), )), (0, ()), (0, (("p", "julia> "), ("", "[i "), ("k", "for "), ("", "(i, n) "), ("k", "in "), ("", "enumerate(Collatz("), ("n", "27"), ("", ")) "), ("k", "if "), ("", "n > "), ("n", "9000"), ("", "]"), )), (0, (("", "1-element Vector{Int64}:"), )), (1, (("", " 78"), )),), repl: true)

Ezek közül egyik függvény sem tudott a Collatz típusról, amikor megírták. Csak annyit kérdeznek, hogy mi az első, és mi jön utána. A 13. fejezet az ilyen megállapodásokról szól.

#kep("/03_KEPEK_RENDEREK/fotok/kartotek.jpg", 126mm, "8.1", [A washingtoni Kongresszusi Könyvtár cédulakatalógusa. Két kérdés elég a bejárásához: melyik az első cédula, és melyik jön utána.], vag: 81.0mm)

== Lustán is lehet

A zárójeles leírás nem készít tömböt, hanem egyenként adja az elemeket annak, aki kéri. Egymilliárd elem összegéhez sem kell memória.

#kodlap([Bejárók egymásba fűzve.], [Semmi sem számolódik ki, amíg valaki el nem kéri.], "", false, ((0, (("p", "julia> "), ("", "sum("), ("n", "1"), ("", "/n^"), ("n", "2 "), ("k", "for "), ("", "n "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "10"), ("", "^"), ("n", "7"), ("", "), "), ("t", "π"), ("", "^"), ("n", "2"), ("", "/"), ("n", "6"), )), (0, (("", "(1.6449339668472596, 1.6449340668482264)"), )), (0, ()), (0, (("p", "julia> "), ("", "páratlan = Iterators.filter(isodd, Iterators.countfrom("), ("n", "1"), ("", "));"), )), (0, ()), (0, (("p", "julia> "), ("", "collect(Iterators.takewhile(<("), ("n", "12"), ("", "), páratlan))"), )), (0, (("", "6-element Vector{Int64}:"), )), (2, (("", "  1"), )), (2, (("", "  3"), )), (2, (("", "  5"), )), (2, (("", "  7"), )), (2, (("", "  9"), )), (1, (("", " 11"), )), (0, ()), (0, (("p", "julia> "), ("k", "for "), ("", "(hónap, fok) "), ("k", "in "), ("", "zip(["), ("s", "\"jan\""), ("", ", "), ("s", "\"feb\""), ("", "], [-"), ("n", "1.6"), ("", ", "), ("n", "0.4"), ("", "])"), )), (7, (("", "       "), ("", "    println(hónap, "), ("s", "\": \""), ("", ", fok)"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "jan: -1.6"), )), (0, (("", "feb: 0.4"), )), (0, ()), (0, (("p", "julia> "), ("", "collect(Iterators.partition("), ("n", "1"), ("", ":"), ("n", "7"), ("", ", "), ("n", "3"), ("", "))"), )), (0, (("", "3-element Vector{UnitRange{Int64}}:"), )), (1, (("", " 1:3"), )), (1, (("", " 4:6"), )), (1, (("", " 7:7"), )),), repl: true)

#tabla([Amit az Iterators modul és a párjai adnak], ([hívás], [mit csinál],), (([#kod("enumerate(x)")], [sorszám és elem párban],), ([#kod("zip(a, b)")], [két sorozat elemei párban, a rövidebb végéig],), ([#kod("Iterators.", "flatten(x)")], [sorozatok sorozatából egyetlen sorozat],), ([#kod("Iterators.", "product(a, b)")], [minden lehetséges pár],), ([#kod("Iterators.", "partition(x, n)")], [#kod("n") elemű darabok],), ([#kod("Iterators.", "accumulate(+, x)")], [részösszegek],), ([#kod("Iterators.", "take(x, n)"), #kod("drop")], [az első #kod("n") elem, vagy a maradék],), ([#kod("pairs(x)")], [sorszám vagy kulcs, és az érték],),), (52.04, 73.96,), egyben: true)

#doboz([A bejáró, amely elfogy], [Van, ami csak egyszer járható be: egy fájl sorai, egy hálózati kapcsolat, egy #kod("Iterators.", "Stateful"). Ha kétszer kell, gyűjtsd ki #kod("collect") hívással. A nyelv nem figyelmeztet, a második bejárás egyszerűen üres.])

== Összehajtogatni

A gyűjtésnek, összegnek, maximumnak közös formája van: sok elemből egy lesz, egy kétváltozós függvénnyel.

#kodlap([Összehajtás.], [Az #kod("init") a kezdőérték, és üres gyűjteménynél egyben a válasz.], "", false, ((0, (("p", "julia> "), ("", "reduce(*, "), ("n", "1"), ("", ":"), ("n", "5"), ("", ")"), )), (0, (("", "120"), )), (0, ()), (0, (("p", "julia> "), ("", "foldl((a, b) -> "), ("n", "10"), ("", "a + b, ["), ("n", "1"), ("", ", "), ("n", "9"), ("", ", "), ("n", "5"), ("", ", "), ("n", "6"), ("", "])"), )), (0, (("", "1956"), )), (0, ()), (0, (("p", "julia> "), ("", "mapreduce(length, max, ["), ("s", "\"tél\""), ("", ", "), ("s", "\"tavasz\""), ("", ", "), ("s", "\"nyár\""), ("", "])"), )), (0, (("", "6"), )), (0, ()), (0, (("p", "julia> "), ("", "sum("), ("t", "Int"), ("", "[]), maximum("), ("t", "Int"), ("", "[]; init="), ("n", "0"), ("", ")"), )), (0, (("", "(0, 0)"), )), (0, ()), (0, (("p", "julia> "), ("", "maximum("), ("t", "Int"), ("", "[])"), )), (0, (("e", "ERROR:"), ("", " ArgumentError: reducing over an empty collection is not allowed; consider supplying `init` to the reducer"), )),), repl: true)

A #kod("foldl") biztosan balról jobbra halad. A #kod("reduce") nem ígér sorrendet, ezért csak olyan művelettel használd, amelynél mindegy, hogyan zárójelezed. Cserébe gyorsabb lehet, és törtek összegénél pontosabb is.

#place.flush()
#biz((("8.1", [A #kod("for") az #kod("iterate") függvényre fordul, és ami azt megvalósítja, minden bejáróval együttműködik.]), ("8.2", [A #kod("Dict") sorrendje nem meghatározott.]), ("8.3", [A zárójeles leírás nem készít tömböt.]), ("8.4", [A #kod("reduce") nem ígér sorrendet, a #kod("foldl") igen.]),), (("8.5", [Egy keresés a szótárban ezen a gépen egy-három milliárdod másodperc, ezért ritkán érdemes helyette mást kitalálni.]),), (("8.6", [Kellene-⁠e a nyelvnek figyelmeztetnie, ha egy egyszer bejárható sorozatot másodszor is bejársz? Ma semmi sem jelzi, és ebből valódi hibák lettek~#hiv(42).]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [Az elosztó], 2, kek, ((9, [Függvények és metódusok]), (10, [A típusok fája]), (11, [Többszörös elosztás]), (12, [Saját típusok]), (13, [Szerződések, papír nélkül]), (14, [Makrók]),))

#fejezet(9, "Függvények és metódusok", [A függvény egy név, a metódus egy vágány. Aki a kettőt külön tartja a fejében, annak a nyelv fele már megvan.], c: kek)
A legtöbb nyelvben egy névhez egy függvény tartozik. A Juliában a név csak gyűjtőhely. A mögötte álló változatokat metódusnak hívják, és mindegyik megmondja, milyen argumentumokra vállalkozik.

#kodlap([Egy név, három metódus.], [A típus nélküli argumentum bármit elfogad.], "", false, ((0, (("p", "julia> "), ("", "leír(x::"), ("t", "Integer"), ("", ") = "), ("s", "\"egész, értéke $x\""), )), (0, (("", "leír (generic function with 1 method)"), )), (0, ()), (0, (("p", "julia> "), ("", "leír(x::"), ("t", "AbstractFloat"), ("", ") = "), ("s", "\"tört, értéke $x\""), )), (0, (("", "leír (generic function with 2 methods)"), )), (0, ()), (0, (("p", "julia> "), ("", "leír(x) = "), ("s", "\"valami más: $"), ("", "(typeof(x))"), ("s", "\""), )), (0, (("", "leír (generic function with 3 methods)"), )), (0, ()), (0, (("p", "julia> "), ("", "leír("), ("n", "3"), ("", "), leír("), ("n", "0.5"), ("", "), leír("), ("s", "\"szó\""), ("", ")"), )), (0, (("", "(\"egész, értéke 3\", \"tört, értéke 0.5\", \"valami más: String\")"), )), (0, ()), (0, (("p", "julia> "), ("", "methods(leír)"), )), (0, (("", "# 3 methods for generic function \"leír\" from Main:"), )), (1, (("", " [1] leír(x::AbstractFloat)"), )), (5, (("", "     @ REPL[2]:1"), )), (1, (("", " [2] leír(x::Integer)"), )), (5, (("", "     @ REPL[1]:1"), )), (1, (("", " [3] leír(x)"), )), (5, (("", "     @ REPL[3]:1"), )),), repl: true)

Figyeld meg a harmadik sor válaszát: #emph[generic function with 3 methods]. Nem három függvény van, hanem egy, három változattal. A hívásnál a gép a legszűkebb illeszkedőt választja. A #kod("3") egész, tehát az elsőre megy, bár a harmadik is elfogadná.

#kepalvo("/03_KEPEK_RENDEREK/fotok/toronyor.jpg", 78.0mm, "9.1", [R. W. Mayberry toronyőr a Proviso pályaudvaron, 1943 májusában. A dombnál ő kezeli a fékeket és a váltókat. A Juliában ez az elosztó munkája.])

== Megírni háromféleképpen

#kodlap([Hosszú alak, rövid alak, név nélküli függvény, és a #kod("do") blokk, amely az első argumentum helyére kerül.], none, "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "hőérzet(t, szél)"), )), (7, (("", "       "), ("", "    t > "), ("n", "10 "), ("", "&& "), ("k", "return "), ("", "float(t)"), )), (7, (("", "       "), ("k", "    return "), ("n", "13.12 "), ("", "+ "), ("n", "0.6215"), ("", "t - "), ("n", "11.37"), ("", "szél^"), ("n", "0.16 "), ("", "+ "), ("n", "0.3965"), ("", "t * szél^"), ("n", "0.16"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "hőérzet(-"), ("n", "5"), ("", ", "), ("n", "30"), ("", ")"), )), (0, (("", "-12.996724811921073"), )), (0, ()), (0, (("p", "julia> "), ("", "filter(x -> x > "), ("n", "20"), ("", ", ["), ("n", "18.2"), ("", ", "), ("n", "24.0"), ("", ", "), ("n", "31.5"), ("", "])"), )), (0, (("", "2-element Vector{Float64}:"), )), (1, (("", " 24.0"), )), (1, (("", " 31.5"), )), (0, ()), (0, (("p", "julia> "), ("", "map(["), ("n", "1"), ("", ", "), ("n", "4"), ("", ", "), ("n", "9"), ("", "]) "), ("k", "do "), ("", "n"), )), (7, (("", "       "), ("", "    gyök = isqrt(n)"), )), (7, (("", "       "), ("s", "    \"$n = $gyök × $gyök\""), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "3-element Vector{String}:"), )), (1, (("", " \"1 = 1 × 1\""), )), (1, (("", " \"4 = 2 × 2\""), )), (1, (("", " \"9 = 3 × 3\""), )),), repl: true)

A függvény az utolsó kifejezés értékét adja vissza, a #kod("return") csak akkor kell, ha korábban akarsz kilépni. Hosszabb függvénynél mégis érdemes kiírni, mert megmutatja, mit szántál eredménynek. A #kod("do") blokk ugyanaz, mint a név nélküli függvény, csak több sort is elbír. Fájlnyitásnál mindig ezt használd, mert a blokk végén hiba esetén is bezárul a fájl: #kod("open(\"adat.", "csv\") do f … end").

== Argumentumok

#kodlap([Alapérték, kulcsszavas argumentum a pontosvessző után, és tetszőleges számú érték.], none, "", false, ((0, (("p", "julia> "), ("", "díj(km, alap="), ("n", "1100"), ("", "; éjszaka="), ("t", "false"), ("", ") = alap + "), ("n", "440"), ("", "km * (éjszaka ? "), ("n", "1.4 "), ("", ": "), ("n", "1"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "díj("), ("n", "5"), ("", "), díj("), ("n", "5"), ("", ", "), ("n", "0"), ("", "), díj("), ("n", "5"), ("", "; éjszaka="), ("t", "true"), ("", ")"), )), (0, (("", "(3300, 2200, 4180.0)"), )), (0, ()), (0, (("p", "julia> "), ("", "length(methods(díj))"), )), (0, (("", "2"), )), (0, ()), (0, (("p", "julia> "), ("", "átlag(első, többi...) = (első + sum(többi; init="), ("n", "0"), ("", ")) / ("), ("n", "1 "), ("", "+ length(többi));"), )), (0, ()), (0, (("p", "julia> "), ("", "átlag("), ("n", "3"), ("", ", "), ("n", "4"), ("", ", "), ("n", "8"), ("", "), átlag(["), ("n", "10"), ("", ", "), ("n", "20"), ("", "]...)"), )), (0, (("", "(5.0, 15.0)"), )),), repl: true)

Az alapérték egyszerű rövidítés: a gép két metódust készít belőle, egyet a teljes, egyet a rövidebb híváshoz. A kulcsszavas argumentum más. Név szerint adják át, a sorrendje mindegy, és nem vesz részt a metódus kiválasztásában. Ha valaminek a típusától függ, mit kell tenni, az ne kulcsszó legyen.

A három pont befelé gyűjt, kifelé szétszed. Az #kod("átlag([10, 20]...)") ugyanaz, mint az #kod("átlag(10, 20)"). Rövid listával kényelmes, hosszúval lassú, ott adj át tömböt.

== A függvény is érték

#kodlap([Összetétel, cső, félig kitöltött függvény.], [A #kod("∘") jele #kod("\\circ").], "", false, ((0, (("p", "julia> "), ("", "(sqrt ∘ abs)(-"), ("n", "16"), ("", ")"), )), (0, (("", "4.0"), )), (0, ()), (0, (("p", "julia> "), ("", "["), ("n", "3"), ("", ", -"), ("n", "7"), ("", ", "), ("n", "5"), ("", "] .|> abs |> maximum"), )), (0, (("", "7"), )), (0, ()), (0, (("p", "julia> "), ("", "count(<("), ("n", "0"), ("", "), [-"), ("n", "3.1"), ("", ", "), ("n", "2.0"), ("", ", -"), ("n", "0.5"), ("", "])"), )), (0, (("", "2"), )), (0, ()), (0, (("p", "julia> "), ("", "sort(["), ("s", "\"Pécs\""), ("", ", "), ("s", "\"Kecskemét\""), ("", ", "), ("s", "\"Vác\""), ("", "]; by=length)"), )), (0, (("", "3-element Vector{String}:"), )), (1, (("", " \"Vác\""), )), (1, (("", " \"Pécs\""), )), (1, (("", " \"Kecskemét\""), )), (0, ()), (0, (("p", "julia> "), ("", "+("), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "), map(max, ["), ("n", "1"), ("", ", "), ("n", "9"), ("", "], ["), ("n", "5"), ("", ", "), ("n", "5"), ("", "])"), )), (0, (("", "(6, [5, 9])"), )),), repl: true)

A #kod("<(0)") olyan függvény, amelynek a jobb oldala már ki van töltve, tehát azt kérdezi: kisebb nullánál? Az utolsó sor mutatja, hogy a művelet sem kivétel. A #kod("+") közönséges függvény, csak két értéke közé is írható. Sajátot is lehet: a #kod("⊕"), a #kod("≺") és még jó néhány matematikai jel szabadon felhasználható műveletnek.

== Egy függvény leírása

#kodlap([A leírás a függvény elé írt szöveg.], [A súgó ugyanúgy mutatja, mint a beépítettekét.], "", false, ((0, (("p", "julia> "), ("s", "\"Fahrenheitből Celsius.\" "), ("", "celsius(f) = (f - "), ("n", "32"), ("", ") / "), ("n", "1.8"), ("", ";"), )), (0, ()), (0, (("n", "help?> "), ("", "celsius"), )), (2, (("", "  Fahrenheitből Celsius."), )),), repl: true)

#tabla([Szokások, amelyeket a gép nem ellenőriz, de mindenki vár], ([szokás], [példa],), (([a függvény neve kisbetűs, aláhúzás csak ha muszáj], [#kod("eachcol"), #kod("evi_kozep")],), ([a típus neve nagybetűvel indul], [#kod("DataFrame"), #kod("Hofok")],), ([a #kod("!") végű név megváltoztatja az első argumentumát], [#kod("sort!(v)")],), ([az igen-nem kérdés #kod("is") vagy #kod("has") előtagot kap], [#kod("isempty"), #kod("haskey")],), ([a függvény az első argumentum, a cél a második], [#kod("open(f, út)"), #kod("map(f, x)"), #kod("print(io, x)")],),), (69.96, 56.04,), egyben: true)

== Hány metódusa van egy függvénynek?

Megszámoltam a nyelv alapkönyvtárát. A #kod("Base") és a #kod("Core") modulban 3072 olyan függvény van, amelynek metódusa is van, együtt 12 788 metódussal. A függvények 59 százalékának csak egy van. A maradék viszont messzire nyúlik: a #kod("getindex") 195, a #kod("*") 185, a #kod("show") 240, az #kod("iterate") 281 változatban él, és minden betöltött csomag hozzájuk ír.

#kep("/02_ILLUSZTRACIOK/metodusok.svg", 126.0mm, "9.2", [A függvények száma aszerint, hogy hány metódusuk van. A nyelv magja kevés, sokszorosan bővített név köré épül.])

Ebből következik egy jó tanács. Mielőtt új függvénynevet találsz ki, nézd meg, nincs-⁠e már rá való. Ha a típusodnak van hossza, a #kod("length") kapjon új metódust, ne szülessen #kod("hossza"). Így mások kódja is érteni fogja, amit csináltál. A 12. és a 13. fejezet erre épül.

#doboz([Hol nem érdemes típust írni], [A #kod("hőérzet(t, szél)") fejében nincs típus, és ettől nem lassabb. A Julia a híváskor látja, mit kapott, és ahhoz fordít. Típust akkor írj, ha több metódus közül kell választani, vagy ha a rossz hívást korán akarod elkapni. Aki #kod("Float64") szót ír mindenhová, az csak annyit ér el, hogy a függvénye egész számmal nem hívható.])

#place.flush()
#biz((("9.1", [Egy függvénynek több metódusa lehet, és a hívás a legszűkebb illeszkedőt futtatja.]), ("9.2", [A kulcsszavas argumentum nem vesz részt a választásban.]), ("9.3", [Az alapérték külön metódust hoz létre.]), ("9.4", [A függvény fejébe írt típus nem gyorsít.]),), (("9.5", [Ha egy függvényednek ötnél több helye van a hívásban, valószínűleg típus akar lenni belőle.]),), (("9.6", [Hol a határ egy név jelentésének tágítása és a visszaélés között? A nyelv nem mondja meg, a csomagok szerzői között vita van róla.]),))

#place.flush()
#fejezet(10, "A típusok fája", [Minden értéknek egyetlen valódi típusa van, a típusoknak pedig családfájuk. A tetején az Any áll, a leveleken az, ami a memóriában fekszik.], c: kek)
#kodlap([Egy szám és az ősei.], [A #kod("<:") azt kérdezi, hogy az egyik típus a másik alá tartozik-⁠e.], "", false, ((0, (("p", "julia> "), ("", "typeof("), ("n", "42"), ("", ")"), )), (0, (("", "Int64"), )), (0, ()), (0, (("p", "julia> "), ("", "supertypes("), ("t", "Int"), ("", ")"), )), (0, (("", "(Int64, Signed, Integer, Real, Number, Any)"), )), (0, ()), (0, (("p", "julia> "), ("t", "Int "), ("", "<: "), ("t", "Real"), ("", ", "), ("n", "42 "), ("k", "isa "), ("t", "Integer"), ("", ", "), ("t", "Float64 "), ("", "<: "), ("t", "Integer"), )), (0, (("", "(true, true, false)"), )), (0, ()), (0, (("p", "julia> "), ("", "subtypes("), ("t", "AbstractFloat"), ("", ")"), )), (0, (("", "5-element Vector{Any}:"), )), (1, (("", " BigFloat"), )), (1, (("", " Core.BFloat16"), )), (1, (("", " Float16"), )), (1, (("", " Float32"), )), (1, (("", " Float64"), )),), repl: true)

Kétféle típus van. A konkrétnak lehet értéke, a memóriában pontosan ismert alakja van, és nem lehet leszármazottja. Az elvontnak értéke nincs, csak leszármazottai: arra való, hogy egyszerre több konkrét típusról beszélhess. Az #kod("Int64") konkrét, az #kod("Integer") elvont.

Aki más nyelvből jön, annak ez a legnagyobb meglepetés: valódi típusból nem lehet származtatni. Nincs #kod("Hallgató"), amely az #kod("Ember") mezőit örökli. Öröklődni csak viselkedés öröklődik, úgy, hogy a metódus az elvont ősre íródik. Az adatot összerakni kell: a hallgatónak legyen egy #kod("ember") mezője.

#doboz([Miért nem?], [Mert így a fordító biztos lehet a dolgában. Ha egy tömb elemtípusa #kod("Float64"), akkor abban nem lapulhat semmilyen leszármazott, tehát a számok egymás mellé tehetők, doboz nélkül. A sebesség ára az öröklés.])

== Típus, amelynek paramétere van

A #kod("Vector{Int}") egy típuscsalád tagja. A kapcsos zárójelben az elem típusa áll, és ez az értékkel együtt végig ismert. Itt jön a könyv leggyakoribb félreértése.

#kodlap([Az egész valós, az egészek vektora mégsem valósak vektora.], none, "", false, ((0, (("p", "julia> "), ("t", "Int "), ("", "<: "), ("t", "Real"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("t", "Vector"), ("", "{"), ("t", "Int"), ("", "} <: "), ("t", "Vector"), ("", "{"), ("t", "Real"), ("", "}"), )), (0, (("", "false"), )), (0, ()), (0, (("p", "julia> "), ("t", "Vector"), ("", "{"), ("t", "Int"), ("", "} <: "), ("t", "Vector"), ("", "{<:"), ("t", "Real"), ("", "}"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "összeg(x::"), ("t", "Vector"), ("", "{"), ("t", "Real"), ("", "}) = sum(x);"), )), (0, ()), (0, (("p", "julia> "), ("", "összeg(["), ("n", "1.5"), ("", ", "), ("n", "2.5"), ("", "])"), )), (0, (("e", "ERROR:"), ("", " MethodError: no method matching összeg(::Vector{Float64})"), )), (0, (("", "The function `összeg` exists, but no method is defined for this combination of argument types."), )), (0, (("", "⋮"), )), (0, ()), (0, (("p", "julia> "), ("", "összeg(x::"), ("t", "Vector"), ("", "{<:"), ("t", "Real"), ("", "}) = sum(x); összeg(["), ("n", "1.5"), ("", ", "), ("n", "2.5"), ("", "])"), )), (0, (("", "4.0"), )),), repl: true)

A #kod("Vector{Real}") olyan vektor, amelybe bármilyen valós szám betehető: egymás mellett egész, tört, hányados. Az egészek vektorába tört nem fér, tehát az nem lehet ugyanaz a dolog. A #kod("Vector{<:", "Real}") mást mond: olyan vektor, amelynek az elemtípusa a valósak közül való, mindegy, melyik. Függvény fejébe szinte mindig ez kell.

#kep("/02_ILLUSZTRACIOK/invariancia.svg", 126.0mm, "10.1", [A #kod("Vector{Real}") egyetlen típus a sok közül, a #kod("Vector{<:", "Real}") az egész csoport.])

Ha az elemtípusra a függvény belsejében is szükség van, nevet kap a #kod("where") szóval.

#kodlap([A #kod("T") az elem típusa.], [A második metódus csak akkor illik, ha a két vektor elemtípusa egyforma.], "", false, ((0, (("p", "julia> "), ("", "elem(x::"), ("t", "AbstractVector"), ("", "{"), ("t", "T"), ("", "}) "), ("k", "where "), ("", "{"), ("t", "T"), ("", "} = T;"), )), (0, ()), (0, (("p", "julia> "), ("", "elem(["), ("n", "1"), ("", ", "), ("n", "2"), ("", "]), elem("), ("n", "0"), ("", ":"), ("n", "0.1"), ("", ":"), ("n", "1"), ("", "), elem(["), ("s", "\"a\""), ("", "])"), )), (0, (("", "(Int64, Float64, String)"), )), (0, ()), (0, (("p", "julia> "), ("", "fűz(a::"), ("t", "Vector"), ("", "{"), ("t", "T"), ("", "}, b::"), ("t", "Vector"), ("", "{"), ("t", "T"), ("", "}) "), ("k", "where "), ("", "{"), ("t", "T"), ("", "} = "), ("s", "\"egyforma: $T\""), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "fűz(a, b) = "), ("s", "\"különböző\""), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "fűz(["), ("n", "1"), ("", "], ["), ("n", "2"), ("", "]), fűz(["), ("n", "1"), ("", "], ["), ("n", "2.0"), ("", "])"), )), (0, (("", "(\"egyforma: Int64\", \"különböző\")"), )),), repl: true)

== Vagy-vagy

#kodlap([A #kod("Union") két típus közül bármelyiket megengedi.], [A hiányzó adat így fér a számok közé.], "", false, ((0, (("p", "julia> "), ("", "eltype(["), ("n", "1.5"), ("", ", "), ("t", "missing"), ("", ", "), ("n", "2.0"), ("", "])"), )), (0, (("", "Union{Missing, Float64}"), )), (0, ()), (0, (("p", "julia> "), ("", "hossz(x::"), ("t", "Union"), ("", "{"), ("t", "String"), ("", ","), ("t", "Nothing"), ("", "}) = x === "), ("t", "nothing "), ("", "? "), ("n", "0 "), ("", ": length(x);"), )), (0, ()), (0, (("p", "julia> "), ("", "hossz("), ("s", "\"tél\""), ("", "), hossz("), ("t", "nothing"), ("", ")"), )), (0, (("", "(3, 0)"), )), (0, ()), (0, (("p", "julia> "), ("t", "Union"), ("", "{} <: "), ("t", "Int"), ("", ", "), ("t", "Int "), ("", "<: "), ("t", "Any"), )), (0, (("", "(true, true)"), )),), repl: true)

A #kod("Union{Missing, Float64}") tömb nem lassú. A gép egy bájtban jegyzi meg, melyik eset áll fenn, és a két ágra külön kódot készít. Három-négy tagig ez jól működik, fölötte már nem.

A fa két vége is típus. Az #kod("Any") mindent tartalmaz. A #kod("Union{}") semmit, nincs értéke, és mindennek leszármazottja. Ha egy függvény eredményének típusa #kod("Union{}"), akkor biztosan hibával áll meg, vagy sosem tér vissza.

== Szám a típusban

A paraméter nem csak típus lehet. Egy tömb típusában benne van a dimenziók száma, az ennesében a hossza. Ezért tudja a fordító, hogy egy három számból álló ennes pontosan huszonnégy bájt.

#kodlap([A típus elárulja a dimenziót és a hosszt.], none, "", false, ((0, (("p", "julia> "), ("", "typeof(zeros("), ("n", "2"), ("", ", "), ("n", "2"), ("", ")), typeof(("), ("n", "1"), ("", ", "), ("n", "2.0"), ("", "))"), )), (0, (("", "(Matrix{Float64}, Tuple{Int64, Float64})"), )), (0, ()), (0, (("p", "julia> "), ("t", "NTuple"), ("", "{"), ("n", "3"), ("", ","), ("t", "Float64"), ("", "}, sizeof("), ("t", "NTuple"), ("", "{"), ("n", "3"), ("", ","), ("t", "Float64"), ("", "})"), )), (0, (("", "(Tuple{Float64, Float64, Float64}, 24)"), )), (0, ()), (0, (("p", "julia> "), ("", "dim(::"), ("t", "AbstractArray"), ("", "{"), ("t", "T"), ("", ","), ("t", "N"), ("", "}) "), ("k", "where "), ("", "{"), ("t", "T"), ("", ","), ("t", "N"), ("", "} = N; dim(zeros("), ("n", "2"), ("", ", "), ("n", "2"), ("", ", "), ("n", "2"), ("", "))"), )), (0, (("", "3"), )),), repl: true)

Ne ess túlzásba. Ha minden méretet a típusba írsz, minden méretre külön gépi kód készül, és a fordítás tovább tart, mint a számolás. A kis, állandó méretű vektorokhoz viszont ez a jó út, a StaticArrays csomag erre épül. A csomagtárban ennél a csomagnál több közvetlen felhasználója egyetlen másiknak sincs.

== A fa a gépben

Egy frissen indított Julia 9537 típust ismer. Ebből 8649 egy-egy függvényé, mert minden függvénynek saját típusa van: ez teszi lehetővé, hogy a fordító a #kod("map(f, x)") hívásnál is tudja, melyik #kod("f") fut. A maradék 888 fér rá a könyv első előzékére. Az a rajz nem dísz, hanem adat, a nyelv maga sorolta fel.

#tabla([Melyiket írd a fejlécbe], ([ha ezt akarod], [ezt írd],), (([bármilyen szám], [#kod("x::Number")],), ([bármilyen valós szám], [#kod("x::Real")],), ([bármilyen tömb], [#kod("x::", "Abstract", "Array")],), ([bármilyen vektor, amelynek valósak az elemei], [#kod("x::", "Abstract", "Vector{<:", "Real}")],), ([bármilyen szöveg], [#kod("s::", "Abstract", "String")],), ([szám vagy hiányzó], [#kod("x::", "Union{Real,Missing}")],), ([mindegy], [semmit],),), (73.16, 52.84,), egyben: true)

A táblázat közös tanulsága: elvontat írj, ne konkrétat. A #kod("Vector{Float64}") kizárja a tartományt, a nézetet, a grafikus kártyán fekvő tömböt és az 1. fejezet óta ígért minden általánosságot.

#place.flush()
#biz((("10.1", [Értéke csak konkrét típusnak van, konkrét típusból nem lehet származtatni.]), ("10.2", [A paraméteres típusok nem követik a paraméterük leszármazását: #kod("Vector{Int}") nem #kod("Vector{Real}").]), ("10.3", [A #kod("Vector{<:", "Real}") a teljes csoport.]),), (("10.4", [A legtöbb csomag megél egy-két szintnyi elvont típussal.]), ("10.5", [A mély fa ritkán hasznos, mert egy típusnak csak egy közvetlen őse lehet.]),), (("10.6", [Kellene-⁠e a nyelvbe több ős vagy ellenőrzött szerződés? Régi kérés, több terv is készült rá, döntés nincs.]),))

#place.flush()
#fejezet(11, "Többszörös elosztás", [A legtöbb nyelv az első szereplőt kérdezi meg, mit tegyen. A Julia az összeset, és ebből következik szinte minden, amiben más.], c: kek)
Gondolj egy rendező pályaudvarra. A kocsik egyenként gurulnak le a dombról, és mindegyik más vágányra kerül. A mozdonyvezető nem dönt, a váltó sem: a kocsi úti célja dönt. A Juliában a függvény a domb, a metódusok a vágányok, és a kocsi rakománya az argumentumok típusa. Nem az első argumentumé, hanem mindegyiké.

#kep("/03_KEPEK_RENDEREK/fotok/valtok.jpg", 126mm, "11.1", [A chicagói magasvasút csomópontja a belváros északnyugati sarkán. Sok út vezet át rajta, de egy szerelvény mindig csak az egyiken megy.], vag: 78.6mm)

== Két alakzat találkozik

Érintkezik-⁠e két alakzat? A kérdésre nem lehet úgy felelni, hogy csak az egyiket nézed. Kör és kör, kör és téglalap, téglalap és téglalap: három különböző számítás.

#kodlap([Két alakzat közös őssel.], none, "elosztas/alakzat.jl", false, ((0, (("k", "abstract type "), ("t", "Alakzat "), ("k", "end"), )), (0, ()), (0, (("k", "struct "), ("t", "Kör "), ("", "<: "), ("t", "Alakzat"), )), (4, (("", "    x::"), ("t", "Float64"), )), (4, (("", "    y::"), ("t", "Float64"), )), (4, (("", "    r::"), ("t", "Float64"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "struct "), ("t", "Téglalap "), ("", "<: "), ("t", "Alakzat  "), ("c", "# (x, y) a bal alsó sarok"), )), (4, (("", "    x::"), ("t", "Float64"), )), (4, (("", "    y::"), ("t", "Float64"), )), (4, (("", "    széles::"), ("t", "Float64"), )), (4, (("", "    magas::"), ("t", "Float64"), )), (0, (("k", "end"), )),))

#kodlap([Négy metódus egy névhez.], [Az utolsó a fordított sorrendet vezeti vissza a már megírtra.], "elosztas/alakzat.jl", false, ((0, (("", "érintkezik(a::"), ("t", "Kör"), ("", ", b::"), ("t", "Kör"), ("", ") = hypot(a.x - b.x, a.y - b.y) <= a.r + b.r"), )), (0, ()), (0, (("k", "function "), ("", "érintkezik(a::"), ("t", "Téglalap"), ("", ", b::"), ("t", "Téglalap"), ("", ")"), )), (4, (("k", "    return "), ("", "a.x <= b.x + b.széles && b.x <= a.x + a.széles &&"), )), (8, (("", "        a.y <= b.y + b.magas && b.y <= a.y + a.magas"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "érintkezik(k::"), ("t", "Kör"), ("", ", t::"), ("t", "Téglalap"), ("", ")"), )), (4, (("", "    dx = k.x - clamp(k.x, t.x, t.x + t.széles)"), )), (4, (("", "    dy = k.y - clamp(k.y, t.y, t.y + t.magas)"), )), (4, (("k", "    return "), ("", "hypot(dx, dy) <= k.r"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "érintkezik(a::"), ("t", "Alakzat"), ("", ", b::"), ("t", "Alakzat"), ("", ") = érintkezik(b, a)  "), ("c", "# fordított sorrend"), )),))

#kodlap([A hívó nem választ, csak kérdez.], [A gép mindkét típust nézi.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elosztas/alakzat.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "k = Kör("), ("n", "0"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", "); t = Téglalap("), ("n", "0.5"), ("", ", "), ("n", "0.5"), ("", ", "), ("n", "2"), ("", ", "), ("n", "2"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "érintkezik(k, t), érintkezik(t, k), érintkezik(k, Kör("), ("n", "5"), ("", ", "), ("n", "0"), ("", ", "), ("n", "1"), ("", "))"), )), (0, (("", "(true, true, false)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@which "), ("", "érintkezik(t, k)"), )), (0, (("", "érintkezik(a::Alakzat, b::Alakzat)"), )), (5, (("", "     @ Main ~/peldak/elosztas/alakzat.jl:33"), )),), repl: true)

Az utolsó sor mutatja, hogy a #kod("(t, k)") hívás a legtágabb metódushoz fut be, az pedig megfordítja a sorrendet. Az objektumokra épülő nyelvekben ez a feladat kínos. A #kod("kör.", "érintkezik(másik)") hívás csak a kör típusát nézi, a másikét a metódus belsejében, elágazással vagy egy második hívással kell kideríteni. Ingalls 1986-⁠os cikke éppen erre a kerülőútra adott módszert~#hiv(21).

== A harmadik fél

Most lépj a másik oldalra. Találtál egy csomagot, amelyben ez a kód van, és pontokkal is dolgoznál. A csomagot nem írhatod át. Kellene egy új művelet is, a terület, amelyre a szerző nem gondolt.

#kodlap([Új típus a régi művelethez, új művelet a régi típusokhoz, az eredeti fájl érintése nélkül.], none, "elosztas/pont.jl", false, ((0, (("k", "struct "), ("t", "Pont "), ("", "<: "), ("t", "Alakzat"), )), (4, (("", "    x::"), ("t", "Float64"), )), (4, (("", "    y::"), ("t", "Float64"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "érintkezik(p::"), ("t", "Pont"), ("", ", k::"), ("t", "Kör"), ("", ") = érintkezik(Kör(p.x, p.y, "), ("n", "0"), ("", "), k)"), )), (0, (("", "érintkezik(p::"), ("t", "Pont"), ("", ", t::"), ("t", "Téglalap"), ("", ") = érintkezik(Kör(p.x, p.y, "), ("n", "0"), ("", "), t)"), )), (0, (("", "érintkezik(p::"), ("t", "Pont"), ("", ", q::"), ("t", "Pont"), ("", ") = p == q"), )), (0, ()), (0, (("", "terület(k::"), ("t", "Kör"), ("", ") = "), ("t", "π "), ("", "* k.r^"), ("n", "2"), )), (0, (("", "terület(t::"), ("t", "Téglalap"), ("", ") = t.széles * t.magas"), )), (0, (("", "terület(::"), ("t", "Pont"), ("", ") = "), ("n", "0.0"), )),))

#kodlap([Vegyes gyűjtemény, minden pár a saját metódusát kapja.], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elosztas/pont.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "dolgok = [k, t, Pont("), ("n", "2"), ("", ", "), ("n", "2"), ("", ")];"), )), (0, ()), (0, (("p", "julia> "), ("", "eltype(dolgok)"), )), (0, (("", "Alakzat"), )), (0, ()), (0, (("p", "julia> "), ("", "[érintkezik(a, b) "), ("k", "for "), ("", "a "), ("k", "in "), ("", "dolgok, b "), ("k", "in "), ("", "dolgok]"), )), (0, (("", "3×3 Matrix{Bool}:"), )), (1, (("", " 1  1  0"), )), (1, (("", " 1  1  1"), )), (1, (("", " 0  1  1"), )), (0, ()), (0, (("p", "julia> "), ("", "sum(terület, dolgok)"), )), (0, (("", "7.141592653589793"), )),), repl: true)

A programozásban ennek a feladatnak neve van: a kifejezés problémája. Az objektumos nyelvekben új típust könnyű hozzáadni, új műveletet nehéz. A függvényes nyelvekben fordítva. A többszörös elosztásnál mindkettő egy-egy új sor, és bárki írhatja. A Julia csomagjai ezért illeszkednek egymáshoz: a mértékegységes szám, a bizonytalan szám és a differenciálegyenlet-megoldó szerzői nem egyeztettek, a típusaik mégis együtt futnak.

#kep("/02_ILLUSZTRACIOK/racs.svg", 126.0mm, "11.2", [Melyik metódus fut? A sor az első, az oszlop a második argumentum típusa. A szürke mezőkben a tartalék dolgozik, amely megfordítja a sorrendet.])

== A legszűkebb nyer

A választás szabálya egyszerű: az illeszkedő metódusok közül a legszűkebb fut. Néha nincs legszűkebb.

#kodlap([Két metódus, egyik sem szűkebb a másiknál.], [A gép nem találgat.], "", false, ((0, (("p", "julia> "), ("", "f(x::"), ("t", "Integer"), ("", ", y) = "), ("s", "\"az első egész\""), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "f(x, y::"), ("t", "Integer"), ("", ") = "), ("s", "\"a második egész\""), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "f("), ("n", "1"), ("", ", "), ("s", "\"a\""), ("", "), f("), ("s", "\"a\""), ("", ", "), ("n", "1"), ("", ")"), )), (0, (("", "(\"az első egész\", \"a második egész\")"), )), (0, ()), (0, (("p", "julia> "), ("", "f("), ("n", "1"), ("", ", "), ("n", "2"), ("", ")"), )), (0, (("e", "ERROR:"), ("", " MethodError: f(::Int64, ::Int64) is ambiguous."), )), (0, ()), (0, (("", "Candidates:"), )), (2, (("", "  f(x, y::Integer)"), )), (4, (("", "    @ Main REPL[11]:1"), )), (2, (("", "  f(x::Integer, y)"), )), (4, (("", "    @ Main REPL[10]:1"), )), (0, ()), (0, (("", "Possible fix, define"), )), (2, (("", "  f(::Integer, ::Integer)"), )), (0, ()), (0, (("p", "julia> "), ("", "f(x::"), ("t", "Integer"), ("", ", y::"), ("t", "Integer"), ("", ") = "), ("s", "\"mindkettő egész\""), ("", "; f("), ("n", "1"), ("", ", "), ("n", "2"), ("", ")"), )), (0, (("", "\"mindkettő egész\""), )),), repl: true)

Az üzenet a javítást is megmondja. A bizonytalanság tipikusan akkor jön elő, ha két csomag egymástól függetlenül bővít egy közös függvényt. A #kod("Test") könyvtár #kod("detect_", "ambiguities") hívása előre megkeresi az ilyen párokat.

Van egy másik buktató is, és a fenti kódban ott lapul. Ha valaki #kod("Háromszög") típust ad hozzá, de elfelejti megírni a párosításait, a tartalék metódus a végtelenségig cserélgeti a két argumentumot, és a program veremtúlcsordulással áll le. Az ilyen tartalék kényelmes, de próbát kíván.

== Nem ugyanaz, mint a túlterhelés

A C++ és a Java is enged több azonos nevű függvényt. A különbség az időpont. Ott a fordító választ, a #emph[változó] kiírt típusa alapján. A Juliában az #emph[érték] valódi típusa számít, futás közben. A #kod("dolgok") tömb elemtípusa csak annyi, hogy #kod("Alakzat"), a C++ itt minden párnál ugyanazt a legtágabb változatot hívná. A Julia páronként a megfelelőt.

Lassú ez? Ha a fordító látja a típusokat, a választás fordításkor megtörténik, és futás közben nem kerül semmibe. Ha nem látja, mint egy vegyes tömbnél, akkor minden hívás nagyjából annyi idő, mint néhány tucat összeadás. A 17. fejezet méri meg.

== Mennyire használják?

A szerzők 2014-⁠ben megszámolták, hány metódusa van átlagosan egy függvénynek azokban a nyelvekben, amelyek ismerik ezt a technikát~#hiv(5, 40). Ugyanazt a számítást a mai Julián is elvégeztem.

#kep("/02_ILLUSZTRACIOK/elosztasarany.svg", 126.0mm, "11.3", [Metódusok átlagos száma függvényenként. A régi nyelvek adatai Muschevici és társai 2008-⁠as gyűjtéséből valók, az 1.13-⁠as sávok saját számolás.])

A korábbi nyelvekben a többszörös elosztás különlegesség volt, amelyhez a függvények kis része nyúlt. A Juliában alapanyag. A műveleti jelek 2014-⁠ben átlagosan 28 változatban éltek, ma ötvenben.

== A kalózkodás

A nyitottságnak ára van. Bárki bármelyik függvényt bármilyen típusra bővítheti, olyat is, amelyik egyik felében sem az övé. Ezt kalózkodásnak hívják.

#kodlap([Így néz ki.], [Egyetlen sor, és mostantól a teljes programban, minden csomagban összeadható két szöveg.], "", false, ((0, (("p", "julia> "), ("", "Base.:+(a::"), ("t", "String"), ("", ", b::"), ("t", "String"), ("", ") = a * b"), )), (0, ()), (0, (("p", "julia> "), ("s", "\"Buda\" "), ("", "+ "), ("s", "\"pest\""), ("", ", sum(["), ("s", "\"a\""), ("", ", "), ("s", "\"b\""), ("", ", "), ("s", "\"c\""), ("", "]; init="), ("s", "\"\""), ("", ")"), )), (0, (("", "(\"Budapest\", \"abc\")"), )),), repl: true)

Addig jó, amíg valaki más csomagja arra nem számít, hogy ez hiba. Vagy amíg ketten nem írnak rá különböző szabályt: ilyenkor az nyer, akit később töltöttek be. A szabály ezért a könyv negyedik szabálya. Bővítsd a saját függvényedet bármire, bővítsd a másét a saját típusodra. A kettő közül legalább az egyik a tiéd legyen.

#tabla([Szabad vagy nem], ([a függvény], [a típus], [szabad?],), (([a tiéd], [a tiéd], [igen],), ([a tiéd], [másé], [igen],), ([másé], [a tiéd], [igen, erre való a nyelv],), ([másé], [másé], [nem, ez a kalózkodás],),), (35.05, 27.11, 63.84,), egyben: true)

#place.flush()
#biz((("11.1", [A hívott metódust az összes helyzeti argumentum futás közbeni típusa dönti el, és a legszűkebb illeszkedő fut.]), ("11.2", [Ha nincs legszűkebb, hiba keletkezik.]), ("11.3", [Új típus és új művelet is hozzáadható a meglévő kód átírása nélkül.]), ("11.4", [A túlterheléssel szemben itt az érték típusa dönt, nem a változóé.]),), (("11.5", [A csomagok összeilleszthetőségének ez a fő oka.]), ("11.6", [A nyelv szerzői és a legtöbb bírálója ebben egyetért.]),), (("11.7", [Ellenőrizhető-⁠e előre, hogy két, egymásról nem tudó csomag együtt helyes eredményt ad? Ma csak próbával.]),))

#place.flush()
#fejezet(12, "Saját típusok", [Négy sorból új számfajta lesz. További hatból olyan, amelyhez a nyelv minden függvénye ért, még az is, amelyet mások írtak.], c: kek)
#kodlap([Egyszerű struktúra.], [A mezők típusa rögzített, az értékük nem változtatható.], "", false, ((0, (("p", "julia> "), ("k", "struct "), ("t", "Állomás"), )), (7, (("", "       "), ("", "    név::"), ("t", "String"), )), (7, (("", "       "), ("", "    magasság::"), ("t", "Float64"), )), (7, (("", "       "), ("k", "end"), )), (0, ()), (0, (("p", "julia> "), ("", "á = Állomás("), ("s", "\"Kékestető\""), ("", ", "), ("n", "1011"), ("", ")"), )), (0, (("", "Állomás(\"Kékestető\", 1011.0)"), )), (0, ()), (0, (("p", "julia> "), ("", "á.magasság"), )), (0, (("", "1011.0"), )), (0, ()), (0, (("p", "julia> "), ("", "á.magasság = "), ("n", "1014"), )), (0, (("e", "ERROR:"), ("", " setfield!: immutable struct of type Állomás cannot be changed"), )),), repl: true)

A #kod("struct") alapból változtathatatlan. Aki más nyelvből jön, annak ez szigornak tűnik, pedig ajándék: a fordító tudja, hogy az érték nem fog a háta mögött megváltozni, ezért nyugodtan tarthatja a processzorban, a memória helyett. Ha valaminek tényleg változó állapota van, egy számlálónak vagy egy kapcsolatnak, arra a #kod("mutable struct") való, és benne is lehet egyes mezőket #kod("const") szóval lezárni.

#tabla([Melyik mikor], ([#kod("struct")], [#kod("mutable struct")],), (([adat, amely leír valamit: mérés, pont, beállítás], [dolog, amelynek élete van: fájl, kapcsolat, játékállás],), ([két egyforma tartalmú érték ugyanaz], [két egyforma tartalmú tárgy két tárgy],), ([kicsinél nem kerül foglalásba], [mindig a kupacon van],), ([módosítani másolással lehet], [módosítani helyben lehet],),), (60.33, 65.67,), egyben: true)

A mezőkhöz mindig írj konkrét típust, vagy tedd a típust paraméterré. A függvény fejében a típus mindegy volt, itt nem az. A #kod("magasság::", "Real") mező bármilyen valós számot elbír, tehát csak dobozban tárolható, és minden vele végzett művelet lassú lesz.

#kepalvo("/03_KEPEK_RENDEREK/fotok/homerohaz.jpg", 73.3mm, "12.1", [Amerikai hőmérőház. A zsalu kizárja a napot, hogy a műszer a levegőt mérje. A típus is ilyen ház: megmondja, mit jelent a benne lévő szám.])

== Két hőmérsékletet nem lehet összeadni

A Homero első fájlja két típust tartalmaz, és ezek ugyanazt az egy számot csomagolják. A különbség a jelentésük. A #kod("Hofok") egy pont a hőmérőn, a #kod("Kulonbseg") két pont távolsága.

#kodlap([Két típus, egy-egy mezővel.], [A #kod("T<:Real") paraméter miatt a szám fajtája megmarad.], "Homero/src/fok.jl", false, ((0, (("s", "\"Hőmérséklet Celsius-fokban.\""), )), (0, (("k", "struct "), ("t", "Hofok"), ("", "{"), ("t", "T "), ("", "<: "), ("t", "Real"), ("", "}"), )), (4, (("", "    c::"), ("t", "T"), )), (0, (("k", "end"), )), (0, ()), (0, (("s", "\"Két hőmérséklet különbsége.\""), )), (0, (("k", "struct "), ("t", "Kulonbseg"), ("", "{"), ("t", "T "), ("", "<: "), ("t", "Real"), ("", "}"), )), (4, (("", "    k::"), ("t", "T"), )), (0, (("k", "end"), )),))

#kodlap([Tizenegy művelet.], [Ami nincs a listában, az nincs a nyelvben.], "Homero/src/fok.jl", false, ((0, (("", "Base.:-(a::"), ("t", "Hofok"), ("", ", b::"), ("t", "Hofok"), ("", ") = Kulonbseg(a.c - b.c)"), )), (0, (("", "Base.:+(a::"), ("t", "Hofok"), ("", ", b::"), ("t", "Kulonbseg"), ("", ") = Hofok(a.c + b.k)"), )), (0, (("", "Base.:+(a::"), ("t", "Kulonbseg"), ("", ", b::"), ("t", "Hofok"), ("", ") = b + a"), )), (0, (("", "Base.:-(a::"), ("t", "Hofok"), ("", ", b::"), ("t", "Kulonbseg"), ("", ") = Hofok(a.c - b.k)"), )), (0, ()), (0, (("", "Base.:+(a::"), ("t", "Kulonbseg"), ("", ", b::"), ("t", "Kulonbseg"), ("", ") = Kulonbseg(a.k + b.k)"), )), (0, (("", "Base.:-(a::"), ("t", "Kulonbseg"), ("", ", b::"), ("t", "Kulonbseg"), ("", ") = Kulonbseg(a.k - b.k)"), )), (0, (("", "Base.:-(a::"), ("t", "Kulonbseg"), ("", ") = Kulonbseg(-a.k)"), )), (0, (("", "Base.:*(x::"), ("t", "Real"), ("", ", d::"), ("t", "Kulonbseg"), ("", ") = Kulonbseg(x * d.k)"), )), (0, (("", "Base.:*(d::"), ("t", "Kulonbseg"), ("", ", x::"), ("t", "Real"), ("", ") = x * d"), )), (0, (("", "Base.:/(d::"), ("t", "Kulonbseg"), ("", ", x::"), ("t", "Real"), ("", ") = Kulonbseg(d.k / x)"), )), (0, (("", "Base.:/(a::"), ("t", "Kulonbseg"), ("", ", b::"), ("t", "Kulonbseg"), ("", ") = a.k / b.k"), )),))

#kodlap([A tíz fok meg tíz fok nem húsz fok.], [A gép ezt mostantól tudja.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Homero"), )), (0, ()), (0, (("p", "julia> "), ("n", "21.5"), ("", "°C - "), ("n", "19.0"), ("", "°C"), )), (0, (("", "2.5fok"), )), (0, ()), (0, (("p", "julia> "), ("n", "21.5"), ("", "°C + "), ("n", "3"), ("", "fok"), )), (0, (("", "24.5°C"), )), (0, ()), (0, (("p", "julia> "), ("n", "10"), ("", "°C + "), ("n", "10"), ("", "°C"), )), (0, (("e", "ERROR:"), ("", " MethodError: no method matching +(::Hofok{Int64}, ::Hofok{Int64})"), )), (0, (("", "The function `+` exists, but no method is defined for this combination of argument types."), )), (0, (("", "⋮"), )), (0, ()), (0, (("p", "julia> "), ("", "sizeof("), ("n", "21.5"), ("", "°C), isbits("), ("n", "21.5"), ("", "°C)"), )), (0, (("", "(8, true)"), )),), repl: true)

A #kod("°C") nem különleges nyelvtan, hanem egy közönséges állandó, amelyet a jel nélküli szorzás ragaszt a számhoz. Az egész kényelem két sor: #kod("Base.:", "*(x::", "Real, ::", "Celsius", "Jel) = Hofok(x)"), és a párja. A méret nyolc bájt, vagyis a típusnak futás közben nincs ára. A fordító kicsomagolja, és ugyanaz a kivonás marad, mint a puszta számoknál.

A szabványos könyvtár dátumkezelése ugyanezt teszi: két dátum különbsége napok száma, két dátumot összeadni pedig nem lehet. Aki mértékegységekkel számol, a Unitful vagy a DynamicQuantities csomagban ezt készen kapja.

== Érvénytelen érték ne is szülessen

#kodlap([Belső konstruktor: a #kod("new") csak itt érhető el, tehát ellenőrzés nélkül nem készülhet érték.], none, "", false, ((0, (("p", "julia> "), ("k", "struct "), ("t", "Páratartalom"), )), (7, (("", "       "), ("", "    százalék::"), ("t", "Float64"), )), (7, (("", "       "), ("k", "    function "), ("", "Páratartalom(x)"), )), (7, (("", "       "), ("n", "        0 "), ("", "<= x <= "), ("n", "100 "), ("", "|| throw("), ("t", "ArgumentError"), ("", "("), ("s", "\"0 és 100 között legyen: $x\""), ("", "))"), )), (7, (("", "       "), ("k", "        return "), ("", "new(x)"), )), (7, (("", "       "), ("k", "    end"), )), (7, (("", "       "), ("k", "end"), )), (0, ()), (0, (("p", "julia> "), ("", "Páratartalom("), ("n", "55"), ("", ").százalék"), )), (0, (("", "55.0"), )), (0, ()), (0, (("p", "julia> "), ("", "Páratartalom("), ("n", "155"), ("", ")"), )), (0, (("e", "ERROR:"), ("", " ArgumentError: 0 és 100 között legyen: 155"), )),), repl: true)

Az ellenőrzés egy helyen van, és utána soha többé nem kell rá gondolni. Ha sok mező van, és a többségnek van szokásos értéke, a #kod("@kwdef struct") név szerint tölthető konstruktort is ad.

== Szám, amely ismeri a hibáját

Eddig a típus őrzött. Most kezdjen el dolgozni. A mérés sosem pontos, a hőmérőnek is van bizonytalansága. Legyen egy szám, amely ezt magával viszi.

#kodlap([Érték és szórás.], [A #kod("±") jel a típus másik neve, és mert műveleti jel, két szám közé is írható.], "szamok/pontos.jl", false, ((0, (("k", "struct "), ("t", "Mért"), ("", "{"), ("t", "T "), ("", "<: "), ("t", "AbstractFloat"), ("", "} <: "), ("t", "Number"), )), (4, (("", "    x::"), ("t", "T  "), ("c", "# érték"), )), (4, (("", "    h::"), ("t", "T  "), ("c", "# egyszeres szórás"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "const "), ("", "± = Mért"), )), (0, (("", "Base.show(io::"), ("t", "IO"), ("", ", m::"), ("t", "Mért"), ("", ") = print(io, round(m.x; sigdigits = "), ("n", "6"), ("", "), "), ("s", "\" ± \""), ("", ", round(m.h; sigdigits = "), ("n", "2"), ("", "))"), )),))

#kodlap([A hibaterjedés négy szabálya, független hibákra.], none, "szamok/pontos.jl", false, ((0, (("c", "# független hibák, elsőrendű közelítés: a hibák négyzete adódik össze"), )), (0, (("", "Base.:+(a::"), ("t", "Mért"), ("", ", b::"), ("t", "Mért"), ("", ") = Mért(a.x + b.x, hypot(a.h, b.h))"), )), (0, (("", "Base.:-(a::"), ("t", "Mért"), ("", ", b::"), ("t", "Mért"), ("", ") = Mért(a.x - b.x, hypot(a.h, b.h))"), )), (0, (("", "Base.:*(a::"), ("t", "Mért"), ("", ", b::"), ("t", "Mért"), ("", ") = Mért(a.x * b.x, hypot(a.h * b.x, a.x * b.h))"), )), (0, (("", "Base.:/(a::"), ("t", "Mért"), ("", ", b::"), ("t", "Mért"), ("", ") = Mért(a.x / b.x, hypot(a.h / b.x, a.x * b.h / b.x^"), ("n", "2"), ("", "))"), )),))

#kodlap([Ha közönséges számmal találkozik, az hiba nélküli méréssé válik.], none, "szamok/pontos.jl", false, ((0, (("t", "Mért"), ("", "{"), ("t", "T"), ("", "}(x::"), ("t", "Real"), ("", ") "), ("k", "where "), ("", "{"), ("t", "T"), ("", "} = "), ("t", "Mért"), ("", "{"), ("t", "T"), ("", "}(x, "), ("n", "0"), ("", ")"), )), (0, (("", "Base.promote_rule(::"), ("t", "Type"), ("", "{"), ("t", "Mért"), ("", "{"), ("t", "T"), ("", "}}, ::"), ("t", "Type"), ("", "{"), ("t", "S"), ("", "}) "), ("k", "where "), ("", "{"), ("t", "T"), ("", ", "), ("t", "S "), ("", "<: "), ("t", "Real"), ("", "} = "), ("t", "Mért"), ("", "{"), ("t", "T"), ("", "}"), )),))

#kodlap([Összeadás, szorzás, és egy közönséges szám a képletben.], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"szamok/pontos.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "("), ("n", "20.0 "), ("", "± "), ("n", "0.3"), ("", ") + ("), ("n", "5.0 "), ("", "± "), ("n", "0.4"), ("", ")"), )), (0, (("", "25.0 ± 0.5"), )), (0, ()), (0, (("p", "julia> "), ("n", "2 "), ("", "* ("), ("n", "3.0 "), ("", "± "), ("n", "0.1"), ("", ") / ("), ("n", "1.5 "), ("", "± "), ("n", "0.05"), ("", ")"), )), (0, (("", "4.0 ± 0.19"), )),), repl: true)

Eddig nincs benne semmi meglepő. A meglepetés most jön. A Homeróban van egy egyenesillesztő függvény. Nem tud a #kod("Mért") típusról, és a #kod("Mért") sem tud róla.

#kodlap([Legkisebb négyzetes egyenes.], [A fejlécben nincs típus.], "Homero/src/elemzes.jl", false, ((0, (("s", "\"\"\""), )), (4, (("s", "    trend(x, y) -> (metszet, meredekség)"), )), (0, ()), (0, (("s", "Legkisebb négyzetes egyenes. Bármilyen számmal működik, amelynek van `+`, `-`, `*`, `/` művelete."), )), (0, (("s", "\"\"\""), )), (0, (("k", "function "), ("", "trend(x, y)"), )), (4, (("", "    length(x) == length(y) || throw("), ("t", "DimensionMismatch"), ("", "("), ("s", "\"x és y hossza eltér\""), ("", "))"), )), (4, (("", "    xk, yk = sum(x) / length(x), sum(y) / length(y)"), )), (4, (("", "    m = sum((a - xk) * (b - yk) "), ("k", "for "), ("", "(a, b) "), ("k", "in "), ("", "zip(x, y)) / sum(abs2(a - xk) "), ("k", "for "), ("", "a "), ("k", "in "), ("", "x)"), )), (4, (("k", "    return "), ("", "yk - m * xk, m"), )), (0, (("k", "end"), )),))

#kodlap([Budapest évi középhőmérsékletei, évenként egy tized fok bizonytalansággal.], [A meredekség fok per év.], "", false, ((0, (("p", "julia> "), ("", "évek = evi_kozep(budapest());"), )), (0, ()), (0, (("p", "julia> "), ("", "x = [év "), ("k", "for "), ("", "(év, _) "), ("k", "in "), ("", "évek]; y = [Mért(t.c, "), ("n", "0.1"), ("", ") "), ("k", "for "), ("", "(_, t) "), ("k", "in "), ("", "évek];"), )), (0, ()), (0, (("p", "julia> "), ("", "metszet, meredekség = trend(x, y);"), )), (0, ()), (0, (("p", "julia> "), ("n", "100 "), ("", "* meredekség"), )), (0, (("", "1.13567 ± 0.018"), )),), repl: true)

Évszázadonként 1,14 fok, 0,018 fok bizonytalansággal, ha a mérések hibája egymástól független. Az egyenesillesztő magától hibahatárt kezdett számolni, mert minden #kod("+") és #kod("*") a megfelelő metódushoz gurult. Ugyanez a függvény változtatás nélkül megeszi a tizedes törtet, a hányadost, a mértékegységes számot és a következő szakasz számfajtáját is.

#doboz([Hol a határa], [A négy szabály független hibákat feltételez. Ha ugyanaz a mérés kétszer szerepel a képletben, az eredmény téves: az #kod("m - m") nem nulla lesz, hanem nulla, hibával. A Measurements csomag számon tartja, melyik érték honnan jött, ezért komoly munkához azt használd.])

== Derivált, képlet nélkül

A derivált megmondja, mennyit változik az eredmény, ha egy kicsit elmozdítod a bemenetet. Kiszámolni eddig vagy papíron lehetett, vagy két közeli pontból, pontatlanul. Van harmadik út. Vegyél egy számot, amelynek két része van: az érték és az, hogy éppen mennyire változik. A szorzás szabálya ekkor pontosan az, amit az iskolában szorzatszabály néven tanítanak.

#kodlap([Duális szám.], [A második mezőben a derivált utazik.], "szamok/dualis.jl", false, ((0, (("k", "struct "), ("t", "Duális"), ("", "{"), ("t", "T "), ("", "<: "), ("t", "Real"), ("", "} <: "), ("t", "Real"), )), (4, (("", "    x::"), ("t", "T"), )), (4, (("", "    d::"), ("t", "T"), )), (0, (("k", "end"), )), (0, (("t", "Duális"), ("", "{"), ("t", "T"), ("", "}(x::"), ("t", "Real"), ("", ") "), ("k", "where "), ("", "{"), ("t", "T"), ("", "} = "), ("t", "Duális"), ("", "{"), ("t", "T"), ("", "}(x, "), ("n", "0"), ("", ")  "), ("c", "# állandó: nem változik"), )), (0, ()), (0, (("", "Base.:+(a::"), ("t", "Duális"), ("", ", b::"), ("t", "Duális"), ("", ") = Duális(a.x + b.x, a.d + b.d)"), )), (0, (("", "Base.:-(a::"), ("t", "Duális"), ("", ", b::"), ("t", "Duális"), ("", ") = Duális(a.x - b.x, a.d - b.d)"), )), (0, (("", "Base.:*(a::"), ("t", "Duális"), ("", ", b::"), ("t", "Duális"), ("", ") = Duális(a.x * b.x, a.d * b.x + a.x * b.d)"), )), (0, (("", "Base.:/(a::"), ("t", "Duális"), ("", ", b::"), ("t", "Duális"), ("", ") = Duális(a.x / b.x, (a.d * b.x - a.x * b.d) / b.x^"), ("n", "2"), ("", ")"), )), (0, (("", "Base.promote_rule(::"), ("t", "Type"), ("", "{"), ("t", "Duális"), ("", "{"), ("t", "T"), ("", "}}, ::"), ("t", "Type"), ("", "{<:"), ("t", "Real"), ("", "}) "), ("k", "where "), ("", "{"), ("t", "T"), ("", "} = "), ("t", "Duális"), ("", "{"), ("t", "T"), ("", "}"), )), (0, ()), (0, (("", "derivált(f, x) = f(Duális(float(x), "), ("n", "1.0"), ("", ")).d"), )),))

Próbának vegyünk olyan függvényt, amelyben nincs is képlet, csak ciklus: a négyzetgyök kétezer éves közelítését.

#kodlap([Hérón módszere.], [Nyolc kör után legföljebb az utolsó számjegy téved.], "szamok/dualis.jl", false, ((0, (("s", "\"Négyzetgyök Hérón módszerével: egyetlen szó sincs benne deriváltról.\""), )), (0, (("k", "function "), ("", "hérón(a; lépés = "), ("n", "8"), ("", ")"), )), (4, (("", "    x = (a + "), ("n", "1"), ("", ") / "), ("n", "2"), )), (4, (("k", "    for "), ("", "_ "), ("k", "in "), ("n", "1"), ("", ":lépés"), )), (8, (("", "        x = (x + a / x) / "), ("n", "2"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "x"), )), (0, (("k", "end"), )),))

#kodlap([A gyökfüggvény deriváltja #kod("1/(2√x)").], [A gép egyik esetben sem ismerte a képletet.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"szamok/dualis.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "derivált(x -> x^"), ("n", "3 "), ("", "- "), ("n", "2"), ("", "x, "), ("n", "2"), ("", ")"), )), (0, (("", "10.0"), )), (0, ()), (0, (("p", "julia> "), ("", "hérón("), ("n", "2.0"), ("", "), √"), ("n", "2"), )), (0, (("", "(1.414213562373095, 1.4142135623730951)"), )), (0, ()), (0, (("p", "julia> "), ("", "derivált(hérón, "), ("n", "2.0"), ("", "), "), ("n", "1 "), ("", "/ "), ("n", "2"), ("", "√"), ("n", "2"), )), (0, (("", "(0.35355339059327373, 0.35355339059327373)"), )),), repl: true)

Az #kod("1 / 2√2") azt jelenti: egy osztva kettő-gyökkettővel. A jel nélküli szorzás itt éppen azt teszi, amit a papíron tenne. A lényeg a bal oldali szám: a ciklus minden körében a derivált is lépett egyet, és a végén az utolsó jegyig egyezik a képlettel.

Ezt a módszert előre haladó automatikus deriválásnak nevezik. A ForwardDiff csomag ugyanezt csinálja, több irányban egyszerre, és 674 másik csomag épül rá közvetlenül. A 30. fejezetben egy fékező vasúti kocsit állít meg vele.

== Amit a típusod kérhet

#tabla([Egy-egy metódus, és amit cserébe kapsz], ([megírod], [ettől működik],), (([#kod("Base.", "show(io::", "IO, x)")], [kiírás mindenhol, tömbben és hibaüzenetben is],), ([#kod("Base.", "isless(a, b)")], [#kod("sort"), #kod("maximum"), #kod("min"), #kod("searchsorted")],), ([#kod("Base.:(==)(a, b)") és #kod("Base.hash")], [#kod("unique"), #kod("Set"), szótárkulcs],), ([#kod("Base.zero(x)")], [összegzés üres gyűjteményen],), ([#kod("Tipus{T}(x::", "Real)") és #kod("Base.", "promote_", "rule")], [vegyes műveletek és vegyes tömbök],), ([#kod("Base.iterate")], [#kod("for"), #kod("collect"), #kod("map"), szétszedés],),), (60.89, 65.11,), egyben: true)

#kodlap([Csapda: a tömböt tartalmazó struktúra alapból azonosságot vizsgál, nem egyenlőséget.], none, "", false, ((0, (("p", "julia> "), ("k", "struct "), ("t", "Napló"), ("", "; sorok::"), ("t", "Vector"), ("", "{"), ("t", "String"), ("", "}; "), ("k", "end"), )), (0, ()), (0, (("p", "julia> "), ("", "Napló(["), ("s", "\"hó\""), ("", "]) == Napló(["), ("s", "\"hó\""), ("", "])"), )), (0, (("", "false"), )), (0, ()), (0, (("p", "julia> "), ("", "Base.:(==)(a::"), ("t", "Napló"), ("", ", b::"), ("t", "Napló"), ("", ") = a.sorok == b.sorok;"), )), (0, ()), (0, (("p", "julia> "), ("", "Base.hash(n::"), ("t", "Napló"), ("", ", h::"), ("t", "UInt"), ("", ") = hash(n.sorok, hash("), ("s", ":Napló"), ("", ", h));"), )), (0, ()), (0, (("p", "julia> "), ("", "Napló(["), ("s", "\"hó\""), ("", "]) == Napló(["), ("s", "\"hó\""), ("", "]), length("), ("t", "Set"), ("", "([Napló(["), ("s", "\"hó\""), ("", "]), Napló(["), ("s", "\"hó\""), ("", "])]))"), )), (0, (("", "(true, 1)"), )),), repl: true)

#place.flush()
#biz((("12.1", [A #kod("struct") változtathatatlan, a kicsi, tiszta adatból álló példány nem kerül foglalásba.]), ("12.2", [Egymezős csomagoló típusnak futás közben nincs költsége.]), ("12.3", [A mezők elvont típusa lassít.]), ("12.4", [Az általánosan megírt függvény új számfajtával is működik, ha annak megvannak a műveletei.]),), (("12.5", [Ha egy programban kétféle mennyiség keveredhet, a két külön típus olcsóbb, mint a hiba, amelyet megelőz.]),), (("12.6", [Hány ilyen számfajta használható egyszerre, egymásba ágyazva, hogy az eredmény is helyes maradjon? Párosításonként kell kipróbálni.]),))

#place.flush()
#fejezet(13, "Szerződések, papír nélkül", [A Juliában nem az számít, minek nevezed a típusodat, hanem az, mire tud válaszolni. A megállapodások a kézikönyvben vannak, a gép nem kéri számon őket.], c: kek)
A 8. fejezet Collatz-sorozata két metódust kapott, és azonnal működött rajta a #kod("collect"), a #kod("maximum") és a #kod("count"). Ez nem véletlen. Van egy íratlan szerződés: aki az #kod("iterate") kérdésre tud felelni, az bejárható. A nyelvben ilyen szerződésekből van egy tucat, és a legtöbb ereje innen van.

== Olyan tömb, amelyet nappal lehet címezni

A Homero a hőmérsékleteket egyetlen hosszú vektorban tartja, 1870. január 1-⁠től naponként. A sorszám azonban senkit sem érdekel, a dátum igen. Készül hát egy típus, amely vektor, de nap is lehet az indexe.

#kodlap([A típus két mezője: az első nap és az értékek.], none, "Homero/src/sorozat.jl", false, ((0, (("s", "\"Naponként egy érték, az első naptól kihagyás nélkül.\""), )), (0, (("k", "struct "), ("t", "Sorozat"), ("", "{"), ("t", "T"), ("", ", "), ("t", "V "), ("", "<: "), ("t", "AbstractVector"), ("", "{"), ("t", "T"), ("", "}} <: "), ("t", "AbstractVector"), ("", "{"), ("t", "T"), ("", "}"), )), (4, (("", "    elso::"), ("t", "Date"), )), (4, (("", "    ertek::"), ("t", "V"), )), (0, (("k", "end"), )),))

#kodlap([A teljes szerződés: méret, a sorszámozás fajtája, és egy elem elővétele.], none, "Homero/src/sorozat.jl", false, ((0, (("", "Base.size(s::"), ("t", "Sorozat"), ("", ") = size(s.ertek)"), )), (0, (("", "Base."), ("t", "IndexStyle"), ("", "(::"), ("t", "Type"), ("", "{<:"), ("t", "Sorozat"), ("", "}) = "), ("t", "IndexLinear"), ("", "()"), )), (0, (("", "Base."), ("a", "@propagate_inbounds "), ("", "Base.getindex(s::"), ("t", "Sorozat"), ("", ", i::"), ("t", "Int"), ("", ") = s.ertek[i]"), )),))

#kodlap([A ráadás: egyetlen nap és egy naptartomány.], [A tartomány nézetet ad, nem másolatot.], "Homero/src/sorozat.jl", false, ((0, (("s", "\"Hányadik elem a megadott nap?\""), )), (0, (("", "sorszam(s::"), ("t", "Sorozat"), ("", ", d::"), ("t", "Date"), ("", ") = Dates.value(d - s.elso) + "), ("n", "1"), )), (0, ()), (0, (("", "Base.getindex(s::"), ("t", "Sorozat"), ("", ", d::"), ("t", "Date"), ("", ") = s[sorszam(s, d)]"), )), (0, ()), (0, (("k", "function "), ("", "Base.getindex(s::"), ("t", "Sorozat"), ("", ", r::"), ("t", "StepRange"), ("", "{"), ("t", "Date"), ("", ", "), ("t", "Day"), ("", "})"), )), (4, (("", "    step(r) == Day("), ("n", "1"), ("", ") || throw("), ("t", "ArgumentError"), ("", "("), ("s", "\"csak egynapos lépésköz lehet\""), ("", "))"), )), (4, (("", "    I = sorszam(s, first(r)):sorszam(s, last(r))"), )), (4, (("", "    checkbounds(s, I)"), )), (4, (("k", "    return "), ("", "Sorozat(first(r), view(s.ertek, I))"), )), (0, (("k", "end"), )),))

#kodlap([Három sor szerződésért cserébe jött a kiírás, a legnagyobb elem, a rendezés, a számlálás, a pont.], none, "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Homero, Dates"), )), (0, ()), (0, (("p", "julia> "), ("", "s = budapest(); length(s)"), )), (0, (("", "56978"), )), (0, ()), (0, (("p", "julia> "), ("", "s[Date("), ("n", "1956"), ("", ", "), ("n", "10"), ("", ", "), ("n", "23"), ("", ")]"), )), (0, (("", "13.1°C"), )), (0, ()), (0, (("p", "julia> "), ("", "s[Date("), ("n", "2007"), ("", ", "), ("n", "7"), ("", ", "), ("n", "18"), ("", "):Day("), ("n", "1"), ("", "):Date("), ("n", "2007"), ("", ", "), ("n", "7"), ("", ", "), ("n", "22"), ("", ")]"), )), (0, (("", "5-element Sorozat{Hofok{Float64}, SubArray{Hofok{Float64}, 1, Vector{Hofok{Float64}}, Tuple{UnitRange{Int64}}, true}}:"), )), (1, (("", " 31.7°C"), )), (1, (("", " 32.1°C"), )), (1, (("", " 33.3°C"), )), (1, (("", " 31.0°C"), )), (1, (("", " 29.3°C"), )), (0, ()), (0, (("p", "julia> "), ("", "maximum(s), napok(s)[argmax(s)]"), )), (0, (("", "(33.3°C, Date(\"2007-07-20\"))"), )), (0, ()), (0, (("p", "julia> "), ("", "count(>=("), ("n", "27"), ("", "°C), s), sort(s)["), ("n", "1"), ("", ":"), ("n", "2"), ("", "]"), )), (0, (("", "(741, Hofok{Float64}[-20.6°C, -19.3°C])"), )),), repl: true)

A #kod("maximum"), a #kod("sort"), a #kod("count") és a kiírás mind az alapkönyvtárból való, és egyik sem tudott a #kod("Sorozat") létezéséről. Ha a típus nem az #kod("Abstract", "Vector") leszármazottja volna, mindet külön kellene megírni. Az öröklés itt azt jelenti: vállalom a tömbök szerződését.

#tabla([A leggyakoribb szerződések], ([mit ígérsz], [amit meg kell írni], [amit kapsz],), (([bejárható], [#kod("iterate"), és ha ismert, #kod("length") vagy #kod("IteratorSize")], [#kod("for"), #kod("collect"), #kod("zip"), #kod("sum"), #kod("Iterators")],), ([sorszámozható], [#kod("getindex"), #kod("firstindex"), #kod("lastindex")], [#kod("x[i]"), #kod("x[end]")],), ([tömb], [#kod("size"), #kod("getindex"), ha írható, #kod("setindex!")], [szinte minden, ami tömbbel működik],), ([összehasonlítható], [#kod("==") és #kod("hash"), illetve #kod("isless")], [#kod("Set"), #kod("Dict"), #kod("sort")],), ([szám], [műveletek, #kod("promote_rule"), egyargumentumos konstruktor], [vegyes műveletek, általános algoritmusok],), ([kiírható], [#kod("show(io, x)")], [kiírás minden környezetben],),), (33.74, 50.56, 41.86,), egyben: true)

== Tulajdonság szerint, család helyett

Egy típusnak egy közvetlen őse lehet. Mi legyen, ha a viselkedés nem a családfától függ? A megoldás ügyes, és Tim Holy nyomán Holy-féle jelzésnek hívják. A tulajdonságot is típussal fejezzük ki, és arra bízzuk a választást.

#kodlap([Az első két metódus kérdésre felel, a harmadik továbbadja, az utolsó kettő dolgozik.], none, "elosztas/tulajdonsag.jl", false, ((0, (("k", "struct "), ("t", "VanBelseje "), ("k", "end"), )), (0, (("k", "struct "), ("t", "NincsBelseje "), ("k", "end"), )), (0, ()), (0, (("", "belseje(::"), ("t", "Type"), ("", "{<:"), ("t", "Alakzat"), ("", "}) = VanBelseje()"), )), (0, (("", "belseje(::"), ("t", "Type"), ("", "{"), ("t", "Pont"), ("", "}) = NincsBelseje()"), )), (0, ()), (0, (("", "festék(a::"), ("t", "Alakzat"), ("", ") = festék(belseje(typeof(a)), a)"), )), (0, (("", "festék(::"), ("t", "VanBelseje"), ("", ", a) = "), ("s", "\"$"), ("", "(round(terület(a) / "), ("n", "8"), ("", "; digits = "), ("n", "2"), ("", "))"), ("s", " liter\""), )), (0, (("", "festék(::"), ("t", "NincsBelseje"), ("", ", a) = "), ("s", "\"nincs mit festeni\""), )),))

#kodlap([A #kod("festék") nem a típust nézi, hanem azt, amit a típus magáról állít.], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elosztas/alakzat.jl\""), ("", "); include("), ("s", "\"elosztas/pont.jl\""), ("", "); include("), ("s", "\"elosztas/tulajdonsag.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "festék.([Kör("), ("n", "0"), ("", ", "), ("n", "0"), ("", ", "), ("n", "2"), ("", "), Téglalap("), ("n", "0"), ("", ", "), ("n", "0"), ("", ", "), ("n", "4"), ("", ", "), ("n", "3"), ("", "), Pont("), ("n", "1"), ("", ", "), ("n", "1"), ("", ")])"), )), (0, (("", "3-element Vector{String}:"), )), (1, (("", " \"1.57 liter\""), )), (1, (("", " \"1.5 liter\""), )), (1, (("", " \"nincs mit festeni\""), )), (0, ()), (0, (("p", "julia> "), ("t", "IndexStyle"), ("", "("), ("t", "Vector"), ("", "), "), ("t", "IndexStyle"), ("", "(typeof(view(rand("), ("n", "4"), ("", ", "), ("n", "4"), ("", "), "), ("n", "1"), ("", ":"), ("n", "2"), ("", ", :)))"), )), (0, (("", "(IndexLinear(), IndexCartesian())"), )),), repl: true)

Az utolsó sor mutatja, hogy a nyelv maga is ezt használja. Minden tömbtípus megmondja, hogyan érdemes bejárni: egyetlen sorszámmal, mint a vektort, vagy soronként és oszloponként, mint a kivágott mátrixot. A ciklusok ehhez igazodnak. A választás fordításkor dől el, futás közben ingyen van.

== Mi az enyém, mi a tiéd

A modul az a doboz, amelyben a nevek laknak. Az #kod("export") kiteszi a nevet a boltba, a #kod("using") után azonnal használható. A #kod("public") azt mondja, hogy a név vállalt, de a teljes nevén kell hívni. A többi belső dolog, és a következő változatban figyelmeztetés nélkül eltűnhet.

#kodlap([A Homero kirakata, és egy név a raktárból.], [A gép számon tartja, mi vállalt és mi nem.], "", false, ((0, (("p", "julia> "), ("", "print(join(filter(!=("), ("s", ":Homero"), ("", "), names(Homero)), "), ("s", "\" \""), ("", "))"), )), (0, (("", "Adathiba Futam Hofok Kulonbseg Sorozat budapest csikok elteres evi_kozep fok futamok hosegek napok normal olvas trend °C"), )), (0, ()), (0, (("p", "julia> "), ("", "Base.ispublic(Homero, "), ("s", ":trend"), ("", "), Base.ispublic(Homero, "), ("s", ":napszam"), ("", ")"), )), (0, (("", "(true, false)"), )), (0, ()), (0, (("p", "julia> "), ("", "Homero.napszam(Date("), ("n", "2024"), ("", ", "), ("n", "3"), ("", ", "), ("n", "1"), ("", ")), Homero.napszam(Date("), ("n", "2025"), ("", ", "), ("n", "3"), ("", ", "), ("n", "1"), ("", "))"), )), (0, (("", "(61, 61)"), )),), repl: true)

Hozzáférni mindenhez lehet, a nyelv nem zár be ajtót. De ha belső nevet használsz, a hiba a te oldaladon lesz. Az ExplicitImports nevű ellenőrző kilistázza, hol nyúlsz más raktárába.

== Az ár

Ha egy szerződés nincs leírva a gépnek, akkor nem is ellenőrzi senki. Ez három helyen fáj.

Az első az elfelejtett metódus. A hiba nem ott jelentkezik, ahol a típust írtad, hanem mélyen egy könyvtárban, ahol valaki számított rá. A második a félreértett ígéret. Aki #kod("AbstractArray") argumentumot fogad, sokszor hallgatólagosan azt is felteszi, hogy a sorszámok egynél kezdődnek, pedig ezt a szerződés nem mondja. A harmadik a kétértelműség: a leírás néhány ponton maga is homályos, és két jó szándékú szerző kétféleképpen érti.

Több csomag próbál segíteni, például az Interfaces, a RequiredInterfaces és a BinaryTraits. Mindegyik azt teszi, hogy a szerződést leírhatóvá és ellenőrizhetővé alakítja. Egyik sem vált általánossá.

#lepesek([Így ellenőrizd a saját típusodat], ([Írj próbát a szerződés minden pontjára, ne csak a saját függvényeidre.], [Hasonlítsd össze egy közönséges #kod("Vector") eredményével: #kod("sum(s) == sum(collect(s))").], [Próbáld ki üresen és egyetlen elemmel is.], [Ha tömböt fogadsz, adj neki eltolt sorszámú tömböt az OffsetArrays csomagból.], [Kérdezd meg, van-⁠e olyan metódusod, amely két másik között bizonytalan: #kod("Test.", "detect_", "ambiguities(Modul", "Neve)").],), tol: 1)

#place.flush()
#biz((("13.1", [A szerződések a kézikönyvben vannak leírva, a fordító nem ellenőrzi őket.]), ("13.2", [Az #kod("Abstract", "Vector") szerződéséhez két metódus elég.]), ("13.3", [A tulajdonság szerinti elosztás futás közben nem kerül semmibe.]), ("13.4", [A #kod("public") és az #kod("export") megjelöli a vállalt neveket, de a többihez sem zárja el az utat.]),), (("13.5", [Aki a típusát egy ismert szerződéshez igazítja, tízszer annyi működő függvényt kap, mint amennyit megírt.]),), (("13.6", [Lesz-⁠e a nyelvben valaha ellenőrzött szerződés? A Julia 2.0-⁠ról szóló beszélgetésekben rendre előkerül, kiadási terv nem tartalmazza.]),))

#place.flush()
#fejezet(14, "Makrók", [A program is adat. A makró olyan függvény, amely kódot kap, kódot ad vissza, és a fordítás előtt fut le, egyetlen egyszer.], c: kek)
Mire a gép egy sort végrehajt, addigra a szöveg régen fává alakult. A Juliában ez a fa közönséges érték: megnézheted, szétszedheted, átírhatod.

#kodlap([Kifejezés, amely még nem futott le.], [A #kod(":( … )") idézőjel a kódnak.], "", false, ((0, (("p", "julia> "), ("", "k = :("), ("n", "3"), ("", "x + "), ("n", "1"), ("", ")"), )), (0, (("", ":(3x + 1)"), )), (0, ()), (0, (("p", "julia> "), ("", "typeof(k), k.head, k.args"), )), (0, (("", "(Expr, :call, Any[:+, :(3x), 1])"), )), (0, ()), (0, (("p", "julia> "), ("", "x = "), ("n", "5"), ("", "; eval(k)"), )), (0, (("", "16"), )), (0, ()), (0, (("p", "julia> "), ("", "dump(:(a = b + "), ("n", "1"), ("", "))"), )), (0, (("", "Expr"), )), (2, (("", "  head: Symbol ="), )), (2, (("", "  args: Array{Any}((2,))"), )), (4, (("", "    1: Symbol a"), )), (4, (("", "    2: Expr"), )), (6, (("", "      head: Symbol call"), )), (6, (("", "      args: Array{Any}((3,))"), )), (8, (("", "        1: Symbol +"), )), (8, (("", "        2: Symbol b"), )), (8, (("", "        3: Int64 1"), )),), repl: true)

Innen már csak egy lépés a makró. A neve előtt #kod("@") áll, és a híváskor nem az argumentumok értékét kapja, hanem a kifejezést magát. Amit visszaad, az kerül a helyére. A #kod("@time") ezért tudja megmérni a mögé írt kódot: két óraleolvasás közé teszi.

#kodlap([Amit a makró valójában ír helyetted.], [A fordító már csak ezt az elágazást látja.], "", false, ((0, (("p", "julia> "), ("a", "@macroexpand @assert "), ("", "x > "), ("n", "0"), )), (0, (("", ":(if x > 0"), )), (6, (("", "      nothing"), )), (2, (("", "  else"), )), (6, (("", "      Base.throw(Base.AssertionError(\"x > 0\"))"), )), (2, (("", "  end)"), )), (0, ()), (0, (("p", "julia> "), ("", "y = "), ("n", "3"), ("", "; "), ("a", "@show "), ("", "x + y;"), )), (0, (("", "x + y = 8"), )),), repl: true)

A #kod("@show") a kedvenc hibakereső eszköz: a kifejezést is kiírja, az értékét is. Függvénnyel ezt nem lehetne megírni, mert a függvény csak a nyolcat látná, azt nem, hogy miből lett.

#kep("/03_KEPEK_RENDEREK/fotok/jacquard.jpg", 126mm, "14.1", [Jacquard-szövőszék lyukkártyái Edinburghban, a skót nemzeti múzeumban. A kártya nem szövet, hanem utasítás a szövéshez. Fűzni, másolni, cserélni lehet, mint a kifejezést.], vag: 81.0mm)

== Mikor kell makró

Szinte soha. A függvény jobb: egymásba ágyazható, könnyebb próbálni, a hibaüzenete érthető. Makró akkor kell, ha a függvény elvileg sem tudná a feladatot.

#tabla([Négy jó ok, és egy-egy ismert példa], ([ok], [példa],), (([a kifejezés szövegére van szükség], [#kod("@show"), #kod("@test"), #kod("@assert")],), ([nem szabad azonnal kiszámolni], [#kod("@time"), #kod("@async"), #kod("@spawn")],), ([fordításkor kell elvégezni valamit], [#kod("r\"minta\""), #kod("@sprintf"), #kod("@inline")],), ([új jelölés kell egy szakterületnek], [#kod("@variable") a JuMP csomagban, #kod("@formula") a statisztikában],),), (53.02, 72.98,), egyben: true)

== Írjunk egyet

Hálózati munkánál gyakori, hogy egy művelet elsőre nem sikerül, másodszorra igen. A próbálgatás mindig ugyanaz a hat sor. Függvénnyel is meg lehetne oldani, de makróval a hívás helye olvasható marad.

#kodlap([A #kod("$") beilleszt a sablonba.], [Az #kod("esc") azt jelenti: ezt a hívó neveivel kell érteni, nem a makróéival.], "elso/makro.jl", false, ((0, (("s", "\"Lefuttatja a kifejezést legfeljebb `n` alkalommal, amíg hiba nélkül le nem fut.\""), )), (0, (("k", "macro "), ("", "próbál(n, kif)"), )), (4, (("k", "    return quote"), )), (8, (("k", "        local "), ("", "eredmény, siker = "), ("t", "nothing"), ("", ", "), ("t", "false"), )), (8, (("k", "        for "), ("", "k "), ("k", "in "), ("n", "1"), ("", ":$(esc(n))"), )), (12, (("k", "            try"), )), (16, (("", "                eredmény = $(esc(kif))"), )), (16, (("", "                siker = "), ("t", "true"), )), (16, (("k", "                break"), )), (12, (("k", "            catch "), ("", "hiba"), )), (16, (("", "                k == $(esc(n)) && rethrow()"), )), (16, (("", "                println("), ("s", "\"  \""), ("", ", k, "), ("s", "\". próba: \""), ("", ", sprint(showerror, hiba))"), )), (12, (("k", "            end"), )), (8, (("k", "        end"), )), (8, (("", "        eredmény"), )), (4, (("k", "    end"), )), (0, (("k", "end"), )),))

#kodlap([A harmadik próbára sikerül.], [A számláló a hívó változója, a makró nem nyúl hozzá.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"elso/makro.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "hányadik = "), ("n", "0"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("a", "@próbál "), ("n", "5 "), ("k", "begin"), )), (7, (("", "       "), ("k", "    global "), ("", "hányadik += "), ("n", "1"), )), (7, (("", "       "), ("", "    hányadik < "), ("n", "3 "), ("", "&& error("), ("s", "\"a kiszolgáló nem felel\""), ("", ")"), )), (7, (("", "       "), ("s", "    \"megvan\""), )), (7, (("", "       "), ("k", "end"), )), (2, (("", "  1. próba: a kiszolgáló nem felel"), )), (2, (("", "  2. próba: a kiszolgáló nem felel"), )), (0, (("", "\"megvan\""), )),), repl: true)

A makró belső nevei, az #kod("eredmény") és a #kod("siker"), nem keverednek a tieiddel. A gép átnevezi őket, mielőtt a kódba kerülnek. Ezt higiéniának hívják. Az #kod("esc") éppen azt mondja meg, hol kell mégis a hívó neveit használni. Aki makrót ír, annak ez a két szabály okozza a legtöbb fejtörést.

== Szöveg, amely fordításkor értelmeződik

#kodlap([Saját szövegjelölés.], [A #kod("hu") előtag a #kod("@hu_str") makrót hívja.], "", false, ((0, (("p", "julia> "), ("s", "hu\"1 234,5\" "), ("", "+ "), ("n", "1"), )), (0, (("", "1235.5"), )), (0, ()), (0, (("p", "julia> "), ("a", "@macroexpand "), ("s", "hu\"1 234,5\""), )), (0, (("", "1234.5"), )), (0, ()), (0, (("p", "julia> "), ("", "typeof("), ("s", "r\"\\d+\""), ("", "), typeof("), ("s", "v\"1.13.5\""), ("", "), "), ("s", "v\"1.9\" "), ("", "< "), ("s", "v\"1.13\""), )), (0, (("", "(Regex, VersionNumber, true)"), )),), repl: true)

A középső sor a lényeg. Mire a program elindul, a szövegnek nyoma sincs, csak a szám marad. A mintákat jelölő #kod("r") és a változatszámokat jelölő #kod("v") ugyanígy működik, és a változatszámok összehasonlítása ezért helyes ott is, ahol a szövegeké nem volna az.

#doboz([Az eval nem kerülőút], [Az #kod("eval") futás közben értelmez kifejezést, mindig a modul legfelső szintjén, és a függvény helyi neveit nem látja. Aki függvényen belül #kod("eval") után nyúl, annak szinte mindig egy szótárra vagy egy névtelen függvényre van szüksége. Idegen szöveget kiértékelni ráadásul veszélyes: az bármit futtathat.])

== Kód, amely típusból készül

Van egy harmadik eszköz a függvény és a makró között. A #kod("@generated") függvény a típusokat kapja meg, és kódot ad vissza, minden új típushoz egyszer. A StaticArrays ezzel írja ki ciklus nélkül egy háromszor hármas mátrix szorzását. Hatékony, de nehezen olvasható, és a kis önálló programoknál is gondot okoz. Az utóbbi kiadások fordítója sok esetben magától is megteszi ugyanezt, ezért először mindig az egyszerű változatot mérd meg.

#place.flush()
#biz((("14.1", [A makró a fordítás előtt fut, kifejezést kap és kifejezést ad vissza.]), ("14.2", [A belső neveit a gép átnevezi, az #kod("esc") ezt kikapcsolja a megjelölt részre.]), ("14.3", [A szövegjelölések, például az #kod("r\"…\""), makrók.]), ("14.4", [Az #kod("eval") a modul legfelső szintjén dolgozik.]),), (("14.5", [Egy átlagos program saját makró nélkül is megvan.]), ("14.6", [Használni sokat használ belőlük.]),), (("14.7", [Hol kezdődik az új jelölés haszna? A JuMP és a statisztikai képletek bizonyítottak, sok kisebb makrónyelv viszont a szerzőjén kívül senkinek sem vált be.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [A motor], 3, okker, ((15, [Forrásból gépi kód]), (16, [Az első hívás ára]), (17, [Típusstabilitás]), (18, [Memória]), (19, [Mérni, nem hinni]), (20, [A processzor mélye]),))

#fejezet(15, "Forrásból gépi kód", [A fordító nem fekete doboz. Négy ablaka van, és mindegyiken be lehet nézni, mialatt a sorodból a processzor utasításai lesznek.], c: okker)
Ez a fejezet egyetlen sort követ végig. A sor ennyi: #kod("f(x) = 3x + 1"). A Collatz-lépés egyik fele, a legunalmasabb számtan. A végén két gépi utasítás marad belőle, és közben látszik, hol nyer és hol veszít időt a nyelv.

#kep("/02_ILLUSZTRACIOK/csovezetek.svg", 126.0mm, "15.1", [A sor útja. Minden állomás alatt az a makró áll, amelyik megmutatja, mi érkezett oda.])

== Első ablak: a süllyesztett alak

#kodlap([A fa már egyenes: minden lépés egy hívás, minden köztes eredménynek neve van.], [Típus még sehol.], "", false, ((0, (("p", "julia> "), ("", "f(x) = "), ("n", "3"), ("", "x + "), ("n", "1"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("a", "@code_lowered "), ("", "f("), ("n", "2"), ("", ")"), )), (0, (("", "CodeInfo("), )), (0, (("", "1 ─ %1 = Main.:+"), )), (0, (("", "│   %2 = Main.:*"), )), (0, (("", "│   %3 =   dynamic (%2)(3, x)"), )), (0, (("", "│   %4 =   dynamic (%1)(%3, 1)"), )), (0, (("", "└──      return %4"), )), (0, (("", ")"), )),), repl: true)

A #kod("dynamic") szó azt jelenti, hogy a hívott metódus még ismeretlen. A #kod("+") itt csak egy név a #kod("Main") modulból. Ha minden így maradna, a gépnek futás közben kellene kikeresnie, melyik összeadás való a számokhoz. Ettől lassú a legtöbb értelmezett nyelv.

== Második ablak: a típusok

#kodlap([Ugyanaz a sor kétszer: egésszel és törttel hívva.], none, "", false, ((0, (("p", "julia> "), ("a", "@code_typed "), ("", "f("), ("n", "2"), ("", ")"), )), (0, (("", "CodeInfo("), )), (0, (("", "1 ─ %1 = intrinsic Base.mul_int(3, x)::Int64"), )), (0, (("", "│   %2 = intrinsic Base.add_int(%1, 1)::Int64"), )), (0, (("", "└──      return %2"), )), (0, (("", ") => Int64"), )), (0, ()), (0, (("p", "julia> "), ("a", "@code_typed "), ("", "f("), ("n", "2.0"), ("", ")"), )), (0, (("", "CodeInfo("), )), (0, (("", "1 ─ %1 = intrinsic Base.mul_float(3.0, x)::Float64"), )), (0, (("", "│   %2 = intrinsic Base.add_float(%1, 1.0)::Float64"), )), (0, (("", "└──      return %2"), )), (0, (("", ") => Float64"), )),), repl: true)

Ez a könyv legfontosabb képernyője. A fordító megkérdezte: ha #kod("x") egy #kod("Int64"), mi lesz a szorzatból? A 9. és 11. fejezet szabályai szerint kikereste a metódust, belenézett, és így haladt tovább, amíg minden sor végén típus nem állt. A két függvény nyoma eltűnt, a helyükre egy-egy processzorművelet került. Ez a #emph[típuskikövetkeztetés], és tisztán a kódból dolgozik, futtatás nélkül.

A törtes változatban a #kod("3")-ból #kod("3.0") lett, az #kod("1")-ből #kod("1.0"). Az előléptetés fordításkor történt meg, futás közben nyoma sincs. Az utolsó sor jobb szélén álló #kod("Int64") és #kod("Float64") a függvény eredményének típusa. Ha ott valami bizonytalant látsz, például #kod("Any") vagy #kod("Union"), azzal a 17. fejezet foglalkozik.

== Harmadik és negyedik ablak: LLVM és a processzor

Innen egy másik nagy program veszi át a munkát. Az LLVM-et a C és a Rust fordítója is használja, és minden processzorhoz ért. A Julia lefordítja a típusos alakot az LLVM nyelvére, az pedig gépi kóddá csiszolja.

#kodlap([Ami a végén maradt belőle egy M2 processzoron, a függvény elejét és végét jelentő sorok nélkül.], [Fent egész számra, lent törtre.], "", true, ((0, (("", "add   x8, x0, x0, lsl #1      ; x + 2x, vagyis háromszorozás"), )), (0, (("", "add   x0, x8, #1              ; meg egy"), )), (0, ()), (0, (("", "fmov  d1, #3.00000000"), )), (0, (("", "fmul  d0, d0, d1"), )), (0, (("", "fmov  d1, #1.00000000"), )), (0, (("", "fadd  d0, d0, d1"), )),))

Az egész számos változatban nincs szorzás. A gép az #kod("x")-et összeadta az egy bittel eltolt önmagával, mert így gyorsabb. Ezt senki sem kérte, a fordító magától tudja. Tud mást is.

#kodlap([Összeadás egytől #kod("n")-ig, ciklussal.], [Aztán megnézzük, meddig tart egymilliárdig.], "", false, ((0, (("p", "julia> "), ("", "összeg(n) = (s = "), ("n", "0"), ("", "; "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":n; s += i; "), ("k", "end"), ("", "; s);"), )), (0, ()), (0, (("p", "julia> "), ("", "összeg("), ("n", "10"), ("", "^"), ("n", "9"), ("", ")"), )), (0, (("", "500000000500000000"), )), (0, ()), (0, (("p", "julia> "), ("a", "@elapsed"), ("", "(összeg("), ("n", "10"), ("", "^"), ("n", "9"), ("", ")) < "), ("n", "1e-6"), )), (0, (("", "true"), )),), repl: true)

Egymilliárd összeadás nem fér bele egy milliomod másodpercbe. Nem is történt meg. Az #kod("@code_llvm") kiírásában nincs ciklus, csak egy szorzás és egy felezés: az LLVM felismerte az összeget, és a zárt képletével számol. Ugyanazzal, amelyet az iskolai történet a gyerek Gaussnak tulajdonít. Méréskor ezért légy gyanakvó: ha egy ciklus nulla idő alatt lefut, valószínűleg nem gyors, hanem nincs.

== Egy metódus, több gépi kód

#kodlap([Négyféle számmal hívtuk meg.], [A metódus egy, a lefordított változat négy.], "", false, ((0, (("p", "julia> "), ("", "f("), ("n", "1"), ("", "), f("), ("n", "1.0"), ("", "), f("), ("n", "1"), ("", "//"), ("n", "2"), ("", "), f(big("), ("n", "1"), ("", "))"), )), (0, (("", "(4, 4.0, 5//2, 4)"), )), (0, ()), (0, (("p", "julia> "), ("", "m = only(methods(f)); [v.specTypes.parameters["), ("n", "2"), ("", "] "), ("k", "for "), ("", "v "), ("k", "in "), ("", "Base.specializations(m)]"), )), (0, (("", "4-element Vector{DataType}:"), )), (1, (("", " Int64"), )), (1, (("", " Float64"), )), (1, (("", " Rational{Int64}"), )), (1, (("", " BigInt"), )),), repl: true)

A gép minden új típusösszetételhez külön kódot készít, az első ilyen híváskor. A szerzők 2018-⁠as tanulmánya három átalakítást nevez meg, amelyből a sebesség összeáll: a típusonkénti külön kódot, a hívott függvény beillesztését és a dobozok elhagyását. Hozzáteszik, hogy a teljesítmény nem a fordítóépítés nagy mutatványaiból származik, a Julia fordítója egyszerűbb, mint sok dinamikus nyelvé~#hiv(4).

Ezért fut a saját típusod ugyanolyan gyorsan, mint a beépített, és ezért kell az elsőre várni. A kettő ugyanannak a döntésnek a két oldala.

Van kivétel is. Ha egy függvény másik függvényt kap argumentumnak, de csak továbbadja, vagy ha nagyon sok argumentuma van, a fordító takarékos, és egyetlen általános változattal is beéri. Ha a típus maga az argumentum, mint a #kod("zeros(Float64, 3)") hívásban, szintén mérlegel. A kézikönyv három ilyen esetet sorol fel, és azt is, hogyan lehet kérni a külön kódot.

== A világ kora

Mi történik, ha egy függvényt futás közben átírnak? Két dolog áll szemben. A gyorsasághoz az kell, hogy a fordító biztosra vegye, melyik metódus fut. A szabadsághoz az, hogy bármikor új metódust lehessen adni. A Julia sorszámozással oldja fel: minden új metódus eggyel öregebbé teszi a világot, és minden futó függvény abban a világban él, amelyben elindították.

#kodlap([A függvény metódust szül, majd rögtön hívná.], [A gyerek túl fiatal.], "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "próba()"), )), (7, (("", "       "), ("", "    eval(:(titok() = "), ("n", "42"), ("", "))"), )), (7, (("", "       "), ("k", "    return "), ("a", "@invokelatest "), ("", "titok()"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "próba()"), )), (0, (("", "42"), )), (0, ()), (0, (("p", "julia> "), ("k", "function "), ("", "próba2()"), )), (7, (("", "       "), ("", "    eval(:(titok(x) = x))"), )), (7, (("", "       "), ("k", "    return "), ("", "titok("), ("n", "42"), ("", ")"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "próba2()"), )), (0, (("e", "ERROR:"), ("", " MethodError: no method matching titok(::Int64)"), )), (0, (("", "The applicable method may be too new: running in world age 39407, while current world is 39408."), )), (0, ()), (0, (("", "Closest candidates are:"), )), (0, (("", "⋮"), )), (0, ()), (0, (("p", "julia> "), ("", "próba2()"), )), (0, (("", "42"), )),), repl: true)

Az üzenet pontosan leírja a helyzetet: a hívó a régebbi világban fut, a metódus egy újabb világban született. Másodszorra már minden rendben, mert a hívás is az új világban indul. A #kod("@invokelatest") azt kéri, hogy ez az egy hívás a legfrissebb világot nézze.

Közönséges programban ezzel nem találkozol, mert a fájl beolvasása után nem születnek metódusok. Annak viszont, aki a REPL-ben dolgozik, ez a gépezet a barátja. Ha átírsz egy függvényt, a gép minden olyan kódot érvénytelenít, amelybe a régi változat beépült, és szükség szerint újrafordítja. Az 1.12-⁠es kiadás óta az állandókra és a struktúrákra is ez érvényes, tehát egy #kod("struct") mezőit újraindítás nélkül is meg lehet változtatni. A működést 2020-⁠ban matematikai modellel is leírták. A szerzők több mint négyezer csomagot néztek át, és azt találták, hogy csak a csomagok 4–9 százaléka kerüli meg ezt a szabályt~#hiv(2).

#tabla([Melyik ablakon mit keress], ([makró], [mit mutat], [mire jó],), (([#kod("@code_lowered")], [a sor egyenes alakja], [mire bontja a #kod("for"), a #kod("do") vagy a pont a kódot],), ([#kod("@code_typed")], [típusok, beépített hívások], [eltűnt-⁠e a hívás, mi a végeredmény típusa],), ([#kod("@code_", "warntype")], [ugyanez, színnel], [hol bizonytalan a fordító, lásd a 17. fejezetet],), ([#kod("@code_llvm")], [az LLVM bemenete], [van-⁠e ciklus, van-⁠e #kod("<2 x double>") típusú vektor],), ([#kod("@code_native")], [gépi utasítások], [ritkán kell, de megnyugtató],),), (26.86, 39.16, 59.98,), egyben: true)

A fordító első fele, a típuskikövetkeztetéssel együtt, maga is Juliában íródott. A forrást olvasó rész az 1.10-⁠es kiadásban kapott Juliában írt utódot egy régi, Scheme nyelvű program helyett, a süllyesztés pedig az 1.14-⁠es előzetesében. Aki kíváncsi rá, Juliában olvashatja.

#place.flush()
#biz((("15.1", [A fordítás négy megnézhető lépésből áll.]), ("15.2", [A típusok a futtatás előtt, a kódból derülnek ki.]), ("15.3", [Minden új típusösszetételhez külön gépi kód készül az első híváskor.]), ("15.4", [A futó függvény csak azokat a metódusokat látja, amelyek az indulásakor már léteztek.]),), (("15.5", [A gyorsaság nem a fordító különleges ügyességéből jön, hanem abból, hogy a nyelv tervezése a típusokat időben kideríthetővé teszi.]), ("15.6", [A szerzők is így írják le.]),), (("15.7", [Mennyit nyerne a nyelv, ha a futás közben megfigyelt típusokat is felhasználná, ahogy a JavaScript motorjai teszik? Mért választ nem találtam rá.]),))

#place.flush()
#fejezet(16, "Az első hívás ára", [A Julia legrégibb panasza a várakozás. Megmértem, mennyi, miből áll, és mennyivel lett kevesebb.], c: okker)
Az előző fejezet végén kiderült, honnan jön a sebesség: minden új típushoz új gépi kód készül. Ez a fejezet a számláról szól. A fordítás időbe telik, és azt az első hívónak kell kivárnia.

#kodlap([Ugyanaz az adatfájl kétszer beolvasva, a CSV és a DataFrames csomaggal, 1.13.5-⁠ös Julián.], [Saját mérés.], "", false, ((0, (("p", "julia> "), ("a", "@time "), ("k", "using "), ("", "CSV, DataFrames, Statistics"), )), (2, (("", "  1.205223 seconds (648.90 k allocations: 44.750 MiB, 2.40% gc time)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "CSV.read(fájl, DataFrame; delim="), ("s", "';'"), ("", ");"), )), (2, (("", "  1.154786 seconds (1.33 M allocations: 79.218 MiB, 1.24% gc time, 99.51% compilation time: 36% of which was recompilation)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "CSV.read(fájl, DataFrame; delim="), ("s", "';'"), ("", ");"), )), (2, (("", "  0.002399 seconds (402 allocations: 3.142 MiB)"), )),), repl: true)

Az első olvasás majdnem ötszázszor tovább tartott, mint a második. A gép be is vallja, mire ment el: 99,5 százalékban fordításra. Az 56 978 sor olvasása maga két és fél ezredmásodperc.

A közösség ennek külön nevet adott, #emph[time to first plot]: mennyi idő telik el a program indításától az első ábráig. A régi kiadásokban ez perc is lehetett.

== Miből áll

#tabla([Négyféle várakozás], ([mikor], [mire], [hányszor],), (([telepítéskor], [a csomagok előfordítása], [egyszer, és minden frissítéskor],), ([#kod("using") alatt], [az előre lefordított kód betöltése], [minden induláskor],), ([az első híváskor], [ami nem készült el előre], [minden induláskor],), ([újrafordítás], [amit egy másik csomag új metódusa érvénytelenített], [minden induláskor],),), (25.81, 58.63, 41.56,), egyben: true)

A negyedik sor a legalattomosabb. A fenti mérésben a fordítás 36 százaléka olyan kódra ment, amely egyszer már készen volt. A betöltött csomagok egyike új metódust adott egy közös függvényhez, és ezzel érvénytelenné tette a máshol már beépített döntéseket. A nyitottság, amelyet a 11. fejezet dicsért, itt kér árat.

== Tíz év haladás

A fejlesztők a panaszt komolyan vették. Az 1.6-⁠os kiadás kevesebbet érvénytelenített és párhuzamosan fordított. A fordulat az 1.9-⁠es volt: attól kezdve a csomag mellé nemcsak a típusok, hanem a kész gépi kód is lemezre kerül. A hivatalos mérés szerint a CSV csomag első munkája 11,7 másodpercről 0,08-⁠ra csökkent, a GLMakie rajzolóé 64,6-⁠ról 1,7-⁠re~#hiv(49). A legutóbbi kiadás, az 1.13, a telepítés utáni fordítást rövidítette, a hivatalos mérés szerint közel harmadával az 1.12-⁠höz képest~#hiv(48).

A saját gépemen három kiadást hasonlítottam össze. Ugyanaz a feladat, ugyanaz a két csomag, ugyanazokkal a változatszámokkal.

#kep("/02_ILLUSZTRACIOK/varakozas.svg", 126.0mm, "16.1", [Várakozás három kiadáson, ezredmásodpercben. Minden érték friss folyamatok mediánja, Apple M2, saját mérés. Az 1.14 előzetes változat.])

Két dolgot érdemes kiolvasni. Az első: az új nem mindenben jobb. Az 1.13-⁠as kiadáson az első beolvasás #emph[lassabb] volt, mint a régi, hosszan támogatott 1.10-⁠esen, mert az érvénytelenítés többet ártott neki. A második: az 1.14 előzetese nagyot lép. Az üres program 79 helyett 24 ezredmásodperc alatt lefut, az első beolvasás 1655 helyett 404 alatt. A kiadási megjegyzések szerint a rendszer alapképét azóta egészben, lapokra osztva tölti be a gép. Ha a végleges változat is ezt hozza, a fejezet panaszának nagy része elévül.

== Amit te tehetsz

Az első tanács a legolcsóbb: ne indítsd újra. A Julia nem arra való, hogy másodpercenként háromsoros programokat indíts vele. Nyiss egy REPL-t, és maradj benne. A Revise csomag figyeli a fájljaidat, és amit átírsz, azt a futó munkamenetben is lecseréli.

A második a csomagod készítőjének szól, akkor is, ha az te vagy. Mutasd meg a gépnek telepítéskor, mire fogják használni.

#kodlap([Mintamunka a Homeróban.], [Ami a belső blokkban lefut, annak a gépi kódja lemezre kerül.], "Homero/src/elokeszit.jl", false, ((0, (("a", "@setup_workload "), ("k", "begin"), )), (4, (("", "    idoszak = Date("), ("n", "1990"), ("", ", "), ("n", "1"), ("", ", "), ("n", "1"), ("", "):Day("), ("n", "1"), ("", "):Date("), ("n", "1992"), ("", ", "), ("n", "12"), ("", ", "), ("n", "31"), ("", ")"), )), (4, (("", "    sorok = [string(Dates.format(d, "), ("s", "\"yyyymmdd\""), ("", "), "), ("s", "\";\""), ("", ", "), ("n", "10 "), ("", "+ Dates.value(d) % "), ("n", "7"), ("", ", "), ("s", "\".5;EOR\""), ("", ") "), ("k", "for "), ("", "d "), ("k", "in "), ("", "idoszak]"), )), (4, (("", "    minta = join(["), ("s", "\"nap;fok\""), ("", "; sorok], "), ("s", "'\\n'"), ("", ")"), )), (4, (("a", "    @compile_workload "), ("k", "begin"), )), (8, (("", "        s = olvas("), ("t", "IOBuffer"), ("", "(minta))"), )), (8, (("", "        n = normal(s, "), ("n", "1991"), ("", ":"), ("n", "1992"), ("", ")"), )), (8, (("", "        sor(s, tryparse(Date, "), ("s", "\"1991-05-04\""), ("", "), n)"), )), (8, (("", "        trend(["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "], [t.c "), ("k", "for "), ("", "(_, t) "), ("k", "in "), ("", "evi_kozep(s)])"), )), (8, (("", "        hosegek(s)"), )), (8, (("", "        csikok("), ("t", "devnull"), ("", ", evi_kozep(s); alap = "), ("n", "1990"), ("", ":"), ("n", "1992"), ("", ")"), )), (4, (("k", "    end"), )), (0, (("k", "end"), )), (0, (("", "precompile(main, ("), ("t", "Vector"), ("", "{"), ("t", "String"), ("", "},))"), )),))

#tabla([A #kod("homero 1956-", "10-", "23") parancs ideje, kilenc futás mediánja], ([változat], [idő], [a gépi kód mérete],), (([mintamunka nélkül], [767 ms], [0,25 MB],), ([mintamunkával], [125 ms], [1,7 MB],), ([összehasonlításul az üres program], [79 ms], [–],),), (65.85, 19.30, 40.85,), egyben: true)

Hatszoros gyorsulás tizenhét sorért. A mintamunka szabálya: legyen kicsi, érintse a fő utakat, ne írjon fájlt, ne nyisson hálózatot, és ugyanolyan típusokkal dolgozzon, mint a felhasználó. Az első próbám csak 550 ezredmásodpercig jutott, mert a parancssori rész kimaradt belőle. A #kod("--", "trace-", "compile=", "stderr") kapcsoló megmutatta, mi fordul még le induláskor, és onnan már csak egy sor hiányzott.

#lepesek([Ha lassan indul a programod], ([Mérd meg a #kod("@time") paranccsal, mennyi a betöltés és mennyi a fordítás.], [Tedd a kódodat csomagba. Amit fájlként futtatsz, azt a gép minden alkalommal újrafordítja.], [Írj mintamunkát a PrecompileTools csomaggal, és ellenőrizd a #kod("--", "trace-", "compile=", "stderr") kapcsolóval.], [Dobd ki a felesleges függőségeket. Minden csomag betöltési idő.], [Ha a saját csomagodban sok a #kod("recompilation"), keress kalózkodást, vagy olyan metódust, amely túl tág típusra szól.], [Ha ez is kevés, készíts önálló programot, a 28. fejezet szerint.],), tol: 1)

#tevhit(1, [A Julia értelmezett nyelv, amely néha fordít.], [Fordítva. Szinte minden lefordul, mielőtt lefut. Van értelmező is, azt a gép a fájlok legfelső szintjén álló, egyszer lefutó sorokra használja, mert ott a fordítás drágább volna, mint amennyit hoz.])

#place.flush()
#biz((("16.1", [Az első hívás idejének szinte egésze fordítás, a második hívásé nem.]), ("16.2", [Az 1.9-⁠es kiadás óta a gépi kód is lemezre menthető.]), ("16.3", [Saját kis programnál a mintamunka 767-⁠ről 125 ezredmásodpercre rövidítette a futást.]), ("16.4", [Más csomag betöltése érvényteleníthet kész kódot.]),), (("16.5", [Az 1.14-⁠es kiadás a gépemen mért adatok szerint az indulást harmadára, az első beolvasást negyedére rövidíti.]), ("16.6", [Végleges változaton még meg kell ismételni.]),), (("16.7", [Lehet-⁠e a nyitottság és az előre fordítás ellentétét teljesen feloldani? A mai válasz: annyira, amennyire a csomagok szerzői fegyelmezettek.]),))

#place.flush()
#fejezet(17, "Típusstabilitás", [A lassú Julia-program majdnem mindig ugyanattól lassú: a fordító valahol nem tudja, milyen típus jön. A hiba egy sorban javítható, csak meg kell találni.], c: okker)
Az első szabály szerint a sebességhez nem típusokat kell írni, hanem olyan kódot, amelyből a típusok kiderülnek. Ennek a tulajdonságnak neve is van. Egy függvény #emph[típusstabil], ha az eredményének típusa kizárólag a bemenetek típusától függ, az értéküktől nem.

A #kod("sqrt") stabil: törtből törtet ad, és negatív számra inkább hibát dob, mint hogy komplex számmal lepjen meg. Az a függvény, amely pozitív számra számot, negatívra szöveget ad vissza, nem stabil. A hívónak a gép minden ilyen eredményt dobozban nyújt át, és minden további művelet előtt fel kell nyitnia.

== A vallatás

A #kod("@code_", "warntype") a 15. fejezet második ablaka, színekkel. Ami bizonytalan, az a terminálban piros, a szöveges kiírásban csupa nagybetű.

#kodlap([Két függvény ugyanarra a kérdésre: hány érték nagyobb egy félnél?], none, "motor/stabil.jl", false, ((0, (("c", "# a belső függvény átírja a külső változót: az dobozba kerül"), )), (0, (("k", "function "), ("", "számláló_rossz(v)"), )), (4, (("", "    n = "), ("n", "0"), )), (4, (("", "    foreach(x -> x > "), ("n", "0.5 "), ("", "&& (n += "), ("n", "1"), ("", "), v)"), )), (4, (("k", "    return "), ("", "n"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "számláló_jó(v) = count(>("), ("n", "0.5"), ("", "), v)"), )),))

#kodlap([Az első változat kikérdezése.], [Az #kod("ANY") és a #kod("CORE.BOX") a két gyanús szó.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"motor/stabil.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "v = rand("), ("n", "1000"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("a", "@code_warntype "), ("", "számláló_rossz(v)"), )), (0, (("", "MethodInstance for számláló_rossz(::Vector{Float64})"), )), (2, (("", "  from számláló_rossz(v) @ Main ~/peldak/motor/stabil.jl:56"), )), (0, (("", "Arguments"), )), (2, (("", "  #self#::Core.Const(Main.számláló_rossz)"), )), (2, (("", "  v::Vector{Float64}"), )), (0, (("", "Locals"), )), (2, (("", "  #2::var\"#számláló_rossz##0#számláló_rossz##1\""), )), (2, (("", "  n@_4::CORE.BOX"), )), (2, (("", "  n@_5::Union{}"), )), (0, (("", "Body::ANY"), )), (0, (("", "⋮"), )),), repl: true)

Az #kod("n") változót a belső függvény átírja. A gép ezért dobozba teszi, hogy mindketten lássák, és a dobozban bármi lehet. A teljes függvény eredménye is #kod("ANY") lett.

== Négy tipikus ok

#kodlap([Az első ok, amelyet minden útmutató tanít: a gyűjtő egészként indul, törtként folytatja.], none, "motor/stabil.jl", false, ((0, (("c", "# a változó egészként indul, törtként folytatja"), )), (0, (("k", "function "), ("", "átlag_rossz(v)"), )), (4, (("", "    s = "), ("n", "0"), )), (4, (("k", "    for "), ("", "x "), ("k", "in "), ("", "v"), )), (8, (("", "        s += x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s / length(v)"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "átlag_jó(v)"), )), (4, (("", "    s = zero(eltype(v)) / "), ("n", "1"), )), (4, (("k", "    for "), ("", "x "), ("k", "in "), ("", "v"), )), (8, (("", "        s += x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s / length(v)"), )), (0, (("k", "end"), )),))

#kodlap([A második: elvont típusú mező a struktúrában.], none, "motor/stabil.jl", false, ((0, (("k", "struct "), ("t", "Mérés_rossz"), )), (4, (("", "    érték::"), ("t", "Real"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "struct "), ("t", "Mérés_jó"), ("", "{"), ("t", "T "), ("", "<: "), ("t", "Real"), ("", "}"), )), (4, (("", "    érték::"), ("t", "T"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "négyzetek(L) = sum(m -> m.érték^"), ("n", "2"), ("", ", L)"), )),))

#kodlap([A harmadik: az adat olyan helyről jön, ahol bármi lehet.], [Az első változat helyben számol, a második továbbadja egy külön függvénynek.], "motor/stabil.jl", false, ((0, (("c", "# a szótárban bármi lehet: a fordító csak annyit tud, hogy `Any`"), )), (0, (("k", "function "), ("", "egyben(adat)"), )), (4, (("", "    t = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "x "), ("k", "in "), ("", "adat["), ("s", "\"mérés\""), ("", "]"), )), (8, (("", "        t += x * x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "mag(v)"), )), (4, (("", "    t = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "x "), ("k", "in "), ("", "v"), )), (8, (("", "        t += x * x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "gáttal(adat) = mag(adat["), ("s", "\"mérés\""), ("", "])"), )),))

#tabla([Egymillió elemen mérve, 1.13.5, Apple M2], ([eset], [lassú változat], [gyors változat], [hányszoros],), (([a gyűjtő típust vált], [0,858 ms], [0,856 ms], [1],), ([elvont mező], [31,5 ms], [0,122 ms], [258],), ([adat szótárból, gát nélkül és gáttal], [70,4 ms], [0,856 ms], [82],), ([dobozba zárt számláló], [12,6 ms], [0,089 ms], [143],),), (51.81, 26.25, 26.25, 21.70,), egyben: true)

Az első sor meglepő, és ezért tanulságos. A legtöbbet idézett példa ma már #emph[nem] lassú. A #kod("@code_", "warntype") továbbra is jelzi a kettős típust, de a fordító mindkét lehetőségre külön ágat készít, és az első kör után csak az egyiken megy. Két-három ismert típus közül a gép tud választani. A baj az #kod("Any"): ott végtelen sok a lehetőség.

A többi három viszont a régi: nyolcvanszoros, kétszázszoros különbség, miközben az eredmény jegyre egyforma. Semmi sem figyelmeztet rá. A program jól működik, csak éppen Python-sebességgel.

== A gát

A harmadik ok a leggyakoribb, mert minden külső adat ilyen: beolvasott fájl, beállítás, adatbázis. A megoldás szinte szégyenletesen egyszerű. Tedd a ciklust külön függvénybe, és add át neki az adatot.

Miért segít? Mert a függvényhívás az a pont, ahol a gép megnézi a valódi típust, és kikeresi vagy elkészíti a hozzá való kódot. A lassú változatban ez a keresés minden körben négyszer történik meg, ez négymillió választás. A gyorsban egyszer. A mérésből az is kijön, mennyibe kerül egy futás közbeni választás a hozzá tartozó dobozolással együtt: nagyjából 18 milliárdod másodpercbe. Ezért nem kell félni tőle, ha ritka, és ezért pusztít, ha a legbelső ciklusban van.

#doboz([Az ökölszabály], [Kívül lehet laza, belül legyen szoros. A program vázában, ahol másodpercenként néhány száz döntés születik, a típusok bizonytalansága nem számít. A ciklusban, amely milliószor fut, minden számít.])

== Aki magától megtalálja

A #kod("@code_", "warntype") egy függvényt mutat, a hívottakat nem. A JET csomag végigmegy a teljes hívási láncon, és csak a bajt írja ki.

#kodlap([Négy futás közbeni választás, sorszámmal.], [A gátas változatban egyetlenegy marad, a cikluson kívül.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "JET"), )), (0, ()), (0, (("p", "julia> "), ("", "adat = "), ("t", "Dict"), ("", "{"), ("t", "String"), ("", ","), ("t", "Any"), ("", "}("), ("s", "\"mérés\" "), ("", "=> v);"), )), (0, ()), (0, (("p", "julia> "), ("", "jelentés = "), ("a", "@report_opt "), ("", "egyben(adat); length(JET.get_reports(jelentés))"), )), (0, (("", "4"), )), (0, ()), (0, (("p", "julia> "), ("", "length(JET.get_reports("), ("a", "@report_opt "), ("", "gáttal(adat)))"), )), (0, (("", "1"), )), (0, ()), (0, (("p", "julia> "), ("a", "@report_opt "), ("", "mag(v)"), )), (0, (("", "No errors detected"), )),), repl: true)

A saját csomagod próbái közé is betehető: a #kod("@test_opt") hibát jelez, ha egy fontos függvényed bizonytalanná válik. A #kod("Test") könyvtár #kod("@inferred") jele ugyanezt ellenőrzi az eredmény típusára.

#lepesek([Ha egy függvény gyanúsan lassú], ([Nézd meg a #kod("@time") kiírásában a foglalások számát. Ha a ciklus köreinek számával nő, megvan a tünet.], [Futtasd rá a #kod("@report_opt") jelet. Kezdd a legfelső találattal.], [Nézd meg a struktúrák mezőit: van-⁠e köztük típus nélküli vagy elvont.], [Ha az adat kívülről jön, tegyél gátat: külön függvény a ciklusnak.], [Ha névtelen függvény ír át külső változót, válts beépített műveletre, vagy tedd #kod("Ref") dobozba, amelynek a típusa ismert.], [Mérd meg újra. Ha nem lett gyorsabb, vond vissza, és keress mást.],), tol: 1)

== Mennyire tartják be?

2021-⁠ben kutatók lefuttatták a legnépszerűbb ezer csomag próbáit, és a sikeresen lefutott 760-⁠nál megszámolták, a lefordított változatok mekkora része stabil. Az átlag 74 százalék volt, a szigorúbb követelményt, hogy a függvény belsejében is minden kiderüljön, 57 százalék teljesítette~#hiv(43). A népszerű csomagok között volt 93 és volt 16 százalékos is. Az utóbbi egy tanuló hálózatokat futtató csomag, amely a munkát a grafikus kártyának adja át. Neki nincs is szüksége rá.

#place.flush()
#biz((("17.1", [A típusstabil függvény eredményének típusa a bemenetek típusából következik.]), ("17.2", [Az elvont mező, a szótárból jövő adat és a dobozba zárt változó nyolcvan-kétszázötvenszeres lassulást okozott a mérésben.]), ("17.3", [A külön függvénybe tett ciklus az adat forrásától függetlenül gyors.]),), (("17.4", [A két-három ismert típus között váltó változó a mai fordítónál már nem okoz mérhető lassulást.]), ("17.5", [Régebbi útmutató ezért túloz.]),), (("17.6", [Szóljon-⁠e a nyelv magától, ha egy belső ciklus bizonytalan? Ma nem szól, a JET és a #kod("@code_", "warntype") csak akkor felel, ha kérdezik.]),))

#place.flush()
#fejezet(18, "Memória", [A foglalás olcsó, az elengedés nem. A szemétgyűjtő akkor a legjobb barátod, ha keveset adsz neki dolgozni.], c: okker)
A Juliában nem kell memóriát felszabadítani. A gép időnként végignézi, mire hivatkozik még a program, és a többit visszaveszi. Ez a kényelem az oka annak, hogy a nyelv írható. Az ára az, hogy aki pazarol, az nem kap hibát, csak lassú lesz.

== Hol lakik egy érték

Két hely van. A veremben és a processzor regisztereiben az lakik, aminek a mérete ismert, a tartalma nem változik, és a függvénnyel együtt eltűnik. Ez ingyen van. A kupacban lakik minden más: a tömbök, a szövegek, a változtatható dolgok. Ott a gép helyet keres, feljegyzi, és egyszer majd takarít.

#kodlap([Ugyanaz a három szám kétféleképpen.], none, "motor/memoria.jl", false, ((0, (("k", "struct "), ("t", "Pont3"), )), (4, (("", "    x::"), ("t", "Float64"), )), (4, (("", "    y::"), ("t", "Float64"), )), (4, (("", "    z::"), ("t", "Float64"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "mutable struct "), ("t", "VáltozóPont3"), )), (4, (("", "    x::"), ("t", "Float64"), )), (4, (("", "    y::"), ("t", "Float64"), )), (4, (("", "    z::"), ("t", "Float64"), )), (0, (("k", "end"), )),))

#kep("/02_ILLUSZTRACIOK/memoria.svg", 126.0mm, "18.1", [Egymillió pont a memóriában. Fent a számok sorban állnak, lent minden elem egy cím, amely máshová mutat. Az összegzés mért ideje a jobb szélen.])

A különbséget a tömb mutatja meg. A változtathatatlan pontok egymás mellett fekszenek, 24 bájtonként. A processzor előre látja, mi jön, és előre behozza. A változtatható pontok szétszórtan lakhatnak, ezért a tömb csak a címüket tárolja, és minden lépés egy ugrás. Az összegzés 0,35 ezredmásodperc az egyiknél, 2,6 a másiknál, és ha az elemek összekeveredtek, 3,9.

#kodlap([Az #kod("isbits") kérdés: tisztán adat-⁠e az érték?], none, "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"motor/memoria.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "isbitstype(Pont3), isbitstype(VáltozóPont3), sizeof(Pont3)"), )), (0, (("", "(true, false, 24)"), )), (0, ()), (0, (("p", "julia> "), ("", "isbitstype("), ("t", "Tuple"), ("", "{"), ("t", "Int"), ("", ","), ("t", "Float64"), ("", "}), isbitstype("), ("t", "String"), ("", "), isbitstype("), ("t", "Vector"), ("", "{"), ("t", "Int"), ("", "})"), )), (0, (("", "(true, false, false)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@allocated"), ("", "(Pont3("), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", ")), "), ("a", "@allocated"), ("", "(zeros("), ("n", "100"), ("", "))"), )), (0, (("", "(0, 928)"), )),), repl: true)

#kep("/03_KEPEK_RENDEREK/fotok/ferrit.jpg", 126mm, "18.2", [A hatvanas évekbeli Electrologica X1 memóriája. Egy gyűrű egy bit, és mindegyiket drótra kellett fűzni. Ilyen áron senki sem foglalt fölöslegesen.], vag: 83.4mm)

== A csúszó átlag

A budapesti sorozaton harmincnapos átlagot számolunk, naponként eggyel arrébb lépve. Három ember három megoldása.

#kodlap([Az első kivágja a harminc napot.], [A második csak rájuk mutat. A harmadik nem számolja újra, amit már tud.], "motor/memoria.jl", false, ((0, (("", "csúszó_másol(v, k) = [mean(v[(i - k + "), ("n", "1"), ("", "):i]) "), ("k", "for "), ("", "i "), ("k", "in "), ("", "k:length(v)]"), )), (0, ()), (0, (("", "csúszó_nézet(v, k) = [mean("), ("a", "@view "), ("", "v[(i - k + "), ("n", "1"), ("", "):i]) "), ("k", "for "), ("", "i "), ("k", "in "), ("", "k:length(v)]"), )), (0, ()), (0, (("k", "function "), ("", "csúszó_gördül(v, k)"), )), (4, (("", "    ki = similar(v, length(v) - k + "), ("n", "1"), ("", ")"), )), (4, (("", "    s = sum("), ("a", "@view "), ("", "v["), ("n", "1"), ("", ":k])"), )), (4, (("", "    ki["), ("n", "1"), ("", "] = s / k"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("n", "2"), ("", ":length(ki)"), )), (8, (("", "        s += v[i + k - "), ("n", "1"), ("", "] - v[i - "), ("n", "1"), ("", "]  "), ("c", "# bejön egy nap, kimegy egy nap"), )), (8, (("", "        ki[i] = s / k"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "ki"), )), (0, (("k", "end"), )),))

#tabla([56 978 napon, BenchmarkTools, medián], ([változat], [idő], [foglalás], [memória],), (([kivágott másolat], [1,31 ms], [113 901], [17 MB],), ([nézet], [0,46 ms], [3], [0,45 MB],), ([gördülő összeg], [0,05 ms], [3], [0,45 MB],),), (46.49, 25.64, 28.23, 25.64,), egyben: true)

A #kod("v[1:30]") másolatot készít, a #kod("@view v[1:30]") csak kijelöl. Harminc elemnél ez háromszoros különbség, és egyetlen szó az ára. A harmadik változat másfajta: ott nem a memóriával, hanem a gondolkodással nyertünk még kilencszer annyit. Ez a sorrend mindig így legyen. Előbb a módszer, aztán a másolatok.

A gördülő összegnek van egy hibája is, és illik tudni róla. Ötvenhétezer összeadás és kivonás kerekítései összegyűlnek. Itt a legnagyobb eltérés 4,5 · 10⁻¹³ fok volt, ez senkit sem zavar. Más adatnál zavarhat, a 4. fejezet megmutatta, miért.

== Helyben

#kodlap([A név végén a felkiáltójel: a függvény a kapott tömböt írja át.], none, "motor/memoria.jl", false, ((0, (("", "hűl(x) = "), ("n", "0.9 "), ("", ".* x .+ "), ("n", "2.0"), )), (0, (("", "hűl!(x) = (x .= "), ("n", "0.9 "), ("", ".* x .+ "), ("n", "2.0"), ("", ")"), )), (0, ()), (0, (("k", "function "), ("", "száz_kör(x)"), )), (4, (("k", "    for "), ("", "_ "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "100"), )), (8, (("", "        x = hűl(x)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "x"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "száz_kör!(x)"), )), (4, (("k", "    for "), ("", "_ "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "100"), )), (8, (("", "        hűl!(x)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "x"), )), (0, (("k", "end"), )),))

Száz kör egymillió elemen az első változattal 18,7 ezredmásodperc és 764 megabájt foglalás, a másodikkal 13,5 és nulla. A sebességnyereség itt szerény, a memóriáé óriási. Ha a gépen több szál fut, vagy kevés a memória, éppen ez dönt.

A pont a 7. fejezetből ismerős. A #kod("x .= 0.", "9 .", "* x .+ 2.", "0") sor egyetlen ciklus, amely a helyére ír. Ha a bal oldalról hiányzik a pont, #kod("x = 0.", "9 .", "* x .+ 2.", "0"), akkor új tömb születik, és az #kod("x") név átköltözik rá.

== A takarító

A gép szemétgyűjtője nemzedékekben gondolkodik: a fiatal értékeket gyakran, az öregeket ritkán nézi meg, mert a legtöbb érték fiatalon hal meg. Nem mozgatja a tárgyakat, a megjelölést több szálon végzi, és egy részét a programmal párhuzamosan tudja futtatni.

#kodlap([Ötmillió kis szöveg egy gyűjteményben.], [Az idő fele takarítás. Saját mérés.], "", false, ((0, (("p", "julia> "), ("", "gyűjt(n) = (d = "), ("t", "Any"), ("", "[]; "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":n; push!(d, string(i)); "), ("k", "end"), ("", "; length(d));"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "gyűjt("), ("n", "5_000_000"), ("", ");"), )), (2, (("", "  0.329425 seconds (10.00 M allocations: 455.425 MiB, 52.33% gc time)"), )), (0, ()), (0, (("p", "julia> "), ("a", "@time "), ("", "GC.gc()"), )), (2, (("", "  0.035344 seconds (99.95% gc time)"), )),), repl: true)

Ha a #kod("@time") sorában a #kod("gc time") tíz százalék alatt van, ne foglalkozz vele. Ha ötven körül, a program több időt tölt takarítással, mint munkával. A #kod("GC.gc()") kézi hívása ritkán segít. Kevesebb foglalás mindig.

Kis memóriájú gépen vagy konténerben hasznos a #kod("--", "heap-", "size-", "hint=", "4G") kapcsoló. A takarító ettől hamarabb kezd dolgozni, és nem várja meg, amíg a rendszer lelövi a programot.

== Kicsi mátrixok

#kodlap([Három szám és kilenc szám.], [Ilyen kicsiben a foglalás többe kerül, mint a számolás.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "StaticArrays"), )), (0, ()), (0, (("p", "julia> "), ("", "A = "), ("a", "@SMatrix "), ("", "["), ("n", "2.0 1 0"), ("", "; "), ("n", "1 3 1"), ("", "; "), ("n", "0 1 4"), ("", "]; b = "), ("a", "@SVector "), ("", "["), ("n", "1.0"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "A * b"), )), (0, (("", "3-element SVector{3, Float64} with indices SOneTo(3):"), )), (2, (("", "  4.0"), )), (1, (("", " 10.0"), )), (1, (("", " 14.0"), )), (0, ()), (0, (("p", "julia> "), ("", "isbits(A), "), ("a", "@allocated"), ("", "(A * b)"), )), (0, (("", "(true, 0)"), )),), repl: true)

A #kod("StaticArrays") csomag tömbjeinek mérete a típus része, ezért nem kell nekik kupac. Egy háromszor hármas mátrix és egy vektor szorzata a közönséges tömbbel 44, ezzel 2,4 milliárdod másodperc volt. A kézikönyv körülbelül száz elemig ajánlja.

#place.flush()
#biz((("18.1", [A változtathatatlan, tiszta adatból álló értékek tömbje folytonos a memóriában, a változtathatóké címek sora.]), ("18.2", [A tömb kivágása másol, a nézet nem.]), ("18.3", [A pontos értékadás a meglévő tömbbe ír.]), ("18.4", [A takarító nemzedékes, több szálon jelöl, és nem mozgatja a tárgyakat.]),), (("18.5", [A legtöbb lassú, de típusstabil programban a kivágott másolatok a fő bűnösök.]),), (("18.6", [Mikor tudja majd a fordító magától elhagyni a rövid életű tömböket? A kis változtatható struktúráknál ma is megteszi, a tömböknél csak néha.]),))

#place.flush()
#fejezet(19, "Mérni, nem hinni", [A gyorsításnál a megérzés rossz tanácsadó. Ebben a fejezetben a gép kétszer is mást mond, mint amit ránézésre várnál.], c: okker)
A sebességről mindenkinek van véleménye. A program ideje viszont szám, és a Juliában egyetlen szóval megkapod. Ez a fejezet arról szól, hogyan kérdezz úgy, hogy a válasz igaz legyen.

#tabla([Négy óra, négy kérdés], ([eszköz], [mire felel], [mikor],), (([#kod("@time f(x)")], [ez az egy futás mennyi ideig tartott, mennyit foglalt, mennyi volt a fordítás], [először mindig],), ([#kod("@btime f($x)")], [mennyi az ideje, ha a gép csak ezzel foglalkozik], [kis függvényeknél],), ([#kod("@benchmark f($x)")], [mennyire szór az idő], [ha a különbség kicsi],), ([#kod("@profile f(x)")], [melyik sor viszi el az időt], [ha nem tudod, hol keresd],),), (23.17, 71.81, 31.02,), egyben: true)

== Egy mérés nem mérés

#kodlap([Egymillió szám összege húszezerszer.], [A BenchmarkTools csomag kiírása, rövidítve.], "", false, ((0, (("p", "julia> "), ("a", "@benchmark "), ("", "sum($x) samples="), ("n", "20000 "), ("", "evals="), ("n", "1"), )), (0, (("", "BenchmarkTools.Trial: 20000 samples with 1 evaluation per sample."), )), (1, (("", " Range (min … max):  100.708 μs … 255.958 μs  ┊ GC (min … max): 0.00% … 0.00%"), )), (1, (("", " Time  (median):     100.958 μs               ┊ GC (median):    0.00%"), )), (1, (("", " Time  (mean ± σ):   101.526 μs ±   3.192 μs  ┊ GC (mean ± σ):  0.00% ± 0.00%"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/eloszlas.svg", 126.0mm, "19.1", [A húszezer futás eloszlása. A program ideje nem egy szám, hanem egy hegy, jobbra elnyúló lejtővel.])

A leggyorsabb és a leglassabb futás között két és félszeres a különbség, pedig a feladat ugyanaz volt. A gép közben mást is csinált. Ezért a legkisebb vagy a középső értéket használjuk, az átlagot nem: a zavaró hatások csak lassítani tudnak, gyorsítani nem.

== Négy csapda

#tabla([Ugyanaz a kérdés rosszul és jól feltéve. Saját mérés], ([rossz kérdés], [eredmény], [jó kérdés], [eredmény],), (([#kod("@btime sin(1.", "0)")], [1,2 ns], [#kod("@btime sin(x) setup=(x=", "rand())")], [3,8 ns],), ([#kod("@btime g * 3 + 1")], [29,4 ns], [#kod("@btime $g * 3 + 1")], [2,0 ns],), ([#kod("@btime sort!($v)")], [10,3 μs], [#kod("@btime sort!(x) setup=(x=", "copy($v)) evals=", "1")], [71,8 μs],), ([az első futás ideje], [1155 ms], [a második futásé], [2,4 ms],),), (31.63, 18.26, 57.90, 18.26,), egyben: true)

Az első sorban a fordító látta, hogy a bemenet állandó, kiszámolta előre, és mi az üres hívást mértük. A másodikban a #kod("g") globális név, ezért a típusa bizonytalan. A dollárjel azt mondja: az értékét tedd be, ne a nevét. A harmadikban a rendező az első körben elvégezte a munkát, utána már rendezett tömböt kapott. A negyedik a 16. fejezetből ismerős.

A mérőeszköz mindig felel. Hogy arra felelt-⁠e, amit kérdezni akartál, azt neked kell tudni.

== Hol megy el az idő?

Írtam egy fájlolvasót, úgy, ahogy elsőre bárki megírná.

#kodlap([Beolvas, kettévág, dátumot és számot készít.], [Az 56 978 soros fájllal 99,6 ezredmásodperc.], "motor/olvasok.jl", false, ((0, (("k", "function "), ("", "olvasó_első(út)"), )), (4, (("", "    nap, fok = Date[], "), ("t", "Float64"), ("", "[]"), )), (4, (("k", "    for "), ("", "sor "), ("k", "in "), ("", "readlines(út)["), ("n", "2"), ("", ":"), ("k", "end"), ("", "]"), )), (8, (("", "        d, x = split(replace(sor, "), ("s", "\" \" "), ("", "=> "), ("s", "\"\""), ("", "), "), ("s", "\";\""), ("", ")"), )), (8, (("", "        push!(nap, Date(d, "), ("s", "\"yyyymmdd\""), ("", "))"), )), (8, (("", "        push!(fok, parse("), ("t", "Float64"), ("", ", x))"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "nap, fok"), )), (0, (("k", "end"), )),))

Ránézésre a vágás és a szóközök kiszedése gyanús, mert azok új szövegeket gyártanak. Kérdezzük meg a gépet. A mintavételező fél ezredmásodpercenként megállítja a programot, és feljegyzi, melyik sornál tart.

#kodlap([Negyven futás mintái a #kod("Profile") könyvtárral, rövidítve.], [A bal oldali szám azt mutatja, hány mintában volt ott a sor.], "", true, ((1, (("", " Count  File                Line  Function"), )), (1, (("", " =====  ====                ====  ========"), )), (3, (("", "   498  motor/olvasok.jl       8  olvasó_első       (vágás)"), )), (2, (("", "  3593  motor/olvasok.jl       9  olvasó_első       (dátum)"), )), (2, (("", "  3566  @Dates/src/io.jl     613  Date(d, format::String)"), )), (2, (("", "  4301                            összesen"), )),))

A minták több mint négyötöde a dátumon állt, a vágás tizenkét százalékot vitt el. A #kod("Date(d, \"yyyymmdd\")") hívás minden sornál újra értelmezi a formátumot leíró szöveget. Ha a leírás egyszer elkészül, és állandóként várja a sorokat, a baj megszűnik.

#kodlap([A #kod("dateformat\"…\"") szövegjelölés fordításkor értelmezi a mintát.], [Ugyanaz a fájl: 6,4 ezredmásodperc.], "motor/olvasok.jl", false, ((0, (("k", "const "), ("", "NAPFORMA = "), ("s", "dateformat\"yyyymmdd\""), )), (0, ()), (0, (("k", "function "), ("", "olvasó_második(út)"), )), (4, (("", "    nap, fok = Date[], "), ("t", "Float64"), ("", "[]"), )), (4, (("k", "    for "), ("", "sor "), ("k", "in "), ("", "Iterators.drop(eachline(út), "), ("n", "1"), ("", ")"), )), (8, (("", "        d, x = eachsplit(sor, "), ("s", "';'"), ("", ")"), )), (8, (("", "        push!(nap, Date(d, NAPFORMA))"), )), (8, (("", "        push!(fok, parse("), ("t", "Float64"), ("", ", x))"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "nap, fok"), )), (0, (("k", "end"), )),))

Tizenöt és félszeres gyorsulás. A második változat a vágást is olyanra cseréli, amely nem gyárt új szövegeket, de aki csak a gyanúsítottat fogja el, a nagyját futni hagyja. Az ábrás nézethez a ProfileView vagy a VS Code bővítmény lángképet rajzol: minél szélesebb egy sáv, annál több időt visz el a függvény.

== Tisztességes verseny

Az 1. fejezetben a tiszta Python harmincháromszoros idővel futott be. Ez igaz, de félrevezető volna ennyiben hagyni. Pythonban senki sem ír ilyen ciklust, ha számít az idő. Elővesz egy eszközt.

#tabla([A leghosszabb Collatz-sorozat egymillióig, futó programon belül], ([megoldás], [idő],), (([Julia, közönséges ciklus], [127,5 ms],), ([Python a Numba fordítóval, ugyanaz a ciklus], [123,0 ms],), ([Python fordító nélkül], [8351 ms],),), (97.08, 28.92,), egyben: true)

A Numba ugyanazt az LLVM-et használja, mint a Julia, és ugyanoda ér. A különbség máshol van: a Numba a nyelv egy részét érti, számokat és tömböket, a saját típusaidat és a legtöbb csomagot nem. A Juliában a fordító mindenhez hozzáfér.

#tabla([Egész tömbös műveletek egymillió elemen, NumPy 2.5 és Julia 1.13.5, Apple M2], ([művelet], [NumPy], [Julia],), (([#kod("2x + 1")], [0,30 ms], [0,16 ms],), ([összeg], [0,17 ms], [0,10 ms],), ([öttagú képlet szinusszal és gyökkel], [5,40 ms], [5,46 ms],), ([rendezés], [33,5 ms], [7,9 ms],), ([két 1000 × 1000-⁠es mátrix szorzata], [5,4 ms], [11,1 ms],), ([ugyanez a Juliában az AppleAccelerate csomaggal], [–], [5,7 ms],),), (83.57, 21.21, 21.21,), egyben: true)

Kiegyenlített mérkőzés, és a mátrixszorzást a NumPy nyerte. Az Apple saját számolókönyvtárát használja, a Julia alapból az OpenBLAS-t. Egyetlen #kod("using Apple", "Accelerate") sor, és döntetlen. Megérzésből ezt nehéz volna eltalálni.

A tanulság: aki tömbökkel dolgozik, és minden művelete megvan készen a NumPyban, annak a Julia nem ad sebességet. Annak ad, akinek a feladata #emph[nem] fér bele a kész műveletekbe.

#lepesek([Mérési rend], ([Írd le előbb, mit vársz. Ha nem az jön ki, tanultál valamit.], [Futtasd egyszer a #kod("@time") jellel. Nézd meg a foglalást és a fordítás arányát.], [Ha nem tudod, hol az idő, használd a #kod("@profile") jelet, ne a megérzésedet.], [Egy dolgot változtass, és mérj újra, #kod("$") jellel, ellenőrzött eredménnyel.], [Hálózati áram, nyugodt gép, és legalább három ismétlés. A laptop melegen lassabb.], [Írd a szám mellé a gépet, a kiadást és a dátumot.],), tol: 1)

#place.flush()
#biz((("19.1", [Egy program ideje eloszlás, a legkisebb és a középső érték a megbízható.]), ("19.2", [Az állandó bemenet, a globális név és a helyben átírt adat meghamisítja a mérést.]), ("19.3", [A Python a Numbával ezen a feladaton ugyanolyan gyors, mint a Julia.]), ("19.4", [A mátrixszorzás sebessége a mögöttes könyvtáron múlik.]),), (("19.5", [Aki először méri meg a programját, az idő nagy részét egyetlen sorban találja, és nem ott, ahol kereste.]),), (("19.6", [Mennyit mond egy kis próba egy nagy programról? A gyorsítótárak és a takarító miatt sokszor keveset.]),))

#place.flush()
#fejezet(20, "A processzor mélye", [Egy mai mag órajelenként nem egy számot ad össze, hanem nyolcat. Ha hagyod neki.], c: okker)
Az összeadás a legegyszerűbb ciklus a világon. Nézzük meg, mennyi idő, ha magad írod.

#kodlap([Két változat.], [Az egyetlen különbség a #kod("@simd") szó.], "motor/simd.jl", false, ((0, (("k", "function "), ("", "összeg(v)"), )), (4, (("", "    s = zero(eltype(v))"), )), (4, (("k", "    for "), ("", "x "), ("k", "in "), ("", "v"), )), (8, (("", "        s += x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "összeg_simd(v)"), )), (4, (("", "    s = zero(eltype(v))"), )), (4, (("a", "    @simd "), ("k", "for "), ("", "x "), ("k", "in "), ("", "v"), )), (8, (("", "        s += x"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )),))

#tabla([Egymillió szám összege, Apple M2, egy szál], ([változat], [idő],), (([saját ciklus, #kod("Float64")], [0,859 ms],), ([saját ciklus, #kod("@simd")], [0,111 ms],), ([a beépített #kod("sum")], [0,099 ms],), ([saját ciklus, #kod("Int64"), #kod("@simd") nélkül], [0,090 ms],),), (92.61, 33.39,), egyben: true)

Nyolcszoros különbség egyetlen szótól. És az egész számoknál a szó nem is kellett. Mi történik?

#kep("/02_ILLUSZTRACIOK/simd.svg", 126.0mm, "20.1", [Fent az egyszerű ciklus: minden összeadás megvárja az előzőt. Lent a kötegelt: négy részösszeg nő egyszerre, kettesével.])

Egy törtszám-összeadás ezen a processzorcsaládon három órajelig tart~#hiv(22). A sima ciklusban minden lépésnek kell az előző eredménye, tehát sorban állnak. A mérés pontosan ezt adja: 0,859 milliárdod másodperc 3,5 gigahertzen három órajel. A gépnek közben négy összeadója van, és mindegyik két számot fog egyszerre. Ezek a ciklus alatt ültek.

Miért nem dolgoztatja be őket a fordító magától? Mert nem szabad. A 4. fejezetben kiderült, hogy a törteknél az összeadás sorrendje számít. A más sorrend más utolsó számjegyet ad, és a gép a hátad mögött nem változtathatja meg az eredményt. A #kod("@simd") az engedély: a sorrend mindegy. Az egészeknél nincs mit kérdezni, ott a sorrend tényleg mindegy, ezért a fordító szó nélkül átrendezte.

A más sorrend nem rosszabb. A pontos összeghez képest a sima ciklus hibája 1,2 · 10⁻⁸ volt, a kötegelté 8 · 10⁻¹⁰, a beépített #kod("sum") függvényé, amely felezve halad, 3 · 10⁻¹¹. Használd a beépítettet. Gyorsabb is, pontosabb is.

#kep("/03_KEPEK_RENDEREK/fotok/cray.jpg", 78.1mm, "20.2", [Cray–1 a müncheni Deutsches Museumban. A hetvenes években ez a gép vitte sikerre a vektorműveletet: egy utasítás, hatvannégy szám. A mai magok ugyanígy dolgoznak, csak rövidebb vektorokkal.])

== A határőr

Minden #kod("a[i]") előtt a gép megnézi, létezik-⁠e az #kod("i")-edik elem. Ez az ellenőrzés olcsó, de megakadályozhatja, hogy a ciklus kötegekben fusson. Két dolgot lehet tenni.

#kodlap([Az #kod("eachindex(a, b)") egyszer ellenőrzi, hogy a két tömb bejárása egyforma.], [Utána a fordító tudja, hogy minden sorszám jó.], "motor/simd.jl", false, ((0, (("k", "function "), ("", "skalár(a, b)"), )), (4, (("", "    s = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("", "eachindex(a, b)  "), ("c", "# egyszer ellenőrzi, hogy egyforma hosszúak"), )), (8, (("", "        s += a[i] * b[i]"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "skalár_gyors(a, b)"), )), (4, (("", "    s = "), ("n", "0.0"), )), (4, (("a", "    @simd "), ("k", "for "), ("", "i "), ("k", "in "), ("", "eachindex(a, b)"), )), (8, (("", "        s = muladd(a[i], b[i], s)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "s"), )), (0, (("k", "end"), )),))

Ez a jó út: olyan ciklust írni, amelyből kiderül, hogy nem lehet kilógni. A másik az #kod("@inbounds"), amellyel megígéred, hogy nem lógsz ki. Ha tévedsz, nem hibát kapsz, hanem csendben rossz számot vagy összeomlást. A 33. fejezetben lesz rá példa, hogyan adott egy tankönyvi #kod("@inbounds") ciklus éveken át hibás összeget. A mai fordító a legtöbb egyszerű ciklusban magától elhagyja az ellenőrzést, ezért a kérdés az, kell-⁠e egyáltalán. A válasz a mérésé.

#tabla([Három engedély, és amit kockáztatsz], ([jel], [mit enged meg], [mi lehet a baj],), (([#kod("@simd")], [az összeadások sorrendje megváltozhat], [az utolsó számjegyek eltérnek],), ([#kod("@inbounds")], [nincs határellenőrzés], [hibás sorszámnál rossz adat vagy összeomlás],), ([#kod("@fastmath")], [a gép úgy számol, mintha nem volna végtelen és #kod("NaN")], [eltűnhet a hibát jelző #kod("NaN")],),), (19.98, 55.89, 50.14,), egyben: true)

== Amit ne írj meg magad

#kodlap([Mátrixszorzás három egymásba tett ciklussal, a tömbök oszlopos rendjéhez igazítva.], none, "motor/simd.jl", false, ((0, (("k", "function "), ("", "szoroz!(C, A, B)"), )), (4, (("", "    fill!(C, "), ("n", "0"), ("", ")"), )), (4, (("k", "    for "), ("", "j "), ("k", "in "), ("", "axes(B, "), ("n", "2"), ("", "), k "), ("k", "in "), ("", "axes(A, "), ("n", "2"), ("", "), i "), ("k", "in "), ("", "axes(A, "), ("n", "1"), ("", ")"), )), (8, (("", "        C[i, j] += A[i, k] * B[k, j]"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "C"), )), (0, (("k", "end"), )),))

#tabla([Két 1000 × 1000-⁠es mátrix szorzata], ([változat], [idő],), (([három egymásba tett ciklus], [200,6 ms],), ([#kod("mul!") egy szálon, OpenBLAS], [38,2 ms],), ([#kod("mul!") négy szálon, OpenBLAS], [11,1 ms],), ([#kod("mul!"), AppleAccelerate], [5,7 ms],),), (88.24, 37.76,), egyben: true)

A három ciklus helyes, és a sorrendje is jó. Mégis ötször lassabb egyetlen szálon, mint a könyvtár. Az OpenBLAS a mátrixot a gyorsítótárhoz szabott darabokra vágja, a belső magját pedig processzoronként kézzel írták meg. Évtizedek munkáját nem lehet három ciklusba tenni. A #kod("LinearAlgebra") könyvtár #kod("*"), #kod("\\"), #kod("lu"), #kod("qr"), #kod("svd"), #kod("eigen") függvényei mind ilyen kész könyvtárakat hívnak.

#kodlap([Két bemenet, ugyanaz a jel, más módszer.], [A mátrix típusa dönt.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "LinearAlgebra"), )), (0, ()), (0, (("p", "julia> "), ("", "A = ["), ("n", "4.0 1 0"), ("", "; "), ("n", "1 3 1"), ("", "; "), ("n", "0 1 2"), ("", "]; b = ["), ("n", "1.0"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "A \\ b"), )), (0, (("", "3-element Vector{Float64}:"), )), (1, (("", " 0.22222222222222224"), )), (1, (("", " 0.11111111111111104"), )), (1, (("", " 1.4444444444444446"), )), (0, ()), (0, (("p", "julia> "), ("", "F = ["), ("n", "1.0 2 3"), ("", "; "), ("n", "4 5 6"), ("", "; "), ("n", "7 8 10"), ("", "]; typeof(factorize(A).factors), typeof(factorize(F).factors)"), )), (0, (("", "(Tridiagonal{Float64, Vector{Float64}}, Matrix{Float64})"), )),), repl: true)

A #kod("\\") megnézi, háromszög alakú-⁠e a mátrix, és ha több az egyenlet, mint az ismeretlen, a legkisebb négyzetek módszerére vált. A #kod("factorize") tovább megy: az első mátrixról észrevette, hogy háromátlós, és csak a három átlót tárolta. Az elosztás itt is dolgozik: a #kod("Diagonal"), a #kod("Symmetric") és a #kod("Tridiagonal") külön típusok, és mindegyikhez külön metódus tartozik.

Figyelj a szálakra is. Az OpenBLAS a saját szálait használja. Ha te is több szálon hívod, összeakadnak. Ilyenkor a #kod("BLAS.", "set_", "num_", "threads(1)") segít.

#place.flush()
#biz((("20.1", [A törtek összeadását a fordító nem rendezi át engedély nélkül, az egészekét igen.]), ("20.2", [Az engedély itt nyolcszoros gyorsulást adott, és az eredmény pontosabb lett.]), ("20.3", [A kész könyvtár a saját mátrixszorzásnál egy szálon is ötször gyorsabb.]), ("20.4", [A #kod("\\") a mátrix alakjához választ módszert.]),), (("20.5", [A kézzel írt #kod("@inbounds") a mai fordítónál ritkán hoz annyit, amennyit kockáztat.]),), (("20.6", [Mennyit lehet még nyerni az Apple mátrixegységével a Juliából közvetlenül? A gyártó az utasításait nem teszi közzé, a könyvtárán át használható.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [Sok kéz], 4, bor, ((21, [Feladatok és szálak]), (22, [Folyamatok és gépek]), (23, [A grafikus kártya]),))

#fejezet(21, "Feladatok és szálak", [Két külön dolog: egyszerre több munkát #emph[kezelni], és egyszerre több munkát #emph[végezni]. A Julia mindkettőre ugyanazt a kis darabot adja, a feladatot.], c: bor)
A gépemben nyolc mag van, négy gyors és négy takarékos. A program, amelyet eddig írtunk, egyet használt belőlük. A többi hét a szobát fűtötte.

== A feladat

A #emph[feladat] egy elindított, de még be nem fejezett függvényhívás. A gép váltogat köztük, valahányszor az egyik várni kezd: fájlra, hálózatra, időre, másik feladatra.

#kodlap([Ezer feladat, mind egytized másodpercig vár.], [Együtt is alig tovább.], "", false, ((0, (("p", "julia> "), ("", "t = "), ("a", "@elapsed @sync "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "1000"), )), (7, (("", "       "), ("", "    Threads."), ("a", "@spawn "), ("", "sleep("), ("n", "0.1"), ("", ")"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("n", "0.1 "), ("", "< t < "), ("n", "0.3"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("", "f = Threads."), ("a", "@spawn "), ("", "sum(abs2, "), ("n", "1"), ("", ":"), ("n", "10"), ("", "^"), ("n", "6"), ("", "); fetch(f)"), )), (0, (("", "333333833333500000"), )),), repl: true)

A #kod("@spawn") elindít, a #kod("fetch") megvárja és átveszi az eredményt, a #kod("@sync") addig nem enged tovább, amíg minden benne indított feladat kész nincs. Ennyi a készlet nagy része. Ha a feladatok adatot adnak egymásnak, arra a #kod("Channel") való: az egyik végén #kod("put!"), a másikon #kod("take!") vagy #kod("for").

#kodlap([Futószalag két állomással.], [A csatorna legfeljebb négy darabot tárol, ezért a gyors gyártó megvárja a lassú vevőt.], "", false, ((0, (("p", "julia> "), ("", "szalag = "), ("t", "Channel"), ("", "{"), ("t", "Int"), ("", "}("), ("n", "4"), ("", ") "), ("k", "do "), ("", "ch"), )), (7, (("", "       "), ("", "    foreach(k -> put!(ch, k^"), ("n", "2"), ("", "), "), ("n", "1"), ("", ":"), ("n", "6"), ("", ")"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "["), ("n", "2"), ("", "x "), ("k", "for "), ("", "x "), ("k", "in "), ("", "szalag]"), )), (0, (("", "6-element Vector{Int64}:"), )), (2, (("", "  2"), )), (2, (("", "  8"), )), (1, (("", " 18"), )), (1, (("", " 32"), )), (1, (("", " 50"), )), (1, (("", " 72"), )),), repl: true)

Aki más nyelvben #kod("async") és #kod("await") szavakkal kínlódott, annak itt egy jó hír: nincs kétféle függvény. Bármelyik függvény elindítható feladatként, és nem kell tudnia róla.

#kep("/03_KEPEK_RENDEREK/fotok/szamolok.jpg", 126mm, "21.1", [Számolók a NACA nagy sebességű repülőállomásán, 1949 nyarán. Akkoriban a „computer” foglalkozás volt, és a munkát íróasztalok között osztották szét.], vag: 83.4mm)

== A szálak

Várakozni egy szál is tud ezerfelé. Számolni nem. Ahhoz indításkor kell szálakat kérni: #kod("julia -t 4"), vagy #kod("julia -t auto"). Az 1.12-⁠es kiadás óta alapból kettő van, egy a számolásnak és egy külön az azonnali válasznak, hogy a REPL munka közben is feleljen.

Legyen valódi feladatunk. A 12. fejezetben Budapest melegedése évszázadonként 1,14 foknak adódott. Mennyire biztos ez a szám? Tegyünk úgy, mintha a múlt másképp is történhetett volna: tartsuk meg az egyenest, és szórjuk köré véletlenszerűen az évek valódi eltéréseit, ötéves darabokban. Kétszázezer ilyen lehetséges múltat számolunk végig. A módszer értelméről a 31. fejezet beszél, itt csak a munka mennyisége érdekes.

#kodlap([Egy lehetséges múlt.], none, "sokkez/ujraminta.jl", false, ((0, (("s", "\"Egy lehetséges múlt: az egyeneshez `b` évnyi egybefüggő maradékok kerülnek, véletlen helyről.\""), )), (0, (("k", "function "), ("", "múlt!(y, rng, egyenes, maradék, b)"), )), (4, (("", "    n = length(maradék)"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":b:n"), )), (8, (("", "        k = rand(rng, "), ("n", "1"), ("", ":(n - b + "), ("n", "1"), ("", "))"), )), (8, (("k", "        for "), ("", "j "), ("k", "in "), ("n", "0"), ("", ":min(b - "), ("n", "1"), ("", ", n - i)"), )), (12, (("", "            y[i + j] = egyenes[i + j] + maradék[k + j]"), )), (8, (("k", "        end"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "y"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "meredekség(x, y) = trend(x, y)["), ("n", "2"), ("", "]"), )),))

#kodlap([Egy szálon.], [A #kod("Xoshiro(k)") véletlenszám-forrás minden próbánál új, és a sorszám dönti el, mit ad.], "sokkez/ujraminta.jl", false, ((0, (("k", "function "), ("", "próbák(x, y, N; b = "), ("n", "5"), ("", ")"), )), (4, (("", "    a, m = trend(x, y)"), )), (4, (("", "    egyenes = a .+ m .* x"), )), (4, (("", "    maradék = y .- egyenes"), )), (4, (("", "    ki, puffer = zeros(N), similar(y)"), )), (4, (("k", "    for "), ("", "k "), ("k", "in "), ("n", "1"), ("", ":N"), )), (8, (("", "        rng = Xoshiro(k)  "), ("c", "# minden próbának saját, sorszámozott véletlene van"), )), (8, (("", "        ki[k] = meredekség(x, múlt!(puffer, rng, egyenes, maradék, b))"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "ki"), )), (0, (("k", "end"), )),))

#kodlap([Több szálon.], [A munkát adagokra vágjuk, minden adag egy feladat, saját munkatömbbel.], "sokkez/ujraminta.jl", false, ((0, (("k", "function "), ("", "próbák_szálon(x, y, N; b = "), ("n", "5"), ("", ", darab = "), ("n", "4 "), ("", "* Threads.nthreads())"), )), (4, (("", "    a, m = trend(x, y)"), )), (4, (("", "    egyenes = a .+ m .* x"), )), (4, (("", "    maradék = y .- egyenes"), )), (4, (("", "    ki = zeros(N)"), )), (4, (("a", "    @sync "), ("k", "for "), ("", "adag "), ("k", "in "), ("", "Iterators.partition("), ("n", "1"), ("", ":N, cld(N, darab))"), )), (8, (("", "        Threads."), ("a", "@spawn "), ("k", "begin"), )), (12, (("", "            puffer = similar(y)  "), ("c", "# feladatonként egy, nem szálanként"), )), (12, (("k", "            for "), ("", "k "), ("k", "in "), ("", "adag"), )), (16, (("", "                ki[k] = meredekség(x, múlt!(puffer, Xoshiro(k), egyenes, maradék, b))"), )), (12, (("k", "            end"), )), (8, (("k", "        end"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "ki"), )), (0, (("k", "end"), )),))

#kep("/02_ILLUSZTRACIOK/szalak.svg", 126.0mm, "21.2", [Kétszázezer próba ideje a szálak számával. A szaggatott vonal a tökéletes gyorsulás. A negyedik szál után a lassú magok következnek.])

Négy szálon három és félszeres a gyorsulás, nyolcon 4,7-⁠szeres. A görbe a negyedik szálnál megtörik, mert ott fogynak el a gyors magok. Az eredmény viszont mind a hat futásban #emph[bitre ugyanaz] volt. Ez nem magától van így. Azért, mert minden próba a saját sorszámából kapja a véletlent, és nem attól függ, melyik szál ért oda előbb. Aki kutatáshoz számol, ne adja ennél lejjebb.

== A verseny

Most jöjjön, amitől a párhuzamos programozás hírhedt.

#kodlap([Hány szám van egymillióig, amelynek a Collatz-sorozata hosszabb száz lépésnél?], [Elöl a versenyző, hátul a rendes változat.], "", false, ((0, (("p", "julia> "), ("", "lépések(n) = (k = "), ("n", "0"), ("", "; "), ("k", "while "), ("", "n != "), ("n", "1"), ("", "; n = iseven(n) ? n ÷ "), ("n", "2 "), ("", ": "), ("n", "3"), ("", "n + "), ("n", "1"), ("", "; k += "), ("n", "1"), ("", "; "), ("k", "end"), ("", "; k);"), )), (0, ()), (0, (("p", "julia> "), ("k", "function "), ("", "versenyez(n)"), )), (7, (("", "       "), ("", "    s = "), ("t", "Ref"), ("", "("), ("n", "0"), ("", ")"), )), (7, (("", "       "), ("", "    Threads."), ("a", "@threads "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":n"), )), (7, (("", "       "), ("", "        lépések(i) > "), ("n", "100 "), ("", "&& (s[] += "), ("n", "1"), ("", ")"), )), (7, (("", "       "), ("k", "    end"), )), (7, (("", "       "), ("k", "    return "), ("", "s[]"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "versenyez("), ("n", "10"), ("", "^"), ("n", "6"), ("", ") < "), ("n", "644_189"), )), (0, (("", "true"), )), (0, ()), (0, (("p", "julia> "), ("k", "function "), ("", "rendben(n)"), )), (7, (("", "       "), ("", "    részek = [Threads."), ("a", "@spawn "), ("", "count(i -> lépések(i) > "), ("n", "100"), ("", ", adag)"), )), (7, (("", "       "), ("k", "              for "), ("", "adag "), ("k", "in "), ("", "Iterators.partition("), ("n", "1"), ("", ":n, n ÷ "), ("n", "16"), ("", ")]"), )), (7, (("", "       "), ("k", "    return "), ("", "sum(fetch, részek)"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "rendben("), ("n", "10"), ("", "^"), ("n", "6"), ("", ")"), )), (0, (("", "644189"), )),), repl: true)

A helyes válasz 644 189. A versenyző változat huszonnégy futásból egyszer sem találta el: 640 és 641,6 ezer közötti számokat adott. Fél százalékkal kevesebbet, éppen annyival, hogy elhidd.

A növelés három lépés: olvasd, adj hozzá egyet, írd vissza. Ha két szál egyszerre olvas, az egyik munkája elvész. Kipróbáltam egy még egyszerűbbet is, amely csak egyesével számol egymillióig. Az huszonnégyből huszonháromszor #emph[jó] eredményt adott, egyszer pedig 750 ezret. Ez a hiba legrosszabb fajtája. A próbán átmegy, az éles futáson elbukik, és semmi sem szól róla. A Julia ettől nem véd meg. A Rust fordítója visszautasította volna, itt a te dolgod észrevenni.

#tabla([Ha több szálnak ugyanaz kell], ([eszköz], [mire], [ára],), (([mindenkinek saját darab, a végén összeadva], [számlálás, összegzés, gyűjtés], [semmi, ez legyen az első],), ([#kod("Threads.", "Atomic"), #kod("@atomic")], [egyetlen szám vagy mező], [kicsi, de sok szálnál torlódik],), ([#kod("ReentrantLock") és #kod("@lock")], [szótár, lista, fájl], [egyszerre csak egy szál jut be],), ([#kod("Channel")], [egy gyűjtő feladat, sok beküldő], [kényelmes, adatonként lassabb],),), (48.68, 39.12, 38.20,), egyben: true)

A szótár és a tömb #kod("push!") művelete nem szálbiztos. Ha két szál egyszerre bővít egy #kod("Dict") gyűjteményt, a program akár össze is omolhat.

#doboz([Régi minta, amelyet ne másolj], [Sok korábbi leírás szálanként foglal munkatömböt, és a #kod("Threads.", "threadid()") számával választ közülük. Az 1.7-⁠es kiadás óta egy feladat futás közben átkerülhet másik szálra, és ekkor két feladat ugyanabba a tömbbe ír. A kézikönyv ma kifejezetten óv tőle. Feladatonként legyen saját tömb, ahogy a fenti példában.])

== Amin elakad a gyorsulás

Ugyanezt a számítást elkészítettem pazarló módon is, próbánként négy új tömbbel. Egy szálon alig lassabb, 171 ezredmásodperc 146 helyett. Nyolc szálon viszont másfélszeres a hátránya. A takarító mindenkit megállít, amíg dolgozik, és minél több szál szemetel, annál többször jön. A párhuzamosítás előtt ezért olvasd vissza a 18. fejezetet.

A #kod("Threads.@threads") rövidebb, mint a #kod("@sync") és a #kod("@spawn"), és ha a körök nagyjából egyforma hosszúak, ugyanolyan jó. Ha nem azok, a #kod("Threads.@threads :", "greedy for") engedi, hogy a szabad szál vigye a következőt. Az 1.14-⁠es kiadás a tömbkifejezést is párhuzamosan tudja majd: #kod("@threads [f(i) for i in 1:", "n]").

#lepesek([Mielőtt párhuzamosítasz], ([Legyen a program egy szálon helyes és gyors. A lassú kód nyolc szálon is lassú.], [Keresd meg a legkülső ciklust, amelynek a körei nem beszélnek egymással.], [Adj minden feladatnak saját munkatömböt és saját véletlenforrást.], [Vágd a munkát nagy adagokra. Egy adag legyen legalább ezredmásodperces.], [Hasonlítsd össze az egy- és a többszálas eredményt, bitre pontosan.], [Ha a könyvtár is szálakat használ, mint az OpenBLAS, az egyik oldalon állítsd egyre.],), tol: 1)

#place.flush()
#biz((("21.1", [A feladatok közti váltás várakozáskor történik, a párhuzamos számoláshoz induláskor kell szálakat kérni.]), ("21.2", [A közös változó védelem nélküli írása rossz eredményt ad, hibaüzenet nélkül.]), ("21.3", [Sorszámhoz kötött véletlennel az eredmény a szálak számától független.]), ("21.4", [Ezen a gépen négy szál 3,5-⁠szeres, nyolc 4,7-⁠szeres gyorsulást adott.]),), (("21.5", [Egy átlagos adatelemző munkában a szálak bevetése előtt a foglalások csökkentése többet hoz.]),), (("21.6", [Kap-⁠e a nyelv valaha védelmet a verseny ellen? A futó feladatok szabályos megszakításán dolgoznak, a versenyhelyzet fordításkori kizárása nincs a tervek között.]),))

#place.flush()
#fejezet(22, "Folyamatok és gépek", [Ha a szálak elfogynak, a program lemásolja magát. A másolatok nem látnak egymás fejébe: amit tudniuk kell, azt el kell küldeni nekik.], c: bor)
A szálak közös memóriában dolgoznak, ezért gyorsak, és ezért veszélyesek. Van egy régebbi megoldás is. Elindítunk több külön Juliát, és üzenünk nekik. Nincs közös változó, nincs verseny, közös takarító sincs. És ami a legfontosabb: a másik Julia lehet egy #emph[másik gépen].

== A dolgozók

Az eszköz a szabványos könyvtár #kod("Distributed") modulja. A Julia, amelyikbe írsz, az egyes számú folyamat. Akiket elindít, azok a #emph[dolgozók].

#kodlap([Két dolgozó.], [A harmadik parancs a kettesen fut, az eredmény ide jön vissza.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Distributed"), )), (0, ()), (0, (("p", "julia> "), ("", "addprocs("), ("n", "2"), ("", ")"), )), (0, (("", "2-element Vector{Int64}:"), )), (1, (("", " 2"), )), (1, (("", " 3"), )), (0, ()), (0, (("p", "julia> "), ("", "remotecall_fetch(myid, "), ("n", "2"), ("", ")"), )), (0, (("", "2"), )), (0, ()), (0, (("p", "julia> "), ("a", "@everywhere "), ("", "négyzet(x) = x^"), ("n", "2"), )), (0, ()), (0, (("p", "julia> "), ("", "pmap(négyzet, "), ("n", "1"), ("", ":"), ("n", "5"), ("", ")"), )), (0, (("", "5-element Vector{Int64}:"), )), (2, (("", "  1"), )), (2, (("", "  4"), )), (2, (("", "  9"), )), (1, (("", " 16"), )), (1, (("", " 25"), )),), repl: true)

A dolgozó üres fejjel ébred. Nem ismeri a függvényeidet, a változóidat, a betöltött csomagjaidat. Az #kod("@everywhere") mindenütt lefuttatja, ami utána áll, a #kod("using") sort is. Ez a leggyakoribb hiba forrása: a program az egyes folyamatban jó, a dolgozó pedig azt írja vissza, hogy #kod("UndefVarError").

A #kod("pmap") a #kod("map") elosztott testvére. Szétosztja a sorozat elemeit, és aki végzett, kapja a következőt. A kézikönyv szerint nagy, egyenként is hosszú feladatokra való. Sok apró körre a #kod("@distributed") jobb, az előre egyenlő részekre vágja a sorszámokat.

== Ugyanaz a munka, másképp

A 21. fejezet kétszázezer újramintavételezését elkészítettem folyamatokkal is. A számítás ugyanaz a fájl, csak a kiosztás más.

#kodlap([Négy dolgozó.], [A mérési adat velük utazik, az eredmény szeletekben jön vissza.], "sokkez/folyamatok.jl", false, ((0, (("k", "using "), ("", "Distributed"), )), (0, (("", "addprocs("), ("n", "4"), ("", "; exeflags = "), ("s", "\"--project=$"), ("", "(Base.active_project())"), ("s", "\""), ("", ")"), )), (0, ()), (0, (("a", "@everywhere "), ("", "include($(joinpath("), ("a", "@__DIR__"), ("", ", "), ("s", "\"ujraminta.jl\""), ("", ")))"), )), (0, ()), (0, (("c", "# egy adag próba: ez utazik el a dolgozóhoz, és csak az eredmény jön vissza"), )), (0, (("a", "@everywhere "), ("k", "function "), ("", "adag(x, y, sorszámok; b = "), ("n", "5"), ("", ")"), )), (4, (("", "    a, m = trend(x, y)"), )), (4, (("", "    egyenes = a .+ m .* x"), )), (4, (("", "    maradék, puffer = y .- egyenes, similar(y)"), )), (4, (("k", "    return "), ("", "[meredekség(x, múlt!(puffer, Xoshiro(k), egyenes, maradék, b)) "), ("k", "for "), ("", "k "), ("k", "in "), ("", "sorszámok]"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "próbák_folyamatban(x, y, N) = reduce(vcat, pmap(r -> adag(x, y, r), Iterators.partition("), ("n", "1"), ("", ":N, cld(N, "), ("n", "16"), ("", "))))"), )),))

#tabla([Négy szál és négy folyamat ezen a gépen], ([mit], [négy szál], [négy folyamat],), (([kétszázezer próba], [41,2 ms], [41,2 ms],), ([az eredmény], [bitre ugyanaz], [bitre ugyanaz],), ([indulás], [semmi], [3,2 másodperc],), ([memória], [közös], [356 MB dolgozónként],),), (43.33, 35.72, 46.95,), egyben: true)

A számítás egyformán gyors, tizedre pontosan. A különbség a járulékokban van. Négy folyamat elindítása több mint három másodperc, és mindegyik külön Julia, külön lefordított kóddal. Nyolc gigabájton ez nem elhanyagolható. Egyetlen gépen ezért a szálakkal kezdj.

== A küldés ára

Ami a szálak közt ingyen van, az itt pénzbe kerül. Megmértem három alapárat.

#tabla([Mennyibe kerül szólni a másiknak?], ([művelet], [idő],), (([üres hívás oda és vissza], [0,093 ms],), ([80 megabájt elküldése és összegzése odaát], [9,7 ms],), ([ugyanennek az összegzése helyben], [1,2 ms],),), (96.31, 29.69,), egyben: true)

Az utolsó két sor együtt a tanulság. Tízmillió szám összeadását elküldeni másnak nyolcszor annyi idő, mint megcsinálni. Az utazás drágább, mint a munka. Akkor éri meg küldeni, ha a dolgozó sokat számol kevés adaton. A mi próbánk ilyen: két és fél kilobájt mérési adat megy oda, és adagonként tizenkétezer-ötszáz egyenes illesztése marad ott.

Három dolog segít. Küldd el az adatot egyszer, az elején, és utána csak sorszámokat. Olvassa be a fájlt az, aki dolgozik rajta. Ha egy gépen vagytok, a #kod("SharedArrays") olyan tömböt ad, amelyet minden folyamat lát.

#doboz([Sok kis példány], [A legegyszerűbb párhuzamosításhoz #kod("Distributed") sem kell. Ha száz egymástól független beállítást akarsz végigszámolni, indítsd el a programot százszor, más-más sorszámmal, és mindegyik írjon külön fájlba. Az ütemezőt megadja a rendszer. Ha a hetvenedik elakad, a többi kilencvenkilenc attól még kész van, és egyedül futtatod újra.])

== Másik gépen

Az #kod("addprocs") szám helyett gépneveket is elfogad, és #kod("ssh")-val indítja el rajtuk a dolgozókat.

#kodlap([Nyolc dolgozó az egyik gépen, négy a másikon, titkosított alagúton át.], none, "", false, ((0, (("", "addprocs([(\"elso.belso\", 8), (\"masodik.belso\", 4)];"), )), (9, (("", "         tunnel = true, exeflags = \"--project=$(Base.active_project())\")"), )),), repl: true)

Feltételek: jelszó nélküli belépés, és mindenhol #emph[ugyanaz] a Julia-változat, ugyanazokkal a csomagokkal. Az adatok átadásának formája ugyanis kiadásonként változhat.

A #kod("tunnel") nem díszítés. A dolgozókat alapesetben #kod("ssh") indítja, de utána a folyamatok #emph[titkosítatlan] kapcsolaton beszélnek. Egymást egy közös jelszóról ismerik meg, és aki azt lehallgatja, nemcsak adatot olvas, hanem kódot is futtathat. A kézikönyv nyíltan írja, hogy ezt eleve védett hálózatra szánták~#hiv(25). A nyílt internetre ne tedd ki.

Számítóközpontban a gépeket nem te választod, hanem egy ütemező osztja ki. Ott két út van. Az egyik a #kod("Distributed") az ütemezőhöz írt illesztővel. A másik az #kod("MPI.jl"), amely a szuperszámítógépek több mint harmincéves üzenetszabványát éri el. Az MPI-programban minden folyamat ugyanazt a kódot futtatja, és megmondja, kinek mit küld és kitől mit vár. Több írás, de a nagy gépek hálózatát ez használja ki.

== Egymillió szál

Az egyik leghíresebb Julia-futás egy égbolt-katalógus volt. A Celeste nevű program 188 millió csillag és galaxis adatait becsülte meg egyszerre, az amerikai Cori szuperszámítógép 8192 csomópontján. A cikk szerint 178 terabájtot töltött be és dolgozott fel 14,6 perc alatt, 1,3 millió szálon, és a csúcsa 1,54 petaflop volt, kettős pontossággal~#hiv(45). Másodpercenként másfél billiárd művelet.

Két dolog érdekes ebben. Az egyik, hogy a cikk szerint nem írtak hozzá kézzel alacsony szintű kódot. A másik, hogy #emph[három] szintet raktak egymásra: folyamatok a csomópontok közt, szálak a csomóponton belül, vektorutasítások a magban. Ugyanaz a három szint, amelyen a 20. fejezet óta mászunk fölfelé. Kicsiben a te géped is így épül föl.

#tabla([Melyiket mikor?], ([helyzet], [eszköz],), (([egy gép, közös adat], [szálak],), ([egy gép, egymástól független futások], [több példány a programból],), ([egy gép, de a könyvtár nem szálbiztos], [folyamatok],), ([néhány gép, sok számolás, kevés adat], [#kod("Distributed"), #kod("pmap")],), ([számítóközpont, folyamatos adatcsere], [#kod("MPI.jl"), belül szálakkal],),), (71.83, 54.17,), egyben: true)

#tevhit(1, [Több géppel mindig gyorsabb.], [Csak a munkának az a része lesz gyorsabb, amelyik szétosztható. Ha a futás tizede egymás után megy, akkor ezer gép sem gyorsít tízszeresnél többet. Gene Amdahl mondta ki 1967-⁠ben, és csak úgy kerülhető meg, ha a nagyobb géppel nagyobb feladatot oldasz meg.])

#place.flush()
#biz((("22.1", [A dolgozó folyamat külön memóriával indul, függvényt és adatot csak küldve kap.]), ("22.2", [Ezen a gépen négy szál és négy folyamat ugyanannyi idő alatt végzett, de a folyamatok indulása három másodperc, és dolgozónként 356 megabájt.]), ("22.3", [A dolgozók közti forgalom alapesetben titkosítatlan.]),), (("22.4", [Egyetlen asztali gépen a legtöbb feladatra a szálak elegek, a folyamatok ott jönnek jól, ahol egy könyvtár nem szálbiztos.]),), (("22.5", [Marad-⁠e a #kod("Distributed") a nagy gépek eszköze, vagy a gyakorlatban végleg átveszi a helyét az MPI? A legnagyobb futások szerzői saját megoldásokat építettek.]),))

#place.flush()
#fejezet(23, "A grafikus kártya", [Néhány okos mag helyett sok egyszerű, amelyek egyszerre lépnek. Ugyanazt a Julia-függvényt futtatjuk rajta, változtatás nélkül, és utána megkérdezzük, tisztességes volt-⁠e a verseny.], c: bor)
A processzor néhány maggal dolgozik, és mindegyik ért mindenhez: jósol, átrendez, elágazik. A grafikus kártya az ellenkezője. Rengeteg apró számolója van, nagy csapatokba kötve, és egy csapat minden tagja #emph[ugyanazt a lépést] végzi, csak más adaton. Képpontokra találták ki. Kiderült, hogy kocsikra is jó.

== Tömb, amely máshol lakik

A legegyszerűbb használathoz nem kell új nyelvet tanulni. Az adatot olyan tömbbe tesszük, amelyről a Julia tudja, hogy a kártyáé, és a többit az elosztó intézi. A pontos művelet más metódusra jut, és az a kártyán futtatja a számítást.

#kodlap([A Metal.jl csomag az Apple gépein.], [Az eredmény is a kártya tömbje.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Metal"), )), (0, ()), (0, (("p", "julia> "), ("", "a = MtlArray("), ("t", "Float32"), ("", "["), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", ", "), ("n", "4"), ("", "]);"), )), (0, ()), (0, (("p", "julia> "), ("n", "2 "), ("", ".* a .+ "), ("n", "1"), )), (0, (("", "4-element MtlVector{Float32, Metal.SharedStorage}:"), )), (1, (("", " 3.0"), )), (1, (("", " 5.0"), )), (1, (("", " 7.0"), )), (1, (("", " 9.0"), )), (0, ()), (0, (("p", "julia> "), ("", "sum(a)"), )), (0, (("", "10.0f0"), )),), repl: true)

Minden nagy gyártóhoz van csomag, és mind ugyanazt a tömbfelületet adja. Ezért a pontos műveletekből, #kod("map") és #kod("reduce") hívásokból írt kód többnyire átírás nélkül megy át egyikről a másikra~#hiv(31).

#tabla([Négy gyártó, négy csomag], ([gyártó], [csomag], [tömb],), (([NVIDIA], [#kod("CUDA.jl"), a legérettebb], [#kod("CuArray")],), ([AMD], [#kod("AMDGPU.jl")], [#kod("ROCArray")],), ([Intel], [#kod("oneAPI.jl")], [#kod("oneArray")],), ([Apple], [#kod("Metal.jl")], [#kod("MtlArray")],),), (26.37, 67.20, 32.44,), egyben: true)

#kep("/03_KEPEK_RENDEREK/fotok/lapka.jpg", 126mm, "23.1", [A Silicon Graphics egyik geometriai lapkája, tok nélkül. Csúcspontok koordinátáit számolta. Az ilyen célgépekből lettek a mai grafikus kártyák.], vag: 81.0mm)

== Egymillió kocsi

A rendező pályaudvar dombjáról gurulnak a kocsik, és mindegyiknek más a gördülési ellenállása. Az egyik könnyen fut, a másik nehezen. Mikor ér le az első és az utolsó négyszáz méterre? A kocsi mozgását huszadmásodperces lépésekben számoljuk.

#kodlap([A mag.], [Ebben a kódban semmi sem utal arra, hogy hol fog futni.], "gpu/kocsik.jl", false, ((0, (("k", "const "), ("", "g = "), ("n", "9.81f0"), )), (0, ()), (0, (("s", "\"A pálya esése a dombtetőtől mért távolságban: méter esés méterenként.\""), )), (0, (("", "esés(x) = x < "), ("n", "30 "), ("", "? "), ("n", "0.045f0 "), ("", ": x < "), ("n", "130 "), ("", "? "), ("n", "0.012f0 "), ("", ": "), ("n", "0.001f0"), )), (0, ()), (0, (("s", "\"\"\""), )), (0, (("s", "Meddig jut és mennyi idő alatt ér 400 méterre a kocsi? `μ`: gördülési, `c`: légellenállás."), )), (0, (("s", "Ha előbb megáll, az idő végtelen."), )), (0, (("s", "\"\"\""), )), (0, (("k", "function "), ("", "legurul(μ, c; v = "), ("n", "1.4f0"), ("", ", h = "), ("n", "0.05f0"), ("", ")"), )), (4, (("", "    x, t = "), ("n", "0.0f0"), ("", ", "), ("n", "0.0f0"), )), (4, (("k", "    while "), ("", "x < "), ("n", "400"), )), (8, (("", "        v += h * (g * (esés(x) - μ) - c * v * v)"), )), (8, (("", "        v <= "), ("n", "0 "), ("", "&& "), ("k", "return "), ("t", "Inf32"), )), (8, (("", "        x += h * v"), )), (8, (("", "        t += h"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )),))

Egy kocsi körülbelül ezerötszáz lépés. A könnyen futó 65,5 másodperc alatt ér le, a nehéz 91,7 alatt. A két hívás között egyetlen különbség van, az argumentum típusa.

#kodlap([Egymillió kocsi a processzoron, aztán a kártyán.], none, "", false, ((0, (("", "μ  = ellenállás(10^6)            # közönséges tömb"), )), (0, (("", "gμ = MtlArray(μ)                 # ugyanaz a kártyán"), )), (0, ()), (0, (("", "legurul.(μ,  2f-4)               # 13 491 ms"), )), (0, (("", "legurul.(gμ, 2f-4)               # 19,4 ms, bitre ugyanaz az eredmény"), )),), repl: true)

#kep("/02_ILLUSZTRACIOK/gpu.svg", 126.0mm, "23.2", [Ugyanaz a mag egy szálon, nyolc szálon és a kártyán. Mindkét tengely tízszereződik. Száz kocsinál a processzor nyer, ezernél már a kártya.])

A kártya vonala az elején #emph[lapos]. Száz kocsi és ezer kocsi ugyanannyi ideig tart, 0,7 ezredmásodpercig. Ennyi a munka kiosztása, akár egyetlen kocsival is. Ezután viszont alig emelkedik: tízezerszer több kocsi huszonkilencszer annyi idő.

== Tisztességes volt-⁠e?

Hatszázkilencvenötszörös gyorsulás. Ezt a számot szokták címlapra tenni, és itt kell megállni. Egyetlen processzormagot hasonlítottunk egy egész kártyához, és azt is olyan kóddal, amely kocsiról kocsira halad.

Adjunk esélyt a processzornak. Használja mind a nyolc magot. A belső ciklus pedig ne egy kocsit vigyen végig, hanem egy egész adagot léptessen egyszerre, elágazás nélkül. Így a vektoros utasítások is dolgozhatnak, ahogy a 20. fejezetben.

#kodlap([Adagonként kétszázötvenhat kocsi.], [Aki megállt vagy célba ért, azt az #kod("ifelse") helyben hagyja.], "gpu/kocsik.jl", false, ((0, (("s", "\"Ugyanaz a mozgás egyszerre egy adag kocsival. A belső ciklusban nincs elágazás, így a processzor négyesével számolhat.\""), )), (0, (("k", "function "), ("", "legurulnak!(t, μ, c; h = "), ("n", "0.05f0"), ("", ")"), )), (4, (("", "    x, v = zero(t), fill!(similar(t), "), ("n", "1.4f0"), ("", ")"), )), (4, (("", "    fill!(t, "), ("n", "0"), ("", ")"), )), (4, (("", "    úton = length(t)"), )), (4, (("k", "    while "), ("", "úton > "), ("n", "0"), )), (8, (("", "        úton = "), ("n", "0"), )), (8, (("a", "        @inbounds @simd "), ("k", "for "), ("", "i "), ("k", "in "), ("", "eachindex(t, μ, x, v)"), )), (12, (("", "            megy = (x[i] < "), ("n", "400"), ("", ") & (v[i] > "), ("n", "0"), ("", ")"), )), (12, (("", "            u = v[i] + h * (g * (esés(x[i]) - μ[i]) - c * v[i]^"), ("n", "2"), ("", ")"), )), (12, (("", "            v[i] = ifelse(megy, u, v[i])"), )), (12, (("", "            x[i] += ifelse(megy & (u > "), ("n", "0"), ("", "), h * u, "), ("n", "0.0f0"), ("", ")"), )), (12, (("", "            t[i] += ifelse(megy, h, "), ("n", "0.0f0"), ("", ")"), )), (12, (("", "            úton += megy"), )), (8, (("k", "        end"), )), (4, (("k", "    end"), )), (4, (("a", "    @. "), ("", "t = ifelse(x < "), ("n", "400"), ("", ", "), ("t", "Inf32"), ("", ", t)"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "legurulnak(μ, c; adag = "), ("n", "256"), ("", ")"), )), (4, (("", "    t = similar(μ)"), )), (4, (("", "    Threads."), ("a", "@threads "), ("k", "for "), ("", "r "), ("k", "in "), ("", "collect(Iterators.partition(eachindex(μ), adag))"), )), (8, (("", "        legurulnak!(view(t, r), view(μ, r), c)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )),))

#tabla([Egymillió kocsi, négyféleképpen], ([módszer], [idő], [a kártya előnye],), (([egy szál, kocsinként], [13 491 ms], [695-⁠szörös],), ([nyolc szál, kocsinként], [2221 ms], [114-⁠szeres],), ([nyolc szál, adagonként], [811 ms], [42-⁠szeres],), ([kártya], [19,4 ms], [–],),), (55.16, 28.98, 41.86,), egyben: true)

Negyvenkétszeres. Ez is rengeteg, és ennek már hinni lehet. Ha gyorsulást olvasol valahol, mindig nézd meg, #emph[mihez képest]. A processzoros változat pedig közben maga is tizenhétszer gyorsabb lett, kártya nélkül.

== Amit nem szeret

#strong[A dupla pontosságot.] Az Apple kártyája #kod("Float64") számokkal egyáltalán nem dolgozik. Egyetlen elfelejtett betű elég hozzá.

#kodlap([Az #kod("0.1") dupla pontosságú, a #kod("0.1f0") nem.], none, "", false, ((0, (("p", "julia> "), ("", "a .* "), ("n", "0.1"), )), (0, (("e", "ERROR:"), ("", " Metal does not support Float64 values, try using Float32 instead"), )), (0, ()), (0, (("p", "julia> "), ("", "a .* "), ("n", "0.1f0"), )), (0, (("", "4-element MtlVector{Float32, Metal.SharedStorage}:"), )), (1, (("", " 0.1"), )), (1, (("", " 0.2"), )), (1, (("", " 0.3"), )), (1, (("", " 0.4"), )),), repl: true)

Más gyártónál a dupla pontosság megy, de a játékra szánt kártyákon sokszorosan lassabb. A rövidebb szám pedig hétjegyű: egymillió apró tag összeadásánál a 4. fejezet kerekítési bajai előjönnek.

#strong[A foglalást és a szöveget.] A magban nem lehet tömböt létrehozni, szótárban keresni, szöveget írni. Ha mégis megpróbálod, a fordító sorolja a kifogásait, és #kod("Invalid", "IRError") a vége. Ez a hiba többnyire azt jelenti, hogy a függvény nem típusstabil. A 17. fejezet eszközeivel keresd.

#strong[Az elágazást.] A csapat együtt lép. Ha egy tagja még dolgozik, a többi vár rá. A mi kocsijaink nagyjából egyszerre érnek célba, ezért jó a példa. Ha az egyik tíz lépést tenne, a másik tízezret, a kártya java része üresen járna.

#strong[Az utazást.] Negyven megabájt átmásolása 4,4 ezredmásodperc, a rajta végzett összegzés 0,65. Az összegzést a processzor helyben, másolás nélkül ugyanennyi idő alatt elvégzi. Aki az adatot minden lépésnél oda-vissza küldi, az a kártyával #emph[lassít]. Az Apple gépein a memória közös, ezért a #kod("Metal.jl") újabb kiadásaiban a processzor másolás nélkül olvashatja a kártya tömbjét. Külön kártyánál erre ne számíts.

== Saját mag

Ha a pontos művelet nem elég, mert az elemek egymás szomszédait is nézik, írhatsz magot közvetlenül. A függvény ilyenkor egyetlen számoló munkáját írja le, és megkérdezi, ő hányadik.

#kodlap([Négy számoló, mindegyik a saját elemét duplázza.], none, "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "dupláz!(b)"), )), (7, (("", "       "), ("", "    i = thread_position_in_grid().x"), )), (7, (("", "       "), ("", "    b[i] = "), ("n", "2"), ("", "b[i]"), )), (7, (("", "       "), ("k", "    return"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("a", "@metal "), ("", "threads="), ("n", "4 "), ("", "dupláz!(a)"), )),), repl: true)

A #kod("Kernel", "Abstractions.", "jl") csomaggal ugyanez gyártótól függetlenül is megírható, és a processzoron is fut. Ha a kódodat mások is használják, ezzel kezdd.

#doboz([Miért megy ez egyáltalán?], [A kártyák programjait szokás szerint külön nyelven írják. A Juliánál a fordító első fele közös. Típusokat következtet, szakosít, beágyaz, és a kapott köztes kódot adja tovább, csak éppen nem a processzor, hanem a kártya gépi kódjához~#hiv(3). Ezért működik a kártyán a saját típusod is, például a 12. fejezet duális száma, ha a mezői egyszerű számok.])

#place.flush()
#biz((("23.1", [Ezen a gépen egymillió kocsira a kártya 42-⁠szer gyorsabb volt a legjobb processzoros változatnál, és 695-⁠ször egyetlen szálnál.]), ("23.2", [Száz elemnél a processzor nyert.]), ("23.3", [Az Apple kártyája nem számol dupla pontossággal.]),), (("23.4", [Ha a feladatod sok egyforma, egymástól független számítás legalább tízezer elemen, a kártya megéri.]), ("23.5", [Ha kicsi vagy szerteágazó, nem.]),), (("23.6", [Mennyit ér a gyártófüggetlen mag a gyártó saját eszközeihez képest? Az én egyetlen kártyámon ezt nem lehet eldönteni.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [A műhely], 5, ejkek, ((24, [Csomagok és környezetek]), (25, [Saját csomag]), (26, [Hibák]), (27, [Hidak]), (28, [Önálló program]),))

#fejezet(24, "Csomagok és környezetek", [Két szövegfájl dönti el, hogy a programod két év múlva is ugyanazt az eredményt adja-⁠e. Az egyiket te írod, a másikat a gép.], c: ejkek)
A Julia csomagkezelője a nyelv része. Nem kell külön telepíteni, nem kell választani hat közül, és a REPL-ben egyetlen szögletes zárójel nyitja: #kod("]"). Aki látott már Python-környezetet összeomlani, az itt föllélegzik. Cserébe van egy szabálya, amelyet be kell tartani.

== Egy munka, egy környezet

A #emph[környezet] egy mappa, benne két fájllal. A #kod("Project.toml") azt mondja meg, mit #emph[kértél]. A #kod("Manifest.toml") azt, hogy pontosan mit #emph[kaptál].

#kodlap([A 29. fejezet adatelemző környezetének #kod("Project.toml") fájlja.], [Név és azonosító, ennyi.], "", false, ((0, (("k", "[deps]"), )), (0, (("", "CSV = "), ("s", "\"336ed68f-0bac-5ca0-87d4-7b16caf5d00b\""), )), (0, (("", "DataFrames = "), ("s", "\"a93c6f00-e57d-5684-b7b6-d8193f3e46c0\""), )), (0, (("", "Dates = "), ("s", "\"ade2ca70-3891-5945-98fb-dc099432e06a\""), )), (0, (("", "Statistics = "), ("s", "\"10745b16-79ce-11e8-11f9-7d13ad32a3b2\""), )),))

Négy sort kértem. A másik fájlban hatvanhárom tétel áll: harmincnégy a szabványos könyvtárból, huszonkilenc a csomagtárból. Az utóbbiak mellett változatszám és ujjlenyomat is van.

#kodlap([Egyetlen tétel a #kod("Manifest.toml") fájlból.], [A #kod("git-tree-sha1") a teljes forráskód ujjlenyomata.], "", false, ((0, (("k", "[[deps.Parsers]]"), )), (0, (("", "deps = ["), ("s", "\"Dates\""), ("", ", "), ("s", "\"PrecompileTools\""), ("", "]"), )), (0, (("", "git-tree-sha1 = "), ("s", "\"e5ae52d1f4f19a9591d615cb0f1ef8d415b40933\""), )), (0, (("", "registries = "), ("s", "\"General\""), )), (0, (("", "uuid = "), ("s", "\"69de0a69-1ddd-5017-9359-2bf0b02dc9f0\""), )), (0, (("", "version = "), ("s", "\"3.0.6\""), )),))

Ha a két fájlt odaadod valakinek a kódoddal együtt, ő ugyanazzal a Juliával, az #kod("instantiate") paranccsal #emph[ugyanazt] a hatvanhárom tételt kapja, utolsó bájtig. Ez a 8. szabály: a környezet a program része. Kutatásnál mindkét fájl kerüljön a tárba. Másoknak szánt csomagnál csak az első, mert ott éppen az a jó, ha más változatokkal is működik.

#tabla([A csomagkezelő szavai], ([parancs], [mit tesz],), (([#kod("activate .")], [ebben a mappában dolgozom],), ([#kod("add CSV")], [kérem ezt a csomagot],), ([#kod("status")], [mim van],), ([#kod("instantiate")], [tedd fel pontosan azt, ami a fájlokban áll],), ([#kod("update")], [keress újabbat, a megengedett határokon belül],), ([#kod("why Parsers")], [ki hozta ezt ide],), ([#kod("compat")], [a megengedett változatok szerkesztése],), ([#kod("develop út")], [a csomag élő forrásából dolgozom],), ([#kod("rm"), #kod("gc")], [nem kérem; takarítsd ki, amit már senki sem használ],),), (31.36, 94.64,), egyben: true)

Parancssorból a #kod("julia --", "project=. program.", "jl") ugyanaz, mint az #kod("activate .") utáni futtatás. Szokj rá, hogy mindig odaírod.

== A verem

Van egy csapda, amelybe szinte mindenki belelép. Ha a kért csomag nincs a környezetedben, a Julia nem adja föl rögtön. Megnézi az alapkörnyezetedet is, azt, amelyik indításkor magától nyílik. A program tehát #emph[nálad] fut. A kollégádnál nem.

Ezért az alapkörnyezetbe csak szerszám való: #kod("Revise"), #kod("Benchmark", "Tools"), #kod("JET"). Olyasmi, amit te használsz, nem a programod. Minden egyébnek legyen saját mappája. A lemez nem telik meg tőle: egy csomag egy változata egyszer van meg a gépen, akárhány környezet hivatkozik rá.

== A változatszám ígéret

A csomagok változatszáma három részből áll, és mindhárom jelent valamit. Az utolsó javítás, a középső új képesség, az első #emph[törés]. Ha az első szám nő, a régi kód elromolhat.

A #kod("[compat]") rész mondja meg, mit fogadsz el. A #kod("CSV = \"1.3\"") jelentése: 1.3.0-⁠tól bármi, de a 2.0 már nem. A nulla másképp viselkedik. A #kod("\"0.2.3\"") csak 0.3 alatt enged, mert ott a középső szám növelése is törés.

Ez nem ritka eset. Összeszámoltam a csomagtárban: a közönséges csomagok 76 százaléka ma is egy alatti változatszámot visel. Sok közülük évek óta megbízható. A készítők nem mertek ígérni, vagy nem láttak rá okot. Ha egy kicsi számtól megijednél, nézd meg inkább, mikor javították utoljára.

== A csomagtár számokban

A közös csomagtár neve General. Nem raktár, hanem #emph[lista]: név, azonosító, változatok, függőségek és az, hogy hol lakik a forráskód.

#tabla([A General csomagtár 2026. december 28-⁠án], ([mi], [hány],), (([csomag összesen], [15 132],), ([ebből kész bináris könyvtár (#kod("_jll"))], [1960],), ([kiadott változat], [177 562],), ([visszavont változat], [362],), ([közönséges csomag, egyetlen kiadott változattal], [2777],), ([csomag, amelynek van bővítménye], [2122],),), (100.49, 25.51,), egyben: true)

A legtöbben a #kod("StaticArrays") csomagra építenek, 1469 másik csomag kéri közvetlenül. Utána a #kod("Distributions"), a #kod("DataFrames") és a #kod("StatsBase") jön, mind ezer fölött.

A #kod("_jll") végű csomagok a lefordított C- és Fortran-könyvtárak. Egy közös gépezet előre elkészíti őket minden rendszerre. Ezért nem kell fordító a gépedre, ha olyan csomagot kérsz, amely alatt az #kod("OpenSSL") vagy a #kod("HDF5") dolgozik.

== Ki nézi meg?

Rövid válasz: #emph[senki]. Legalábbis nem úgy, ahogy remélnéd.

Az új csomagot egy gép vizsgálja. Van-⁠e nyílt forrású engedélye, feltelepül-⁠e, betöltődik-⁠e, van-⁠e felső határ minden függőségénél. A nevének legalább három betűben különböznie kell minden meglévőtől, hogy egy elgépelés ne vigyen idegen csomaghoz. Új csomagnál három nap a várakozás, hogy a közösség szólhasson. Új változatnál tizenöt perc~#hiv(34).

A kódot tehát rendszeresen senki sem olvassa végig. És egy csomag már a #emph[telepítéskor] futtathat kódot nálad: az #kod("add") előfordít, és az előfordítás a csomag saját sorait hajtja végre. Nem kell meghívnod semmit.

Két dolog szól a rendszer mellett. Az ujjlenyomat miatt a kiadott változat utólag nem cserélhető ki észrevétlenül. A bejegyzés végleges: egy változat visszavonható, de nem törölhető, így a régi kutatás környezete megmarad. És van már biztonsági adatbázis, amely a csomagok ismert sebezhetőségeit gyűjti~#hiv(33).

#lepesek([Mielőtt idegen csomagot kérsz], ([Kell-e egyáltalán? A szabványos könyvtár sok mindent tud.], [Nézd meg a tárát: mikor javították, hányan írják, van-⁠e próbája.], [Próbáld ki ideiglenes környezetben: #kod("activate --", "temp").], [Nézd meg, mit hoz magával: #kod("status -m").], [Írd be a #kod("[compat]") részbe, melyik változattal próbáltad.], [Az #kod("update") legyen külön lépés, külön naplózva, és utána fusson le minden próba.],), tol: 1)

#doboz([Több csomag, egy jegyzék], [Az 1.12-⁠es kiadás óta egy mappában több projekt is élhet közös #kod("Manifest.toml") fájllal. A neve #emph[workspace]. Akkor jó, ha a csomagod, a próbái és a leírása külön függőségeket kér, de mindnek ugyanazokkal a változatokkal kell futnia. A 25. fejezet így építi föl a könyv saját csomagját.])

#place.flush()
#biz((("24.1", [A #kod("Project.toml") a kérést, a #kod("Manifest.toml") a pontos állapotot rögzíti, a másodikból a környezet bájtra pontosan helyreállítható.]), ("24.2", [Az új csomagot gép ellenőrzi, három nap várakozással, a kódot nem olvassa el senki kötelezően.]), ("24.3", [A csomagtár közönséges csomagjainak 76 százaléka egy alatti változatszámú.]),), (("24.4", [Ha mindkét fájl megvan, egy 2018 utáni környezet a saját korabeli Juliájával ma is nagy eséllyel újraéleszthető.]),), (("24.5", [Elég-⁠e a három nap és a névtávolság egy eltökélt támadó ellen? A csomagtár leírása szerint 2024 áprilisáig egyszer sem kellett kártékony kód miatt változatot törölni, de ez nem bizonyíték.]),))

#place.flush()
#fejezet(25, "Saját csomag", [A jó kód akkor lesz csomag, amikor másodszor is szükség van rá. A könyv példája, a #kod("Homero"), most kap próbákat, ellenőrzést és egy bővítményt.], c: ejkek)
A #kod("Homero") eddig egy mappa volt, tele függvényekkel. Ami hiányzott belőle: annak a bizonyítéka, hogy jó. A csomag nem a kiadással kezdődik, hanem ezzel.

== A váz

A #kod("generate") parancs létrehozza a legkisebb csomagot: egy #kod("Project.toml") fájlt névvel, azonosítóval, változatszámmal, és egy #kod("src") mappát, benne a csomaggal azonos nevű modullal. A többi megállapodás.

#kodlap([A #kod("Homero") mappái.], [A zárójelesek nem kötelezők, de mindenki itt keresi őket.], "", false, ((0, (("", "Homero/"), )), (2, (("", "  Project.toml          név, azonosító, változat, függőségek"), )), (2, (("", "  src/Homero.jl         a modul; ez hívja be a többi fájlt"), )), (2, (("", "  (test/runtests.jl)    a próbák; saját Project.toml fájljuk van"), )), (2, (("", "  (ext/)                bővítmények"), )), (2, (("", "  (.github/workflows/)  mi fusson le minden feltöltéskor"), )),))

Fejlesztés közben add a csomagot a munkakörnyezetedhez a #kod("develop") paranccsal, és töltsd be előtte a #kod("Revise") csomagot. Ezután a forrásfájl mentése elég, a futó Julia átveszi a változást. Az 1.12 óta a struktúrák mezőit is.

A modul #kod("export") sora dönti el, mit lát, aki a #kod("using Homero") sort írja. Exportálni keveset érdemes, mert minden név másnak a nevével ütközhet. Az 1.11 óta van egy köztes fokozat, a #kod("public"). Ezzel azt mondod: nem hozom a képedbe, de számíthatsz rá. Ami egyik sem, az a belső ügyed, és bármikor megváltozhat.

== Próbák

A szabványos könyvtár #kod("Test") modulja egyetlen makróra épül. Az #kod("@test") után állításnak kell állnia, és ha hamis, a futás hibával végződik.

#kodlap([Az egység, amelyet a 12. fejezetben kitaláltunk, itt kapja meg a biztosítékát.], [Az is próba, hogy ami értelmetlen, az #emph[ne] menjen.], "Homero/test/runtests.jl", false, ((0, (("a", "@testset "), ("s", "\"pont és távolság\" "), ("k", "begin"), )), (4, (("a", "    @test "), ("n", "21.5"), ("", "°C - "), ("n", "20.0"), ("", "°C ≈ "), ("n", "1.5"), ("", "fok"), )), (4, (("a", "    @test "), ("n", "20.0"), ("", "°C + "), ("n", "1.5"), ("", "fok ≈ "), ("n", "21.5"), ("", "°C"), )), (4, (("a", "    @test_throws "), ("t", "MethodError "), ("n", "20.0"), ("", "°C + "), ("n", "20.0"), ("", "°C   "), ("c", "# két hőmérséklet összege értelmetlen"), )), (4, (("a", "    @test "), ("", "("), ("n", "3"), ("", "fok) / ("), ("n", "2"), ("", "fok) === "), ("n", "1.5              "), ("c", "# távolságok aránya puszta szám"), )), (0, (("k", "end"), )),))

A jól választott példa kevés. A határon van a hiba: az üres sorozatnál, az elsőnél, az utolsónál. Ezeket kézzel felsorolni fárasztó, ezért adjunk a gépnek egy #emph[törvényt], és keressen ő ellenpéldát.

#kodlap([A törvény: az egynapos hőségek hossza összesen annyi, ahány meleg nap van.], [Háromszáz véletlen sorozat próbálja megcáfolni.], "Homero/test/runtests.jl", false, ((0, (("a", "@testset "), ("s", "\"hőségek\" "), ("k", "begin"), )), (4, (("", "    s = Sorozat(Date("), ("n", "2024"), ("", ", "), ("n", "7"), ("", ", "), ("n", "1"), ("", "), Hofok.(["), ("n", "24"), ("", ", "), ("n", "25"), ("", ", "), ("n", "26"), ("", ", "), ("n", "25"), ("", ", "), ("n", "24"), ("", ", "), ("n", "30"), ("", ", "), ("n", "30"), ("", "]))"), )), (4, (("a", "    @test "), ("", "[(f.elso, f.hossz) "), ("k", "for "), ("", "f "), ("k", "in "), ("", "hosegek(s)] == [(Date("), ("n", "2024"), ("", ", "), ("n", "7"), ("", ", "), ("n", "2"), ("", "), "), ("n", "3"), ("", ")]"), )), (4, (("a", "    @test "), ("", "length(hosegek(s; nap = "), ("n", "2"), ("", ")) == "), ("n", "2       "), ("c", "# a sorozat végén futó hőség is számít"), )), (0, ()), (4, (("", "    rng = Xoshiro("), ("n", "1870"), ("", ")"), )), (4, (("k", "    for "), ("", "n "), ("k", "in "), ("", "rand(rng, "), ("n", "0"), ("", ":"), ("n", "60"), ("", ", "), ("n", "300"), ("", ")              "), ("c", "# háromszáz véletlen sorozat, köztük üres is"), )), (8, (("", "        v = véletlen(rng, n)"), )), (8, (("a", "        @test "), ("", "sum(f -> f.hossz, futamok(>=("), ("n", "25"), ("", "°C), v); init = "), ("n", "0"), ("", ") == count(>=("), ("n", "25"), ("", "°C), v)"), )), (4, (("k", "    end"), )), (0, (("k", "end"), )),))

A véletlenforrás itt is sorszámot kap. Ha a kétszázadik sorozat elbukik, holnap is a kétszázadik fog elbukni.

#kodlap([A 7. szabály ellenőrzése.], [A #kod("trend") nem kérdezi, hol kezdődik a tömb, és azt sem, milyen szám van benne.], "Homero/test/runtests.jl", false, ((0, (("a", "@testset "), ("s", "\"trend\" "), ("k", "begin"), )), (4, (("", "    x, y = "), ("n", "1"), ("", ":"), ("n", "50"), ("", ", "), ("n", "3 "), ("", ".+ "), ("n", "2 "), ("", ".* ("), ("n", "1"), ("", ":"), ("n", "50"), ("", ")"), )), (4, (("a", "    @test "), ("", "all(trend(x, y) .≈ ("), ("n", "3"), ("", ", "), ("n", "2"), ("", "))"), )), (4, (("a", "    @test "), ("", "trend(OffsetArray(collect(x), -"), ("n", "25"), ("", "), OffsetArray(collect(y), "), ("n", "7"), ("", ")) == trend(x, y)"), )), (4, (("a", "    @test "), ("", "trend(big.(x), y) == ("), ("n", "3"), ("", ", "), ("n", "2"), ("", ")          "), ("c", "# pontos számokkal pontos az eredmény"), )), (4, (("a", "    @test_throws "), ("t", "DimensionMismatch "), ("", "trend("), ("n", "1"), ("", ":"), ("n", "3"), ("", ", "), ("n", "1"), ("", ":"), ("n", "4"), ("", ")"), )), (0, (("k", "end"), )),))

#kodlap([Egyetlen parancs a csomag mappájában:], [#kod("] test").], "", false, ((0, (("", "Test Summary: | Pass  Total  Time"), )), (0, (("", "Homero        |  340    340  7.1s"), )), (5, (("", "     Testing Homero tests passed"), )),))

== Két kellemetlen barát

Van, amit nem jut eszünkbe megnézni. Erre két csomag való. Az #kod("Aqua.jl") a csomag háztartását nézi: van-⁠e két egyformán illő metódus, bővítettünk-⁠e idegen függvényt idegen típusra, maradt-⁠e fölösleges függőség, van-⁠e mindennek változathatára. A #kod("JET.jl") a fordító szemével olvassa végig a kódot, és szól, ha valahol olyan hívás lehetséges, amelyre nincs metódus.

#kodlap([Két sor, tizenkét vizsgálat.], none, "Homero/test/runtests.jl", false, ((0, (("a", "@testset "), ("s", "\"minőség\" "), ("k", "begin"), )), (4, (("", "    Aqua.test_all(Homero)"), )), (4, (("", "    JET.test_package(Homero; target_modules = (Homero,))"), )), (0, (("k", "end"), )),))

Az első futásnál a JET megállított.

#kodlap([A #kod("Homero") első ellenőrzése.], [A 27. sor az olvasó kettévágó függvénye.], "", false, ((0, (("", "┌ olvas(io::IO) @ Homero src/olvas.jl:15"), )), (0, (("", "│┌ szetszed(sor::String) @ Homero src/olvas.jl:27"), )), (0, (("", "││ no matching method found `-(::Nothing, ::Int64)` (1/2 union split)"), )), (0, (("", "│└───────────────────"), )),))

A sor első pontosvesszőjét a #kod("findfirst") keresi. Ha nincs meg, #kod("nothing") az eredmény, és abból nem lehet egyet kivonni. A kódom ezt #emph[kezelte], csak kerülő úton, egy másik változón keresztül. Vakriasztás volt tehát. Mégis átírtam, mert a JET-nek abban igaza volt, hogy a sor magában nem érthető. Most mindkét keresés után ott áll a saját ellenőrzése, és a program egy sorral hosszabb, de nem kell fejben tartani semmit.

#doboz([Formázás], [Arról, hova kerüljön szóköz, ne vitatkozzatok. A #kod("Runic.jl") egyetlen dolgot tud: a kódot egységes alakra hozza, és #emph[nincs beállítása]. A könyv összes példafájlja átment rajta. A parancssori példák tömörebbek, ott az ember is úgy gépel.])

== Bővítmény

A #kod("Homero") sorozatából jó volna táblázatot csinálni. De ha emiatt függne a #kod("DataFrames") csomagtól, az további huszonkettőt hozna magával, és megkapná az is, aki csak egy átlagot kér.

A megoldás a #emph[gyenge függőség]. A #kod("Project.toml") felsorolja, melyik csomaggal tudna együttműködni, és melyik fájl lép életbe, ha az is jelen van.

#kodlap([Három metódus.], [A #kod("Tables") a táblázatok közös nyelve, erre épül minden táblázatos csomag.], "Homero/ext/HomeroTablesExt.jl", false, ((0, (("k", "module "), ("", "HomeroTablesExt"), )), (0, ()), (0, (("k", "using "), ("", "Homero: Hofok, Sorozat, napok"), )), (0, (("k", "using "), ("", "Tables: Tables"), )), (0, ()), (0, (("", "Tables.istable(::"), ("t", "Type"), ("", "{<:"), ("t", "Sorozat"), ("", "{<:"), ("t", "Hofok"), ("", "}}) = "), ("t", "true"), )), (0, (("", "Tables.columnaccess(::"), ("t", "Type"), ("", "{<:"), ("t", "Sorozat"), ("", "{<:"), ("t", "Hofok"), ("", "}}) = "), ("t", "true"), )), (0, (("", "Tables.columns(s::"), ("t", "Sorozat"), ("", "{<:"), ("t", "Hofok"), ("", "}) = (nap = napok(s), fok = [t.c "), ("k", "for "), ("", "t "), ("k", "in "), ("", "s])"), )), (0, ()), (0, (("k", "end"), )),))

#kodlap([A #kod("Homero") nem ismeri a #kod("DataFrames") és a #kod("CSV") csomagot.], [Azok sem ismerik a #kod("Homero") csomagot. Mégis megértik egymást.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Homero, DataFrames, CSV"), )), (0, ()), (0, (("p", "julia> "), ("", "first(DataFrame(budapest()), "), ("n", "3"), ("", ")"), )), (0, (("", "3×2 DataFrame"), )), (1, (("", " Row │ nap         fok"), )), (5, (("", "     │ Date        Float64"), )), (0, (("", "─────┼─────────────────────"), )), (3, (("", "   1 │ 1870-01-01      2.4"), )), (3, (("", "   2 │ 1870-01-02      1.8"), )), (3, (("", "   3 │ 1870-01-03      3.4"), )), (0, ()), (0, (("p", "julia> "), ("", "CSV.write("), ("s", "\"budapest.csv\""), ("", ", budapest(); delim="), ("s", "';'"), ("", ");"), )),), repl: true)

Három sor, és nem kettő, hanem az összes táblázatos csomag megérti a sorozatot. Ez a 11. fejezet ígérete, működés közben. Aki nem használ táblázatot, annak a gépén ez a fájl soha nem töltődik be. A csomagtárban ma 2122 csomagnak van bővítménye.

== Minden feltöltéskor

A próba annyit ér, ahányszor lefut. Ezért nem az emberre bízzuk. A kódtár minden feltöltéskor elindítja, három rendszeren és három Julia-változaton.

#kodlap([A legrégebbi támogatott változat, a mostani és a készülő.], [A harmadik hibája figyelmeztetés: valami hamarosan elromlik.], "Homero/.github/workflows/proba.yml", false, ((0, (("k", "name"), ("", ": próba"), )), (0, (("k", "on"), ("", ": [push, pull_request]"), )), (0, (("k", "permissions"), ("", ":"), )), (2, (("k", "  contents"), ("", ": read"), )), (0, (("k", "jobs"), ("", ":"), )), (2, (("k", "  proba"), ("", ":"), )), (4, (("k", "    strategy"), ("", ":"), )), (6, (("k", "      fail-fast"), ("", ": false"), )), (6, (("k", "      matrix"), ("", ":"), )), (8, (("k", "        julia"), ("", ": ["), ("s", "\"1.12\""), ("", ", "), ("s", "\"1\""), ("", ", "), ("s", "\"pre\""), ("", "]"), )), (8, (("k", "        gep"), ("", ": [ubuntu-latest, macos-latest, windows-latest]"), )), (4, (("k", "    runs-on"), ("", ": ${{ matrix.gep }}"), )), (4, (("k", "    steps"), ("", ":"), )), (6, (("", "      - "), ("k", "uses"), ("", ": actions/checkout@v7"), )), (6, (("", "      - "), ("k", "uses"), ("", ": julia-actions/setup-julia@v3"), )), (8, (("k", "        with"), ("", ":"), )), (10, (("k", "          version"), ("", ": ${{ matrix.julia }}"), )), (6, (("", "      - "), ("k", "uses"), ("", ": julia-actions/cache@v3"), )), (6, (("", "      - "), ("k", "uses"), ("", ": julia-actions/julia-runtest@v1"), )),))

#lepesek([Mielőtt kiadod], ([Minden kiadott név fölött legyen leírás, benne egy lefuttatható példa.], [Legyen engedély, különben senki sem használhatja jogszerűen.], [Minden függőségnek legyen #kod("[compat]") sora.], [Fussanak a próbák a legrégebbi Julián is, amelyet ígérsz.], [Írd le, mi változott, külön a törést.], [Csak ezután kérd a felvételt a csomagtárba, mert onnan nem törölhető.],), tol: 1)

#place.flush()
#biz((("25.1", [A #kod("Test") modullal a csomag egyetlen paranccsal ellenőrizhető.]), ("25.2", [A #kod("Homero") 340 vizsgálaton megy át, ebből háromszáz véletlen sorozat.]), ("25.3", [A gyenge függőség csak akkor tölt be kódot, ha a másik csomag is jelen van.]),), (("25.4", [Egy törvényt ellenőrző véletlen próba több hibát talál, mint ugyanannyi idő alatt írt kézi példa.]),), (("25.5", [Mennyit ér a JET vakriasztásokkal együtt egy nagy, régi csomagban? A kis csomagnál megérte; nagynál a riasztások száma maga is teher.]),))

#place.flush()
#fejezet(26, "Hibák", [A hibaüzenet levél attól, aki a programot írta. Megtanuljuk elolvasni a hosszúakat is, és megtanulunk olyat írni, amelyet a másik megköszön.], c: ejkek)
Egy adatfájlt kézzel javított valaki, és magyarul gondolkodott: tizedesvesszőt írt bele. A #kod("Homero") első változata így panaszkodott.

#kodlap([Egyetlen rossz karakter, tíz emelet mély verem.], [A hibás sor a fájl harmadik sora volt, de ez sehol sem derül ki.], "", false, ((0, (("", "ERROR: LoadError: ArgumentError: cannot parse \"1,5\" as Float64"), )), (0, (("", "Stacktrace:"), )), (2, (("", "  [1] _parse_failure(T::Type, s::SubString{String}, startpos::Int64, …)"), )), (4, (("", "    @ Base ./parse.jl:388"), )), (2, (("", "  [2] #tryparse_internal#478"), )), (4, (("", "    @ ./parse.jl:384 [inlined]"), )), (2, (("", "  [3] tryparse_internal"), )), (4, (("", "    @ ./parse.jl:381 [inlined]"), )), (2, (("", "  [4] parse"), )), (4, (("", "    @ ./parse.jl:394 [inlined]"), )), (2, (("", "  [5] szetszed(sor::String)"), )), (4, (("", "    @ Homero ~/peldak/Homero/src/olvas.jl:29"), )), (2, (("", "  [6] olvas(io::IOStream)"), )), (4, (("", "    @ Homero ~/peldak/Homero/src/olvas.jl:15"), )), (2, (("", "  ⋮"), )), (1, (("", " [10] top-level scope"), )), (4, (("", "    @ ~/program.jl:2"), )),))

#kepalvo("/03_KEPEK_RENDEREK/fotok/montparnasse.jpg", 78.0mm, "26.1", [Montparnasse pályaudvar, Párizs, 1895. október 22. A vonat túl gyorsan érkezett, a fék későn fogott. A verem teteje is ilyen: azt mutatja, hol tört ki a baj, nem azt, hol kezdődött.])

== Így olvasd

Az #emph[első] sor mondja meg, mi a baj. Ezt mindenki elolvassa. A verem az utat mutatja, és fentről lefelé halad: legfölül áll, ahol a baj kipattant, legalul, ahonnan elindultál. A Pythonban fordítva van, aki onnan jön, annak ezt szoknia kell.

A felső sorok többnyire nem érdekesek. A #kod("@ Base") és a #kod("@ ./") a szabványos könyvtár, és az ritkán hibás. Keresd fölülről az első sort, amelyik #emph[a te fájlodra] mutat. Itt az ötödik: #kod("olvas.jl"), 29. sor. Az #kod("[inlined]") azt jelenti, hogy a függvényt a fordító beépítette a hívójába, ezért nincs mellette típus.

A zárójelben álló típusok a legjobb nyomok. Ha egy függvény #kod("Vector{Any}") vagy #kod("Union{Nothing, Int64}") argumentumot kapott, máris tudod, hol keresd a bajt: #emph[korábban], ott, ahol az érték készült.

== Három fajta baj

Nem minden hiba egyforma, és mindegyikhez más eszköz való.

#tabla([Ki tehet róla?], ([mi történt], [példa], [mit tegyél],), (([a hívó hibázott], [negatív hossz, eltérő méret], [#kod("throw(Argument", "Error(…))"), hagyd kipattanni],), ([lehet, hogy nincs válasz], [nincs ilyen kulcs, nem szám a szöveg], [adj vissza #kod("nothing") értéket],), ([a világ rontotta el], [nincs hálózat, tele a lemez], [kapd el, írd le, próbáld újra],), ([lehetetlen állapot], [a kód önmagával ütközik], [#kod("error(…)"), és írj hozzá próbát],),), (32.85, 43.99, 49.16,), egyben: true)

A második sor a legfontosabb, mert ezt szokták elvéteni. Ha a hiány #emph[várható], az nem kivétel. A #kod("parse") hibát dob, a #kod("tryparse") pedig #kod("nothing") értéket ad. A #kod("d[k]") hibát dob, a #kod("get(d, k, alap)") nem. Két okból jobb így. Aki a kódot olvassa, látja, hogy a hiány is lehetséges. És gyorsabb.

#tabla([Mennyibe kerül, ha nem szám?], ([út], [idő],), (([#kod("tryparse"), a szöveg hibás], [17 ns],), ([#kod("parse") és #kod("try"), a szöveg jó], [35 ns],), ([#kod("parse") és #kod("try"), a szöveg hibás], [60 000 ns],), ([kivétel kétszáz hívás mélyről], [727 000 ns],),), (86.03, 39.97,), egyben: true)

Hatvan mikromásodperc egyetlen elkapott hiba. A gép ilyenkor végigjárja és feljegyzi a teljes vermet. Egyszer nem számít. Egymillió soros fájlnál egy perc.

== Jó hibaüzenet

A #kod("Homero") olvasója most saját hibatípust kapott. A kivétel ugyanolyan struktúra, mint bármi más, csak az #kod("Exception") alá tartozik, és megmondhatod, hogyan írja ki magát.

#kodlap([Hol, mi, miért.], [Ennél több ritkán kell, ennél kevesebb mindig bosszant.], "Homero/src/olvas.jl", false, ((0, (("s", "\"Hibás sor az adatfájlban: hányadik, mi állt benne, és mi vele a baj.\""), )), (0, (("k", "struct "), ("t", "Adathiba "), ("", "<: "), ("t", "Exception"), )), (4, (("", "    hol::"), ("t", "Int"), )), (4, (("", "    sor::"), ("t", "String"), )), (4, (("", "    baj::"), ("t", "String"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "function "), ("", "Base.showerror(io::"), ("t", "IO"), ("", ", h::"), ("t", "Adathiba"), ("", ")"), )), (4, (("k", "    return "), ("", "print(io, "), ("s", "\"Adathiba, \""), ("", ", h.hol, "), ("s", "\". sor: \""), ("", ", h.baj, "), ("s", "\". A sor: \""), ("", ", repr(h.sor))"), )), (0, (("k", "end"), )),))

#kodlap([Ugyanaz a fájl, ugyanaz a hiba.], [A kollégád most telefonálás nélkül kijavítja.], "", false, ((0, (("", "ERROR: LoadError: Adathiba, 3. sor: nem `nap;fok;EOR` alakú. A sor: \"19000102;1,5;EOR\""), )),))

A jó üzenet három kérdésre felel: #emph[hol] történt, #emph[mit] kapott a program, és #emph[mit] várt volna. A #kod("throw(Argument", "Error(\"hibás bemenet\"))") egyikre sem.

== Elkapni csak azt, amit értesz

#kodlap([Csak a saját hibánkat kezeljük.], [A többi menjen tovább.], "", false, ((0, (("", "s = "), ("k", "try"), )), (4, (("", "    olvas(ut)"), )), (0, (("k", "catch "), ("", "h"), )), (4, (("", "    h "), ("k", "isa "), ("", "Adathiba || rethrow()"), )), (4, (("a", "    @warn "), ("s", "\"a fájl hibás, kihagyom\" "), ("", "ut hiba = h"), )), (4, (("t", "    nothing"), )), (0, (("k", "end"), )),))

A csupasz #kod("catch") mindent lenyel, még a #kod("Ctrl-C") megszakítást is. A program ettől nem lesz hibatűrő, csak hallgatag. Ha valamit a végén mindenképpen be kell zárni, arra a #kod("finally") való, de fájlnál ez sem kell: az #kod("open(ut) do io … end") magától bezár.

Az #kod("@assert") más műfaj. Azt írja le, amit #emph[te] biztosra veszel. A bemenet ellenőrzésére ne használd, mert a nyelv leírása fenntartja a jogot, hogy magasabb optimalizálási szinten kihagyja.

== Üzenni a jövőnek

A #kod("println") a képernyőnek beszél, a naplózás annak, aki később olvassa. A szabványos #kod("Logging") négy szintet ismer, és a változókat névvel írja mellé.

#kodlap([Szöveg elöl, adatok utána.], [A #kod("@debug") hallgat, amíg nem kérik.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "Homero"), )), (0, ()), (0, (("p", "julia> "), ("a", "@info "), ("s", "\"beolvasva\" "), ("", "napok=length(budapest()) forrás="), ("s", "\"HungaroMet\""), )), (0, (("", "┌ Info: beolvasva"), )), (0, (("", "│   napok = 56978"), )), (0, (("", "└   forrás = \"HungaroMet\""), )), (0, ()), (0, (("p", "julia> "), ("a", "@debug "), ("s", "\"ezt most senki sem látja\""), )),), repl: true)

A #kod("JULIA_", "DEBUG=", "Homero") környezeti változóval egyetlen csomag részletes naplója bekapcsolható. A #kod("@debug") sorok benne maradhatnak a kódban: kikapcsolva az egyik ilyen sor nálam 0,07 mikromásodpercbe került.

== Nyomozás

Hibakeresőből több is van, és mégis a legtöbben az #kod("@show") makróval kezdik. Nem szégyen. Kiírja a kifejezést és az értékét, és vissza is adja, így bárhová beszúrható.

#tabla([Egyre erősebb eszközök], ([eszköz], [mit ad],), (([#kod("@show x")], [kiírja: #kod("x = 42")],), ([#kod("@less f(x)"), #kod("@edit f(x)")], [megmutatja, #emph[melyik] metódus fut, és hol van a forrása],), ([#kod("@infiltrate") (#kod("Infiltrator.", "jl"))], [a program megáll ott, és a változóival játszhatsz],), ([#kod("@enter f(x)") (#kod("Debugger.jl"))], [soronként lépkedsz],), ([#kod("git bisect")], [megkeresi, melyik módosítás rontotta el],),), (49.13, 76.87,), egyben: true)

A módszer fontosabb. Csökkentsd a bemenetet, amíg a hiba még megvan. Egy ötvenezer soros fájlból többnyire kettő marad, és kettőnél már látszik. Aztán mondd ki, mit gondolsz, #emph[mielőtt] megnéznéd. A rossz sejtés is szűkít, ha kimondtad.

#doboz([Amikor az egész összeomlik], [A Julia magától nem szokott úgy elszállni, hogy a parancssor is eltűnik. Ha mégis, három gyanúsított van: egy #kod("@inbounds"), amely hazudott, egy #kod("@ccall"), amely rossz típust kapott, vagy egy #kod("unsafe_") kezdetű hívás. Futtasd a programot #kod("--", "check-", "bounds=", "yes") kapcsolóval. Ez minden #kod("@inbounds") ígéretet ellenőriz, és a néma memóriahibából rendes hibaüzenet lesz.])

#lepesek([Hibából próba], ([Írd le a legkisebb bemenetet, amely elrontja.], [Tedd be a próbák közé, és nézd meg, hogy #emph[elbukik].], [Javítsd ki.], [Nézd meg, hogy a próba átmegy, és a többi is.], [Írd a próba mellé, mi történt. Fél év múlva valaki le akarja majd egyszerűsíteni.],), tol: 1)

#place.flush()
#biz((("26.1", [A verem első saját fájlra mutató sora a legjobb kiindulópont.]), ("26.2", [Ezen a gépen egy elkapott kivétel hatvan mikromásodperc volt, a #kod("tryparse") hibás szövegre tizenhét nanomásodperc.]), ("26.3", [Saját hibatípushoz egy struktúra és egy #kod("showerror") metódus kell.]),), (("26.4", [A hibák nagy részét rövidebb idő alatt megtalálod a bemenet felezésével, mint hibakeresővel.]),), (("26.5", [Kellene-⁠e a nyelvben olyan függvényfejléc, amely kimondja, milyen hibát dobhat a hívás? Ma csak a leírásból derül ki, ha valaki leírta.]),))

#place.flush()
#fejezet(27, "Hidak", [Más nyelven is írtak jó programot. A Julia hívja a C-t ragasztókód nélkül, a Pythont a saját tömbjein, és szükség esetén ő maga is meghívható.], c: ejkek)
Egy új nyelv két dolgot mondhat a réginek: #emph[írd újra] vagy #emph[add ide]. A Julia az elsőre született, de a másodikat is tudja, és ez legalább ilyen fontos. A lineáris algebra alatt ma is az 1992-⁠ben kiadott LAPACK dolgozik, Fortranban.

== C, közvetlenül

A C-függvény hívásához nem kell csatolófájl, fejléc vagy fordítási lépés. A #kod("@ccall") megmondja, hol van a függvény, milyen típusokat vár, és mit ad vissza. A gép ebből ugyanazt az utasítást írja, amelyet egy C-program írna.

#kodlap([A rendszer matematikai könyvtára és a folyamat azonosítójának típusa.], [A második hívás nem kap semmit.], "", false, ((0, (("p", "julia> "), ("a", "@ccall "), ("", "cos("), ("n", "1.0"), ("", "::"), ("t", "Float64"), ("", ")::"), ("t", "Float64"), )), (0, (("", "0.5403023058681398"), )), (0, ()), (0, (("p", "julia> "), ("", "typeof("), ("a", "@ccall "), ("", "getpid()::"), ("t", "Cint"), ("", ")"), )), (0, (("", "Int32"), )), (0, ()), (0, (("p", "julia> "), ("a", "@ccall "), ("", "strlen("), ("s", "\"mohó\""), ("", "::"), ("t", "Cstring"), ("", ")::"), ("t", "Csize_t"), )), (0, (("", "0x0000000000000005"), )),), repl: true)

Az utolsó válasz tanulságos. A #kod("strlen") nem betűt számol, hanem bájtot, és az #kod("ó") kettő. A nullával kezdődő alak pedig csak azt jelzi, hogy előjel nélküli szám.

Saját C-kóddal sem nehezebb. Ez a függvény mozgóátlagot számol.

#kodlap([Közönséges C.], [Nem tud róla, hogy ki hívja.], "hidak/atlag.c", false, ((0, (("t", "void "), ("f", "mozgoatlag"), ("", "("), ("k", "const "), ("t", "double "), ("", "*be, "), ("t", "double "), ("", "*ki, "), ("t", "size_t "), ("", "n, "), ("t", "size_t "), ("", "w)"), )), (0, (("", "{"), )), (4, (("t", "    double "), ("", "s = "), ("n", "0"), ("", ";"), )), (4, (("k", "    for "), ("", "("), ("t", "size_t "), ("", "i = "), ("n", "0"), ("", "; i < n; i++) {"), )), (8, (("", "        s += be[i];"), )), (8, (("k", "        if "), ("", "(i >= w)"), )), (12, (("", "            s -= be[i - w];"), )), (8, (("", "        ki[i] = s / ("), ("t", "double"), ("", ")(i < w ? i + "), ("n", "1 "), ("", ": w);"), )), (4, (("", "    }"), )), (0, (("", "}"), )),))

#kodlap([Lefordítjuk, és hívjuk.], [A Julia tömbje másolás nélkül megy át, a C a mutatóját kapja.], "hidak/c.jl", false, ((0, (("k", "const "), ("", "KÖNYVTÁR = joinpath(mktempdir(), "), ("s", "\"libatlag.\" "), ("", "* Libdl.dlext)"), )), (0, (("", "run("), ("s", "`cc -O2 -shared -fPIC -o $KÖNYVTÁR $"), ("", "(joinpath("), ("a", "@__DIR__"), ("", ", "), ("s", "\"atlag.c\""), ("", "))"), ("s", "`"), ("", ")"), )), (0, ()), (0, (("k", "function "), ("", "mozgóátlag(x::"), ("t", "Vector"), ("", "{"), ("t", "Float64"), ("", "}, w)"), )), (4, (("", "    ki = similar(x)"), )), (4, (("a", "    @ccall "), ("", "KÖNYVTÁR.mozgoatlag(x::"), ("t", "Ptr"), ("", "{"), ("t", "Float64"), ("", "}, ki::"), ("t", "Ptr"), ("", "{"), ("t", "Float64"), ("", "}, length(x)::"), ("t", "Csize_t"), ("", ", w::"), ("t", "Csize_t"), ("", ")::"), ("t", "Cvoid"), )), (4, (("k", "    return "), ("", "ki"), )), (0, (("k", "end"), )),))

Megmértem egymillió elemen. A C-változat 1,75 ezredmásodperc, ugyanez a ciklus Juliában 1,73. A hívás ára néhány nanomásodperc. Vagyis sebességért #emph[nem] érdemes C-ben írni a belső ciklust. Meglévő, kipróbált könyvtárért igen.

A #kod("@ccall") viszont #emph[elhiszi], amit írsz. Ha a C-függvény #kod("int") értéket vár, és te #kod("Int64") típust írsz, nincs hibaüzenet, csak rossz szám vagy összeomlás. A #kod("Cint"), #kod("Csize_t"), #kod("Cstring") nevek pontosan ezért vannak: a gépen érvényes méretet jelentik. Nagyobb könyvtárhoz a #kod("Clang.jl") a fejlécből megírja helyetted a hívásokat.

#kep("/03_KEPEK_RENDEREK/fotok/forgovaz.jpg", 126mm, "27.1", [Forgóvázcsere Bresztben, a széles és a normál nyomtáv határán. Az utas a kocsiban marad, alatta cserélik a kerekeket. A nyelvek közti híd is ezt tudja: a rakomány marad, az illesztés változik.], vag: 81.0mm)

== Visszafelé

A C is hívhat Juliát. Sok régi könyvtár kér #emph[visszahívást]: add ide azt a függvényt, amelyikkel hasonlítsak. A #kod("@cfunction") a Julia-függvényből C-mutatót készít.

#kodlap([A C szabványos rendezője, benne egy Julia-függvénnyel.], [Működik, de nem ettől lesz gyors.], "hidak/c.jl", false, ((0, (("", "hasonlít(a, b) = "), ("t", "Cint"), ("", "(cmp(a, b))"), )), (0, ()), (0, (("s", "\"A C `qsort` függvénye, amely Julia-függvénnyel hasonlít.\""), )), (0, (("k", "function "), ("", "rendez!(x::"), ("t", "Vector"), ("", "{"), ("t", "Float64"), ("", "})"), )), (4, (("", "    mutató = "), ("a", "@cfunction"), ("", "(hasonlít, "), ("t", "Cint"), ("", ", ("), ("t", "Ref"), ("", "{"), ("t", "Float64"), ("", "}, "), ("t", "Ref"), ("", "{"), ("t", "Float64"), ("", "}))"), )), (4, (("a", "    @ccall "), ("", "qsort(x::"), ("t", "Ptr"), ("", "{"), ("t", "Float64"), ("", "}, length(x)::"), ("t", "Csize_t"), ("", ", sizeof("), ("t", "Float64"), ("", ")::"), ("t", "Csize_t"), ("", ", mutató::"), ("t", "Ptr"), ("", "{"), ("t", "Cvoid"), ("", "})::"), ("t", "Cvoid"), )), (4, (("k", "    return "), ("", "x"), )), (0, (("k", "end"), )),))

Százezer számra ez 14,5 ezredmásodperc, a Julia saját #kod("sort!") művelete 0,7. Nem azért, mert a C lassú. A #kod("qsort") minden összehasonlításnál egy mutatón át hív, a #kod("sort!") viszont ismeri a típust, és a hívást beágyazza. A 15. fejezet egyetlen mondatban.

== Python

A #kod("PythonCall.jl") egy folyamatban futtatja a két nyelvet. A Python tárgyai Juliában is élnek, és a tömbök #emph[közösek].

#kodlap([A NumPy ugyanazt a memóriát látja.], [Amit ott átírok, az itt is megváltozik.], "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "PythonCall"), )), (0, ()), (0, (("p", "julia> "), ("", "np = pyimport("), ("s", "\"numpy\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "x = ["), ("n", "1.0 2"), ("", "; "), ("n", "3 4"), ("", "]; y = np.asarray(x);"), )), (0, ()), (0, (("p", "julia> "), ("", "y["), ("n", "0"), ("", ", "), ("n", "1"), ("", "] = "), ("n", "20"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "x"), )), (0, (("", "2×2 Matrix{Float64}:"), )), (1, (("", " 1.0  20.0"), )), (1, (("", " 3.0   4.0"), )), (0, ()), (0, (("p", "julia> "), ("", "np.linalg.det(x)"), )), (0, (("", "Python: np.float64(-56.00000000000002)"), )), (0, ()), (0, (("p", "julia> "), ("", "pyconvert("), ("t", "Float64"), ("", ", np.linalg.det(x))"), )), (0, (("", "-56.00000000000002"), )),), repl: true)

Két dolgot kell észben tartani. Az egyik a sorszámozás: a Python-tárgy nullától számol, a Julia-tömb egytől, akkor is, ha #emph[ugyanaz a memória]. A másik az, hogy a válasz Python-tárgy marad, amíg át nem váltod a #kod("pyconvert") hívással. Ez szándékos. Amíg Python-tárgyakkal dolgozol, a Julia fordítója semmit sem lát, és a program Python-sebességű.

Egy apró Python-függvény hívása nálam 220 nanomásodperc. Egyszer semmi. Egymilliószor már negyed másodperc, ezért #emph[nagy] darabokat adj át, ne egyenként a számokat.

A másik irány neve #kod("juliacall"). Ez Python-csomag, #kod("pip") telepíti, és utána a Python-programból hívható a Julia-függvény, NumPy-tömbökkel. Így lehet egy nagy Python-kódban a legforróbb húsz sort kicserélni, anélkül hogy a többihez hozzányúlnál.

== R

Az #kod("RCall.jl") ugyanezt adja a statisztikusoknak. Az #kod("R\"…\"") szöveg az R nyelvén fut, a #kod("@rput") változót visz át, az #kod("rcopy") eredményt hoz vissza.

#kodlap([Egyenes illesztése az R #kod("lm") függvényével, a Julia adatain.], none, "", false, ((0, (("p", "julia> "), ("k", "using "), ("", "RCall"), )), (0, ()), (0, (("p", "julia> "), ("a", "@rput "), ("", "x y;"), )), (0, ()), (0, (("p", "julia> "), ("s", "R\"coef(lm(y ~ x))\""), )), (0, (("", "RObject{RealSxp}"), )), (0, (("", "(Intercept)           x"), )), (3, (("", "   3.021579    1.998421"), )),), repl: true)

#tabla([Melyik hidat?], ([van], [kell], [eszköz],), (([C- vagy Fortran-könyvtár], [néhány függvény], [#kod("@ccall")],), ([nagy C-könyvtár, fejléccel], [minden], [#kod("Clang.jl"), vagy keresd meg, kész van-⁠e a #kod("_jll") csomag],), ([Python-csomag], [Juliából hívni], [#kod("PythonCall.jl")],), ([Python-program], [gyorsabb belső rész], [#kod("juliacall")],), ([R-csomag], [egy módszer kedvéért], [#kod("RCall.jl")],), ([bármi, ami parancssorból fut], [ritkán], [#kod("run"), #kod("read"), fájl],),), (37.90, 29.74, 58.36,), egyben: true)

Az utolsó sort sokan elfelejtik. Ha egy másik programot naponta egyszer kell futtatni, írj egy fájlt, hívd meg, olvasd vissza. Nincs közös memória, nincs verzióütközés, és harminc év múlva is érthető.

#doboz([Két takarító egy házban], [A Python és a Julia is maga takarítja a memóriáját, és nem ismerik egymás rendjét. A #kod("PythonCall") erre figyel, a kézzel írt #kod("@ccall") nem. Ha egy tömb mutatóját odaadod egy könyvtárnak, amely #emph[később] is használja, tarts meg rá egy hivatkozást Juliában is. Különben a takarító elviszi alóla, és a hiba akkor jelentkezik, amikor már senki sem gondol rá.])

#place.flush()
#biz((("27.1", [A #kod("@ccall") néhány nanomásodperc, és nem ellenőrzi a típusokat.]), ("27.2", [A C-ben és a Juliában írt mozgóátlag sebessége ezen a gépen egy százalékon belül egyezett.]), ("27.3", [A #kod("PythonCall") másolás nélkül osztja meg a tömböket a NumPy csomaggal.]),), (("27.4", [Meglévő Python-programban a legjobb belépő a #kod("juliacall") és egyetlen lassú függvény kicserélése.]),), (("27.5", [Meddig maradnak egyszerre jók a két nyelv tömbjei? A szabad szálú Python és a Julia szálai együtt még új terület, én nem próbáltam.]),))

#place.flush()
#fejezet(28, "Önálló program", [Mit adsz oda annak, akinek nincs Juliája? A teljes rendszerrel együtt kétszáz megabájtnál többet. Ha a program elég világos, negyvenet, és abból is csak három a tiéd.], c: ejkek)
A Julia-program futás közben is fordíthat. Ezért nehéz becsomagolni: elvben vele kell vinni a teljes fordítót és az egész alaprendszert, hátha kell. Az alaprendszer gépi kódja a gépemen 182 megabájt. Egy köszönő programhoz ez túlzás.

#tabla([Négy módja annak, hogy a programod máshoz jusson], ([mit adsz], [mi kell a másik géphez], [mikor jó],), (([forráskód és #kod("Manifest.toml")], [Julia, és az első indulás ideje], [kutatótárs, saját kiszolgáló],), ([csomagként feltett parancs, #kod("] app add")], [Julia], [más Julia-felhasználók],), ([#kod("Package", "Compiler.", "jl"), teljes rendszerrel], [semmi], [bármilyen program, ha a méret nem számít],), ([#kod("juliac"), nyesve], [semmi], [kis eszköz, könyvtár, gyakori indítás],),), (44.49, 37.03, 44.49,), egyben: true)

== A nyesés

A negyedik út új. A fordító a belépési ponttól indul, végigköveti, melyik függvény melyiket hívja, és csak azt tartja meg, ami #emph[bizonyíthatóan] elérhető. A nyesés az 1.12-⁠es kiadással érkezett, még kísérleti jelzővel, az eszköze a #kod("JuliaC") csomag~#hiv(32).

#kodlap([A legkisebb program.], [A #kod("Core.stdout") nem elírás, mindjárt kiderül, miért kell.], "onallo/koszon.jl", false, ((0, (("c", "# A legkisebb önálló program. Fordítás: juliac --output-exe koszon --trim=safe --bundle ki koszon.jl"), )), (0, (("k", "function "), ("", "("), ("a", "@main"), ("", ")(args)"), )), (4, (("", "    név = isempty(args) ? "), ("s", "\"világ\" "), ("", ": args["), ("n", "1"), ("", "]"), )), (4, (("", "    println(Core."), ("t", "stdout"), ("", ", "), ("s", "\"Szia, \""), ("", ", név, "), ("s", "\"!\""), ("", ")"), )), (4, (("k", "    return "), ("n", "0"), )), (0, (("k", "end"), )),))

#kodlap([Fordítás, csomagolással együtt.], [A #kod("--bundle") a szükséges könyvtárakat a program mellé teszi.], "", true, ((0, (("k", "$ "), ("", "juliac --output-exe koszon --trim=safe --bundle ki koszon.jl"), )), (0, (("k", "$ "), ("", "ki/bin/koszon mohó"), )),))

A program 1,3 megabájt, a fordítás nyolc másodperc, az indulás 23 ezredmásodperc. Ebből semmi sem fordítás, a kód már gépi.

== Ami nem fér át

A nyesés ára, hogy #emph[minden] hívásnak előre eldőlhetőnek kell lennie. Ha a fordító nem tudja a típust, nem tudja, mit tartson meg, és inkább megáll.

#kodlap([Egy vegyes lista kiírása.], [A fordító a forrássort is megmutatja.], "", false, ((0, (("", "Error #1: unresolved call from statement println("), )), (2, (("", "  Core.CoreSTDOUT()::Core.CoreSTDOUT,"), )), (2, (("", "  :(φ (%35 => %30, %73 => %67))::Any"), )), (0, (("", ")::Any"), )), (0, ()), (0, (("", "Stacktrace:"), )), (1, (("", " [1] main(args::Vector{String})"), )), (3, (("", "   @ Main dinamikus.jl:4"), )), (0, ()), (0, (("", "Trim verify finished with 2 errors, 0 warnings."), )),))

Ez az üzenet a 17. fejezet folytatása. Ott a típus elvesztése lassúság volt, itt fordítási hiba. Aki eddig odafigyelt a típusokra, annak a programja jó eséllyel átmegy.

Kipróbáltam a Homero parancsát. Hat hibát kapott, és mind a hat ugyanaz volt: #kod("println(stderr, …)"). A #kod("stdout") és a #kod("stderr") ugyanis #emph[változó], bárki átirányíthatja, ezért a fordító csak annyit tud róla, hogy valamilyen #kod("IO"). Az olvasás, a dátumok, a középérték, a szövegformázás mind rendben volt.

A javítás nem a nyesés kedvéért jó. A parancs mostantól paraméterként kapja, hová írjon és miből dolgozzon.

#kodlap([A függvény semmit sem vesz elő magától.], [Teszteléskor egy #kod("IOBuffer") a kimenet, az önálló programban a #kod("Core.stdout").], "Homero/src/parancs.jl", false, ((0, (("s", "\"Egy nap hőmérséklete és eltérése a sokévi átlagtól, egy sorban.\""), )), (0, (("", "sor(s, d, n) = string(d, "), ("s", "\"  \""), ("", ", s[d], "), ("s", "\"  \""), ("", ", "), ("a", "@sprintf"), ("", "("), ("s", "\"%+.1f\""), ("", ", elteres(s, d, n).k), "), ("s", "\" fok az 1991–2020-as átlaghoz képest\""), ("", ")"), )), (0, ()), (0, (("s", "\"A parancs maga. A választ a `ki`, a panaszt a `baj` csatornára írja, és a kilépési kódot adja vissza.\""), )), (0, (("k", "function "), ("", "futtat(ki::"), ("t", "IO"), ("", ", baj::"), ("t", "IO"), ("", ", args, s)"), )), (4, (("", "    d = length(args) == "), ("n", "1 "), ("", "? tryparse(Date, args["), ("n", "1"), ("", "]) : "), ("t", "nothing"), )), (4, (("k", "    if "), ("", "d === "), ("t", "nothing"), )), (8, (("", "        println(baj, "), ("s", "\"használat: homero ÉÉÉÉ-HH-NN\""), ("", ")"), )), (8, (("k", "        return "), ("n", "2"), )), (4, (("k", "    elseif "), ("", "d ∉ napok(s)"), )), (8, (("", "        println(baj, "), ("s", "\"erről a napról nincs adat; az első \""), ("", ", first(napok(s)), "), ("s", "\", az utolsó \""), ("", ", last(napok(s)))"), )), (8, (("k", "        return "), ("n", "1"), )), (4, (("k", "    end"), )), (4, (("", "    println(ki, sor(s, d, normal(s, "), ("n", "1991"), ("", ":"), ("n", "2020"), ("", ")))"), )), (4, (("k", "    return "), ("n", "0"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "("), ("a", "@main"), ("", ")(args) = futtat("), ("t", "stdout"), ("", ", "), ("t", "stderr"), ("", ", args, budapest())"), )),))

#kodlap([Az önálló változat.], [A táblázat fordításkor beolvasódik, és a program része lesz, ezért nem kell mellé adatfájl.], "onallo/homero.jl", false, ((0, (("k", "const "), ("", "TÁBLA = read(joinpath("), ("a", "@__DIR__"), ("", ", "), ("s", "\"..\""), ("", ", "), ("s", "\"adat\""), ("", ", "), ("s", "\"t_h_Budapest_18702025.csv\""), ("", "))"), )), (0, ()), (0, (("", "("), ("a", "@main"), ("", ")(args) = Homero.futtat(Core."), ("t", "stdout"), ("", ", Core."), ("t", "stderr"), ("", ", args, olvas("), ("t", "IOBuffer"), ("", "(TÁBLA)))"), )),))

#tabla([Ugyanaz a parancs, nálam mérve], ([változat], [méret], [indulás és válasz],), (([Juliával, előkészített csomaggal], [Julia telepítve], [161 ms],), ([nyesett program, benne a táblázattal], [2,9 MB, csomagolva 42 MB], [33 ms],),), (54.09, 40.40, 31.51,), egyben: true)

A 42 megabájtból 39 a kísérő könyvtár: a Julia futtatója, a nagy számok könyvtára, a szövegkereső, és egymaga 22 megabájt a lineáris algebra. Az utóbbira a parancsnak nincs szüksége, a csomagoló mégis hozza, mert a rendszer része. Itt van még mit faragni.

== Könyvtár másoknak

Az előző fejezet hídja a másik irányban is járható. A #kod("Base.@ccallable") jellel ellátott függvény kívülről közönséges C-függvény.

#kodlap([A mozgóátlag harmadszor, most C-felülettel.], [A #kod("unsafe_wrap") a kapott mutatóra Julia-tömböt húz, másolás nélkül.], "onallo/mozgo.jl", false, ((0, (("", "Base."), ("a", "@ccallable "), ("k", "function "), ("", "mozgoatlag(be::"), ("t", "Ptr"), ("", "{"), ("t", "Cdouble"), ("", "}, ki::"), ("t", "Ptr"), ("", "{"), ("t", "Cdouble"), ("", "}, n::"), ("t", "Csize_t"), ("", ", w::"), ("t", "Csize_t"), ("", ")::"), ("t", "Cvoid"), )), (4, (("", "    x, y = unsafe_wrap("), ("t", "Array"), ("", ", be, n), unsafe_wrap("), ("t", "Array"), ("", ", ki, n)"), )), (4, (("", "    s = "), ("n", "0.0"), )), (4, (("k", "    for "), ("", "i "), ("k", "in "), ("", "eachindex(x, y)"), )), (8, (("", "        s += x[i]"), )), (8, (("", "        i > w && (s -= x[i - w])"), )), (8, (("", "        y[i] = s / min(i, w)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("t", "nothing"), )), (0, (("k", "end"), )),))

#kodlap([Python, a szabványos #kod("ctypes") modullal.], [Nem tudja, hogy a könyvtár Juliában készült.], "onallo/hivas.py", false, ((0, (("", "konyvtar = ctypes.CDLL(sys.argv["), ("n", "1"), ("", "])"), )), (0, (("", "Tomb = ctypes.c_double * "), ("n", "5"), )), (0, (("", "be, ki = Tomb("), ("n", "1"), ("", ", "), ("n", "2"), ("", ", "), ("n", "3"), ("", ", "), ("n", "4"), ("", ", "), ("n", "5"), ("", "), Tomb()"), )), (0, (("", "konyvtar.mozgoatlag(be, ki, ctypes.c_size_t("), ("n", "5"), ("", "), ctypes.c_size_t("), ("n", "3"), ("", "))"), )), (0, (("t", "print"), ("", "("), ("t", "list"), ("", "(ki))"), )),))

#kodlap([A válasz.], none, "", false, ((0, (("", "[1.0, 1.5, 2.0, 3.0, 4.0]"), )),))

Így egy Juliában kidolgozott számítás belekerülhet egy régi C++-programba vagy egy Python-csomagba, és a másik oldalon senkinek nem kell új nyelvet tanulnia.

#doboz([Mielőtt odaadod], [Három dolgot nézz meg. #emph[Fut-⁠e tiszta gépen]: próbáld ki olyanon, ahol nincs Julia, mert a sajátodon a hiányzó könyvtárat is megtalálja. #emph[Milyen processzorra készült]: a #kod("native") beállítás a te gépedhez szabja, az általános lassabb, de máshol is elindul. #emph[Mit adsz tovább]: a csomagban mások munkája is benne van. A nagy számok könyvtára, a GMP és az MPFR például LGPL engedélyű, a feltételeit neked is tartanod kell.~#hiv(30)])

#place.flush()
#biz((("28.1", [A nyesett program 1,3 MB és 23 ezredmásodperc alatt indul.]), ("28.2", [A teljes parancs a táblázattal 2,9 MB, 33 ezredmásodperc.]), ("28.3", [A kísérő könyvtárak hozzáadnak 40–50 MB-ot.]), ("28.4", [Ahol a típus nem dönthető el, a fordítás hibával megáll.]),), (("28.5", [Kis, világos típusú eszközökre a nyesés már használható.]), ("28.6", [Grafikonrajzoló vagy bővíthető programra egyelőre a teljes csomagolás való.]),), (("28.7", [Meddig marad kísérleti? Az 1.14-⁠es kiadásban a kapcsoló a Julia parancssorából a külön csomagba költözik, ez a rendeződés jele, de ígéret nincs.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hatodik rész], [A munka], 6, turkiz, ((29, [Táblázat és ábra]), (30, [Egyenletek]), (31, [Esély és tanulás]), (32, [Ki használja, és mire]),))

#fejezet(29, "Táblázat és ábra", [A legtöbb adat nem mátrix, hanem tábla: dátum, szám, szöveg, és néhol semmi. A Julia előnye itt nem a sebesség, hanem az, hogy a tábla és a számolás ugyanabban a nyelvben marad.], c: turkiz)
Eddig egy várossal dolgoztunk, egy saját típussal. Most négy lesz, és kérdezni akarok tőlük. Ez a #kod("DataFrames") és a #kod("CSV") csomag dolga~#hiv(10).

== Beolvasás

#kodlap([Négy fájl, négy tábla, egymás alá téve.], [A #kod(".=") új oszlopot hoz létre, és minden sorába ugyanazt írja.], "adatok/varosok.jl", false, ((0, (("k", "function "), ("", "beolvas(város)"), )), (4, (("", "    név = Unicode.normalize(város; stripmark = "), ("t", "true"), ("", ")    "), ("c", "# a fájlnévben nincs ékezet"), )), (4, (("", "    ut = joinpath("), ("a", "@__DIR__"), ("", ", "), ("s", "\"..\""), ("", ", "), ("s", "\"adat\""), ("", ", "), ("s", "\"t_h_$"), ("", "(név)"), ("s", "_18702025.csv\""), ("", ")"), )), (4, (("", "    t = CSV.read("), )), (8, (("", "        ut, DataFrame; delim = "), ("s", "';'"), ("", ", header = ["), ("s", "\"nap\""), ("", ", "), ("s", "\"fok\""), ("", ", "), ("s", "\"vége\""), ("", "], skipto = "), ("n", "2"), ("", ", select = ["), ("n", "1"), ("", ", "), ("n", "2"), ("", "],"), )), (8, (("", "        types = "), ("t", "Dict"), ("", "("), ("s", ":nap "), ("", "=> Date), dateformat = "), ("s", "\"yyyymmdd\""), ("", ", stripwhitespace = "), ("t", "true"), )), (4, (("", "    )"), )), (4, (("", "    t.város .= város"), )), (4, (("k", "    return "), ("", "t"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "napok = reduce(vcat, beolvas.(["), ("s", "\"Budapest\""), ("", ", "), ("s", "\"Szeged\""), ("", ", "), ("s", "\"Sopron\""), ("", ", "), ("s", "\"Nyíregyháza\""), ("", "]))"), )),))

A #kod("CSV.read") magától is kitalálja a típusokat, itt mégis megmondtam: az első oszlop dátum, és ilyen alakú. Különben a #kod("18700101") egész szám lenne, és senki sem szólna, hogy a különbségük nem napokat jelent.

#kodlap([A négy tábla együtt.], [Az oszlopfej alatt a típus áll, érdemes először azt nézni.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"adatok/varosok.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "first(napok, "), ("n", "3"), ("", ")"), )), (0, (("", "3×4 DataFrame"), )), (1, (("", " Row │ nap         fok      város     év"), )), (5, (("", "     │ Date        Float64  String    Int64"), )), (0, (("", "─────┼──────────────────────────────────────"), )), (3, (("", "   1 │ 1870-01-01      2.4  Budapest   1870"), )), (3, (("", "   2 │ 1870-01-02      1.8  Budapest   1870"), )), (3, (("", "   3 │ 1870-01-03      3.4  Budapest   1870"), )), (0, ()), (0, (("p", "julia> "), ("", "size(napok)"), )), (0, (("", "(227912, 4)"), )),), repl: true)

== Szétoszt, kiszámol, összerak

A táblázatos munka fele ugyanaz a mozdulat. Szétosztom a sorokat csoportokra, mindegyikre kiszámolok valamit, és az eredményekből új táblát rakok.

#kodlap([Városonként és évenként egy sor.], [A nyilakat így olvasd: #emph[ebből az oszlopból], #emph[ezzel a függvénnyel], #emph[ezen a néven].], "adatok/varosok.jl", false, ((0, (("", "napok.év = year.(napok.nap)"), )), (0, (("", "évek = combine("), )), (4, (("", "    groupby(napok, ["), ("s", ":város"), ("", ", "), ("s", ":év"), ("", "]),"), )), (4, (("s", "    :fok "), ("", "=> mean => "), ("s", ":közép"), ("", ","), )), (4, (("s", "    :fok "), ("", "=> (x -> count(>=("), ("n", "25"), ("", "), x)) => "), ("s", ":meleg"), )), (0, (("", ")"), )),))

A második nyíl névtelen függvénye azokat a napokat számolja, amikor a napi középérték elérte a 25 fokot. Ez a hőségriasztás első fokozatának küszöbe. A függvény az #emph[egész] oszlopot kapja, nem soronként egy számot. Ha soronként kell, a #kod("ByRow") jel mondja meg. Ezt eleinte mindenki elrontja.

#kodlap([Harminc év a másik harminc ellen: mennyit nőtt az átlag, és hány 25 fokos nap jut egy évre.], none, "", false, ((0, (("p", "julia> "), ("", "korszak(t, k) = t["), ("k", "in"), ("", ".(t.év, "), ("t", "Ref"), ("", "(k)), :];"), )), (0, ()), (0, (("p", "julia> "), ("", "combine(groupby(évek, "), ("s", ":város"), ("", ")) "), ("k", "do "), ("", "g"), )), (7, (("", "       "), ("", "    régi, új = korszak(g, "), ("n", "1961"), ("", ":"), ("n", "1990"), ("", "), korszak(g, "), ("n", "1991"), ("", ":"), ("n", "2020"), ("", ")"), )), (7, (("", "       "), ("", "    (növekedés = mean(új.közép) - mean(régi.közép),"), )), (7, (("", "       "), ("", "     régen = mean(régi.meleg), most = mean(új.meleg))"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "4×4 DataFrame"), )), (1, (("", " Row │ város        növekedés  régen     most"), )), (5, (("", "     │ String       Float64    Float64   Float64"), )), (0, (("", "─────┼───────────────────────────────────────────"), )), (3, (("", "   1 │ Budapest      0.944064  12.3667   24.5667"), )), (3, (("", "   2 │ Szeged        0.824279   8.26667  18.8333"), )), (3, (("", "   3 │ Sopron        1.07791    3.33333  11.1667"), )), (3, (("", "   4 │ Nyíregyháza   0.791363   3.93333  11.0667"), )),), repl: true)

A #kod("do") blokk az előző nyilak bővebb változata. A csoportot kis táblaként kapja meg, és bármit visszaadhat, aminek a mezői nevet viselnek.

A legnagyobbat Sopron melegedett, és ott a 25 fokos napok száma több mint háromszorosára nőtt. Budapesten megduplázódott. A négy sort egy pillantás alatt olvasom, a mögöttük álló 227 912 sort soha nem látom.

== Ami hiányzik

Ezek a sorok hiánytalanok, mert a meteorológusok kipótolták. A te adatod nem lesz ilyen. A Julia a hiányt külön értékkel jelöli, a neve #kod("missing"), és #emph[ragadós].

#kodlap([A hiányzó szám nem nulla, és nem is egyenlő semmivel, még önmagával sem.], none, "", false, ((0, (("p", "julia> "), ("", "x = ["), ("n", "12.5"), ("", ", "), ("t", "missing"), ("", ", "), ("n", "14.1"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "sum(x)"), )), (0, (("", "missing"), )), (0, ()), (0, (("p", "julia> "), ("t", "missing "), ("", "== "), ("t", "missing"), )), (0, (("", "missing"), )), (0, ()), (0, (("p", "julia> "), ("", "sum(skipmissing(x))"), )), (0, (("", "26.6"), )), (0, ()), (0, (("p", "julia> "), ("", "coalesce.(x, "), ("n", "0.0"), ("", ")"), )), (0, (("", "3-element Vector{Float64}:"), )), (1, (("", " 12.5"), )), (2, (("", "  0.0"), )), (1, (("", " 14.1"), )),), repl: true)

Elsőre bosszantó, hogy egyetlen lyuk az egész összeget elrontja. Utólag hálás leszel érte. A csendes átugrás az, ami rossz átlagokat szül, itt #emph[neked] kell kimondanod: hagyja ki, vagy legyen nulla. A #kod("NaN") más. Az egy elrontott számolás eredménye, a #kod("missing") pedig egy soha el nem végzett mérésé.

== Amit a tábla nem tud magáról

A #kod("DataFrame") típusában nem szerepel, milyen oszlopai vannak. Így lehet futás közben hozzátenni és elvenni. A fordító viszont emiatt nem lát bele, és a soronkénti ciklus lassú lesz.

#kodlap([Ugyanaz az összeg.], [A második függvény nem a táblát kapja, hanem az oszlopot.], "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "táblán(t)"), )), (7, (("", "       "), ("", "    s = "), ("n", "0.0"), )), (7, (("", "       "), ("k", "    for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":nrow(t)"), )), (7, (("", "       "), ("", "        s += t.fok[i]"), )), (7, (("", "       "), ("k", "    end"), )), (7, (("", "       "), ("k", "    return "), ("", "s"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "oszlopon(x) = foldl(+, x);"), )), (0, ()), (0, (("p", "julia> "), ("", "táblán(napok) ≈ oszlopon(napok.fok)"), )), (0, (("", "true"), )),), repl: true)

A táblás változat 10,4 ezredmásodperc és tizenegy megabájt szemét. Az oszlopos 0,2 ezredmásodperc, szemét nélkül. Ötvenszeres a különbség. A 17. fejezet szabálya itt is működik: a táblát bontsd ki a határon, és a számolást végezze egy függvény, amely már sima tömböt lát. A #kod("combine") pontosan ezt teszi helyetted.

== Ábra

A rajzoláshoz nincs beépített eszköz. A két nagy csomag közül a #kod("Plots") a rövidebb út, a #kod("Makie") az igényesebb~#hiv(13, 15).

#kodlap([Négy vonal, a végükön a nevük.], [Jelmagyarázat nem kell, ha a név ott áll, ahol a vonal véget ér.], "adatok/abra.jl", false, ((0, (("", "simít(x; w = "), ("n", "10"), ("", ") = [mean("), ("a", "@view "), ("", "x[(i - w + "), ("n", "1"), ("", "):i]) "), ("k", "for "), ("", "i "), ("k", "in "), ("", "w:length(x)]"), )), (0, ()), (0, (("", "ábra = plot(; ylabel = "), ("s", "\"tízéves átlag, °C\""), ("", ", guidefontsize = "), ("n", "9"), ("", ", legend = "), ("t", "false"), ("", ", xlims = ("), ("n", "1879"), ("", ", "), ("n", "2054"), ("", "), xticks = "), ("n", "1880"), ("", ":"), ("n", "20"), ("", ":"), ("n", "2020"), ("", ")"), )), (0, (("", "színek = ["), ("s", "\"#941a45\""), ("", ", "), ("s", "\"#e0a62f\""), ("", ", "), ("s", "\"#2f9468\""), ("", ", "), ("s", "\"#3a5db0\""), ("", "]"), )), (0, (("k", "for "), ("", "(g, szín) "), ("k", "in "), ("", "zip(groupby(évek, "), ("s", ":város"), ("", "), színek)"), )), (4, (("", "    y = simít(g.közép)"), )), (4, (("", "    plot!(ábra, g.év["), ("n", "10"), ("", ":"), ("k", "end"), ("", "], y; color = szín, linewidth = "), ("n", "2"), ("", ")"), )), (4, (("", "    annotate!(ábra, "), ("n", "2027"), ("", ", y["), ("k", "end"), ("", "], text(g.város["), ("n", "1"), ("", "], "), ("n", "8"), ("", ", "), ("s", ":left"), ("", "))"), )), (0, (("k", "end"), )), (0, (("", "savefig(ábra, "), ("s", "\"varosok.svg\""), ("", ")"), )),))

#kep("/02_ILLUSZTRACIOK/varosok.svg", 126.0mm, "29.1", [A kód eredménye, utólagos javítás nélkül. A tízéves átlag elrejti a zajos éveket, és láthatóvá teszi, hogy a négy város együtt mozog. Az ötvenes évek eleji púp mind a négyen ott van. Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.])

#tabla([Melyik rajzoló?], ([csomag], [mire],), (([#kod("UnicodePlots")], [ábra a terminálban, betűkből; távoli gépen, gyors pillantásra],), ([#kod("Plots")], [egy felület több rajzoló motorra; a legtöbb példa ezzel készül],), ([#kod("CairoMakie")], [nyomdai minőség, minden részlet állítható; SVG, PDF],), ([#kod("GLMakie"), #kod("WGLMakie")], [forgatható, élő ábra ablakban és böngészőben],), ([#kod("Algebra", "Of", "Graphics")], [ábra táblázatból, az R #kod("ggplot2") gondolkodásával],),), (37.69, 88.31,), egyben: true)

Az első ábrára várni kell. Nálam a #kod("Plots") legelső betöltése egy külső lemezről 27 másodperc volt, a következők egy másodperc körül. Ezért érdemes a rajzolást egy nyitva tartott munkamenetben végezni, és nem minden módosításnál újraindítani a Juliát.

#place.flush()
#biz((("29.1", [A 25 fokos napok évi átlaga Budapesten 12,4-⁠ről 24,6-⁠ra, Sopronban 3,3-⁠ról 11,2-⁠re nőtt a két harmincéves időszak között.]), ("29.2", [A tábla soronkénti bejárása ötvenszer lassabb, mint az oszlopé.]),), (("29.3", [A legtöbb feladathoz a #kod("Plots") elég.]), ("29.4", [Folyóiratba, plakátra a #kod("Makie") megéri a hosszabb tanulást.]),), (("29.5", [Mennyi ebből a város növekedése, és mennyi az éghajlat? A budapesti mérőhely körül száz év alatt sok minden beépült. Ezt a sorok magukban nem döntik el.]),))

#place.flush()
#fejezet(30, "Egyenletek", [A pályaudvaron két kérdés van: mekkora fék kell, és hány vágány. Az egyik differenciálegyenlet, a másik válogatás. Mindkettőt húsz sorból megoldjuk, és mindkettő becsap, ha nem figyelünk.], c: turkiz)
A kocsi a dombtetőről indul, a lejtő gyorsítja, az ellenállás lassítja. A végén már ott áll egy szerelvény, és finoman kell nekiérni, mondjuk másfél méter másodpercenként, sétatempóban. Közben egy #emph[vágányfék] foghatja a kerekét.

== Egyenletből program

Nem azt kérdezem, hol jár a kocsi tíz másodperc múlva, hanem azt, hogy #emph[melyik méteren mekkora a sebessége]. Így a sebesség négyzete lesz az ismeretlen, és méterenként annyit változik, amennyi a lejtés és a veszteségek különbsége.

#kodlap([A fizika.], [A #kod("p") egy névvel ellátott csomag, abban utaznak a beállítások.], "egyenletek/fek.jl", false, ((0, (("k", "const "), ("", "g = "), ("n", "9.81"), )), (0, (("", "esés(x) = x < "), ("n", "30 "), ("", "? "), ("n", "0.045 "), ("", ": x < "), ("n", "130 "), ("", "? "), ("n", "0.012 "), ("", ": "), ("n", "0.001       "), ("c", "# a pálya esése, méter méterenként"), )), (0, ()), (0, (("s", "\"\"\""), )), (0, (("s", "A sebesség négyzetének változása méterenként. `μ`: gördülési, `c`: légellenállás,"), )), (0, (("s", "`b`: fékezés m/s² egységben, az `e` méternél kezdődő 25 méteren."), )), (0, (("s", "\"\"\""), )), (0, (("", "változás(w, p, x) = "), ("n", "2 "), ("", "* (g * (esés(x) - p.μ) - p.b * (p.e <= x < p.e + "), ("n", "25"), ("", ") - p.c * w)"), )),))

#kodlap([A megoldó megkapja az egyenletet, a kezdőértéket, a szakaszt és a tűrést.], [A #kod("tstops") azokat a helyeket sorolja, ahol a pálya megtörik.], "egyenletek/fek.jl", false, ((0, (("s", "\"A sebesség négyzete az út mentén, 1,4 m/s kezdősebességgel.\""), )), (0, (("k", "function "), ("", "gurul(b; μ = "), ("n", "0.003"), ("", ", c = "), ("n", "2.0e-4"), ("", ", e = "), ("n", "40"), ("", ", tol = "), ("n", "1.0e-9"), ("", ")"), )), (4, (("", "    f = ODEProblem(változás, "), ("n", "1.4"), ("", "^"), ("n", "2 "), ("", "+ zero(b), ("), ("n", "0.0"), ("", ", "), ("n", "400.0"), ("", "), (; μ, c, b, e))"), )), (4, (("k", "    return "), ("", "solve(f, Tsit5(); reltol = tol, abstol = tol, tstops = ["), ("n", "30"), ("", ", e, e + "), ("n", "25"), ("", ", "), ("n", "130"), ("", "])"), )), (0, (("k", "end"), )), (0, ()), (0, (("", "vég(b; kw...) = gurul(b; kw...).u["), ("k", "end"), ("", "]"), )),))

Az #kod("Ordinary", "Diff", "Eq") a Julia egyik zászlóshajója, módszerek hosszú sorával. A #kod("Tsit5") a jó kezdés~#hiv(44). A saját lépésközét maga választja: sima szakaszon nagyot lép, a kanyarban aprózza.

#kodlap([Fék nélkül.], [A kocsi 5,3 m\/s sebességgel érkezne.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"egyenletek/fek.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "sqrt(vég("), ("n", "0.0"), ("", "))"), )), (0, (("", "5.325211344071294"), )),), repl: true)

#kep("/03_KEPEK_RENDEREK/fotok/fektorony.jpg", 87.5mm, "30.1", [Irányítótorony Helsingborg rendező pályaudvarán, 1975-⁠ben. A kezelő innen fékezi a leguruló kocsikat.])

== Mennyit tévedett?

Szerencsénk van, mert ezt az egyenletet szakaszonként képlettel is meg lehet oldani. Összevetettem.

#tabla([Ugyanaz a kocsi, különböző beállításokkal. A pontos érték 5,325211], ([beállítás], [lépés], [eredmény, m\/s],), (([semmi, ahogy a csomag adja], [7], [5,657],), ([töréspontok, #kod("1e-3") tűrés], [28], [5,305],), ([töréspontok, #kod("1e-6") tűrés], [73], [5,325201],), ([töréspontok, #kod("1e-9") tűrés], [147], [5,325211344],),), (65.85, 20.18, 39.97,), egyben: true)

Az első sor hat százalékot téved, és #emph[nem szól]. A megoldó hét nagy lépéssel átugrotta a lejtő végét, mert nem tudta, hogy ott van. Nem a csomag hibája: sima függvényt várt, és töröttet kapott. Két szokást érdemes fölvenni. Mondd meg neki, hol törik a világ, és futtasd le szigorúbb tűréssel is. Ha a válasz elmozdul, az első nem volt válasz.

== Visszafelé

Most a fékre vagyok kíváncsi. Mekkora #kod("b") mellett lesz a végsebesség másfél? Ehhez tudni kell, mennyit változik az eredmény, ha a féken állítok egy kicsit, vagyis #emph[deriválni kell a megoldót].

A 12. fejezet duális számai erre valók. A #kod("ForwardDiff") ugyanazt a függvényt hívja, csak nem #kod("Float64"), hanem duális számot ad bele, és az végigmegy a megoldó minden lépésén. A megoldó szerzői nem készültek erre külön, a #kod("ForwardDiff") szerzői nem ismerik a pályaudvart.

#kodlap([Méter per másodperc a négyzeten, a fék egységére.], [A képlet szerint −43,51158272.], "", false, ((0, (("p", "julia> "), ("", "ForwardDiff.derivative(vég, "), ("n", "0.5"), ("", ")"), )), (0, (("", "-43.51158261938219"), )),), repl: true)

Nyolc jegyre egyezik. Erre már ráépül Newton módszere, háromszáz éve változatlanul.

#kodlap([Tíz sor, és nem tudja, hogy az #kod("f") mögött egy differenciálegyenlet áll.], none, "egyenletek/fek.jl", false, ((0, (("s", "\"Newton módszere: ahol az érintő metszi a nullát, onnan folytatja.\""), )), (0, (("k", "function "), ("", "gyök(f, x; tűrés = "), ("n", "1.0e-6"), ("", ")"), )), (4, (("k", "    for "), ("", "lépés "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "50"), )), (8, (("", "        d = f(x) / ForwardDiff.derivative(f, x)"), )), (8, (("", "        x -= d"), )), (8, (("", "        abs(d) < tűrés && "), ("k", "return "), ("", "(; x, lépés)"), )), (4, (("k", "    end"), )), (4, (("", "    error("), ("s", "\"ötven lépés után sincs meg\""), ("", ")"), )), (0, (("k", "end"), )),))

#kodlap([Az átlagos kocsihoz 0,6 m\/s² fékezés kell.], [Két lépésből megvan.], "", false, ((0, (("p", "julia> "), ("", "r = gyök(b -> vég(b) - "), ("n", "1.5"), ("", "^"), ("n", "2"), ("", ", "), ("n", "0.0"), ("", ")"), )), (0, (("", "(x = 0.6000212876130501, lépés = 2)"), )), (0, ()), (0, (("p", "julia> "), ("", "sqrt(vég(r.x))"), )), (0, (("", "1.5000000022815527"), )),), repl: true)

== A képlet, ami nem állt meg

A könnyen futó kocsi ellenállása harmadakkora. Neki erősebb fék kell.

#kodlap([Itt valami nincs rendben.], none, "", false, ((0, (("p", "julia> "), ("", "r = gyök(b -> vég(b; μ = "), ("n", "0.001"), ("", ") - "), ("n", "1.5"), ("", "^"), ("n", "2"), ("", ", "), ("n", "0.0"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "r.x"), )), (0, (("", "0.9333737732125429"), )), (0, ()), (0, (("p", "julia> "), ("", "minimum(gurul(r.x; μ = "), ("n", "0.001"), ("", ").u)"), )), (0, (("", "-11.63962489580627"), )),), repl: true)

A módszer adott egy számot, a végsebesség is másfél. De a sebesség #emph[négyzete] útközben majdnem mínusz tizenkettő volt. Ilyen nincs. A kocsi a fékben megállt, az egyenlet viszont nem tudja, mi az a megállás, és számolt tovább ott, ahol a valóság véget ért.

A javítás nem a programban van, hanem a pályán. A fék rossz helyen áll. Utána még lejtő jön, és a kocsi újra felgyorsul, tehát túlságosan le kellene lassítani. Ha a féket a lejtő aljára, a 250. méterhez teszem, mind a hat kocsitípusra van megoldás.

#kep("/02_ILLUSZTRACIOK/fek.svg", 126.0mm, "30.2", [Három kocsi sebessége a dombtetőtől a szerelvényig. Vékony vonal: fék nélkül. Vastag vonal: a 250 és 275 méter között álló, kocsinként beállított fékkel.])

#tabla([A fék a 250. méternél; mekkora fékezés kell, hogy 1,5 m\/s legyen a vége], ([ellenállás, ezrelék], [érkezés fék nélkül, m\/s], [kellő fékezés, m\/s²],), (([1], [6,55], [0,858],), ([2], [5,97], [0,705],), ([3], [5,33], [0,552],), ([4], [4,59], [0,398],), ([5], [3,72], [0,245],), ([6], [2,57], [0,092],),), (40.03, 45.94, 40.03,), egyben: true)

Egy valódi pályaudvaron pontosan ez a gép dolga: megméri a guruló kocsit, megbecsüli az ellenállását, és beállítja a féket. Nálam egy ilyen számítás harmad ezredmásodperc.

== Válogatás

A másik kérdésben nincs mozgás. Tizenegy kocsicsoport érkezett, egyik sem vágható ketté, a vágányok 650 méteresek. Hány vágány kell? Az első ötlet a #emph[mohó] módszer: mindenkit oda, ahová még befér.

#kep("/03_KEPEK_RENDEREK/fotok/ferencvaros.jpg", 126mm, "30.3", [Ferencváros rendező pályaudvara 1983-⁠ban, elöl egy M62-⁠es mozdony. A vágányok száma itt nem elméleti kérdés.], vag: 76.7mm)

#kodlap([Gyors, egyszerű, és sosem néz vissza.], none, "egyenletek/valogatas.jl", false, ((0, (("s", "\"Mohó módszer: minden csoport az első olyan vágányra megy, ahová még befér.\""), )), (0, (("k", "function "), ("", "mohó(hossz, hely)"), )), (4, (("", "    vágány, szabad = "), ("t", "Int"), ("", "[], "), ("t", "Int"), ("", "[]"), )), (4, (("k", "    for "), ("", "h "), ("k", "in "), ("", "hossz"), )), (8, (("", "        j = findfirst(>=(h), szabad)"), )), (8, (("k", "        if "), ("", "j === "), ("t", "nothing"), )), (12, (("", "            push!(szabad, hely)"), )), (12, (("", "            j = length(szabad)"), )), (8, (("k", "        end"), )), (8, (("", "        szabad[j] -= h"), )), (8, (("", "        push!(vágány, j)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "vágány"), )), (0, (("k", "end"), )),))

A másik út az, hogy leírom, mit szeretnék, és a keresést egy megoldóra bízom. A #kod("JuMP") csomag makrói a matematikai jelölést olvassák, a #kod("HiGHS") dolgozik alatta~#hiv(38).

#kodlap([Nincs benne szó arról, #emph[hogyan] keressen.], [Az #kod("x") és az #kod("y") nulla vagy egy, a többi feltétel.], "egyenletek/valogatas.jl", false, ((0, (("k", "function "), ("", "legkevesebb(hossz, hely; k = maximum(mohó(hossz, hely)))"), )), (4, (("", "    m = Model(HiGHS.Optimizer)"), )), (4, (("", "    set_silent(m)"), )), (4, (("", "    n = length(hossz)"), )), (4, (("a", "    @variable"), ("", "(m, x["), ("n", "1"), ("", ":n, "), ("n", "1"), ("", ":k], Bin)                 "), ("c", "# az i-edik csoport a j-edik vágányon áll"), )), (4, (("a", "    @variable"), ("", "(m, y["), ("n", "1"), ("", ":k], Bin)                      "), ("c", "# kell-e a j-edik vágány"), )), (4, (("a", "    @constraint"), ("", "(m, [i "), ("k", "in "), ("n", "1"), ("", ":n], sum(x[i, :]) == "), ("n", "1"), ("", ")"), )), (4, (("a", "    @constraint"), ("", "(m, [j "), ("k", "in "), ("n", "1"), ("", ":k], sum(hossz .* x[:, j]) <= hely * y[j])"), )), (4, (("a", "    @objective"), ("", "(m, Min, sum(y))"), )), (4, (("", "    optimize!(m)"), )), (4, (("", "    assert_is_solved_and_feasible(m)"), )), (4, (("k", "    return "), ("", "[findfirst(j -> value(x[i, j]) > "), ("n", "0.5"), ("", ", "), ("n", "1"), ("", ":k) "), ("k", "for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":n]"), )), (0, (("k", "end"), )),))

#kodlap([A mohó módszernek öt vágány kell, a legjobb megoldásnak négy.], [Akkor is, ha a leghosszabbal kezdem.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"egyenletek/valogatas.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "hossz = ["), ("n", "240"), ("", ", "), ("n", "380"), ("", ", "), ("n", "370"), ("", ", "), ("n", "200"), ("", ", "), ("n", "300"), ("", ", "), ("n", "300"), ("", ", "), ("n", "200"), ("", ", "), ("n", "150"), ("", ", "), ("n", "140"), ("", ", "), ("n", "140"), ("", ", "), ("n", "140"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "maximum(mohó(hossz, "), ("n", "650"), ("", ")), maximum(mohó(sort(hossz; rev="), ("t", "true"), ("", "), "), ("n", "650"), ("", "))"), )), (0, (("", "(5, 5)"), )), (0, ()), (0, (("p", "julia> "), ("", "length(unique(legkevesebb(hossz, "), ("n", "650"), ("", ")))"), )), (0, (("", "4"), )),), repl: true)

A pontos megoldás itt három ezredmásodperc volt. Negyven csoportnál már tizenöt másodperc, nyolcvannál negyvenkettő, mert a lehetőségek száma elszabadul. A mohó módszer mindig azonnal kész. Ezért a gyakorlatban a kettő együtt jár: a mohó ad egy kezdést, a megoldó javít rajta, ameddig van idő.

#doboz([Mohó], [A könyv címe innen is érthető. A mohó módszer mindig a pillanatnyilag legjobbat választja, és sokszor ez elég. A Julia mindent #emph[egyszerre] akar: gyorsaságot, kényelmet, általánosságot. Hogy hol kellett mégis választania, arról szólt az eddigi harminc fejezet.])

#place.flush()
#biz((("30.1", [A differenciálegyenlet-megoldó alapbeállítással hat százalékot tévedett ezen a feladaton, a töréspontok megadásával és szigorúbb tűréssel hét jegyre pontos lett.]), ("30.2", [A megoldón át vett derivált nyolc jegyre egyezett a képlettel.]), ("30.3", [A mohó módszer öt vágányt használt, a legkevesebb négy.]),), (("30.4", [Törött jobb oldalú egyenletnél mindig add meg a töréspontokat.]), ("30.5", [Minden eredményt nézz meg legalább két tűréssel.]),), (("30.6", [A valódi gurulás szélfüggő, hőmérsékletfüggő, és a kocsi ellenállása guruláskor is változik. Ez a modell gondolkodni jó, fékezni nem.]),))

#place.flush()
#fejezet(31, "Esély és tanulás", [Egy nyelv, amelyben a saját ciklusod is gyors, jó hely a statisztikának. Itt nem a legnagyobb csomag a kérdés, hanem az, hogy a módszer elfér-⁠e a képernyőn.], c: turkiz)
== Mennyi az esélye?

A 21. fejezetben Budapest melegedésére száraz választ kaptunk: egy számot és egy sávot köré. Az emberek másképp kérdeznek. #emph[Mennyi az esélye, hogy tízévenként több mint fél fok?]

Ehhez le kell írnom, mennyire illik az adatokhoz egy-egy lehetséges egyenes. A függvény nagyobb számot ad, ha jobban.

#kodlap([A modell: egyenes és körülötte zaj.], [A három ismeretlen egyetlen kis vektorban érkezik, és a fejlécben rögtön szét is szedjük.], "tanulas/esely.jl", false, ((0, (("k", "const "), ("", "ÉV = "), ("n", "1981"), ("", ":"), ("n", "2025"), )), (0, (("k", "const "), ("", "T = [t.c "), ("k", "for "), ("", "(é, t) "), ("k", "in "), ("", "evi_kozep(budapest()) "), ("k", "if "), ("", "é "), ("k", "in "), ("", "ÉV]"), )), (0, ()), (0, (("s", "\"Mennyire illenek az adatokhoz a számok: `a` a közép, `b` az évtizedes emelkedés, `s` a szórás logaritmusa.\""), )), (0, (("k", "function "), ("", "logvalószínűség((a, b, s))"), )), (4, (("", "    q = sum((t - a - b * (é - "), ("n", "2003"), ("", ") / "), ("n", "10"), ("", ")^"), ("n", "2 "), ("k", "for "), ("", "(é, t) "), ("k", "in "), ("", "zip(ÉV, T))"), )), (4, (("k", "    return "), ("", "-length(T) * s - q / ("), ("n", "2 "), ("", "* exp("), ("n", "2"), ("", "s))"), )), (0, (("k", "end"), )),))

Azután be kell járni a lehetőségek terét úgy, hogy a valószínűbb helyeken több időt töltsünk. A módszer 1953-⁠ból való, egy bolyongás, és tizenöt sor~#hiv(39).

#kodlap([Nem tudja, hogy hőmérsékletről van szó.], [Bármilyen #kod("logp") függvényt bejár.], "tanulas/esely.jl", false, ((0, (("s", "\"Metropolis módszere: véletlen lépés; ha jobb helyre visz, megteszem, ha rosszabbra, néha akkor is.\""), )), (0, (("k", "function "), ("", "metropolis(logp, x, lépés, n)"), )), (4, (("", "    l = logp(x)"), )), (4, (("", "    lánc = [x]"), )), (4, (("k", "    for "), ("", "_ "), ("k", "in "), ("n", "2"), ("", ":n"), )), (8, (("", "        új = x + lépés .* randn(typeof(x))"), )), (8, (("", "        lúj = logp(új)"), )), (8, (("k", "        if "), ("", "log(rand()) < lúj - l"), )), (12, (("", "            x, l = új, lúj"), )), (8, (("k", "        end"), )), (8, (("", "        push!(lánc, x)"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "lánc"), )), (0, (("k", "end"), )),))

#kodlap([Egymillió lépés.], [Az elejét eldobom, mert ott még a kezdőpont látszik, nem az adat.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"tanulas/esely.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "Random.seed!("), ("n", "2026"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "kezdet, lépés = SVector("), ("n", "12.0"), ("", ", "), ("n", "0.0"), ("", ", "), ("n", "0.0"), ("", "), SVector("), ("n", "0.15"), ("", ", "), ("n", "0.12"), ("", ", "), ("n", "0.15"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "lánc = metropolis(logvalószínűség, kezdet, lépés, "), ("n", "10"), ("", "^"), ("n", "6"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "b = [x["), ("n", "2"), ("", "] "), ("k", "for "), ("", "x "), ("k", "in "), ("", "lánc["), ("n", "10_001"), ("", ":"), ("k", "end"), ("", "]];"), )), (0, ()), (0, (("p", "julia> "), ("", "round.(quantile(b, ["), ("n", "0.025"), ("", ", "), ("n", "0.5"), ("", ", "), ("n", "0.975"), ("", "]); digits = "), ("n", "2"), ("", ")"), )), (0, (("", "3-element Vector{Float64}:"), )), (1, (("", " 0.36"), )), (1, (("", " 0.5"), )), (1, (("", " 0.64"), )), (0, ()), (0, (("p", "julia> "), ("", "round(mean(b .> "), ("n", "0.5"), ("", "); digits = "), ("n", "2"), ("", ")"), )), (0, (("", "0.5"), )),), repl: true)

Az évtizedes emelkedés nagyjából 0,36 és 0,64 fok között van, a közepe fél fok. Arra tehát, hogy #emph[több-⁠e] fél foknál, a válasz: fele-fele. Az pedig, hogy melegszik, nem kérdés. Az egymillió lépésben egyetlen nulla alatti sem volt.

A bejárás nyolc század másodperc. Pythonban ugyanez a ciklus, ugyanígy megírva, nálam 5,5 másodperc, vagyis hetvenszer lassabb. Egyetlen modellnél ez mindegy, ezernél már nem, ezért ott az ilyen módszert C++-ban írt csomag adja, és a modellt annak a nyelvén kell megfogalmazni. Itt a modell közönséges függvény. Komolyabb munkához a #kod("Turing.jl") való, okosabb bejárással és kész ellenőrzésekkel, de a modell ott is Julia marad~#hiv(19).

#kep("/03_KEPEK_RENDEREK/fotok/galton.jpg", 126mm, "31.1", [Galton-deszka. Minden golyó véletlenül pattog jobbra vagy balra, a halom alakja mégis mindig ugyanaz.], vag: 81.0mm)

== Holnap

Lássunk egy tanulási feladatot. Ma este van, tudom a négy város mai és tegnapi hőmérsékletét. #emph[Milyen lesz holnap Budapest?]

#kodlap([Naponként tizenegy szám.], [A tanuláshoz az 1999 végéig tartó évek kellenek, a vizsga a 2000 utáni 9496 nap.], "tanulas/holnap.jl", false, ((0, (("s", "\"Naponkénti eltérés az 1870–1999 közötti átlagtól, fokban.\""), )), (0, (("k", "function "), ("", "eltérések(s)"), )), (4, (("", "    n = normal(s, "), ("n", "1870"), ("", ":"), ("n", "1999"), ("", ")"), )), (4, (("k", "    return "), ("", "[elteres(s, d, n).k "), ("k", "for "), ("", "d "), ("k", "in "), ("", "napok(s)]"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "const "), ("", "E = stack(eltérések.(Homero.varos.(["), ("s", "\"Budapest\""), ("", ", "), ("s", "\"Szeged\""), ("", ", "), ("s", "\"Sopron\""), ("", ", "), ("s", "\"Nyiregyhaza\""), ("", "])); dims = "), ("n", "1"), ("", ")"), )), (0, (("k", "const "), ("", "NAP = napok(budapest())"), )), (0, ()), (0, (("s", "\"Amit ma este tudunk: évszak, a négy város mai és tegnapi eltérése.\""), )), (0, (("k", "function "), ("", "jellemzők(i)"), )), (4, (("", "    φ = "), ("n", "2"), ("t", "π "), ("", "* dayofyear(NAP[i]) / "), ("n", "365.25"), )), (4, (("k", "    return "), ("", "["), ("n", "1"), ("", "; sin(φ); cos(φ); E[:, i]; E[:, i - "), ("n", "1"), ("", "]]"), )), (0, (("k", "end"), )), (0, ()), (0, (("k", "const "), ("", "X = stack(jellemzők, "), ("n", "2"), ("", ":(length(NAP) - "), ("n", "1"), ("", "))      "), ("c", "# oszloponként egy nap"), )), (0, (("k", "const "), ("", "y = E["), ("n", "1"), ("", ", "), ("n", "3"), ("", ":"), ("k", "end"), ("", "]                                "), ("c", "# a másnapi budapesti eltérés"), )), (0, (("k", "const "), ("", "RÉGI = findall(<(Date("), ("n", "2000"), ("", ")), NAP["), ("n", "2"), ("", ":("), ("k", "end "), ("", "- "), ("n", "1"), ("", ")])"), )), (0, (("k", "const "), ("", "ÚJ = findall(>=(Date("), ("n", "2000"), ("", ")), NAP["), ("n", "2"), ("", ":("), ("k", "end "), ("", "- "), ("n", "1"), ("", ")])"), )), (0, ()), (0, (("", "hiba(jóslat) = sqrt(mean(abs2, jóslat .- y[ÚJ]))"), )),))

Mielőtt bármi okosat csinálnál, kell egy #emph[buta ellenfél]. Kettőt választok. Az egyik mindig a sokévi átlagot mondja, a másik azt, hogy holnap ugyanolyan lesz, mint ma.

#kodlap([A két buta jóslat hibája fokban, aztán egy egyszerű illesztés.], [A #kod("\\") jel itt legkisebb négyzeteket jelent.], "", false, ((0, (("p", "julia> "), ("", "include("), ("s", "\"tanulas/holnap.jl\""), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "round.((hiba("), ("n", "0"), ("", "), hiba(X["), ("n", "4"), ("", ", ÚJ])); digits = "), ("n", "2"), ("", ")"), )), (0, (("", "(3.98, 2.2)"), )), (0, ()), (0, (("p", "julia> "), ("", "w = X[:, RÉGI]' \\ y[RÉGI];"), )), (0, ()), (0, (("p", "julia> "), ("", "round(hiba(X[:, ÚJ]' * w); digits = "), ("n", "2"), ("", ")"), )), (0, (("", "1.95"), )), (0, ()), (0, (("p", "julia> "), ("", "round.(w["), ("n", "4"), ("", ":"), ("n", "7"), ("", "]; digits = "), ("n", "2"), ("", ")    "), ("c", "# Budapest, Szeged, Sopron, Nyíregyháza"), )), (0, (("", "4-element Vector{Float64}:"), )), (1, (("", " 0.35"), )), (1, (("", " 0.14"), )), (1, (("", " 0.44"), )), (1, (("", " 0.12"), )),), repl: true)

Az utolsó sor a kedvencem. A holnapi #emph[budapesti] hőmérséklethez a mai #emph[soproni] mond a legtöbbet, többet, mint a mai budapesti. Senki sem tanította a programnak, hogy az időjárás többnyire nyugatról jön. Egyetlen sor kiolvasta az adatból.

== Egy háló, csomag nélkül

Most jöjjön a neurális háló. Egy rejtett réteggel ennyi az egész.

#kodlap([A háló egy sor, a tanítás nyolc.], [A #kod("dW") sora ugyanaz a láncszabály, amelyet a nagy csomagok automatikusan alkalmaznak.], "tanulas/holnap.jl", false, ((0, (("s", "\"Egy rejtett réteg. A `W` soraiban lakik, mire figyel az egyes sejt.\""), )), (0, (("", "háló(p, X) = vec(p.v' * tanh.(p.W * X))"), )), (0, ()), (0, (("s", "\"Lépések a meredekség mentén lefelé, véletlen adagokon.\""), )), (0, (("k", "function "), ("", "tanul!(p, X, y; körök = "), ("n", "30"), ("", ", adag = "), ("n", "128"), ("", ", η = "), ("n", "0.01"), ("", ")"), )), (4, (("k", "    for "), ("", "k "), ("k", "in "), ("n", "1"), ("", ":körök, r "), ("k", "in "), ("", "Iterators.partition(shuffle(eachindex(y)), adag)"), )), (8, (("", "        x = X[:, r]"), )), (8, (("", "        h = tanh.(p.W * x)"), )), (8, (("", "        δ = (p.v' * h .- y[r]') ./ length(r)         "), ("c", "# mennyit tévedett, naponként"), )), (8, (("", "        dv = h * δ'"), )), (8, (("", "        dW = (p.v * δ .* ("), ("n", "1 "), ("", ".- h .^ "), ("n", "2"), ("", ")) * x'         "), ("c", "# a láncszabály"), )), (8, (("", "        p.v .-= η / k .* dv"), )), (8, (("", "        p.W .-= η / k .* dW"), )), (4, (("k", "    end"), )), (4, (("k", "    return "), ("", "p"), )), (0, (("k", "end"), )),))

#kodlap([Tizenhat sejt, harminc kör a százharminc éves adaton, harmad másodperc.], none, "", false, ((0, (("p", "julia> "), ("", "Random.seed!("), ("n", "1"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "p = (W = "), ("n", "0.1 "), ("", ".* randn("), ("n", "16"), ("", ", "), ("n", "11"), ("", "), v = "), ("n", "0.1 "), ("", ".* randn("), ("n", "16"), ("", "));"), )), (0, ()), (0, (("p", "julia> "), ("", "tanul!(p, X[:, RÉGI], y[RÉGI]);"), )), (0, ()), (0, (("p", "julia> "), ("", "round(hiba(háló(p, X[:, ÚJ])); digits = "), ("n", "2"), ("", ")"), )), (0, (("", "1.96"), )),), repl: true)

#tabla([A holnapi középhőmérséklet jóslata. A hiba a négyzetes közép, fokban], ([jóslat], [hiba],), (([a sokévi átlag], [3,98],), ([olyan lesz, mint ma], [2,20],), ([Budapest két napja, illesztve], [2,08],), ([négy város két napja, illesztve], [1,95],), ([neurális háló, hat különböző indítás], [1,95–1,97],),), (92.07, 33.93,), egyben: true)

A háló #emph[nem lett jobb] az egysoros illesztésnél. Kipróbáltam hatszor, más kezdőszámokkal, más mérettel. Nem a háló rossz, hanem az adatban nincs több. Tizenegy hőmérsékletből ennyit lehet tudni a holnapról. Aki csak a hálót futtatja, az büszke lett volna a két fok alatti hibára, és sosem tudja meg, hogy egy #kod("\\") jel is elég.

== Ha mégis csomag kell

#tabla([Mit hol keress], ([feladat], [csomag],), (([eloszlások, véletlen minták], [#kod("Distributions")],), ([regresszió, általánosított lineáris modellek], [#kod("GLM"), #kod("MixedModels")],), ([modellek esélyekkel], [#kod("Turing")],), ([neurális hálók], [#kod("Flux"), #kod("Lux")],), ([deriválás visszafelé, sok ezer változóra], [#kod("Zygote"), #kod("Enzyme"), #kod("Mooncake")],), ([sok tanulómódszer egy felülettel], [#kod("MLJ")],),), (76.53, 49.47,), egyben: true)

Egy dologban legyél józan. A nagy nyelvi és képfelismerő modellek eszközei, kész súlyai, oktatóanyagai Pythonban vannak. Ha a feladatod az, hogy egy ilyen modellt használj vagy finomíts, ott a helyed. A Julia akkor jó választás, ha a modelled #emph[szokatlan]: differenciálegyenlet van benne, fizika, vagy olyan szerkezet, amelyre nincs kész réteg.

#doboz([Szivárgás], [A leggyakoribb hiba nem a módszerben van, hanem az adatban. Ha a sokévi átlagot a teljes sorból számoltam volna, a vizsga évei is belekerülnek, és a program olyat tud, amit a valóságban nem tudhatna. Ezért számol az #kod("eltérések") csak 1999-⁠ig. Az ilyen szivárgás mindig #emph[jobb] eredményt ad, ezért nem szokott feltűnni.])

#place.flush()
#biz((("31.1", [1981 óta Budapest évtizedenként 0,36–0,64 fokot melegszik, 95 százalékos sávval.]), ("31.2", [A négy város adatából illesztett egyenes a holnapi napot 1,95 fok hibával jósolja, a neurális háló ennél nem jobb.]),), (("31.3", [Szokatlan modellhez, saját ciklushoz a Julia kényelmesebb, mint a kétnyelvű megoldások.]),), (("31.4", [A modell független zajt feltételez az évek között. A maradék gyenge összefüggést mutat, a valódi sáv ezért valamivel szélesebb lehet.]),))

#place.flush()
#fejezet(32, "Ki használja, és mire", [Minden nyelvnek van dicsekvő oldala. Itt csak olyan eset szerepel, amelyet a használó a saját nevével írt le: tanulmányban, szabványban, konferencián. Az egyik legjobbat egy holdraszálló tervezői írták.], c: turkiz)
A cégek ügyféltörténetei jók arra, hogy tudjuk, kit érdemes megkeresni. Bizonyítéknak kevesek, mert abból mindig hiányzik, ami nem sikerült. Ezért kihagytam mindent, aminek a forrása csak az eladó. A nagy számokat is: hogy hányan használják a Juliát, azt senki sem tudja megmérni, mert a program nem jelent haza.

#tabla([Amit a használó maga írt le], ([terület], [mire], [forrás],), (([repülés], [az új ütközésmegelőző rendszer, az ACAS X algoritmusait Juliában fejlesztették a Lincoln Laboratóriumban], [~#hiv(20)],), ([chipgyártás], [az ASML új, mély ultraibolya fényű gépeinek vezérlésébe Julia is került, próbagépen már világítottak meg vele szeletet], [~#hiv(1)],), ([éghajlat], [globális óceánmodell 488 méteres rácson, 768 grafikus kártyán], [~#hiv(46)],), ([csillagászat], [a Celeste, 188 millió égitest egyetlen modellben], [~#hiv(45)],), ([jegybank], [a New York-i Fed gazdasági modellje], [~#hiv(16)],), ([villamos hálózat], [az amerikai NREL kutatólabor hálózatszimulátora, a JuMP nyelvén], [~#hiv(37)],), ([űrhajózás], [műholdak leválása a rakétáról (NASA), holdraszálló szimulátora (ESA)], [~#hiv(12, 17)],), ([részecskefizika], [tizennyolc kutató tanulmánya arról, kiválthatná-⁠e a Python és a C++ párosát], [~#hiv(18)],),), (30.30, 81.37, 14.82,), egyben: true)

A lista egyoldalú, és ez tanulság. Mindenhol #emph[számolnak]. Webáruház, telefonos alkalmazás, játék nincs köztük.

#kep("/03_KEPEK_RENDEREK/fotok/sloan.jpg", 126mm, "32.1", [A Sloan égboltfelmérés lyukasztott alumíniumlapja. Minden lyukban egy optikai szál ül, és egy-egy égitest fényét viszi. A Celeste ennek a felmérésnek a képeiből dolgozott.], vag: 81.0mm)

== Az óceán

Az Oceananigans a világóceán áramlását számolja, eleve grafikus kártyára írva. Tíz kilométeres rácson, 68 kártyán egy nap alatt majdnem tíz évet szimulált. A szerzők szerint nagyjából ekkora sebességtől lesz használható egy éghajlati modell. A legfinomabb, 488 méteres rácson egy nap alatt tizenöt nap telt el, de ott már az örvények apraja is látszik~#hiv(46). A 23. fejezet módszere, hogy ugyanaz a mag fut a processzoron és a kártyán, itt nem érdekesség, hanem a terv alapja.

== Harminc ezredmásodperc

Az ASML gépei óránként háromszáz szilíciumszeletet világítanak meg. Egy szeletre tizenkét másodperc jut, és azon belül száz-háromszáz külön felvétel. Minden felvételhez javítási modellt kell számolni, legfeljebb harminc ezredmásodperc alatt~#hiv(50). Ha a számítás késik, a szelet selejt.

Ilyen helyen nem lehet, hogy a program menet közben fordítson, vagy a szemétgyűjtő megállítsa. Ezért a 28. fejezet eszközével előre lefordított könyvtárat készítenek, és azt hívja a gép többi, más nyelven írt része. 2022-⁠ben még kísérletről beszéltek, 2025-⁠ben a telepítés nehézségeiről, 2026-⁠ban arról, hogy a próbagépen elkészültek az első szeletek. Négy év. Nagyjából ennyi ideig tart egy új nyelvet beengedni oda, ahol a hiba drága.

== A holdraszálló tervezői

Az Európai Űrügynökség Argonaut nevű holdkompjának irányítását Juliában szimulálják. A két szerző Matlab és Simulink mellől jött, és 2026-⁠ban pontosan leírták, mi történt~#hiv(12).

A végeredmény jó. Egy kilencszáz másodperces leszállás tizedmásodperc alatt lefut, ezer véletlenszerű próba két percen belül kész. Az oda vezető út tanulságosabb.

#tabla([Egy leszállás szimulációjának ideje, ahogy haladtak], ([állapot], [idő],), (([Matlab-szerű stílusban megírva], [több mint 5 s],), ([több szálon], [kb. 1 s],), ([a memóriafoglalások kiirtása után], [kb. 0,1 s],),), (83.37, 42.63,), egyben: true)

A munkaidő ötöde ment el az irányítás és a modellek megírására, harminc százaléka a keretre, amelyet a Simulink készen ad. A maradék #emph[ötven] százalék arra, hogy a ciklusból eltüntessék a memóriafoglalást.

Közölték a két végletet is, ugyanannak a szűrőlépésnek két változatát. A naiv háromsoros, a hangolt húsz. Lefuttattam mindkettőt.

#tabla([Kálmán-szűrő egy lépése, 50 állapot, 3 mérés; medián, mikromásodperc], ([változat], [az ESA gépén], [az enyémen],), (([naiv, Matlabban], [11,4], [–],), ([naiv, Juliában], [72,6], [11,8],), ([hangolt, Juliában], [3,6], [3,8],),), (51.21, 39.85, 34.95,), egyben: true)

Náluk a naiv Julia hatszor lassabb volt a Matlabnál. Nálam nem, itt a kettő egyforma lenne. A foglalások száma viszont pontosan egyezik, 31, a hangolt változaté pedig nulla. Hogy a lassú sorból mennyi a gép és mennyi a beállítás, azt innen nem tudom megmondani. A tanulság így is áll: a Julia nem attól gyors, hogy Julia.

A szerzők a kétnyelvűség gondjáról ezt írják: a Julia nem szünteti meg a kényelem és a sebesség közötti feszültséget, hanem #emph[a nyelven belülre költözteti]. Ennél pontosabb mondatot nem olvastam róla.

Azt is megírták, meddig mennek vele. Tervezésre, elemzésre, próbákra igen. A holdkomp fedélzeti programja a megszokott, minősített úton készül.

== Tízszeres, csillaggal

A New York-i Fed 2015-⁠ben írta át a gazdasági modelljét Matlabból. A becslés tízszer gyorsabb lett, az egyik megoldó hatszor. A közlemény rögtön hozzáteszi, hogy ebből ne vonjunk le általános következtetést a két nyelvről, a számok csak az ő kódjukra érvényesek~#hiv(16). A „tízszeres” azóta körbejárta a világot, a második mondat nélkül.

== Magyarul

Magyar nyelvű anyag kevés van. Három komolyabb helyet találtam, ahol a nyelvről magyarul írnak: egy 2019-⁠es műegyetemi telepítési segédletet, a Wikipédia szócikkét, és a kolozsvári egyetem három oktatójának áttekintését 2022-⁠ből, amely főleg tanításra ajánlja~#hiv(36). Spanyolul már könyv is van: a Think Julia fordítása egy chilei doktorandusz, Pamela Bustamante munkája, és szabadon letölthető~#hiv(11). Budapesten felhasználói kör is alakult. Ha most kezded, az angol fórumra lesz szükséged. Ott viszont gyakran az válaszol, aki a csomagot írta.

#place.flush()
#biz((("32.1", [A táblázat minden sorának a használó saját írása vagy előadása a forrása.]), ("32.2", [Az ESA két függvényének gyors változata ezen a gépen ugyanannyi idő alatt futott, mint náluk.]),), (("32.3", [A Julia erős területe a szimuláció, az optimalizálás és a saját modellek világa.]), ("32.4", [Iparban ott jelenik meg, ahol a számítás maga a termék része.]),), (("32.5", [Hányan használják? Az egymilliós szám a fejlesztőkhöz közel álló közleményből való, módszer nélkül. Ne számíts rá.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Hetedik rész], [Mérleg], 7, tegla, ((33, [Helyes-⁠e?]), (34, [Mikor ne válaszd]), (35, [Hová tart]),))

#fejezet(33, "Helyes-e?", [Egy számolónyelv legnagyobb bűne nem a lassúság, hanem a csendben rossz eredmény. Összegyűjtöttem, mit rónak föl a Juliának, és egyenként lefuttattam.], c: tegla)
2022 májusában Yuri Vishnevsky, aki évekig használta a Juliát és csomagokat írt hozzá, közzétett egy listát. A végkövetkeztetése: a nyelvben és a csomagjaiban túl sok a #emph[helyességi] hiba ahhoz, hogy ajánlani tudja~#hiv(51). A bírálat fájt, mert pontos volt. Harminckét hibajegyre hivatkozott.

A jó kérdés nem az, hogy igaza volt-⁠e akkor. Az a kérdés, mi a helyzet ma. Megnéztem mind a harminckettőt. Harmincat lezártak, ebből huszonegyet már a cikk megjelenése előtt, kilencet utána, az utolsót 2025 októberében. Kettő ma is nyitott.

== Tizenegy próba

Egy lezárt hibajegy még nem bizonyíték. Kiválogattam ezért azokat a bejelentéseket, amelyek magában a nyelvben, csomagok nélkül kipróbálhatók, és hozzátettem másik két forrás példáit~#hiv(14, 42). Mindet az 1.13.5-⁠ös kiadáson futtattam, 2026 decemberében, pontosan úgy, ahogy a bejelentő leírta.

#tabla([Bejelentett hibák, újra lefuttatva], ([mi volt a hiba], [hibajegy], [ma],), (([két kis egész szorzata #kod("prod") hívással túlcsordult], [\#39183], [jó],), ([szökőévben egy nappal elcsúszott a negyedév napja], [\#36543], [jó],), ([külső parancs nem fogadott el szövegrészletet], [\#36406], [jó],), ([csupa hiányzó értékből álló mátrix szorzása elszállt], [\#39362], [jó],), ([egymásba lógó háromszögmátrixok másolása rossz eredményt adott], [\#39460], [jó],), ([állapottal bíró bejáró gyűjtésekor eltűnt az utolsó elem], [–], [jó],), ([a #kod("sum!") nullákat ad, ha a kimenet és a bemenet ugyanaz a tömb], [\#39385], [él],), ([fájlba írás és külső parancs kimenete fölcserélt sorrendben], [\#36069], [él],), ([mappa megnyitása fájlként hiba helyett üres adatot ad], [–], [él],), ([a legkisebb számmal lépő tartomány megfordítása], [\#64124], [él],), ([bittömb átméretezése elrontja az eredetit], [\#64147], [él],),), (90.46, 20.71, 14.83,), egyben: true)

Hatot kijavítottak, öt megmaradt. Lássuk a két legújabbat.

#kodlap([Egy kételemű sorozat megfordítva és sorba rendezve.], [Az eredmény üres.], "", false, ((0, (("p", "julia> "), ("", "r = "), ("t", "Int8"), ("", "("), ("n", "0"), ("", "):typemin("), ("t", "Int8"), ("", "):typemin("), ("t", "Int8"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "collect(r), collect(reverse(r)), collect(sort(r))"), )), (0, (("", "(Int8[0, -128], Int8[], Int8[])"), )),), repl: true)

A hiba oka a 4. fejezetből ismerős. A legkisebb #kod("Int8") a mínusz 128, és ennek nincs pozitív párja. A megfordítás megcseréli a lépés előjelét, az túlcsordul, és a tartomány elvész. Ilyen számokkal ritkán dolgozik ember. De a program ugyanolyan nyugodtan adja vissza az üres sort, mint a jót.

#kodlap([Egy nyolcszor nyolcas mátrix, amelyben hatvanöt igaz érték van.], none, "", false, ((0, (("p", "julia> "), ("", "M = falses("), ("n", "8"), ("", ", "), ("n", "8"), ("", "); v = vec(M);"), )), (0, ()), (0, (("p", "julia> "), ("", "append!(v, trues("), ("n", "65"), ("", "));"), )), (0, ()), (0, (("p", "julia> "), ("", "length(M), count(M)"), )), (0, (("", "(64, 65)"), )),), repl: true)

Ez csúnyább. A #kod("vec") nem másol, a mátrix és a vektor közös memórián áll. Közönséges tömbnél a hozzáfűzött vektor ilyenkor új helyre költözik, és a mátrix sértetlen marad. A bitekbe tömörített tömbnél erre senki sem gondolt.

== A tankönyvi ciklus

Az évekig rossz példa így nézett ki, és a kézikönyvben állt, az #kod("@inbounds") helyes használatának mintájaként.

#kodlap([A tömb sorszámai mínusz öttől négyig tartanak, a ciklus egytől tízig megy.], none, "", false, ((0, (("p", "julia> "), ("k", "function "), ("", "összeg(A::"), ("t", "AbstractArray"), ("", ")"), )), (7, (("", "       "), ("", "    r = zero(eltype(A))"), )), (7, (("", "       "), ("k", "    for "), ("", "i "), ("k", "in "), ("n", "1"), ("", ":length(A)"), )), (7, (("", "       "), ("a", "        @inbounds "), ("", "r += A[i]"), )), (7, (("", "       "), ("k", "    end"), )), (7, (("", "       "), ("k", "    return "), ("", "r"), )), (7, (("", "       "), ("k", "end"), ("", ";"), )), (0, ()), (0, (("p", "julia> "), ("", "v = OffsetArray(collect("), ("n", "1.0"), ("", ":"), ("n", "10.0"), ("", "), -"), ("n", "5"), ("", ":"), ("n", "4"), ("", ");"), )), (0, ()), (0, (("p", "julia> "), ("", "összeg(v), sum(v)"), )), (0, (("", "(34.0, 55.0)"), )),), repl: true)

A ciklus hat olyan helyről olvasott, ami nem a tömbé. Nálam ott éppen nullák voltak. Máskor más lesz, és egyszer összeomlik. Az #kod("@inbounds") nélkül ugyanez azonnal hibát adna, #kod("eachindex(A)") tartománnyal pedig jó lenne. A kézikönyv ma már így írja.

A mélyebb ok nem egyetlen sor. A függvény #emph[bármilyen] tömböt elfogad, a szerzője viszont olyanra gondolt, amely egytől számoz. A Juliában semmi sem kényszeríti, hogy ezt leírja. Ez az ára annak, amit a 13. fejezetben dicsértem: a csomagok ismeretlenül is összeillenek, de senki sem ellenőrizte, hogy ugyanarra gondoltak-⁠e.

== Bizonyítva

2026 őszén Miles Cranmer, több ismert csomag szerzője, más utat próbált. Az alapkönyvtár egy részét átírta a Lean bizonyítóprogram nyelvére, és a leírás minden mondatából tételt csinált. A tételt vagy bebizonyítják, vagy előáll egy ellenpélda~#hiv(14).

#tabla([A bizonyítás állása a tár leírása szerint], ([tétel], [darab],), (([összesen], [9794],), ([bizonyítva], [8781],), ([megcáfolva], [919],), ([nyitott], [94],),), (78.27, 47.73,), egyben: true)

A cáfolatokból közel ezer hibaleírás készült, és száznál több került a fejlesztők elé. Az előbbi kettő is onnan való. A legtöbb a számtartomány szélén, üres gyűjteményen vagy előjel nélküli számnál jön elő. A szerző hozzáteszi, hogy ez nem azt jelenti, hogy a Julia hibásabb másoknál. Azt jelenti, hogy ilyen alaposan még szinte senki sem nézett meg egy nyelvet. Mire ezt írom, több hibát kijavítottak.

== Hogyan védekezz

#strong[Próbálj különös bemenetet.] Üres tömb, egyetlen elem, hiányzó érték, a típus legkisebb száma, eltolt sorszámú tömb. A 25. fejezet tesztjei között ezért van #kod("OffsetArray") és #kod("big") szám.

#strong[Tesztelj határellenőrzéssel.] A #kod("--", "check-", "bounds=", "yes") minden #kod("@inbounds") ígéretet figyelmen kívül hagy. Ha így indítod a Juliát, a #kod("] test") is átveszi, és a fenti ciklus azonnal lebukik.

#strong[Legyen második út.] Ebben a könyvben minden fontos szám kétszer készült: a trend képlettel és mintavétellel, a fék megoldóval és pontos képlettel, a kártya eredménye bitre összevetve a processzoréval. A második út mutatta meg a hatszázalékos hibát is a 30. fejezetben.

#strong[Rögzítsd a verziókat.] A csomagfrissítés új eredményt is hozhat. A #kod("Manifest.toml") nélkül nem tudod meg, melyik változat számolt.

#strong[Nézd meg, ki tartja karban.] Egy hibajegy, amelyre két éve nem válaszolt senki, többet mond a csomagról, mint a leírása.

#tevhit(1, [A Julia a tudományos számítás nyelve, tehát ott biztosan minden jó], [A nyelv csak eszközt ad. A #kod("sum!") leírása ma figyelmeztet, hogy közös memóriával ne hívd, de ha mégis, #emph[nem szól]. Más nyelvek könyvtárai is tele vannak ilyen mondatokkal. A Juliában annyi a különbség, hogy több az ismeretlen párosítás, és kevesebb szem nézte meg őket.])

#place.flush()
#biz((("33.1", [A tizenegy vizsgált hibából hat javítva van az 1.13.5-⁠ös kiadásban, öt megmaradt.]), ("33.2", [A 2022-⁠es bírálat harminckét hibajegyéből harminc lezárva.]),), (("33.3", [A legtöbb mai hiba a számtartomány szélén és ritka típusoknál jön elő.]), ("33.4", [Közönséges #kod("Float64") tömbökkel ritkán találkozol velük.]),), (("33.5", [Hogy a Julia több hibát tartalmaz-⁠e, mint a Python vagy az R számoló könyvtárai, arra nem találtam mérést. Aki biztosat állít, bármelyik irányban, az érzésből beszél.]),))

#place.flush()
#fejezet(34, "Mikor ne válaszd", [Harminchárom fejezeten át védtem. Ez a másik oldal fejezete: hol nincs keresnivalója, mennyibe kerül, és hogyan derítsd ki húsz perc alatt, hogy neked való-⁠e.], c: tegla)
Aki egy nyelvet mindenre ajánl, az vagy eladja, vagy még nem használta elég ideig. A Julia arra készült, hogy #emph[számoljon], és a jó tulajdonságai nagyrészt ebből jönnek. A rosszak is.

== Kis program, rövid élet

#tabla([Egyetlen szó kiírása. Saját mérés, tizenöt futás mediánja], ([nyelv], [indulás], [memória],), (([Python], [15 ms], [11 MB],), ([Julia], [78 ms], [181 MB],), ([R], [116 ms], [64 MB],),), (38.95, 43.52, 43.52,), egyben: true)

A 78 ezredmásodperc nem sok, ha egyszer indul. Ha egy szkript fájlonként fut le, és tízezer fájl van, az tizenhárom perc puszta indulás. A 181 megabájt sem sok egy laptopon. Egy apró virtuális gépen, ahol húsz ilyen folyamat él egymás mellett, már a gép fele. Jakob Nybo Nissen szerint ez önmagában kizárja a Juliát egy sor feladatból~#hiv(42), és ebben igaza van.

A nyesett program segít rajta, ahogy a 28. fejezetben láttuk. De ha csak húsz sor ragasztókódra van szükséged két másik program között, ne nyess, hanem írd meg Pythonban vagy shellben.

== Ahol a könyvtár máshol lakik

A nyelv ritkán dönt. A #emph[könyvtár] dönt. Ha a feladatodra van egy tízezer ember által használt, tíz éve javítgatott csomag, akkor az a nyelv a tiéd, amelyikben az a csomag él.

A nagy neurális hálók eszközei Pythonban vannak. Patrick Kidger, aki mindkét világban írt ismert könyvtárakat, 2022-⁠ben úgy fogalmazott: a Julia csodálatos, de ő a JAX csomagot használja. A nyelvet dicsérte, a tanuló csomagok leírását és a hibásan számolt deriváltakat nem~#hiv(35). A statisztika klasszikus módszerei R-ben teljesebbek. A webes és telefonos alkalmazások világában a Julia nem ismeretlen, csak épp senki sem ott él.

== Ahol papír kell róla

Repülőgép fedélzeti programjához, orvosi műszerhez minősített fordító, évtizedes gyakorlat és aláírás kell. Az ESA mérnökei ezért terveztek Juliában, és ezért #emph[nem] azzal repülnek. Az ASML példája a másik irányt mutatja, de ott is négy év kellett hozzá, és a Julia-rész egy nagyobb, más nyelven írt rendszer egyik könyvtára.

== Ahol te vagy az egyetlen

Egy program élettartama hosszabb, mint a lelkesedésed. Ha a csapatban csak te tudsz Juliául, akkor a kódodnak egyetlen karbantartója van, és az egyszer szabadságra megy. Ezt nem a nyelv oldja meg, hanem az, hogy ketten kezditek.

A sebességhez is kell valaki. A gyors Julia-kód #emph[másképp] néz ki, mint a gyorsan megírt Julia-kód. A holdkompnál a munkaidő fele a memóriafoglalások eltüntetésére ment el. Aki ezt nem tervezi be, csalódik: marad egy új nyelv, amely a réginél nem gyorsabb.

Ezt mások is megmérték. Három óceánkutató ugyanazt a sekélyvízi modellt írta meg NumPyban és Juliában. Az első Julia-változat tizenháromszor volt gyorsabb, a hangolt még tízszer-hússzor. Sok processzoron egy bejáratott Fortran-programmal került egy súlycsoportba: hol kétszer gyorsabb volt nála, hol kétszer lassabb. A szerzők szerint a nyelv kísérletezni kényelmes, de a lefordított nyelvekkel csak további munkával és szakértelemmel versenyez~#hiv(8).

== Ahol a fordító kezét fognád

A Julia dinamikus nyelv. Az elgépelt mezőnév, a rossz típusú argumentum akkor derül ki, amikor a program odaér, és ha az a sor évente egyszer fut, akkor évente egyszer. A #kod("JET") sokat megtalál előre, de nem kötelező, és nem lát mindent. Ha azt akarod, hogy a hibák java #emph[fordításkor] kiderüljön, arra a Rust vagy egy hasonló, szigorú nyelv való.

#kep("/02_ILLUSZTRACIOK/dontes.svg", 126.0mm, "34.1", [A döntés váltói. A kérdések fontossági sorrendben állnak, az első igen dönt.])

#tabla([Ha ez a feladat, valószínűleg ez a jó eszköz], ([feladat], [eszköz],), (([ötvensoros segédprogram, naponta százszor indul], [Python, shell],), ([ismert statisztikai módszer egy táblázaton], [R, Python],), ([kész nyelvi vagy képfelismerő modell használata], [Python],), ([webes, telefonos alkalmazás], [amiben a csapat otthon van],), ([parancssori eszköz idegeneknek], [Go, Rust],), ([eszközmeghajtó, mikrovezérlő], [C, Rust],), ([Python-program egyetlen lassú ciklussal], [Python, benne Numba vagy #kod("juliacall")],), ([új szimuláció, saját képletekkel], [Julia],), ([ütemezés, elosztás, optimalizálás], [Julia, a JuMP miatt is],), ([kutatás, ahol a módszer maga a kérdés], [Julia],),), (70.31, 55.69,), egyben: true)

== Húsz perc

Mielőtt belekezdesz, ne véleményeket olvass, hanem próbáld ki.

#lepesek([Próba egy valódi feladaton], ([Írd le azt a két-három csomagot, amelyre biztosan szükséged lesz, és nézd meg mindegyiknél az utolsó kiadás dátumát és a nyitott hibajegyeket], [Írd meg a feladat #emph[legbelső] számítását, semmi mást, és mérd meg a mai megoldásod mellett], [Indítsd el azon a gépen, ahol majd futnia kell, és nézd meg a memóriát], [Kérdezd meg, ki fogja javítani két év múlva], [Ha a négyből három válasz jó, kezdd el, és hívd a Pythonból, ne cseréld le egyszerre az egészet],), tol: 1)

#tevhit(1, [A Julia használhatatlan, mert percekig tölt], [2020-⁠ban ez jogos panasz volt. Ma nálam a #kod("Plots") betöltése és az első ábra együtt 1,3 másodperc. Az első futás ára megmaradt, de már másodpercekben mérjük, és a 16. fejezet eszközeivel tovább csökkenthető.])

#place.flush()
#biz((("34.1", [Egy üres Julia-program 78 ezredmásodperc alatt indul és 181 MB memóriát foglal ezen a gépen, a Python 15 ezredmásodperc és 11 MB.]),), (("34.2", [A döntés ritkán a nyelven múlik, inkább azon, hogy hol van a könyvtár, és ki tartja karban a kódot.]),), (("34.3", [Tíz év múlva is lesz-⁠e elég fejlesztője a kisebb csomagoknak? Ezt a nyelv egyik legnagyobb kockázatának tartom, és számot nem tudok mellé tenni.]),))

#place.flush()
#fejezet(35, "Hová tart", [A következő kiadás előzetese már fut a gépemen. Megmutatom, mit tud, mit nem ígér, és a végén elszámolok a 2012-⁠es kívánságlistával.], c: tegla)
A Julia nem közöl tervet. Aki azt keresi, mi lesz benne két év múlva, 2025 novemberében egy fórumozóval együtt azt a választ kapta: ezt a hajót sokan kormányozzák, és mindenki a maga részét viszi előre~#hiv(24). A kérdező nem volt elégedett, és én sem lennék, ha többéves ipari programot kellene ráépítenem. Van viszont két megbízható jel: ami az előzetes kiadásban már benne van, és ami a fejlesztői ágon elkészült.

== A következő kiadás

Az 1.14-⁠es kiadás második előzetese 2026. december 27-⁠én jelent meg. A 16. fejezetben láttad a legnagyobb nyereségét: az üres program 79 helyett 24 ezredmásodperc alatt lefut. A nyelv is kap néhány új szót. Ezeket mind lefuttattam.

#kodlap([Kilépés két ciklusból egyszerre, értékkel.], [A címke mondja meg, melyikből.], "", false, ((0, (("p", "julia> "), ("", "t = ["), ("n", "3 8 1"), ("", "; "), ("n", "7 2 9"), ("", "; "), ("n", "4 6 5"), ("", "];"), )), (0, ()), (0, (("p", "julia> "), ("", "hol = "), ("a", "@label "), ("", "keresés "), ("k", "begin"), )), (7, (("", "       "), ("k", "    for "), ("", "j "), ("k", "in "), ("", "axes(t, "), ("n", "2"), ("", "), i "), ("k", "in "), ("", "axes(t, "), ("n", "1"), ("", ")"), )), (7, (("", "       "), ("", "        t[i, j] > "), ("n", "8 "), ("", "&& "), ("k", "break "), ("", "keresés (i, j)"), )), (7, (("", "       "), ("k", "    end"), )), (7, (("", "       "), ("t", "    nothing"), )), (7, (("", "       "), ("k", "end"), )), (0, (("", "(2, 3)"), )),), repl: true)

#kodlap([A párhuzamos ciklus mostantól tömböt is ad, a sorrend megmarad.], [A 21. fejezetben ezt még kézzel írtuk.], "", false, ((0, (("p", "julia> "), ("", "Threads."), ("a", "@threads "), ("", "[n "), ("k", "for "), ("", "n "), ("k", "in "), ("n", "1"), ("", ":"), ("n", "20 "), ("k", "if "), ("", "isodd(n) && n % "), ("n", "3 "), ("", "== "), ("n", "0"), ("", "]"), )), (0, (("", "3-element Vector{Int64}:"), )), (2, (("", "  3"), )), (2, (("", "  9"), )), (1, (("", " 15"), )),), repl: true)

#kodlap([Két struktúra, amely egymásra hivatkozik.], [Eddig az egyiknél le kellett mondani a pontos típusról.], "", false, ((0, (("p", "julia> "), ("", "typegroup"), )), (11, (("", "           struct Vágány"), )), (15, (("", "               kocsik::Vector{Kocsi}"), )), (11, (("", "           end"), )), (11, (("", "           struct Kocsi"), )), (15, (("", "               hol::Union{Vágány, Nothing}"), )), (11, (("", "           end"), )), (7, (("", "       end"), )),), repl: true)

Apróságok is jönnek. A #kod("+%"), #kod("-%") és #kod("*%") művelet kimondja, hogy a túlcsordulás szándékos. A #kod("tap") belenéz egy csővezetékbe, anélkül hogy megváltoztatná. A feladat eredményének típusát pedig végre kitalálja a fordító: a #kod("fetch(Threads.@spawn 1 + 1)") az 1.13-⁠ason még #kod("Any"), az előzetesen #kod("Int64"). Ez a 17. fejezet egyik régi csapdáját zárja be.

#kepalvo("/03_KEPEK_RENDEREK/fotok/alkony.jpg", 78.0mm, "35.1", [Indulóvágányok alkonyatkor a Proviso pályaudvaron, 1942 decemberében.])

== Kiadás a nyelvtannak

Az új szavakkal van egy gond. Ami eddig változónév volt, az holnap kulcsszó lehet, és egy régi csomag elromlik tőle. A megoldás a Rust nyelvből jön, a neve #emph[edition], nyelvtani kiadás. A csomag megmondja, melyik szerint írták, és az új Julia is úgy olvassa.

#kodlap([A csomag leírójában egyetlen sor.], [Ha hiányzik, a gép a legkisebb megengedett Julia-változatból következtet.], "", false, ((0, (("", "julia.edition = "), ("s", "\"1.14\""), )),))

Ez csendes, de nagy lépés. Eddig a nyelvtan kijavításához egy 2.0-⁠s kiadás kellett volna, amely egyszerre törne össze tizenháromezer csomagot. Innentől a régi és az új kód egymás mellett élhet. Hogy lesz-⁠e valaha 2.0, azt senki sem mondja, de a sürgőssége csökkent.

== Amit nem ígérnek

A futó feladatok kívülről való leállítása elkészült, az előzetesbe is bekerült, aztán kétségek merültek föl a biztonsága és az ára miatt. A leírás szerzője szerint az 1.14-⁠ből valószínűleg kimarad~#hiv(41). Jó példa arra, miért nem érdemes előzetesre építeni.

A nyesés sem lett a nyelv része. A kapcsoló eltűnik a #kod("julia") parancsból, és a külön csomagban él tovább. A fejlesztői ág jegyzeteiben ilyen sorok állnak: kevesebb memória, ha sok Julia fut egymás mellett, gyorsabb csomagbetöltés macOS-en, a mellékelt matematikai könyvtár helyett a rendszeré~#hiv(29). Az utolsó miatt egyes függvények utolsó jegye megváltozhat. Ha számít, rögzítsd a változatot.

#tabla([Melyik kiadást válaszd], ([helyzet], [kiadás],), (([most kezded], [a legfrissebb, ma az 1.13],), ([évekig változatlanul futó rendszer], [a hosszan támogatott, ma az 1.10],), ([csomagot írsz], [mindkettőn tesztelj],), ([az új szavakat akarod], [várd meg a végleges 1.14-⁠et],),), (64.37, 61.63,), egyben: true)

== Elszámolás

A könyv azzal kezdődött, hogy négy ember 2012-⁠ben mindent egyszerre kért. Tizennégy év telt el. Sorról sorra végigmentem a listájukon, azzal, amit közben magam mértem.

#tabla([A kívánságlista 2026 végén], ([ezt kérték], [mi lett belőle],), (([nyílt forrás, engedékeny feltételekkel], [megvan, MIT],), ([a C sebessége], [a cikluson belül megvan, az indulásnál nincs (1., 16. fejezet)],), ([a Ruby lazasága], [megvan, a gyors kódban kevesebb jut belőle (17.)],), ([makrók, mint a Lispben], [megvan (14.)],), ([a Matlab jelölése], [megvan, és a pont még jobb (7.)],), ([általános célra olyan jó, mint a Python], [nem, és ma már senki sem ezért választja (34.)],), ([statisztikára olyan könnyű, mint az R], [saját modellre könnyebb, kész módszerre nem (31.)],), ([szövegre olyan természetes, mint a Perl], [rendben van (6.)],), ([ragaszt, mint a shell], [futtatni jól futtat, de lassan indul (27., 34.)],), ([egyszerű megtanulni], [az első nap igen, a gyors kódhoz hónapok kellenek (18.)],), ([egyszerre interaktív és lefordított], [megvan, a várakozás az ára (16.)],), ([ezer gépre szétosztott szorzás], [megvan, de ritkán van rá szükség (22.)],),), (52.58, 73.42,), egyben: true)

Kilencven százalékát már 2012-⁠ben teljesítettnek írták. Én ma szigorúbb lennék, de a fontos részt megkapták. Aki új számítást talál ki, annak nem kell többé kétszer megírnia. Ez volt a panaszos levél tárgya, és ez az, ami tényleg megváltozott.

A mohóságnak ára is van, és a könyv ezt is megmérte. Az első hívás fordít. Az összeillő csomagok közé befér egy-egy hiba. A gyors kódhoz érteni kell, mit csinál a gép. Aki ezt tudja, mielőtt belekezd, annak a Julia nem okoz csalódást.

A kocsi legurult, a váltó átállt. Innen te választasz vágányt.

#place.flush()
#biz((("35.1", [Az 1.14-⁠es előzetes az itt leírt új elemeket tartalmazza, mindet lefuttattam.]), ("35.2", [A nyelvtani kiadás a kézikönyv része.]),), (("35.3", [A következő évek iránya a kisebb, gyorsabban induló program és a szigorúbb ellenőrzés.]),), (("35.4", [Terv nincs közzétéve. Ami ebben a fejezetben a jövőről áll, azt a végleges kiadásnál ellenőrizd.]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Puskalap", [Ami a billentyűzet mellé kell. A bal oldalon az áll, amit beírsz, a jobb oldalon az, ami történik. A táblák kifejezéseit mind lefuttattam.], jel: "A", ide: "fug-A")
#tabla([A parancssorban], ([írd be], [mi történik],), (([#kod("?név")], [a név leírása],), ([#kod("?\"szó\"")], [keresés az összes leírásban],), ([#kod("]")], [csomagkezelő, a Backspace visszahoz],), ([#kod("\\alpha") és Tab], [#kod("α")],), ([#kod("ans")], [az előző válasz],), ([#kod("sor;")], [a pontosvessző elhallgattatja a választ],), ([Ctrl és C], [a futó számítás megszakítása],), ([Ctrl és D], [kilépés],), ([#kod("@doc név")], [leírás, fájlból is],), ([#kod("methods(f)")], [egy függvény összes változata],), ([#kod("@which f(x)")], [melyik fut le ennél a hívásnál],), ([#kod("names(Modul)")], [mit ad kifelé egy modul],),), (39.31, 86.69,), egyben: true)

#kell(52mm)
#tabla([Számok], ([írd be], [eredmény],), (([#kod("7 / 2")], [#kod("3.5")],), ([#kod("7 ÷ 2")], [#kod("3"), egész osztás, #kod("div") a neve],), ([#kod("7 % 2")], [#kod("1"), a maradék, az osztandó előjelével],), ([#kod("mod(-7, 3)")], [#kod("2"), a maradék, az osztó előjelével],), ([#kod("1//3 + 1//6")], [#kod("1//2"), pontos tört],), ([#kod("2^10")], [#kod("1024")],), ([#kod("big(2)^100")], [tetszőlegesen nagy egész],), ([#kod("1_000_000")], [egymillió, az aláhúzás csak olvasni segít],), ([#kod("0x1f")], [#kod("31"), tizenhatos szám, #kod("UInt8") típussal],), ([#kod("1e-3")], [#kod("0.001")],), ([#kod("3x + 2x^2")], [szorzójel nélkül is szorzás],), ([#kod("x ≈ y")], [egyenlő a kerekítési hibán belül],), ([#kod("1 < x <= 5")], [láncolt összehasonlítás],), ([#kod("clamp(x, 0, 1)")], [a határok közé szorítva],), ([#kod("round(x; digits = 2)")], [két tizedesjegyre],), ([#kod("round(Int, 2.", "5)")], [#kod("2"), felezőnél a párosra kerekít],),), (47.07, 78.93,))

#kell(52mm)
#tabla([Szöveg], ([írd be], [eredmény],), (([#kod("\"Szia, $(név)!\"")], [az érték bekerül a szövegbe, zárójel nélkül #kod("név!") lenne a neve],), ([#kod("\"$(2 + 3)\"")], [#kod("\"5\"")],), ([#kod("\"a\" * \"b\"")], [#kod("\"ab\""), összefűzés],), ([#kod("\"ab\"^3")], [#kod("\"ababab\"")],), ([#kod("string(1, \" \", 2.", "5)")], [#kod("\"1 2.5\"")],), ([#kod("split(\"a,b\", \",\")")], [#kod("[\"a\", \"b\"]")],), ([#kod("join([\"a\", \"b\"], \"–\")")], [#kod("\"a–b\"")],), ([#kod("replace(\"alma\", \"a\" => \"e\")")], [#kod("\"elme\"")],), ([#kod("occursin(\"lm\", \"alma\")")], [#kod("true")],), ([#kod("lpad(7, 3, '0')")], [#kod("\"007\"")],), ([#kod("parse(Int, \"42\")")], [#kod("42")],), ([#kod("tryparse(Int, \"x\")")], [#kod("nothing"), kivétel nélkül],), ([#kod("r\"\\d+\"")], [reguláris kifejezés],), ([#kod("first(\"mohó\", 2)")], [#kod("\"mo\""), betűben számol],), ([#kod("eachline(\"f.", "txt\")")], [egy fájl sorai, egyenként],),), (45.03, 80.97,))

#kell(52mm)
#tabla([Tömbök], ([írd be], [eredmény],), (([#kod("[1, 2, 3]")], [oszlopvektor],), ([#kod("[1 2; 3 4]")], [kétszer kettes mátrix],), ([#kod("zeros(3)"), #kod("ones(2, 2)")], [csupa nulla, csupa egy],), ([#kod("fill(7, 3)")], [#kod("[7, 7, 7]")],), ([#kod("rand(3)"), #kod("randn(3)")], [egyenletes és normális véletlen],), ([#kod("collect(1:3)")], [tartományból tömb],), ([#kod("range(0, 1; length = 5)")], [öt egyenletesen osztott pont],), ([#kod("[n^2 for n in 1:", "5 if isodd(n)]")], [#kod("[1, 9, 25]")],), ([#kod("a[1]"), #kod("a[end]")], [az első és az utolsó elem],), ([#kod("a[2:3]")], [másolat két elemről],), ([#kod("@view a[2:3]")], [ablak, másolat nélkül],), ([#kod("m[:, 1]")], [az első oszlop],), ([#kod("a[a .> 1]")], [amelyik nagyobb egynél],), ([#kod("push!(a, 4)"), #kod("pop!(a)")], [elem a végére, elem a végéről],), ([#kod("sort(a)"), #kod("sort!(a)")], [rendezett másolat, rendezés helyben],), ([#kod("sin.(a)"), #kod("a .+ 1")], [elemenként],), ([#kod("@. a^2 + 1")], [pont minden műveletre],), ([#kod("sum(m; dims = 1)")], [oszloponkénti összeg],), ([#kod("vcat(a, b)"), #kod("hcat(a, b)")], [egymás alá, egymás mellé],), ([#kod("findmax(a)")], [a legnagyobb és a helye],), ([#kod("A \\ b")], [az #kod("A*x = b") egyenletrendszer megoldása],),), (58.99, 67.01,))

#tabla([Szótár, halmaz, bejárás], ([írd be], [eredmény],), (([#kod("d = Dict(\"a\" => 1)")], [szótár],), ([#kod("d[\"b\"] = 2")], [új kulcs],), ([#kod("get(d, \"c\", 0)")], [#kod("0"), ha nincs ilyen],), ([#kod("haskey(d, \"a\")")], [#kod("true")],), ([#kod("Set([1, 1, 2])")], [két elemű halmaz],), ([#kod("(x = 1, y = 2).", "x")], [#kod("1"), nevesített egyes],), ([#kod("for (k, v) in d")], [kulcs és érték együtt],), ([#kod("enumerate(a)")], [sorszám és elem],), ([#kod("zip(a, b)")], [két gyűjtemény párhuzamosan],), ([#kod("eachindex(a)")], [a tömb saját sorszámai],), ([#kod("map(f, a)"), #kod("filter(f, a)")], [átalakítás, válogatás],), ([#kod("sum(f, a)")], [összeg köztes tömb nélkül],), ([#kod("any(f, a)"), #kod("all(f, a)")], [van-⁠e olyan, mind olyan-⁠e],),), (59.37, 66.63,), egyben: true)

#tabla([Függvény és típus], ([írd be], [mi lesz belőle],), (([#kod("f(x) = x + 1")], [függvény egy sorban],), ([#kod("x -> x + 1")], [név nélküli függvény],), ([#kod("f(x, y = 2; szín = \"kék\")")], [alapérték és kulcsszó],), ([#kod("f(xs...)")], [bármennyi argumentum],), ([#kod("f(x::Real)")], [csak valós számra],), ([#kod("f(x::", "T, y::", "T) where {T}")], [két egyforma típusra],), ([#kod("struct P; x::", "Int; end")], [változtathatatlan típus],), ([#kod("mutable struct Q; x::", "Int; end")], [változtatható típus],), ([#kod("struct S <: Elvont end")], [altípus],), ([#kod("Union{Int, Missing}")], [vagy ez, vagy az],), ([#kod("x isa Number")], [típuspróba],), ([#kod("a |> f |> g")], [ugyanaz, mint #kod("g(f(a))")],), ([#kod("(f ∘ g)(x)")], [ugyanaz, mint #kod("f(g(x))")],),), (69.01, 56.99,), egyben: true)

#tabla([Vizsgálat és mérés], ([írd be], [mire jó],), (([#kod("@time f(x)")], [egyetlen futás, a fordítással együtt],), ([#kod("@btime f($x)")], [pontos idő, BenchmarkTools],), ([#kod("@allocated f(x)")], [hány bájtot foglalt],), ([#kod("@code_", "warntype f(x)")], [a kikövetkeztetett típusok],), ([#kod("@code_", "lowered f(x)"), #kod("@code_", "llvm f(x)")], [a fordítás lépcsői],), ([#kod("@profile f(x)")], [hol telik az idő],), ([#kod("@inferred f(x)")], [hibát ad, ha a típus bizonytalan],), ([#kod("typeof(x)"), #kod("supertype(T)")], [mi ez, és mi van fölötte],),), (63.62, 62.38,), egyben: true)

#tabla([Csomagok, a #kod("]") jel után], ([írd be], [mi történik],), (([#kod("activate .")], [az itteni mappa környezete],), ([#kod("add Név")], [telepítés],), ([#kod("add Név@1.2")], [megadott változat],), ([#kod("status"), #kod("status --", "outdated")], [mi van fent, és mi lehetne újabb],), ([#kod("update")], [frissítés az engedett határok között],), ([#kod("instantiate")], [a #kod("Manifest.toml") szerinti pontos állapot],), ([#kod("test")], [a csomag próbái],), ([#kod("dev ./Csomag")], [helyi mappa használata],), ([#kod("rm Név")], [eltávolítás],), ([#kod("gc")], [a már senkinek sem kellő fájlok törlése],),), (53.87, 72.13,), egyben: true)

#nagycim("Átállás", [Három tábla annak, aki Pythonból, R-ből vagy MATLAB-ból jön, és mindegyikhez az, ami a leginkább meglep.], jel: "B", ide: "fug-B")
A Python- és az R-oszlopot lefuttattam. A MATLAB-oszlop a nyelv leírásából való, azt nem volt mivel ellenőriznem.

#kell(52mm)
#tabla([Pythonból], ([Python, NumPy], [Julia],), (([#kod("x ** 2")], [#kod("x^2")],), ([#kod("7 // 2")], [#kod("7 ÷ 2"), negatívnál #kod("fld")],), ([#kod("a[0]"), #kod("a[-1]")], [#kod("a[1]"), #kod("a[end]")],), ([#kod("a[1:3]")], [#kod("a[2:3]")],), ([#kod("len(a)")], [#kod("length(a)")],), ([#kod("[x*x for x in a if x > 1]")], [#kod("[x*x for x in a if x > 1]")],), ([#kod("{\"a\": 1}")], [#kod("Dict(\"a\" => 1)")],), ([#kod("f\"{x:.2f}\"")], [#kod("@sprintf(\"%.", "2f\", x)")],), ([#kod("\"a\" + \"b\"")], [#kod("\"a\" * \"b\"")],), ([#kod("None")], [#kod("nothing")],), ([#kod("np.", "zeros((2, 3))")], [#kod("zeros(2, 3)")],), ([#kod("np.", "arange(0, 1, 0.", "1)")], [#kod("0:0.1:0.9")],), ([#kod("a * b")], [#kod("a .* b")],), ([#kod("A @ B")], [#kod("A * B")],), ([#kod("np.sin(a)")], [#kod("sin.(a)")],), ([#kod("A.sum(axis=0)")], [#kod("sum(A; dims = 1)")],), ([#kod("A.T")], [#kod("permutedims(A)"), számoknál #kod("A'")],), ([#kod("np.", "linalg.", "solve(A, b)")], [#kod("A \\ b")],), ([#kod("lambda x: x + 1")], [#kod("x -> x + 1")],), ([#kod("try … except Key", "Error")], [#kod("try … catch h"), benne #kod("h isa Key", "Error")],), ([#kod("with open(f) as g")], [#kod("open(f) do g … end")],), ([#kod("x.append(4)")], [#kod("push!(x, 4)")],), ([#kod("import numpy as np")], [#kod("import Linear", "Algebra as LA")],),), (54.78, 71.22,))

#doboz([Ami a legjobban meglep], [A ciklus nem lassú, nem kell elkerülni. A tömb kivágása másol, a NumPyé ablakot ad. A mátrix oszlopfolytonos, tehát a belső ciklus a sorokon fusson. A módszer nem az objektumé: nem #kod("a.sort()"), hanem #kod("sort!(a)"). A fájl tetején futó kód viszont lassú, ezért függvénybe való.])

#kell(52mm)
#tabla([R-ből], ([R], [Julia],), (([#kod("x <- 5")], [#kod("x = 5")],), ([#kod("c(1, 2, 3)")], [#kod("[1, 2, 3]")],), ([#kod("seq(0, 1, by = 0.", "25)")], [#kod("0:0.25:1")],), ([#kod("x[-1]")], [#kod("x[2:end]")],), ([#kod("x[x > 1]")], [#kod("x[x .> 1]")],), ([#kod("x * 2")], [#kod("x .* 2")],), ([#kod("paste0(\"a\", \"b\")")], [#kod("\"a\" * \"b\"")],), ([#kod("NA")], [#kod("missing")],), ([#kod("mean(x, na.", "rm = TRUE)")], [#kod("mean(skipmissing(x))")],), ([#kod("function(x) x + 1")], [#kod("x -> x + 1")],), ([#kod("sapply(x, f)")], [#kod("map(f, x)") vagy #kod("f.(x)")],), ([#kod("A %*% B")], [#kod("A * B")],), ([#kod("t(A)")], [#kod("permutedims(A)")],), ([#kod("solve(A, b)")], [#kod("A \\ b")],), ([#kod("colSums(A)")], [#kod("sum(A; dims = 1)")],), ([#kod("list(a = 1, b = \"x\")")], [#kod("(a = 1, b = \"x\")")],), ([#kod("df[df$v > 1, ]")], [#kod("df[df.", "v .> 1, :]")],), ([#kod("table(x)")], [#kod("countmap(x)"), StatsBase],), ([#kod("set.seed(1)")], [#kod("Random.", "seed!(1)")],),), (63.00, 63.00,))

#doboz([Ami a legjobban meglep], [A művelet magától nem elemenkénti, a pontot ki kell tenni. A függvény nem kap másolatot: ha a neve felkiáltójeles, az eredeti tömb változik meg. Negatív sorszám nem elhagyást jelent, hanem hibát ad. Az argumentumok nem lusták.])

#kell(52mm)
#tabla([MATLAB-ból], ([MATLAB], [Julia],), (([#kod("a(3)")], [#kod("a[3]")],), ([#kod("A(:, 1)")], [#kod("A[:, 1]")],), ([#kod("x.^2")], [#kod("x.^2")],), ([#kod("A'")], [#kod("A'")],), ([#kod("A \\ b")], [#kod("A \\ b")],), ([#kod("[1, 2, 3]")], [#kod("[1 2 3]") sorként, #kod("[1, 2, 3]") oszlopként],), ([#kod("zeros(3)")], [#kod("zeros(3, 3)")],), ([#kod("linspace(0, 1, 5)")], [#kod("range(0, 1; length = 5)")],), ([#kod("numel(A)")], [#kod("length(A)")],), ([#kod("size(A, 1)")], [#kod("size(A, 1)")],), ([#kod("~x")], [#kod("!x")],), ([#kod("x ~= y")], [#kod("x != y")],), ([#kod("% megjegyzés")], [#kod("# megjegyzés")],), ([#kod("@(x) x + 1")], [#kod("x -> x + 1")],), ([#kod("fprintf('%d\\n', n)")], [#kod("println(n)")],), ([#kod("tic; …; toc")], [#kod("@time …")],), ([#kod("parfor")], [#kod("Threads.@threads for")],),), (47.01, 78.99,))

#doboz([Ami a legjobban meglep], [Az #kod("a = b") nem másol. Ha a #kod("b") tömböt megváltoztatod, az #kod("a") is változik, másolathoz #kod("copy(b)") kell. A #kod("zeros(3)") nem mátrix, hanem háromelemű vektor. Egy fájlban több függvény is lehet, a fájl neve semmit sem jelent.])

#nagycim("Hibaüzenetek", [A leggyakoribbak, a valódi szövegükkel. Mindegyiket előidéztem, és melléírtam, mi szokott mögötte lenni.], jel: "C", ide: "fug-C")
#tabla([Név, típus, hívás], ([amit látsz], [mitől], [mit tégy],), (([#kod("Undef", "Var", "Error: x not defined in Main")], [elgépelt név, hiányzó #kod("using"), vagy a függvényen belül más a hatókör], [nézd meg a nevet, aztán az 5. fejezetet],), ([#kod("Method", "Error: no method matching +(::", "String, ::", "Int64)")], [ilyen típusokra nincs változat], [olvasd el a típusokat, gyakran szövegként jött be egy szám],), ([#kod("Method", "Error: objects of type Int64 are not callable")], [zárójel egy szám után, vagy felülírtál egy függvénynevet], [szorzójel kell, vagy új név],), ([#kod("Method", "Error: g(::", "Int64, ::", "Int64) is ambiguous")], [két változat egyformán illik], [írj egyet a közös esetre, ahogy az üzenet ajánlja],), ([#kod("Cannot convert an object of type String to…")], [a mező vagy a tömb más típust vár], [alakítsd át magad, például #kod("parse")],), ([#kod("Type", "Error: non-", "boolean (Missing) used in boolean context")], [hiányzó érték került egy #kod("if") feltételébe], [#kod("coalesce(x, false)") vagy #kod("ismissing")],), ([#kod("Field", "Error: type … has no field x")], [nincs ilyen mező], [#kod("fieldnames(typeof(x))")],), ([#kod("setfield!: immutable struct of type P cannot be changed")], [a #kod("struct") nem módosítható], [készíts újat, vagy legyen #kod("mutable")],),), (40.68, 44.64, 40.68,), egyben: true)

#tabla([Szám és tömb], ([amit látsz], [mitől], [mit tégy],), (([#kod("Bounds", "Error: attempt to access 3-", "element Vector{Int64} at index [4]")], [túl nagy sorszám, vagy nulláról indult a ciklus], [#kod("eachindex(a)")],), ([#kod("Dimension", "Mismatch: a has size (3,), b has size (2,)")], [eltérő méretek], [#kod("size") mindkettőre, aztán talán hiányzik egy pont],), ([#kod("Inexact", "Error: Int64(2.", "5)")], [az érték nem fér el veszteség nélkül], [mondd meg, hogyan kerekítsen: #kod("round(Int, x)")],), ([#kod("Domain", "Error with -", "1.", "0")], [a függvény ott nincs értelmezve], [valóban lehet negatív? akkor #kod("sqrt(complex(x))")],), ([#kod("Overflow", "Error: 21 is too large to look up in the table")], [túl nagy egész], [#kod("big(21)")],), ([#kod("Divide", "Error: integer division error")], [egész osztás nullával], [előbb ellenőrizd az osztót],), ([#kod("Singular", "Exception: matrix is singular")], [az egyenletrendszernek nincs egyetlen megoldása], [két sor vagy oszlop összefügg],), ([#kod("Argument", "Error: reducing over an empty collection is not allowed")], [üres gyűjtemény legnagyobbja], [#kod("maximum(a; init = …)")],), ([#kod("String", "Index", "Error: invalid index [3], valid nearby indices [2]=>'á', [4]=>'z'")], [ékezetes betű közepére mutat a sorszám], [#kod("nextind"), vagy #kod("collect(s)")],),), (52.43, 37.18, 36.41,), egyben: true)

#tabla([Fájl, csomag, fordítás], ([amit látsz], [mitől], [mit tégy],), (([#kod("Key", "Error: key \"b\" not found")], [nincs ilyen kulcs], [#kod("get(d, \"b\", alap)")],), ([#kod("System", "Error: opening file \"nincs.", "txt\": No such file or directory")], [rossz mappa], [#kod("pwd()"), #kod("joinpath(@_", "_DIR_", "_, …)")],), ([#kod("Argument", "Error: Package … not found in current path")], [nincs fent, vagy más a környezet], [#kod("] status"), aztán #kod("] add")],), ([#kod("Parse", "Error: … Expected end")], [elmaradt lezárás], [a nyíl a blokk #emph[elejére] mutat],), ([#kod("Stack", "Overflow", "Error")], [a függvény vég nélkül hívja magát], [hiányzik a leállító feltétel],), ([#kod("Task", "Failed", "Exception")], [egy feladatban dobott kivétel], [az igazi hiba a #kod("nested task error") után áll],), ([#kod("WARNING: Method definition … overwritten")], [kétszer töltötted be ugyanazt], [#kod("include") helyett csomag],),), (54.09, 32.84, 39.07,), egyben: true)

#lepesek([Ha egyik sem segít], ([Olvasd el az üzenet #emph[első] sorát, ne az utolsót], [A #kod("Stacktrace") listában keresd meg a legelső olyan sort, amelyik a te fájlodra mutat], [Másold ki a legkisebb példát, amely még mindig elromlik], [Indíts üres környezetet, és próbáld ki ott is], [Ha ott is rossz, írd meg a csomag hibajegyei közé, a #kod("versioninfo()") kimenetével együtt],), tol: 1)

#nagycim("Szójegyzék", [A könyv szavai az angol eredetivel. A leírásokban az angolt fogod látni.], jel: "D", ide: "fug-D")
#kell(52mm)
#tabla([A–E], ([magyarul], [angolul], [mit jelent], [fejezet],), (([ablak], [view], [egy tömb része másolat nélkül], [7],), ([alaprendszer képe], [system image], [előre lefordított alap, ezzel indul a nyelv], [16],), ([automatikus deriválás], [automatic differentiation], [pontos derivált programból, képlet nélkül], [12],), ([beágyazás], [inlining], [a hívott függvény törzse bekerül a hívó gépi kódjába], [15],), ([bejáró], [iterator], [amit egy #kod("for") végig tud járni], [8],), ([bővítmény], [extension], [kód, amely csak két csomag együttes jelenlétében töltődik be], [25],), ([csomag], [package], [változatszámmal és próbákkal ellátott kód], [24],), ([csomagtár], [registry], [a csomagok nyilvános jegyzéke], [24],), ([dobozolt érték], [boxed value], [érték, amely mellé a típusát is tárolni kell], [18],), ([duális szám], [dual number], [szám és deriváltja egy párban], [12],), ([előfordítás], [precompilation], [telepítéskor készülő gépi kód], [16],), ([elosztás], [dispatch], [a megfelelő metódus kiválasztása], [11],), ([elvont típus], [abstract type], [családnév: értéke nincs, csak alája tartozó típusai], [10],), ([első hívás ára], [latency, TTFX], [a fordítás miatti várakozás], [16],), ([érvénytelenítés], [invalidation], [kész gépi kód eldobása egy új metódus miatt], [16],),), (30.30, 30.30, 50.49, 16.54,))

#kell(52mm)
#tabla([F–M], ([magyarul], [angolul], [mit jelent], [fejezet],), (([feladat], [task], [félbehagyható és folytatható munka], [21],), ([foglalás], [allocation], [memória kérése a kupacból], [18],), ([folyamat], [process], [külön memóriával futó program], [22],), ([függvény], [function], [név, amelyhez metódusok tartoznak], [9],), ([gyenge függőség], [weak dependency], [csomag, amely ha ott van, jó, ha nincs, az is], [25],), ([hatókör], [scope], [ameddig egy név látszik], [5],), ([helyben], [in place], [új tömb nélkül, a régibe írva], [18],), ([kalózkodás], [type piracy], [idegen függvény bővítése idegen típusra], [11],), ([kétértelműség], [ambiguity], [két metódus egyformán illik], [11],), ([környezet], [environment], [a projektfájl és a jegyzék párosa], [24],), ([kupac], [heap], [a takarító által kezelt memória], [18],), ([köztes alak], [intermediate representation], [a kód a forrás és a gépi kód között], [15],), ([lebegőpontos szám], [floating point], [véges pontosságú valós szám], [4],), ([makró], [macro], [kódot kap, kódot ad], [14],), ([metódus], [method], [egy függvény változata adott típusokra], [9],), ([mintamunka], [precompile workload], [telepítéskor lefutó példa], [16],),), (26.86, 33.86, 48.91, 16.54,))

#kell(52mm)
#tabla([N–Z], ([magyarul], [angolul], [mit jelent], [fejezet],), (([nyesés], [trimming], [a nem használt kód kihagyása a programból], [28],), ([nyelvtani kiadás], [edition], [melyik szabály szerint olvassa a gép a fájlt], [35],), ([paraméteres típus], [parametric type], [típus, amelynek argumentuma van], [10],), ([párhuzamosság], [parallelism], [egyszerre több magon végzett munka], [21],), ([pontozás], [broadcasting], [művelet elemenként], [7],), ([szakosítás], [specialization], [külön gépi kód minden típushoz], [15],), ([szál], [thread], [közös memórián dolgozó végrehajtó], [21],), ([szerződés], [interface], [mely függvényeket kell megírni egy új típushoz], [13],), ([takarító], [garbage collector], [visszaveszi a már nem kellő memóriát], [18],), ([tulajdonság], [trait], [besorolás család helyett, függvénnyel], [13],), ([típuskövetkeztetés], [type inference], [a típusok kitalálása futás előtt], [15],), ([típusstabilitás], [type stability], [a válasz típusa a bemenet típusából kiderül], [17],), ([többszörös elosztás], [multiple dispatch], [választás minden argumentum típusa szerint], [11],), ([túlcsordulás], [overflow], [az egész szám körbefordul], [4],), ([vektorutasítás], [SIMD], [egy utasítás, több szám], [20],), ([verem], [stack], [a függvényhívások gyors memóriája], [18],), ([versenyhelyzet], [data race], [két szál ugyanazt írja, rend nélkül], [21],), ([világ kora], [world age], [melyik metódusokat látja egy futó hívás], [15],),), (35.46, 28.58, 47.66, 16.54,))

#nagycim("Mérések és a gép", [Minden szám, amelyet a könyv maga mért, egy helyen. Az abszolút érték a te gépeden más lesz, az arány valószínűleg hasonló.], jel: "E", ide: "fug-E")
#tabla([A gép], ([mi], [melyik],), (([gép], [Apple M2, négy gyors és négy takarékos mag, nyolc gigabájt memória],), ([rendszer], [macOS 27.3],), ([Julia], [1\.13.5, hivatalos fordítás, az összehasonlításban 1.10.14 és 1.14.0-⁠rc2],), ([Python, R, C], [Python NumPyval és Numbával, R 4.6.2, Apple clang #kod("-O2")],), ([napja], [2026\. december 28.],),), (27.41, 98.59,), egyben: true)

#tabla([Nyelvek egymás mellett], ([feladat], [Julia], [más], [fejezet],), (([Collatz egymillióig, egész program], [252 ms], [C 136 ms, Python 8351 ms], [1],), ([ugyanaz tízmillióig], [1638 ms], [C 1525 ms], [1],), ([csúszó átlag, egymillió elem], [1,73 ms], [C 1,75 ms], [27],), ([#kod("cos") egyetlen hívása], [5,2 ns], [C-ből hívva 3,75 ns, Pythonból hívva 220 ns], [27],), ([ugyanaz a ciklus lefordítva], [127,5 ms], [Numba 123,0 ms], [19],), ([Metropolis, egymillió lépés], [0,07 s], [Python 5,54 s], [31],), ([Kálmán-szűrő, naiv kód], [11,8 µs], [az ESA gépén MATLAB 11,4 µs, Julia 72,6 µs], [32],), ([üres program indulása], [78 ms], [Python 15 ms, R 116 ms], [34],), ([üres program memóriája], [181 MB], [Python 11 MB, R 64 MB], [34],),), (43.15, 15.22, 51.10, 16.54,), egyben: true)

#tabla([Várakozás, ezredmásodperc], ([mit], [1\.10.14], [1\.13.5], [1\.14.0-⁠rc2],), (([üres program], [137,7], [79,4], [24,0],), ([egyenletrendszer], [693,9], [450,9], [83,8],), ([CSV és DataFrames betöltése], [652,7], [411,1], [157,1],), ([első beolvasás], [1035,8], [1655,1], [403,9],), ([első összesítés], [57,5], [373,9], [89,0],), ([második beolvasás], [3,7], [2,6], [2,4],),), (57.12, 21.61, 19.34, 27.94,), egyben: true)

#tabla([Mennyit ér egy javítás], ([mit], [előtte], [utána], [fejezet],), (([globális helyett helyi változó], [74 ms], [4,5 ms], [5],), ([sorok helyett oszlopok szerint, 4000 × 4000], [33,6 ms], [14,1 ms], [7],), ([elvont mező helyett paraméteres], [31,5 ms], [0,12 ms], [17],), ([#kod("Dict{String,Any}") helyett struktúra], [70,4 ms], [0,86 ms], [17],), ([bedobozolt helyett tiszta változó], [12,6 ms], [0,09 ms], [17],), ([másolat helyett ablak, csúszó átlag], [1,31 ms], [0,46 ms], [18],), ([ablak helyett futó összeg], [0,46 ms], [0,05 ms], [18],), ([fájlolvasó, átírva], [99,6 ms], [6,4 ms], [19],), ([összeg vektorutasítással], [0,86 ms], [0,11 ms], [20],), ([mintamunka a parancshoz], [767 ms], [125 ms], [16],), ([sor szerinti helyett oszlop szerinti bejárás, tábla], [10,4 ms], [0,20 ms], [29],),), (73.34, 17.55, 17.55, 17.55,), egyben: true)

#tabla([Sok kéz], ([mit], [idő], [fejezet],), (([kétszázezer újraminta egy szálon], [145,6 ms], [21],), ([ugyanaz 2, 3, 4 szálon], [77,4, 53,8 és 41,2 ms], [21],), ([ugyanaz 6 és 8 szálon], [36,0 és 31,1 ms], [21],), ([négy külön folyamat indítása], [3,16 s], [22],), ([egy üres hívás másik folyamatban], [93 µs], [22],), ([nyolcvan megabájt átküldése], [9,7 ms], [22],), ([egymillió kocsi egy szálon], [13,5 s], [23],), ([ugyanaz nyolc szálon], [2,2 s], [23],), ([ugyanaz a grafikus kártyán], [0,019 s], [23],), ([az egy szálas, kötegelt változat], [3,8 s], [23],),), (60.78, 44.88, 20.35,), egyben: true)

#tabla([Önálló program], ([mit], [méret], [indulás],), (([nyesett köszönés], [1,35 MB, a mellé tett könyvtárakkal 51 MB], [23 ms],), ([nyesett #kod("homero"), adatokkal], [2,9 MB, a könyvtárakkal 42 MB], [33 ms],), ([ugyanaz a parancs Juliával], [–], [161 ms],),), (45.37, 62.99, 17.64,), egyben: true)

== Hogyan készültek

A rövid műveletek ideje a #kod("Benchmark", "Tools") csomag legkisebb vagy középső értéke. A hosszabbaké legalább kilenc friss folyamat mediánja, a mért program mellett más nagy munka nem futott. A Python a számításnál egyetlen szálat kapott. Ahol két változat eredményét hasonlítottam össze, ott előbb egyenlőségvizsgálat állt.

A mérések nyers adatai és a mérőprogramok a könyv #kod("05_", "KUTATAS/", "adat") és #kod("06_", "PELDAK/", "meres") mappájában vannak. A HungaroMet adatai a szolgálat honlapjáról valók. Az ő kérésük, hogy a forrás mindig szerepeljen: #emph[Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.]

#nagycim("Feladatok", [Huszonegy feladat, a fejezetek sorrendjében. Mindegyiknek van ellenőrizhető eredménye, tehát magadtól is megtudod, jó-⁠e.], jel: "F", ide: "fug-F")
A megoldások kész programként a #kod("06_", "PELDAK/", "feladatok/", "megoldasok.", "jl") fájlban állnak. Minden eredményhez próba is tartozik.

== Alapok

#lepesek([1–5. feladat, az első nyolc fejezethez], ([Mekkora a legnagyobb faktoriális, amely #kod("Int") típusban elfér? Mit csinál a #kod("factorial(21)"), és mit a #kod("prod(1:21)")?], [Add össze tízszer a #kod("0.1") értéket ciklussal. Miért nem egy lesz? Kapj pontosan egyet úgy, hogy csak a típust cseréled ki.], [Írj #kod("palindróma(s)") függvényt, amely nem törődik a szóközzel, az írásjellel és a nagybetűvel. Próbáld ki ezzel: #emph[Indul a görög aludni.]], [Készíts tízszer tízes szorzótáblát egyetlen sorban, ciklus nélkül. Mennyi az összes szám összege, és mennyi a főátlóé?], [Hány olyan nap volt Budapesten 1870 óta, amikor a középhőmérséklet pontosan 0,0 °C volt?],), tol: 1)

== Az elosztó és a motor

#lepesek([6–12. feladat, a 9–18. fejezethez], ([Írd meg a kő, papír, ollót #kod("if") nélkül, három típussal. Hány metódus kell hozzá legkevesebb?], [Készíts végtelen bejárót a Fibonacci-számokhoz (1, 2, 3, 5, …). Mennyi a négymilliónál kisebb páros tagok összege?], [Írj olyan tömbtípust, amelynek a vége után újra az eleje jön: #kod("k[0]") az utolsó elem. Hány metódus után működik rá a #kod("sum") és a pont?], [Legyen #kod("melyik(::", "Int, _)") és #kod("melyik(_, ::", "Int)"). Mit ad #kod("melyik(1, 2)")? Javítsd meg egyetlen új sorral.], [Miért bizonytalan a típusa ennek: #kod("f(x) = x > 0 ? x : 0")? Javítsd ki.], [Hány bájtot foglal #kod("sum(abs.(v))"), és hányat #kod("sum(abs, v)"), ha #kod("v") tízezer elemű?], [Írj #kod("részösszeg!(v)") függvényt, amely foglalás nélkül cseréli le a vektort a részösszegeire.],), tol: 6)

== Sok kéz és a műhely

#lepesek([13–16. feladat, a 21–27. fejezethez], ([Becsüld meg a π értékét tízmillió véletlen ponttal, több szálon. Az eredmény ne függjön attól, hány szál van.], [Számolj el százezerig nyolc szálon egy közös számlálóval. Rontsd el szándékosan, aztán javítsd meg.], [Hívd meg a C #kod("strlen") függvényét a #emph[mohó] szóra. Miért nem annyi, mint a #kod("length")?], [Írj saját kivételt, amely a rossz évszám mellé azt is kiírja, melyik évek jók.],), tol: 13)

== A munka

#lepesek([17–21. feladat, a 29–31. fejezethez], ([Melyik hónap melegedett Budapesten a legtöbbet 1961–1990 és 1991–2020 között, és melyik a legkevesebbet?], [Mikor volt a leghosszabb időszak, amikor minden nap fagypont alatt maradt a középhőmérséklet?], [Számold ki a kettő köbgyökét Newton módszerével úgy, hogy a deriváltat a gép adja.], [Mennyi az esélye, hogy huszonhárom ember közül kettő egy napon született? Képlettel és húszezer próbával.], [Fizess ki hat forintot 4, 3 és 1 forintos érmékkel, mindig a legnagyobbat adva. Miért rossz ez itt, és miért jó a magyar érméknél?],), tol: 17)

#kell(52mm)
#tabla([Eredmények], ([feladat], [eredmény],), (([1\.], [2 432 902 008 176 640 000. A #kod("prod(1:21)") már negatív],), ([2\.], [0,9999999999999999. A #kod("1//10") típussal pontosan 1],), ([3\.], [igaz, betűnként visszafelé is ugyanaz],), ([4\.], [3025 és 385],), ([5\.], [86],), ([6\.], [négy: három nyerő párosítás és egy általános #kod("false")],), ([7\.], [4 613 732],), ([8\.], [háromé: #kod("size"), #kod("getindex") és #kod("checkbounds")],), ([9\.], [#kod("MethodError"), mert kétértelmű. Kell egy #kod("melyik(::", "Int, ::", "Int)")],), ([10\.], [tört vagy egész is lehet. A #kod("0") helyére #kod("zero(x)") való],), ([11\.], [valamivel több mint 80 000 bájt, illetve nulla],), ([12\.], [az 1-⁠től 100-⁠ig terjedő számoknál az utolsó elem 5050],), ([13\.], [a megoldás hatvannégy számozott véletlenforrásával 3,14016],), ([14\.], [elemi művelettel 100 000, nélküle általában kevesebb],), ([15\.], [5 és 4: az #kod("ó") két bájt],), ([16\.], [#kod("RosszÉv: 1492 nincs az adatokban, 1870–2025 kell")],), ([17\.], [az augusztus, 1,88 fokkal, illetve az október, 0,27 fokkal],), ([18\.], [1929\. január 7-⁠től ötven nap],), ([19\.], [1,259921],), ([20\.], [50,7 százalék, a próbában 51,1],), ([21\.], [mohón három érme, jól kettő. A magyar sorral 1000 forintig jó],),), (21.90, 104.10,))

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "G", ide: "fug-G")
#block(above: 7mm, below: 3mm, sticky: true, fill: zold, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [A Julia hívásonként és típusonként fordít gépi kódot, a forrásban nem kell hozzá típust kiírni.], ide: "tet-1")
#regi([1.2], [Egyetlen magon, egész számokkal írt ciklusban ugyanolyan gyors, mint az optimalizált C.], ide: "tet-1")
#regi([1.3], [Az indulás és az első fordítás ezen a gépen együtt nagyjából százhúsz ezredmásodperc.], ide: "tet-1")
#regi([2.1], [A nyelv 2009-⁠ben indult, 2012. február 14-⁠én lett nyilvános, 1.0-⁠s változata 2018. augusztus 8-⁠án jelent meg.], ide: "tet-2")
#regi([2.2], [A többszörös elosztást nem a Julia találta fel, legalább 1986 óta ismert.], ide: "tet-2")
#regi([2.3], [Az 1.0 óta érvényes a visszafelé való összeférhetőség ígérete.], ide: "tet-2")
#regi([3.1], [A hivatalos telepítő a juliaup, vele több változat él meg egymás mellett.], ide: "tet-3")
#regi([3.2], [A sorszámozás egytől indul, a feltétel csak #kod("Bool") lehet, a szöveget a #kod("*") fűzi össze.], ide: "tet-3")
#regi([3.3], [A súgó, a csomagkezelő és a rendszer parancssora ugyanabban az ablakban van.], ide: "tet-3")
#regi([4.1], [Az #kod("Int64") túlcsordulása néma, és körbefordul.], ide: "tet-4")
#regi([4.2], [A #kod("Float64") nagyjából tizenhat értékes jegyet tárol, a tized nem pontos benne.], ide: "tet-4")
#regi([4.3], [Az eredmény típusa az argumentumok típusától függ, nem az értéküktől.], ide: "tet-4")
#regi([4.4], [A jel nélküli szorzás erősebben köt, mint az osztás.], ide: "tet-4")
#regi([5.1], [Az #kod("=") nevet köt az értékhez, nem másol.], ide: "tet-5")
#regi([5.2], [Fájl legfelső szintjén a ciklus új helyi nevet nyit, a parancssorban a meglévőt írja.], ide: "tet-5")
#regi([5.3], [Típus nélküli globális változó lassú, a függvény helyi változója nem az.], ide: "tet-5")
#regi([5.4], [A #kod("missing") a legtöbb műveletben továbbterjed.], ide: "tet-5")
#regi([6.1], [A szöveg UTF-8, a sorszám a bájté, a #kod("length") a betűké.], ide: "tet-6")
#regi([6.2], [Az összefűzés jele a #kod("*").], ide: "tet-6")
#regi([6.3], [A #kod("split") nem másol.], ide: "tet-6")
#regi([6.4], [A beépített rendezés nem ismeri a magyar ábécét.], ide: "tet-6")
#regi([7.1], [A tömbök egytől számozódnak, és oszloponként fekszenek a memóriában.], ide: "tet-7")
#regi([7.2], [A kivágás másol, a #kod("@view") nem.], ide: "tet-7")
#regi([7.3], [A pontozott műveletek egyetlen ciklussá olvadnak.], ide: "tet-7")
#regi([7.4], [Az üres #kod("[]") elemtípusa #kod("Any").], ide: "tet-7")
#regi([8.1], [A #kod("for") az #kod("iterate") függvényre fordul, és ami azt megvalósítja, minden bejáróval együttműködik.], ide: "tet-8")
#regi([8.2], [A #kod("Dict") sorrendje nem meghatározott.], ide: "tet-8")
#regi([8.3], [A zárójeles leírás nem készít tömböt.], ide: "tet-8")
#regi([8.4], [A #kod("reduce") nem ígér sorrendet, a #kod("foldl") igen.], ide: "tet-8")
#regi([9.1], [Egy függvénynek több metódusa lehet, és a hívás a legszűkebb illeszkedőt futtatja.], ide: "tet-9")
#regi([9.2], [A kulcsszavas argumentum nem vesz részt a választásban.], ide: "tet-9")
#regi([9.3], [Az alapérték külön metódust hoz létre.], ide: "tet-9")
#regi([9.4], [A függvény fejébe írt típus nem gyorsít.], ide: "tet-9")
#regi([10.1], [Értéke csak konkrét típusnak van, konkrét típusból nem lehet származtatni.], ide: "tet-10")
#regi([10.2], [A paraméteres típusok nem követik a paraméterük leszármazását: #kod("Vector{Int}") nem #kod("Vector{Real}").], ide: "tet-10")
#regi([10.3], [A #kod("Vector{<:", "Real}") a teljes csoport.], ide: "tet-10")
#regi([11.1], [A hívott metódust az összes helyzeti argumentum futás közbeni típusa dönti el, és a legszűkebb illeszkedő fut.], ide: "tet-11")
#regi([11.2], [Ha nincs legszűkebb, hiba keletkezik.], ide: "tet-11")
#regi([11.3], [Új típus és új művelet is hozzáadható a meglévő kód átírása nélkül.], ide: "tet-11")
#regi([11.4], [A túlterheléssel szemben itt az érték típusa dönt, nem a változóé.], ide: "tet-11")
#regi([12.1], [A #kod("struct") változtathatatlan, a kicsi, tiszta adatból álló példány nem kerül foglalásba.], ide: "tet-12")
#regi([12.2], [Egymezős csomagoló típusnak futás közben nincs költsége.], ide: "tet-12")
#regi([12.3], [A mezők elvont típusa lassít.], ide: "tet-12")
#regi([12.4], [Az általánosan megírt függvény új számfajtával is működik, ha annak megvannak a műveletei.], ide: "tet-12")
#regi([13.1], [A szerződések a kézikönyvben vannak leírva, a fordító nem ellenőrzi őket.], ide: "tet-13")
#regi([13.2], [Az #kod("Abstract", "Vector") szerződéséhez két metódus elég.], ide: "tet-13")
#regi([13.3], [A tulajdonság szerinti elosztás futás közben nem kerül semmibe.], ide: "tet-13")
#regi([13.4], [A #kod("public") és az #kod("export") megjelöli a vállalt neveket, de a többihez sem zárja el az utat.], ide: "tet-13")
#regi([14.1], [A makró a fordítás előtt fut, kifejezést kap és kifejezést ad vissza.], ide: "tet-14")
#regi([14.2], [A belső neveit a gép átnevezi, az #kod("esc") ezt kikapcsolja a megjelölt részre.], ide: "tet-14")
#regi([14.3], [A szövegjelölések, például az #kod("r\"…\""), makrók.], ide: "tet-14")
#regi([14.4], [Az #kod("eval") a modul legfelső szintjén dolgozik.], ide: "tet-14")
#regi([15.1], [A fordítás négy megnézhető lépésből áll.], ide: "tet-15")
#regi([15.2], [A típusok a futtatás előtt, a kódból derülnek ki.], ide: "tet-15")
#regi([15.3], [Minden új típusösszetételhez külön gépi kód készül az első híváskor.], ide: "tet-15")
#regi([15.4], [A futó függvény csak azokat a metódusokat látja, amelyek az indulásakor már léteztek.], ide: "tet-15")
#regi([16.1], [Az első hívás idejének szinte egésze fordítás, a második hívásé nem.], ide: "tet-16")
#regi([16.2], [Az 1.9-⁠es kiadás óta a gépi kód is lemezre menthető.], ide: "tet-16")
#regi([16.3], [Saját kis programnál a mintamunka 767-⁠ről 125 ezredmásodpercre rövidítette a futást.], ide: "tet-16")
#regi([16.4], [Más csomag betöltése érvényteleníthet kész kódot.], ide: "tet-16")
#regi([17.1], [A típusstabil függvény eredményének típusa a bemenetek típusából következik.], ide: "tet-17")
#regi([17.2], [Az elvont mező, a szótárból jövő adat és a dobozba zárt változó nyolcvan-kétszázötvenszeres lassulást okozott a mérésben.], ide: "tet-17")
#regi([17.3], [A külön függvénybe tett ciklus az adat forrásától függetlenül gyors.], ide: "tet-17")
#regi([18.1], [A változtathatatlan, tiszta adatból álló értékek tömbje folytonos a memóriában, a változtathatóké címek sora.], ide: "tet-18")
#regi([18.2], [A tömb kivágása másol, a nézet nem.], ide: "tet-18")
#regi([18.3], [A pontos értékadás a meglévő tömbbe ír.], ide: "tet-18")
#regi([18.4], [A takarító nemzedékes, több szálon jelöl, és nem mozgatja a tárgyakat.], ide: "tet-18")
#regi([19.1], [Egy program ideje eloszlás, a legkisebb és a középső érték a megbízható.], ide: "tet-19")
#regi([19.2], [Az állandó bemenet, a globális név és a helyben átírt adat meghamisítja a mérést.], ide: "tet-19")
#regi([19.3], [A Python a Numbával ezen a feladaton ugyanolyan gyors, mint a Julia.], ide: "tet-19")
#regi([19.4], [A mátrixszorzás sebessége a mögöttes könyvtáron múlik.], ide: "tet-19")
#regi([20.1], [A törtek összeadását a fordító nem rendezi át engedély nélkül, az egészekét igen.], ide: "tet-20")
#regi([20.2], [Az engedély itt nyolcszoros gyorsulást adott, és az eredmény pontosabb lett.], ide: "tet-20")
#regi([20.3], [A kész könyvtár a saját mátrixszorzásnál egy szálon is ötször gyorsabb.], ide: "tet-20")
#regi([20.4], [A #kod("\\") a mátrix alakjához választ módszert.], ide: "tet-20")
#regi([21.1], [A feladatok közti váltás várakozáskor történik, a párhuzamos számoláshoz induláskor kell szálakat kérni.], ide: "tet-21")
#regi([21.2], [A közös változó védelem nélküli írása rossz eredményt ad, hibaüzenet nélkül.], ide: "tet-21")
#regi([21.3], [Sorszámhoz kötött véletlennel az eredmény a szálak számától független.], ide: "tet-21")
#regi([21.4], [Ezen a gépen négy szál 3,5-⁠szeres, nyolc 4,7-⁠szeres gyorsulást adott.], ide: "tet-21")
#regi([22.1], [A dolgozó folyamat külön memóriával indul, függvényt és adatot csak küldve kap.], ide: "tet-22")
#regi([22.2], [Ezen a gépen négy szál és négy folyamat ugyanannyi idő alatt végzett, de a folyamatok indulása három másodperc, és dolgozónként 356 megabájt.], ide: "tet-22")
#regi([22.3], [A dolgozók közti forgalom alapesetben titkosítatlan.], ide: "tet-22")
#regi([23.1], [Ezen a gépen egymillió kocsira a kártya 42-⁠szer gyorsabb volt a legjobb processzoros változatnál, és 695-⁠ször egyetlen szálnál.], ide: "tet-23")
#regi([23.2], [Száz elemnél a processzor nyert.], ide: "tet-23")
#regi([23.3], [Az Apple kártyája nem számol dupla pontossággal.], ide: "tet-23")
#regi([24.1], [A #kod("Project.toml") a kérést, a #kod("Manifest.toml") a pontos állapotot rögzíti, a másodikból a környezet bájtra pontosan helyreállítható.], ide: "tet-24")
#regi([24.2], [Az új csomagot gép ellenőrzi, három nap várakozással, a kódot nem olvassa el senki kötelezően.], ide: "tet-24")
#regi([24.3], [A csomagtár közönséges csomagjainak 76 százaléka egy alatti változatszámú.], ide: "tet-24")
#regi([25.1], [A #kod("Test") modullal a csomag egyetlen paranccsal ellenőrizhető.], ide: "tet-25")
#regi([25.2], [A #kod("Homero") 340 vizsgálaton megy át, ebből háromszáz véletlen sorozat.], ide: "tet-25")
#regi([25.3], [A gyenge függőség csak akkor tölt be kódot, ha a másik csomag is jelen van.], ide: "tet-25")
#regi([26.1], [A verem első saját fájlra mutató sora a legjobb kiindulópont.], ide: "tet-26")
#regi([26.2], [Ezen a gépen egy elkapott kivétel hatvan mikromásodperc volt, a #kod("tryparse") hibás szövegre tizenhét nanomásodperc.], ide: "tet-26")
#regi([26.3], [Saját hibatípushoz egy struktúra és egy #kod("showerror") metódus kell.], ide: "tet-26")
#regi([27.1], [A #kod("@ccall") néhány nanomásodperc, és nem ellenőrzi a típusokat.], ide: "tet-27")
#regi([27.2], [A C-ben és a Juliában írt mozgóátlag sebessége ezen a gépen egy százalékon belül egyezett.], ide: "tet-27")
#regi([27.3], [A #kod("PythonCall") másolás nélkül osztja meg a tömböket a NumPy csomaggal.], ide: "tet-27")
#regi([28.1], [A nyesett program 1,3 MB és 23 ezredmásodperc alatt indul.], ide: "tet-28")
#regi([28.2], [A teljes parancs a táblázattal 2,9 MB, 33 ezredmásodperc.], ide: "tet-28")
#regi([28.3], [A kísérő könyvtárak hozzáadnak 40–50 MB-ot.], ide: "tet-28")
#regi([28.4], [Ahol a típus nem dönthető el, a fordítás hibával megáll.], ide: "tet-28")
#regi([29.1], [A 25 fokos napok évi átlaga Budapesten 12,4-⁠ről 24,6-⁠ra, Sopronban 3,3-⁠ról 11,2-⁠re nőtt a két harmincéves időszak között.], ide: "tet-29")
#regi([29.2], [A tábla soronkénti bejárása ötvenszer lassabb, mint az oszlopé.], ide: "tet-29")
#regi([30.1], [A differenciálegyenlet-megoldó alapbeállítással hat százalékot tévedett ezen a feladaton, a töréspontok megadásával és szigorúbb tűréssel hét jegyre pontos lett.], ide: "tet-30")
#regi([30.2], [A megoldón át vett derivált nyolc jegyre egyezett a képlettel.], ide: "tet-30")
#regi([30.3], [A mohó módszer öt vágányt használt, a legkevesebb négy.], ide: "tet-30")
#regi([31.1], [1981 óta Budapest évtizedenként 0,36–0,64 fokot melegszik, 95 százalékos sávval.], ide: "tet-31")
#regi([31.2], [A négy város adatából illesztett egyenes a holnapi napot 1,95 fok hibával jósolja, a neurális háló ennél nem jobb.], ide: "tet-31")
#regi([32.1], [A táblázat minden sorának a használó saját írása vagy előadása a forrása.], ide: "tet-32")
#regi([32.2], [Az ESA két függvényének gyors változata ezen a gépen ugyanannyi idő alatt futott, mint náluk.], ide: "tet-32")
#regi([33.1], [A tizenegy vizsgált hibából hat javítva van az 1.13.5-⁠ös kiadásban, öt megmaradt.], ide: "tet-33")
#regi([33.2], [A 2022-⁠es bírálat harminckét hibajegyéből harminc lezárva.], ide: "tet-33")
#regi([34.1], [Egy üres Julia-program 78 ezredmásodperc alatt indul és 181 MB memóriát foglal ezen a gépen, a Python 15 ezredmásodperc és 11 MB.], ide: "tet-34")
#regi([35.1], [Az 1.14-⁠es előzetes az itt leírt új elemeket tartalmazza, mindet lefuttattam.], ide: "tet-35")
#regi([35.2], [A nyelvtani kiadás a kézikönyv része.], ide: "tet-35")
#block(above: 7mm, below: 3mm, sticky: true, fill: okker, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.4], [A két nyelv problémája ma kisebb, mint 2012-⁠ben, mert a Pythonnak is vannak fordító kiegészítői.], ide: "tet-1")
#regi([1.5], [A Julia előnye ott a legnagyobb, ahol a számítás nem húzható rá kész könyvtári műveletekre.], ide: "tet-1")
#regi([2.4], [A nyelv sikerében az elosztásnak nagyobb része van, mint a sebességnek: aki a sebességért jön, a szerzők szerint emiatt marad.], ide: "tet-2")
#regi([3.4], [A nyitva tartott parancssor és a Revise a legtöbb embernek kényelmesebb, mint a program újra meg újra elindítása.], ide: "tet-3")
#regi([4.5], [Hétköznapi számításhoz a #kod("Float64") és az #kod("Int64") a jó választás; #kod("Float32") akkor, ha a memória vagy a grafikus kártya kéri.], ide: "tet-4")
#regi([5.5], [Rövid, függvényekbe szedett kódban a hatókör szabályai alig jönnek elő.], ide: "tet-5")
#regi([5.6], [Aki sokat ütközik beléjük, annak túl hosszú a fájlja.], ide: "tet-5")
#regi([6.5], [A legtöbb szövegfeldolgozáshoz a bejárás és a kereső függvények elegendők, sorszámmal ritkán kell számolni.], ide: "tet-6")
#regi([7.5], [A belső ciklus sorrendje nagy mátrixnál többszörös különbséget okoz, a pontos szorzó a gép gyorsítótárától függ.], ide: "tet-7")
#regi([8.5], [Egy keresés a szótárban ezen a gépen egy-három milliárdod másodperc, ezért ritkán érdemes helyette mást kitalálni.], ide: "tet-8")
#regi([9.5], [Ha egy függvényednek ötnél több helye van a hívásban, valószínűleg típus akar lenni belőle.], ide: "tet-9")
#regi([10.4], [A legtöbb csomag megél egy-két szintnyi elvont típussal.], ide: "tet-10")
#regi([10.5], [A mély fa ritkán hasznos, mert egy típusnak csak egy közvetlen őse lehet.], ide: "tet-10")
#regi([11.5], [A csomagok összeilleszthetőségének ez a fő oka.], ide: "tet-11")
#regi([11.6], [A nyelv szerzői és a legtöbb bírálója ebben egyetért.], ide: "tet-11")
#regi([12.5], [Ha egy programban kétféle mennyiség keveredhet, a két külön típus olcsóbb, mint a hiba, amelyet megelőz.], ide: "tet-12")
#regi([13.5], [Aki a típusát egy ismert szerződéshez igazítja, tízszer annyi működő függvényt kap, mint amennyit megírt.], ide: "tet-13")
#regi([14.5], [Egy átlagos program saját makró nélkül is megvan.], ide: "tet-14")
#regi([14.6], [Használni sokat használ belőlük.], ide: "tet-14")
#regi([15.5], [A gyorsaság nem a fordító különleges ügyességéből jön, hanem abból, hogy a nyelv tervezése a típusokat időben kideríthetővé teszi.], ide: "tet-15")
#regi([15.6], [A szerzők is így írják le.], ide: "tet-15")
#regi([16.5], [Az 1.14-⁠es kiadás a gépemen mért adatok szerint az indulást harmadára, az első beolvasást negyedére rövidíti.], ide: "tet-16")
#regi([16.6], [Végleges változaton még meg kell ismételni.], ide: "tet-16")
#regi([17.4], [A két-három ismert típus között váltó változó a mai fordítónál már nem okoz mérhető lassulást.], ide: "tet-17")
#regi([17.5], [Régebbi útmutató ezért túloz.], ide: "tet-17")
#regi([18.5], [A legtöbb lassú, de típusstabil programban a kivágott másolatok a fő bűnösök.], ide: "tet-18")
#regi([19.5], [Aki először méri meg a programját, az idő nagy részét egyetlen sorban találja, és nem ott, ahol kereste.], ide: "tet-19")
#regi([20.5], [A kézzel írt #kod("@inbounds") a mai fordítónál ritkán hoz annyit, amennyit kockáztat.], ide: "tet-20")
#regi([21.5], [Egy átlagos adatelemző munkában a szálak bevetése előtt a foglalások csökkentése többet hoz.], ide: "tet-21")
#regi([22.4], [Egyetlen asztali gépen a legtöbb feladatra a szálak elegek, a folyamatok ott jönnek jól, ahol egy könyvtár nem szálbiztos.], ide: "tet-22")
#regi([23.4], [Ha a feladatod sok egyforma, egymástól független számítás legalább tízezer elemen, a kártya megéri.], ide: "tet-23")
#regi([23.5], [Ha kicsi vagy szerteágazó, nem.], ide: "tet-23")
#regi([24.4], [Ha mindkét fájl megvan, egy 2018 utáni környezet a saját korabeli Juliájával ma is nagy eséllyel újraéleszthető.], ide: "tet-24")
#regi([25.4], [Egy törvényt ellenőrző véletlen próba több hibát talál, mint ugyanannyi idő alatt írt kézi példa.], ide: "tet-25")
#regi([26.4], [A hibák nagy részét rövidebb idő alatt megtalálod a bemenet felezésével, mint hibakeresővel.], ide: "tet-26")
#regi([27.4], [Meglévő Python-programban a legjobb belépő a #kod("juliacall") és egyetlen lassú függvény kicserélése.], ide: "tet-27")
#regi([28.5], [Kis, világos típusú eszközökre a nyesés már használható.], ide: "tet-28")
#regi([28.6], [Grafikonrajzoló vagy bővíthető programra egyelőre a teljes csomagolás való.], ide: "tet-28")
#regi([29.3], [A legtöbb feladathoz a #kod("Plots") elég.], ide: "tet-29")
#regi([29.4], [Folyóiratba, plakátra a #kod("Makie") megéri a hosszabb tanulást.], ide: "tet-29")
#regi([30.4], [Törött jobb oldalú egyenletnél mindig add meg a töréspontokat.], ide: "tet-30")
#regi([30.5], [Minden eredményt nézz meg legalább két tűréssel.], ide: "tet-30")
#regi([31.3], [Szokatlan modellhez, saját ciklushoz a Julia kényelmesebb, mint a kétnyelvű megoldások.], ide: "tet-31")
#regi([32.3], [A Julia erős területe a szimuláció, az optimalizálás és a saját modellek világa.], ide: "tet-32")
#regi([32.4], [Iparban ott jelenik meg, ahol a számítás maga a termék része.], ide: "tet-32")
#regi([33.3], [A legtöbb mai hiba a számtartomány szélén és ritka típusoknál jön elő.], ide: "tet-33")
#regi([33.4], [Közönséges #kod("Float64") tömbökkel ritkán találkozol velük.], ide: "tet-33")
#regi([34.2], [A döntés ritkán a nyelven múlik, inkább azon, hogy hol van a könyvtár, és ki tartja karban a kódot.], ide: "tet-34")
#regi([35.3], [A következő évek iránya a kisebb, gyorsabban induló program és a szigorúbb ellenőrzés.], ide: "tet-35")
#block(above: 7mm, below: 3mm, sticky: true, fill: bor, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.6], [Mennyit ér egy csapatnak, ha a kutató és a fejlesztő ugyanazt a kódot olvassa? Erre sok történet van, de ellenőrzött összehasonlítás alig.], ide: "tet-1")
#regi([2.5], [Mennyire függ a nyelv jövője a JuliaHubtól? A szabályzat szerint semennyire, az emberek szerint valamennyire.], ide: "tet-2")
#regi([3.5], [Szerkesztő, Pluto vagy Jupyter? Ízlés dolga, és a csapaté.], ide: "tet-3")
#regi([4.6], [Kellene-⁠e a túlcsordulásra legalább próbák közben figyelmeztetés? A nyelvben ma nincs ilyen kapcsoló.], ide: "tet-4")
#regi([5.7], [Jó-⁠e, hogy a parancssor és a fájl másképp viselkedik? Az 1.0 egységes volt és szigorú, az 1.5 engedett. A vita azóta elcsendesedett, de nem dőlt el.], ide: "tet-5")
#regi([6.6], [A szabványos könyvtárban nincs nyelvenkénti rendezés, és a csomagtár tizenötezer neve között sem találtunk magyar szabályokat ismerő megoldást.], ide: "tet-6")
#regi([7.6], [Az egytől számozásról szóló vitának nincs mérhető tartalma. Aki két nyelvben dolgozik, mindkét irányban fog tévedni.], ide: "tet-7")
#regi([8.6], [Kellene-⁠e a nyelvnek figyelmeztetnie, ha egy egyszer bejárható sorozatot másodszor is bejársz? Ma semmi sem jelzi, és ebből valódi hibák lettek~#hiv(42).], ide: "tet-8")
#regi([9.6], [Hol a határ egy név jelentésének tágítása és a visszaélés között? A nyelv nem mondja meg, a csomagok szerzői között vita van róla.], ide: "tet-9")
#regi([10.6], [Kellene-⁠e a nyelvbe több ős vagy ellenőrzött szerződés? Régi kérés, több terv is készült rá, döntés nincs.], ide: "tet-10")
#regi([11.7], [Ellenőrizhető-⁠e előre, hogy két, egymásról nem tudó csomag együtt helyes eredményt ad? Ma csak próbával.], ide: "tet-11")
#regi([12.6], [Hány ilyen számfajta használható egyszerre, egymásba ágyazva, hogy az eredmény is helyes maradjon? Párosításonként kell kipróbálni.], ide: "tet-12")
#regi([13.6], [Lesz-⁠e a nyelvben valaha ellenőrzött szerződés? A Julia 2.0-⁠ról szóló beszélgetésekben rendre előkerül, kiadási terv nem tartalmazza.], ide: "tet-13")
#regi([14.7], [Hol kezdődik az új jelölés haszna? A JuMP és a statisztikai képletek bizonyítottak, sok kisebb makrónyelv viszont a szerzőjén kívül senkinek sem vált be.], ide: "tet-14")
#regi([15.7], [Mennyit nyerne a nyelv, ha a futás közben megfigyelt típusokat is felhasználná, ahogy a JavaScript motorjai teszik? Mért választ nem találtam rá.], ide: "tet-15")
#regi([16.7], [Lehet-⁠e a nyitottság és az előre fordítás ellentétét teljesen feloldani? A mai válasz: annyira, amennyire a csomagok szerzői fegyelmezettek.], ide: "tet-16")
#regi([17.6], [Szóljon-⁠e a nyelv magától, ha egy belső ciklus bizonytalan? Ma nem szól, a JET és a #kod("@code_", "warntype") csak akkor felel, ha kérdezik.], ide: "tet-17")
#regi([18.6], [Mikor tudja majd a fordító magától elhagyni a rövid életű tömböket? A kis változtatható struktúráknál ma is megteszi, a tömböknél csak néha.], ide: "tet-18")
#regi([19.6], [Mennyit mond egy kis próba egy nagy programról? A gyorsítótárak és a takarító miatt sokszor keveset.], ide: "tet-19")
#regi([20.6], [Mennyit lehet még nyerni az Apple mátrixegységével a Juliából közvetlenül? A gyártó az utasításait nem teszi közzé, a könyvtárán át használható.], ide: "tet-20")
#regi([21.6], [Kap-⁠e a nyelv valaha védelmet a verseny ellen? A futó feladatok szabályos megszakításán dolgoznak, a versenyhelyzet fordításkori kizárása nincs a tervek között.], ide: "tet-21")
#regi([22.5], [Marad-⁠e a #kod("Distributed") a nagy gépek eszköze, vagy a gyakorlatban végleg átveszi a helyét az MPI? A legnagyobb futások szerzői saját megoldásokat építettek.], ide: "tet-22")
#regi([23.6], [Mennyit ér a gyártófüggetlen mag a gyártó saját eszközeihez képest? Az én egyetlen kártyámon ezt nem lehet eldönteni.], ide: "tet-23")
#regi([24.5], [Elég-⁠e a három nap és a névtávolság egy eltökélt támadó ellen? A csomagtár leírása szerint 2024 áprilisáig egyszer sem kellett kártékony kód miatt változatot törölni, de ez nem bizonyíték.], ide: "tet-24")
#regi([25.5], [Mennyit ér a JET vakriasztásokkal együtt egy nagy, régi csomagban? A kis csomagnál megérte; nagynál a riasztások száma maga is teher.], ide: "tet-25")
#regi([26.5], [Kellene-⁠e a nyelvben olyan függvényfejléc, amely kimondja, milyen hibát dobhat a hívás? Ma csak a leírásból derül ki, ha valaki leírta.], ide: "tet-26")
#regi([27.5], [Meddig maradnak egyszerre jók a két nyelv tömbjei? A szabad szálú Python és a Julia szálai együtt még új terület, én nem próbáltam.], ide: "tet-27")
#regi([28.7], [Meddig marad kísérleti? Az 1.14-⁠es kiadásban a kapcsoló a Julia parancssorából a külön csomagba költözik, ez a rendeződés jele, de ígéret nincs.], ide: "tet-28")
#regi([29.5], [Mennyi ebből a város növekedése, és mennyi az éghajlat? A budapesti mérőhely körül száz év alatt sok minden beépült. Ezt a sorok magukban nem döntik el.], ide: "tet-29")
#regi([30.6], [A valódi gurulás szélfüggő, hőmérsékletfüggő, és a kocsi ellenállása guruláskor is változik. Ez a modell gondolkodni jó, fékezni nem.], ide: "tet-30")
#regi([31.4], [A modell független zajt feltételez az évek között. A maradék gyenge összefüggést mutat, a valódi sáv ezért valamivel szélesebb lehet.], ide: "tet-31")
#regi([32.5], [Hányan használják? Az egymilliós szám a fejlesztőkhöz közel álló közleményből való, módszer nélkül. Ne számíts rá.], ide: "tet-32")
#regi([33.5], [Hogy a Julia több hibát tartalmaz-⁠e, mint a Python vagy az R számoló könyvtárai, arra nem találtam mérést. Aki biztosat állít, bármelyik irányban, az érzésből beszél.], ide: "tet-33")
#regi([34.3], [Tíz év múlva is lesz-⁠e elég fejlesztője a kisebb csomagoknak? Ezt a nyelv egyik legnagyobb kockázatának tartom, és számot nem tudok mellé tenni.], ide: "tet-34")
#regi([35.4], [Terv nincs közzétéve. Ami ebben a fejezetben a jövőről áll, azt a végleges kiadásnál ellenőrizd.], ide: "tet-35")
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "H", ide: "fug-H")
#regi([1], [ASML: #emph[How We Made Julia Make Microchips.] JuliaCon 2026. #link("https://pretalx.com/juliacon-2026/talk/YNFSLT/")[https:\/​\/​pretalx.com\/​juliacon-2026\/​talk\/​YNFSLT\/]], cimke: "f1")
#regi([2], [Belyakova, J. és mtsai: World Age in Julia. Optimizing Method Dispatch in the Presence of Eval. #emph[Proceedings of the ACM on Programming Languages], 4 (2020) OOPSLA, 1–26. #link("https://doi.org/10.1145/3428275")[doi~10\.1145\/​3428275]], cimke: "f2")
#regi([3], [Besard, T. – Foket, C. – De Sutter, B.: Effective Extensible Programming. Unleashing Julia on GPUs. #emph[IEEE Transactions on Parallel and Distributed Systems], 30 (2019) 4, 827–841. #link("https://doi.org/10.1109/tpds.2018.2872064")[doi~10\.1109\/​tpds.2018.2872064]], cimke: "f3")
#regi([4], [Bezanson, J. és mtsai: Julia: Dynamism and Performance Reconciled by Design. #emph[Proceedings of the ACM on Programming Languages], 2 (2018) OOPSLA, 1–23. #link("https://doi.org/10.1145/3276490")[doi~10\.1145\/​3276490]], cimke: "f4")
#regi([5], [Bezanson, J. – Chen, J. – Karpinski, S. – Shah, V. B. – Edelman, A.: Array Operators Using Multiple Dispatch. #emph[ACM SIGPLAN ARRAY], 2014, 56–61. #link("https://doi.org/10.1145/2627373.2627383")[doi~10\.1145\/​2627373.2627383]. A 11. fejezet táblája a szerzők későbbi kéziratából való, arXiv 1411.1607.], cimke: "f5")
#regi([6], [Bezanson, J. – Edelman, A. – Karpinski, S. – Shah, V. B.: Julia: A Fresh Approach to Numerical Computing. #emph[SIAM Review], 59 (2017) 1, 65–98. #link("https://doi.org/10.1137/141000671")[doi~10\.1137\/​141000671]], cimke: "f6")
#regi([7], [Bezanson, J. – Karpinski, S. – Shah, V. B. – Edelman, A.: #emph[Why We Created Julia.] 2012. február 14. #link("https://julialang.org/blog/2012/02/why-we-created-julia/")[https:\/​\/​julialang.org\/​blog\/​2012\/​02\/​why-we-created-julia\/]], cimke: "f7")
#regi([8], [Bishnu, S. – Strauss, R. R. – Petersen, M. R.: Comparing the Performance of Julia on CPUs versus GPUs and Julia-MPI versus Fortran-MPI. #emph[Geoscientific Model Development], 16 (2023), 5539–5559. #link("https://doi.org/10.5194/gmd-16-5539-2023")[doi~10\.5194\/​gmd-16-5539-2023]], cimke: "f8")
#regi([9], [Bobrow, D. G. – Kahn, K. – Kiczales, G. – Masinter, L. – Stefik, M. – Zdybel, F.: CommonLoops. Merging Lisp and Object-Oriented Programming. #emph[OOPSLA], 1986, 17–29. #link("https://doi.org/10.1145/28697.28700")[doi~10\.1145\/​28697.28700]], cimke: "f9")
#regi([10], [Bouchet-Valat, M. – Kamiński, B.: DataFrames.jl. Flexible and Fast Tabular Data in Julia. #emph[Journal of Statistical Software], 107 (2023) 4. #link("https://doi.org/10.18637/jss.v107.i04")[doi~10\.18637\/​jss.v107.i04]], cimke: "f10")
#regi([11], [Bustamante Faúndez, P. A.: #emph[Introducing the Hispanic community to Julia.] JuliaCon 2020. #link("https://pretalx.com/juliacon2020/talk/VPUS7J/")[https:\/​\/​pretalx.com\/​juliacon2020\/​talk\/​VPUS7J\/] A könyv: #link("https://juliaintro.github.io/IntroAJulia.jl/introAjulia.pdf")[https:\/​\/​juliaintro.github.io\/​IntroAJulia.jl\/​introAjulia.pdf]], cimke: "f11")
#regi([12], [Capolupo, F. – Markus, F.: #emph[Can Julia Land on the Moon? On the Development of a GNC Simulation Framework for the Argonaut Lunar Lander.] 2026. #link("https://arxiv.org/abs/2609.03843")[https:\/​\/​arxiv.org\/​abs\/​2609.03843]], cimke: "f12")
#regi([13], [Christ, S. – Schwabeneder, D. – Rackauckas, C. – Borregaard, M. K. – Breloff, T.: Plots.jl. A User Extendable Plotting API for the Julia Programming Language. #emph[Journal of Open Research Software], 11 (2023) 5. #link("https://doi.org/10.5334/jors.431")[doi~10\.5334\/​jors.431]], cimke: "f13")
#regi([14], [Cranmer, M.: #emph[Modelling Julia in Lean.] #link("https://github.com/MilesCranmer/julia-in-lean")[https:\/​\/​github.com\/​MilesCranmer\/​julia-in-lean]], cimke: "f14")
#regi([15], [Danisch, S. – Krumbiegel, J.: Makie.jl. Flexible High-Performance Data Visualization for Julia. #emph[Journal of Open Source Software], 6 (2021) 65, 3349. #link("https://doi.org/10.21105/joss.03349")[doi~10\.21105\/​joss.03349]], cimke: "f15")
#regi([16], [Del Negro, M. – Giannoni, M. – Li, P. – Moszkowski, E. – Smith, M.: The FRBNY DSGE Model Meets Julia. #emph[Liberty Street Economics], 2015. december 3. #link("https://libertystreeteconomics.newyorkfed.org/2015/12/the-frbny-dsge-model-meets-julia/")[https:\/​\/​libertystreeteconomics.newyorkfed.org\/​2015\/​12\/​the-frbny-dsge-model-meets-julia\/]], cimke: "f16")
#regi([17], [Diegelman, J.: #emph[Modeling Spacecraft Separation Dynamics in Julia.] SIAM Conference on Computational Science and Engineering, 2021. #link("https://ntrs.nasa.gov/citations/20210010511")[https:\/​\/​ntrs.nasa.gov\/​citations\/​20210010511]], cimke: "f17")
#regi([18], [Eschle, J. és mtsai: Potential of the Julia Programming Language for High Energy Physics Computing. #emph[Computing and Software for Big Science], 7 (2023) 1, 10. #link("https://doi.org/10.1007/s41781-023-00104-⁠x")[doi~10\.1007\/​s41781-023-00104-⁠x]], cimke: "f18")
#regi([19], [Fjelde, T. E. és mtsai: Turing.jl. A General-Purpose Probabilistic Programming Language. #emph[ACM Transactions on Probabilistic Machine Learning], 1 (2025) 3, 1–48. #link("https://doi.org/10.1145/3711897")[doi~10\.1145\/​3711897]], cimke: "f19")
#regi([20], [Gjersvik, A. – Moss, R. J.: A Parallel Simulation Approach to ACAS X Development. #emph[IEEE High Performance Extreme Computing Conference], 2019, 1–6. #link("https://doi.org/10.1109/HPEC.2019.8916301")[doi~10\.1109\/​HPEC.2019.8916301]], cimke: "f20")
#regi([21], [Ingalls, D. H. H.: A Simple Technique for Handling Multiple Polymorphism. #emph[ACM SIGPLAN Notices], 21 (1986) 11, 347–349. #link("https://doi.org/10.1145/960112.28732")[doi~10\.1145\/​960112.28732]], cimke: "f21")
#regi([22], [Johnson, D.: #emph[Firestorm SIMD and FP Instructions.] Az Apple magjainak mért utasításidői. #link("https://dougallj.github.io/applecpu/firestorm-simd.html")[https:\/​\/​dougallj.github.io\/​applecpu\/​firestorm-simd.html]], cimke: "f22")
#regi([23], [Julia developers: #emph[Announcing the release of Julia 1.0.] 2018. augusztus 8. #link("https://julialang.org/blog/2018/08/one-point-zero/")[https:\/​\/​julialang.org\/​blog\/​2018\/​08\/​one-point-zero\/]], cimke: "f23")
#regi([24], [Julia Discourse: #emph[Where is Julia heading? Lack of clarity about priorities, long-term direction and governance.] 2025. november 7. #link("https://discourse.julialang.org/t/where-is-julia-heading-lack-of-clarity-about-priorities-long-term-direction-and-governance/133734")[https:\/​\/​discourse.julialang.org\/​t\/​where-is-julia-heading-lack-of-clarity-about-priorities-long-term-direction-and-governance\/​133734]], cimke: "f24")
#regi([25], [Julia, kézikönyv: #emph[Multi-processing and Distributed Computing.] #link("https://docs.julialang.org/en/v1/manual/distributed-computing/")[https:\/​\/​docs.julialang.org\/​en\/​v1\/​manual\/​distributed-computing\/]], cimke: "f25")
#regi([26], [Julia, kézikönyv: #emph[Scope of Variables.] #link("https://docs.julialang.org/en/v1/manual/variables-and-scoping/")[https:\/​\/​docs.julialang.org\/​en\/​v1\/​manual\/​variables-and-scoping\/]], cimke: "f26")
#regi([27], [Julia: #emph[Julia Governance.] #link("https://julialang.org/governance/")[https:\/​\/​julialang.org\/​governance\/]], cimke: "f27")
#regi([28], [Julia: #emph[Julia User and Developer Survey 2025.] #link("https://julialang.org/assets/2025-⁠julia-user-developer-survey.pdf")[https:\/​\/​julialang.org\/​assets\/​2025-⁠julia-user-developer-survey.pdf]], cimke: "f28")
#regi([29], [Julia: #emph[Julia v1.15 Release Notes.] A fejlesztői ág jegyzete, 2026. decemberi állapot. #link("https://github.com/JuliaLang/julia/blob/master/NEWS.md")[https:\/​\/​github.com\/​JuliaLang\/​julia\/​blob\/​master\/​NEWS.md]], cimke: "f29")
#regi([30], [Julia: #emph[THIRDPARTY.md.] A mellékelt könyvtárak feltételei. #link("https://github.com/JuliaLang/julia/blob/master/THIRDPARTY.md")[https:\/​\/​github.com\/​JuliaLang\/​julia\/​blob\/​master\/​THIRDPARTY.md]], cimke: "f30")
#regi([31], [JuliaGPU: #emph[JuliaGPU.] #link("https://juliagpu.org/")[https:\/​\/​juliagpu.org\/]], cimke: "f31")
#regi([32], [JuliaLang: #emph[JuliaC.jl.] #link("https://github.com/JuliaLang/JuliaC.jl")[https:\/​\/​github.com\/​JuliaLang\/​JuliaC.jl]], cimke: "f32")
#regi([33], [JuliaLang: #emph[Security Advisories.] #link("https://github.com/JuliaLang/SecurityAdvisories.jl")[https:\/​\/​github.com\/​JuliaLang\/​SecurityAdvisories.jl]], cimke: "f33")
#regi([34], [JuliaRegistries: #emph[General.] A csomagok nyilvános jegyzéke, saját számlálás a 2026. december 28-⁠i állapoton. #link("https://github.com/JuliaRegistries/General")[https:\/​\/​github.com\/​JuliaRegistries\/​General]], cimke: "f34")
#regi([35], [Kidger, P.: #emph[JAX vs Julia (vs PyTorch).] 2022. május 3. #link("https://kidger.site/thoughts/jax-vs-julia/")[https:\/​\/​kidger.site\/​thoughts\/​jax-vs-julia\/]], cimke: "f35")
#regi([36], [Kopacz A. – Tasnádi Z. – Csató L.: Számítógépes modellezés „Julia” nyelvben. #emph[XXIII. Enelko – XXXII. SzámOkt], Erdélyi Magyar Műszaki Tudományos Társaság, 2022. #link("https://ojs.emt.ro/enelko-szamokt/article/view/1135")[https:\/​\/​ojs.emt.ro\/​enelko-szamokt\/​article\/​view\/​1135]], cimke: "f36")
#regi([37], [Lara, J. D. és mtsai: #emph[PowerSimulations.jl. A Power Systems Operations Simulation Library.] 2024. #link("https://arxiv.org/abs/2404.03074")[https:\/​\/​arxiv.org\/​abs\/​2404.03074]], cimke: "f37")
#regi([38], [Lubin, M. – Dowson, O. – Garcia, J. D. – Huchette, J. – Legat, B. – Vielma, J. P.: JuMP 1.0. Recent Improvements to a Modeling Language for Mathematical Optimization. #emph[Mathematical Programming Computation], 15 (2023) 3, 581–589. #link("https://doi.org/10.1007/s12532-023-00239-3")[doi~10\.1007\/​s12532-023-00239-3]], cimke: "f38")
#regi([39], [Metropolis, N. – Rosenbluth, A. W. – Rosenbluth, M. N. – Teller, A. H. – Teller, E.: Equation of State Calculations by Fast Computing Machines. #emph[The Journal of Chemical Physics], 21 (1953) 6, 1087–1092. #link("https://doi.org/10.1063/1.1699114")[doi~10\.1063\/​1.1699114]], cimke: "f39")
#regi([40], [Muschevici, R. – Potanin, A. – Tempero, E. – Noble, J.: Multiple Dispatch in Practice. #emph[OOPSLA], 2008, 563–582. #link("https://doi.org/10.1145/1449764.1449808")[doi~10\.1145\/​1449764.1449808]], cimke: "f40")
#regi([41], [Nissen, J. N.: #emph[Cancellation in Julia 1.14.] 2026. november 4. #link("https://viralinstruction.com/posts/cancellation/")[https:\/​\/​viralinstruction.com\/​posts\/​cancellation\/]], cimke: "f41")
#regi([42], [Nissen, J. N.: #emph[What’s Bad about Julia?] 2021. július 25., frissítve 2026. november 6-⁠án. #link("https://viralinstruction.com/posts/badjulia/")[https:\/​\/​viralinstruction.com\/​posts\/​badjulia\/]], cimke: "f42")
#regi([43], [Pelenitsyn, A. – Belyakova, J. – Chung, B. – Tate, R. – Vitek, J.: Type Stability in Julia. Avoiding Performance Pathologies in JIT Compilation. #emph[Proceedings of the ACM on Programming Languages], 5 (2021) OOPSLA, 1–26. #link("https://doi.org/10.1145/3485527")[doi~10\.1145\/​3485527]], cimke: "f43")
#regi([44], [Rackauckas, C. – Nie, Q.: DifferentialEquations.jl. A Performant and Feature-Rich Ecosystem for Solving Differential Equations in Julia. #emph[Journal of Open Research Software], 5 (2017) 1, 15. #link("https://doi.org/10.5334/jors.151")[doi~10\.5334\/​jors.151]], cimke: "f44")
#regi([45], [Regier, J. és mtsai: Cataloging the Visible Universe Through Bayesian Inference in Julia at Petascale. #emph[Journal of Parallel and Distributed Computing], 127 (2019), 89–104. #link("https://doi.org/10.1016/j.jpdc.2018.12.008")[doi~10\.1016\/​j.jpdc.2018.12.008]], cimke: "f45")
#regi([46], [Silvestri, S. és mtsai: #emph[Oceananigans.jl. A Julia Library that Achieves Breakthrough Resolution, Memory and Energy Efficiency in Global Ocean Simulations.] 2023. #link("https://arxiv.org/abs/2309.06662")[https:\/​\/​arxiv.org\/​abs\/​2309.06662]], cimke: "f46")
#regi([47], [Stokel-Walker, C.: Julia. The Goldilocks Language. #emph[Increment], 5. szám, 2018. április. #link("https://increment.com/programming-languages/goldilocks-language-history-of-julia/")[https:\/​\/​increment.com\/​programming-languages\/​goldilocks-language-history-of-julia\/]], cimke: "f47")
#regi([48], [The Julia contributors: #emph[Julia 1.13 Highlights.] 2026. szeptember 10. #link("https://julialang.org/blog/2026/09/julia-1.13-⁠highlights/")[https:\/​\/​julialang.org\/​blog\/​2026\/​09\/​julia-1.13-⁠highlights\/]], cimke: "f48")
#regi([49], [The Julia contributors: #emph[Julia 1.9 Highlights.] 2023. május 9. #link("https://julialang.org/blog/2023/04/julia-1.9-⁠highlights/")[https:\/​\/​julialang.org\/​blog\/​2023\/​04\/​julia-1.9-⁠highlights\/]], cimke: "f49")
#regi([50], [Vieyra Salas, J. A. – Nuzhdin, Y.: #emph[Adventures embedding Julia on a chip-making machine.] JuliaCon 2025. #link("https://pretalx.com/juliacon-2025/talk/MTT73S/")[https:\/​\/​pretalx.com\/​juliacon-2025\/​talk\/​MTT73S\/]], cimke: "f50")
#regi([51], [Vishnevsky, Y.: #emph[Why I No Longer Recommend Julia.] 2022. május. #link("https://yuri.is/not-julia/")[https:\/​\/​yuri.is\/​not-julia\/]], cimke: "f51")
#regi([52], [Wikipedia: #emph[Julia (programming language).] #link("https://en.wikipedia.org/wiki/Julia_(programming_language)")[https:\/​\/​en.wikipedia.org\/​wiki\/​Julia\_(programming\_language)]], cimke: "f52")
== Amit még érdemes elolvasni
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Zappa Nardelli, F. és mtsai: Julia Subtyping. A Rational Reconstruction. #emph[Proceedings of the ACM on Programming Languages], 2 (2018) OOPSLA, 1–27. #link("https://doi.org/10.1145/3276483")[doi~10\.1145\/​3276483]. Mit jelent pontosan, hogy egyik típus a másik alá tartozik. A szerzők hatmillió próbával vetették össze az elméletet a géppel.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Goldberg, D.: What Every Computer Scientist Should Know About Floating-Point Arithmetic. #emph[ACM Computing Surveys], 23 (1991) 1, 5–48. #link("https://doi.org/10.1145/103162.103163")[doi~10\.1145\/​103162.103163]. A 4. fejezet nagyapja.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Revels, J. – Lubin, M. – Papamarkou, T.: #emph[Forward-Mode Automatic Differentiation in Julia.] 2016. #link("https://arxiv.org/abs/1607.07892.")[https:\/​\/​arxiv.org\/​abs\/​1607.07892.] A 12. fejezet duális számai, éles kivitelben.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Chen, J. – Revels, J.: #emph[Robust Benchmarking in Noisy Environments.] 2016. #link("https://arxiv.org/abs/1608.04295.")[https:\/​\/​arxiv.org\/​abs\/​1608.04295.] Miért a legkisebb idő a legjobb becslés, és mikor nem az.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Besard, T. – Churavy, V. – Edelman, A. – De Sutter, B.: Rapid Software Prototyping for Heterogeneous and Distributed Platforms. #emph[Advances in Engineering Software], 132 (2019), 29–46. #link("https://doi.org/10.1016/j.advengsoft.2019.02.002")[doi~10\.1016\/​j.advengsoft.2019.02.002]. Hogyan fut ugyanaz a kód processzoron és kártyán.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Roesch, E. és mtsai: Julia for Biologists. #emph[Nature Methods], 20 (2023) 5, 655–664. #link("https://doi.org/10.1038/s41592-023-01832-⁠z")[doi~10\.1038\/​s41592-023-01832-⁠z]. Rövid bemutató annak, aki nem programozónak készült.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Ramadhan, A. és mtsai: Oceananigans.jl. Fast and Friendly Geophysical Fluid Dynamics on GPUs. #emph[Journal of Open Source Software], 5 (2020) 53, 2018. #link("https://doi.org/10.21105/joss.02018")[doi~10\.21105\/​joss.02018]. Olvasható forráskód egy valódi, nagy programhoz.])))
#block(above: 1.6mm, below: 0mm, par(leading: .5em, hanging-indent: 5mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [A Julia hivatalos kézikönyvének teljesítménytanácsai. Minden kiadásnál érdemes újraolvasni. #link("https://docs.julialang.org/en/v1/manual/performance-tips/")[https:\/​\/​docs.julialang.org\/​en\/​v1\/​manual\/​performance-tips\/]])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "I", ide: "fug-I")
#regi([1.1], [#link("https://commons.wikimedia.org/wiki/File:C_and_N_RR_Chicago.jpg")[#emph[C and N RR Chicago]], Jack Delano, közkincs.], ide: "kep-1.1")
#regi([2.1], [#link("https://commons.wikimedia.org/wiki/File:2017_Stata_Center_(MIT_Building_32)_05.jpg")[#emph[2017 Stata Center (MIT Building 32) 05]], Beyond My Ken, CC BY-SA 4.0.], ide: "kep-2.1")
#regi([4.1], [#link("https://commons.wikimedia.org/wiki/File:Pascaline-CnAM_823-1-IMG_1506-black.jpg")[#emph[Pascaline-CnAM 823-1-IMG 1506-black]], Rama, CC BY-SA 3.0 fr.], ide: "kep-4.1")
#regi([6.1], [#link("https://commons.wikimedia.org/wiki/File:California_job_case.jpg")[#emph[California job case]], Marcin Wichary, CC BY 2.0.], ide: "kep-6.1")
#regi([8.1], [#link("https://commons.wikimedia.org/wiki/File:2011_Library_of_Congress_USA_5466788868_card_catalog.jpg")[#emph[2011 Library of Congress USA 5466788868 card catalog]], Ted Eytan, CC BY-SA 2.0.], ide: "kep-8.1")
#regi([9.1], [#link("https://commons.wikimedia.org/wiki/File:Proviso_hump_towerman.jpg")[#emph[Proviso hump towerman]], Jack Delano, közkincs.], ide: "kep-9.1")
#regi([11.1], [#link("https://commons.wikimedia.org/wiki/File:CTA_loop_junction.jpg")[#emph[CTA loop junction]], Daniel Schwen, CC BY-SA 3.0.], ide: "kep-11.1")
#regi([12.1], [#link("https://commons.wikimedia.org/wiki/File:2013-10-20_14_18_17_Cotton_Region_Shelter_containing_Maximum_and_Minimum_Thermometers_viewed_from_the_southeast.JPG")[#emph[2013-10-20 14 18 17 Cotton Region Shelter containing Maximum and Minimum Thermometers viewed from the southeast]], Famartin, CC BY-SA 3.0.], ide: "kep-12.1")
#regi([14.1], [#link("https://commons.wikimedia.org/wiki/File:A_Jacquard_loom_showing_information_punchcards,_National_Museum_of_Scotland.jpg")[#emph[A Jacquard loom showing information punchcards, National Museum of Scotland]], Stephencdickson, CC BY-SA 4.0.], ide: "kep-14.1")
#regi([18.2], [#link("https://commons.wikimedia.org/wiki/File:Detail_of_a_1Kb_ferrite_core_RAM-module_of_an_1960s_Electrologica_X1_computer.jpg")[#emph[Detail of a 1Kb ferrite core RAM-module of an 1960s Electrologica X1 computer]], Joost H.B. Hageman, CC BY-SA 3.0.], ide: "kep-18.2")
#regi([20.2], [#link("https://commons.wikimedia.org/wiki/File:Cray-1-deutsches-museum.jpg")[#emph[Cray-1-deutsches-museum]], Clemens PFEIFFER, CC BY 2.5.], ide: "kep-20.2")
#regi([21.1], [#link("https://commons.wikimedia.org/wiki/File:Human_computers_-_Dryden.jpg")[#emph[Human computers - Dryden]], NACA (NASA), közkincs.], ide: "kep-21.1")
#regi([23.1], [#link("https://commons.wikimedia.org/wiki/File:SGI_GE25A_Geometry_Engine_die.jpg")[#emph[SGI GE25A Geometry Engine die]], Pauli Rautakorpi, CC BY 3.0.], ide: "kep-23.1")
#regi([26.1], [#link("https://commons.wikimedia.org/wiki/File:Train_wreck_at_Montparnasse_1895.jpg")[#emph[Train wreck at Montparnasse 1895]], Lévy & fils, közkincs.], ide: "kep-26.1")
#regi([27.1], [#link("https://commons.wikimedia.org/wiki/File:Changing_the_bogies_(29666605553).jpg")[#emph[Changing the bogies (29666605553)]], Ludger Heide, CC BY-SA 2.0.], ide: "kep-27.1")
#regi([30.1], [#link("https://commons.wikimedia.org/wiki/File:JvmKBDB14888_Spiralbromsar,_Helsingborgs_rangerbang%C3%A5rd.jpg")[#emph[JvmKBDB14888 Spiralbromsar, Helsingborgs rangerbangård]], Seved Walther, CC BY-SA 4.0.], ide: "kep-30.1")
#regi([30.3], [#link("https://commons.wikimedia.org/wiki/File:Ferencv%C3%A1ros_rendez%C5%91p%C3%A1lyaudvar,_Budapest,_1983._Fortepan_67090.jpg")[#emph[Ferencváros rendezőpályaudvar, Budapest, 1983. Fortepan 67090]], Fortepan, 67090, adományozó ismeretlen, CC BY-SA 3.0.], ide: "kep-30.3")
#regi([31.1], [#link("https://commons.wikimedia.org/wiki/File:Planche_de_Galton.jpg")[#emph[Planche de Galton]], Antoine Taveneaux, CC BY-SA 3.0.], ide: "kep-31.1")
#regi([32.1], [#link("https://commons.wikimedia.org/wiki/File:SDSS_spectrograph_plate.JPG")[#emph[SDSS spectrograph plate]], EdPost, CC BY-SA 3.0.], ide: "kep-32.1")
#regi([35.1], [#link("https://commons.wikimedia.org/wiki/File:Departure_yard_at_twilight,_Chicago,_Illinois_fsac1a34651u.jpg")[#emph[Departure yard at twilight, Chicago, Illinois fsac1a34651u]], Jack Delano, közkincs.], ide: "kep-35.1")
#tabla([Az ábrák adatai], ([ábra], [adat], [forrás és licenc],), (([első előzék, 10. fejezet], [a Julia típusainak fája], [a futó Julia 1.13.5 saját jegyzéke, saját kiolvasás],), ([hátsó előzék, a 29., 31. fejezet és a Homero példái], [Budapest, Szeged, Sopron és Nyíregyháza napi középhőmérséklete, 1870–2025], [Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.],), ([kiadások (2. fejezet)], [a kiadások napja], [github.com\/JuliaLang\/julia, nyilvános adat],), ([csomagtár (24. fejezet)], [csomagok, változatok, függőségek], [JuliaRegistries\/General, saját számlálás, 2026. december 28.],), ([metódusok (11. fejezet)], [hány metódusa van egy függvénynek], [saját számlálás, az összehasonlító sorok a megjelölt cikkből],), ([sebesség, memória, szálak, kártya], [a könyv mérései], [saját mérés, E függelék],),), (36.86, 47.71, 41.43,), egyben: true)

== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "J", ide: "fug-J")
#mutato(([Absztrakt típus #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 74, x: 0pt, y: 0pt))[74], #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 236, x: 0pt, y: 0pt))[236]], [\@allocated #link((page: 118, x: 0pt, y: 0pt))[118], #link((page: 121, x: 0pt, y: 0pt))[121], #link((page: 229, x: 0pt, y: 0pt))[229]], [Amdahl törvénye #link((page: 146, x: 0pt, y: 0pt))[146]], [Any #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 51, x: 0pt, y: 0pt))[51], #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 70, x: 0pt, y: 0pt))[70–71], #link((page: 94, x: 0pt, y: 0pt))[94], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 181, x: 0pt, y: 0pt))[181]], [Apple M2 #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 129, x: 0pt, y: 0pt))[129], #link((page: 239, x: 0pt, y: 0pt))[239]], [Argonaut #link((page: 208, x: 0pt, y: 0pt))[208]], [ASML #link((page: 206, x: 0pt, y: 0pt))[206–207], #link((page: 217, x: 0pt, y: 0pt))[217]], [Átállás #link((page: 230, x: 0pt, y: 0pt))[230–231]], [Atomikus művelet #link((page: 140, x: 0pt, y: 0pt))[140]], [Automatikus deriválás #link((page: 85, x: 0pt, y: 0pt))[85–87], #link((page: 154, x: 0pt, y: 0pt))[154], #link((page: 194, x: 0pt, y: 0pt))[194–195], #link((page: 199, x: 0pt, y: 0pt))[199], #link((page: 205, x: 0pt, y: 0pt))[205], #link((page: 236, x: 0pt, y: 0pt))[236]], [Bejáró #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 54, x: 0pt, y: 0pt))[54–60]], [BenchmarkTools #link((page: 120, x: 0pt, y: 0pt))[120], #link((page: 123, x: 0pt, y: 0pt))[123–125], #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 229, x: 0pt, y: 0pt))[229], #link((page: 241, x: 0pt, y: 0pt))[241]], [Bezanson, Jeff #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 19, x: 0pt, y: 0pt))[19]], [BigFloat, BigInt #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 103, x: 0pt, y: 0pt))[103]], [Bináris fájl (juliac) #link((page: 180, x: 0pt, y: 0pt))[180–181]], [BLAS, LAPACK #link((page: 133, x: 0pt, y: 0pt))[133], #link((page: 174, x: 0pt, y: 0pt))[174]], [Breszt #link((page: 176, x: 0pt, y: 0pt))[176]], [Broadcast #link((page: 237, x: 0pt, y: 0pt))[237]], [C++ #link((page: 77, x: 0pt, y: 0pt))[77–78], #link((page: 183, x: 0pt, y: 0pt))[183], #link((page: 206, x: 0pt, y: 0pt))[206]], [C nyelv #link((page: 173, x: 0pt, y: 0pt))[173–176], #link((page: 178, x: 0pt, y: 0pt))[178–179], #link((page: 183, x: 0pt, y: 0pt))[183]], [Celeste #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 206, x: 0pt, y: 0pt))[206–207]], [\@code\_typed #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 105, x: 0pt, y: 0pt))[105]], [\@code\_warntype #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 111, x: 0pt, y: 0pt))[111–114], #link((page: 116, x: 0pt, y: 0pt))[116], #link((page: 229, x: 0pt, y: 0pt))[229]], [Collatz-sejtés #link((page: 11, x: 0pt, y: 0pt))[11–13], #link((page: 56, x: 0pt, y: 0pt))[56–57], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 139, x: 0pt, y: 0pt))[139]], [CommonLoops #link((page: 16, x: 0pt, y: 0pt))[16]], [Cori szuperszámítógép #link((page: 146, x: 0pt, y: 0pt))[146]], [Cranmer, Miles #link((page: 213, x: 0pt, y: 0pt))[213]], [Cray #link((page: 131, x: 0pt, y: 0pt))[131]], [Csatorna #link((page: 135, x: 0pt, y: 0pt))[135–136], #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 182, x: 0pt, y: 0pt))[182]], [Csomag #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 156, x: 0pt, y: 0pt))[156–157], #link((page: 226, x: 0pt, y: 0pt))[226]], [Csonkítás (trim) #link((page: 181, x: 0pt, y: 0pt))[181]], [CSV #link((page: 106, x: 0pt, y: 0pt))[106–107], #link((page: 156, x: 0pt, y: 0pt))[156–158], #link((page: 165, x: 0pt, y: 0pt))[165], #link((page: 186, x: 0pt, y: 0pt))[186–187], #link((page: 240, x: 0pt, y: 0pt))[240]], [CUDA #link((page: 149, x: 0pt, y: 0pt))[149]], [DataFrames #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 106, x: 0pt, y: 0pt))[106], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 158, x: 0pt, y: 0pt))[158], #link((page: 164, x: 0pt, y: 0pt))[164–165], #link((page: 186, x: 0pt, y: 0pt))[186], #link((page: 240, x: 0pt, y: 0pt))[240]], [Differential#h(.001pt);Equations #link((page: 193, x: 0pt, y: 0pt))[193]], [Distributed #link((page: 142, x: 0pt, y: 0pt))[142–147]], [Do-blokk #link((page: 63, x: 0pt, y: 0pt))[63–64], #link((page: 188, x: 0pt, y: 0pt))[188]], [Dolgozó folyamat #link((page: 142, x: 0pt, y: 0pt))[142–145], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 238, x: 0pt, y: 0pt))[238]], [Dylan nyelv #link((page: 16, x: 0pt, y: 0pt))[16]], [Edelman, Alan #link((page: 16, x: 0pt, y: 0pt))[16–17], #link((page: 19, x: 0pt, y: 0pt))[19]], [Elágazásjóslás #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 205, x: 0pt, y: 0pt))[205]], [Electrologica #link((page: 119, x: 0pt, y: 0pt))[119]], [Előfordítás #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 109, x: 0pt, y: 0pt))[109], #link((page: 159, x: 0pt, y: 0pt))[159], #link((page: 236, x: 0pt, y: 0pt))[236–237]], [Elosztó #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 243, x: 0pt, y: 0pt))[243]], [Érvénytelenítés #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 236, x: 0pt, y: 0pt))[236]], [Európai Űrügynökség #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 208, x: 0pt, y: 0pt))[208–209], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 239, x: 0pt, y: 0pt))[239]], [Feladat (Task) #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 135, x: 0pt, y: 0pt))[135], #link((page: 138, x: 0pt, y: 0pt))[138–140], #link((page: 222, x: 0pt, y: 0pt))[222]], [FemtoLisp #link((page: 16, x: 0pt, y: 0pt))[16]], [Ferencváros #link((page: 197, x: 0pt, y: 0pt))[197]], [Fordító #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 127, x: 0pt, y: 0pt))[127]], [Fortran #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 47, x: 0pt, y: 0pt))[47–48], #link((page: 158, x: 0pt, y: 0pt))[158], #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 178, x: 0pt, y: 0pt))[178], #link((page: 217, x: 0pt, y: 0pt))[217]], [Galton-deszka #link((page: 202, x: 0pt, y: 0pt))[202]], [GC (szemétgyűjtő) #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 121, x: 0pt, y: 0pt))[121–122], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 142, x: 0pt, y: 0pt))[142], #link((page: 178, x: 0pt, y: 0pt))[178], #link((page: 208, x: 0pt, y: 0pt))[208]], [Gehry, Frank #link((page: 17, x: 0pt, y: 0pt))[17]], [Generált függvény #link((page: 98, x: 0pt, y: 0pt))[98]], [Globális változó #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 240, x: 0pt, y: 0pt))[240]], [GPU #link((page: 33, x: 0pt, y: 0pt))[33], #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 148, x: 0pt, y: 0pt))[148–151], #link((page: 153, x: 0pt, y: 0pt))[153]], [Hatókör #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 34, x: 0pt, y: 0pt))[34–37], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 233, x: 0pt, y: 0pt))[233], #link((page: 237, x: 0pt, y: 0pt))[237]], [Helsingborg #link((page: 194, x: 0pt, y: 0pt))[194]], [Hibakezelés #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 170, x: 0pt, y: 0pt))[170–171], #link((page: 230, x: 0pt, y: 0pt))[230]], [Holy-féle jelző #link((page: 91, x: 0pt, y: 0pt))[91]], [Homero (mintacsomag) #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 89, x: 0pt, y: 0pt))[89–90], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 161, x: 0pt, y: 0pt))[161], #link((page: 163, x: 0pt, y: 0pt))[163–165], #link((page: 168, x: 0pt, y: 0pt))[168]], [HungaroMet #link((page: 172, x: 0pt, y: 0pt))[172], #link((page: 191, x: 0pt, y: 0pt))[191], #link((page: 241, x: 0pt, y: 0pt))[241]], [\@inbounds #link((page: 131, x: 0pt, y: 0pt))[131–133], #link((page: 152, x: 0pt, y: 0pt))[152], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 213, x: 0pt, y: 0pt))[213–214]], [\@inferred #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 229, x: 0pt, y: 0pt))[229]], [Ingalls, Daniel #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 75, x: 0pt, y: 0pt))[75]], [Invariancia #link((page: 69, x: 0pt, y: 0pt))[69–70], #link((page: 72, x: 0pt, y: 0pt))[72]], [Jacquard-szövőszék #link((page: 95, x: 0pt, y: 0pt))[95]], [Jegyzettömb (Pluto, Jupyter) #link((page: 26, x: 0pt, y: 0pt))[26]], [JET #link((page: 114, x: 0pt, y: 0pt))[114–116], #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 163, x: 0pt, y: 0pt))[163–164], #link((page: 167, x: 0pt, y: 0pt))[167], #link((page: 218, x: 0pt, y: 0pt))[218]], [JuliaHub #link((page: 19, x: 0pt, y: 0pt))[19–20]], [juliaup #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 25, x: 0pt, y: 0pt))[25–26]], [JuMP #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 197, x: 0pt, y: 0pt))[197], #link((page: 206, x: 0pt, y: 0pt))[206], #link((page: 219, x: 0pt, y: 0pt))[219]], [Karpinski, Stefan #link((page: 16, x: 0pt, y: 0pt))[16–17], #link((page: 19, x: 0pt, y: 0pt))[19]], [Kerekítés #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 29, x: 0pt, y: 0pt))[29–30], #link((page: 120, x: 0pt, y: 0pt))[120], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 227, x: 0pt, y: 0pt))[227], #link((page: 234, x: 0pt, y: 0pt))[234]], [Két nyelv gondja #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 209, x: 0pt, y: 0pt))[209], #link((page: 224, x: 0pt, y: 0pt))[224]], [Kidger, Patrick #link((page: 217, x: 0pt, y: 0pt))[217]], [Kifejezés (Expr) #link((page: 94, x: 0pt, y: 0pt))[94]], [Kivétel #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 90, x: 0pt, y: 0pt))[90], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 170, x: 0pt, y: 0pt))[170]], [Környezet #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 38, x: 0pt, y: 0pt))[38], #link((page: 156, x: 0pt, y: 0pt))[156–157], #link((page: 159, x: 0pt, y: 0pt))[159–161]], [Kulcsszavas argumentum #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 67, x: 0pt, y: 0pt))[67]], [Lean #link((page: 213, x: 0pt, y: 0pt))[213]], [Lincoln Laboratórium #link((page: 206, x: 0pt, y: 0pt))[206]], [LinearAlgebra #link((page: 132, x: 0pt, y: 0pt))[132–133], #link((page: 230, x: 0pt, y: 0pt))[230]], [Lisp #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 224, x: 0pt, y: 0pt))[224]], [LLVM #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 127, x: 0pt, y: 0pt))[127]], [Lusta számítás #link((page: 57, x: 0pt, y: 0pt))[57], #link((page: 231, x: 0pt, y: 0pt))[231]], [Makie #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 190, x: 0pt, y: 0pt))[190–191]], [Makró #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 94, x: 0pt, y: 0pt))[94–98], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 105, x: 0pt, y: 0pt))[105]], [Manifest.toml #link((page: 156, x: 0pt, y: 0pt))[156–157], #link((page: 159, x: 0pt, y: 0pt))[159–160], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 214, x: 0pt, y: 0pt))[214], #link((page: 229, x: 0pt, y: 0pt))[229]], [MATLAB #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 208, x: 0pt, y: 0pt))[208–209], #link((page: 224, x: 0pt, y: 0pt))[224], #link((page: 230, x: 0pt, y: 0pt))[230], #link((page: 232, x: 0pt, y: 0pt))[232], #link((page: 239, x: 0pt, y: 0pt))[239]], [Memóriafoglalás #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 120, x: 0pt, y: 0pt))[120–121], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 141, x: 0pt, y: 0pt))[141], #link((page: 208, x: 0pt, y: 0pt))[208]], [Mérés #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 56, x: 0pt, y: 0pt))[56], #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 107, x: 0pt, y: 0pt))[107], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 207, x: 0pt, y: 0pt))[207], #link((page: 241, x: 0pt, y: 0pt))[241]], [Metal #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 153, x: 0pt, y: 0pt))[153]], [MethodError #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 69, x: 0pt, y: 0pt))[69], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 82, x: 0pt, y: 0pt))[82], #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 233, x: 0pt, y: 0pt))[233], #link((page: 244, x: 0pt, y: 0pt))[244]], [Metódus #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 66, x: 0pt, y: 0pt))[66–67], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 93, x: 0pt, y: 0pt))[93], #link((page: 103, x: 0pt, y: 0pt))[103–104], #link((page: 237, x: 0pt, y: 0pt))[237]], [Metropolis-módszer #link((page: 201, x: 0pt, y: 0pt))[201], #link((page: 239, x: 0pt, y: 0pt))[239]], [missing #link((page: 38, x: 0pt, y: 0pt))[38–39], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 188, x: 0pt, y: 0pt))[188–189], #link((page: 231, x: 0pt, y: 0pt))[231]], [Montparnasse #link((page: 169, x: 0pt, y: 0pt))[169]], [MPI #link((page: 145, x: 0pt, y: 0pt))[145–147]], [Munkamenet (REPL) #link((page: 24, x: 0pt, y: 0pt))[24], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 137, x: 0pt, y: 0pt))[137], #link((page: 156, x: 0pt, y: 0pt))[156]], [NamedTuple #link((page: 228, x: 0pt, y: 0pt))[228]], [NaN #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 189, x: 0pt, y: 0pt))[189]], [Nissen, Jakob Nybo #link((page: 216, x: 0pt, y: 0pt))[216]], [nothing #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 38, x: 0pt, y: 0pt))[38–39], #link((page: 56, x: 0pt, y: 0pt))[56–57], #link((page: 70, x: 0pt, y: 0pt))[70], #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 182, x: 0pt, y: 0pt))[182]], [NREL #link((page: 206, x: 0pt, y: 0pt))[206]], [Numba #link((page: 127, x: 0pt, y: 0pt))[127–128], #link((page: 219, x: 0pt, y: 0pt))[219], #link((page: 239, x: 0pt, y: 0pt))[239]], [NumFOCUS #link((page: 19, x: 0pt, y: 0pt))[19]], [NumPy #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 230, x: 0pt, y: 0pt))[230–231], #link((page: 239, x: 0pt, y: 0pt))[239]], [Oceananigans #link((page: 207, x: 0pt, y: 0pt))[207]], [Óceánmodell #link((page: 206, x: 0pt, y: 0pt))[206–207], #link((page: 217, x: 0pt, y: 0pt))[217]], [OffsetArrays #link((page: 93, x: 0pt, y: 0pt))[93], #link((page: 163, x: 0pt, y: 0pt))[163], #link((page: 213, x: 0pt, y: 0pt))[213–214]], [OpenBLAS #link((page: 127, x: 0pt, y: 0pt))[127], #link((page: 132, x: 0pt, y: 0pt))[132–133], #link((page: 141, x: 0pt, y: 0pt))[141]], [Optimalizálás #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 171, x: 0pt, y: 0pt))[171], #link((page: 209, x: 0pt, y: 0pt))[209], #link((page: 219, x: 0pt, y: 0pt))[219]], [Oszlopfolytonos tárolás #link((page: 46, x: 0pt, y: 0pt))[46], #link((page: 48, x: 0pt, y: 0pt))[48–50], #link((page: 53, x: 0pt, y: 0pt))[53], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 203, x: 0pt, y: 0pt))[203], #link((page: 228, x: 0pt, y: 0pt))[228], #link((page: 231, x: 0pt, y: 0pt))[231]], [PackageCompiler #link((page: 180, x: 0pt, y: 0pt))[180]], [Paraméteres típus #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 237, x: 0pt, y: 0pt))[237], #link((page: 240, x: 0pt, y: 0pt))[240]], [ParseError #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 234, x: 0pt, y: 0pt))[234]], [Pascal, Blaise #link((page: 29, x: 0pt, y: 0pt))[29]], [Perl #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 224, x: 0pt, y: 0pt))[224]], [Petőfi Sándor #link((page: 54, x: 0pt, y: 0pt))[54]], [Plots #link((page: 190, x: 0pt, y: 0pt))[190–191], #link((page: 219, x: 0pt, y: 0pt))[219]], [Pont (elemenkénti művelet) #link((page: 46, x: 0pt, y: 0pt))[46–47], #link((page: 228, x: 0pt, y: 0pt))[228], #link((page: 231, x: 0pt, y: 0pt))[231], #link((page: 237, x: 0pt, y: 0pt))[237]], [PrecompileTools #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 157, x: 0pt, y: 0pt))[157]], [Próba (\@test) #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 162, x: 0pt, y: 0pt))[162–163]], [Proviso #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 63, x: 0pt, y: 0pt))[63], #link((page: 223, x: 0pt, y: 0pt))[223]], [PyCall, PythonCall #link((page: 177, x: 0pt, y: 0pt))[177–179]], [Python #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 13, x: 0pt, y: 0pt))[13–14], #link((page: 177, x: 0pt, y: 0pt))[177–179], #link((page: 219, x: 0pt, y: 0pt))[219], #link((page: 230, x: 0pt, y: 0pt))[230], #link((page: 239, x: 0pt, y: 0pt))[239]], [R nyelv #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 177, x: 0pt, y: 0pt))[177–178], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 230, x: 0pt, y: 0pt))[230–231]], [Ragasztókód #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 216, x: 0pt, y: 0pt))[216]], [Regisztrált csomag #link((page: 157, x: 0pt, y: 0pt))[157–158]], [Reguláris kifejezés #link((page: 24, x: 0pt, y: 0pt))[24], #link((page: 43, x: 0pt, y: 0pt))[43–44], #link((page: 96, x: 0pt, y: 0pt))[96–98], #link((page: 227, x: 0pt, y: 0pt))[227]], [Rendező pályaudvar #link((page: 12, x: 0pt, y: 0pt))[12], #link((page: 73, x: 0pt, y: 0pt))[73], #link((page: 149, x: 0pt, y: 0pt))[149], #link((page: 194, x: 0pt, y: 0pt))[194], #link((page: 197, x: 0pt, y: 0pt))[197]], [Revise #link((page: 25, x: 0pt, y: 0pt))[25–26], #link((page: 108, x: 0pt, y: 0pt))[108], #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 161, x: 0pt, y: 0pt))[161]], [Ruby #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 224, x: 0pt, y: 0pt))[224]], [Rust #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 218, x: 0pt, y: 0pt))[218–219], #link((page: 222, x: 0pt, y: 0pt))[222]], [Shah, Viral #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 19, x: 0pt, y: 0pt))[19]], [\@simd #link((page: 129, x: 0pt, y: 0pt))[129–132], #link((page: 152, x: 0pt, y: 0pt))[152]], [SIMD #link((page: 238, x: 0pt, y: 0pt))[238]], [Sloan égboltfelmérés #link((page: 207, x: 0pt, y: 0pt))[207]], [\@spawn #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 135, x: 0pt, y: 0pt))[135], #link((page: 138, x: 0pt, y: 0pt))[138–140], #link((page: 222, x: 0pt, y: 0pt))[222]], [StaticArrays #link((page: 71, x: 0pt, y: 0pt))[71], #link((page: 98, x: 0pt, y: 0pt))[98], #link((page: 121, x: 0pt, y: 0pt))[121–122], #link((page: 158, x: 0pt, y: 0pt))[158]], [Struktúra #link((page: 74, x: 0pt, y: 0pt))[74], #link((page: 80, x: 0pt, y: 0pt))[80–83], #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 91, x: 0pt, y: 0pt))[91], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 229, x: 0pt, y: 0pt))[229]], [Szál #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 137, x: 0pt, y: 0pt))[137–138], #link((page: 140, x: 0pt, y: 0pt))[140–141], #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 152, x: 0pt, y: 0pt))[152], #link((page: 240, x: 0pt, y: 0pt))[240]], [Szimbólum #link((page: 94, x: 0pt, y: 0pt))[94]], [Szótár #link((page: 10, x: 0pt, y: 0pt))[10], #link((page: 43, x: 0pt, y: 0pt))[43–44], #link((page: 54, x: 0pt, y: 0pt))[54–55], #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 140, x: 0pt, y: 0pt))[140], #link((page: 228, x: 0pt, y: 0pt))[228]], [\@threads #link((page: 139, x: 0pt, y: 0pt))[139–140], #link((page: 152, x: 0pt, y: 0pt))[152], #link((page: 222, x: 0pt, y: 0pt))[222], #link((page: 232, x: 0pt, y: 0pt))[232]], [Típusfa #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 229, x: 0pt, y: 0pt))[229]], [Típuskalózkodás #link((page: 78, x: 0pt, y: 0pt))[78–79], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 237, x: 0pt, y: 0pt))[237]], [Típusstabilitás #link((page: 99, x: 0pt, y: 0pt))[99], #link((page: 111, x: 0pt, y: 0pt))[111], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 115, x: 0pt, y: 0pt))[115–116], #link((page: 122, x: 0pt, y: 0pt))[122], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 238, x: 0pt, y: 0pt))[238]], [Többszörös elosztás #link((page: 16, x: 0pt, y: 0pt))[16], #link((page: 19, x: 0pt, y: 0pt))[19–20], #link((page: 61, x: 0pt, y: 0pt))[61], #link((page: 73, x: 0pt, y: 0pt))[73], #link((page: 75, x: 0pt, y: 0pt))[75–78]], [Tömb #link((page: 34, x: 0pt, y: 0pt))[34], #link((page: 47, x: 0pt, y: 0pt))[47–48], #link((page: 51, x: 0pt, y: 0pt))[51–52], #link((page: 69, x: 0pt, y: 0pt))[69–70], #link((page: 72, x: 0pt, y: 0pt))[72], #link((page: 133, x: 0pt, y: 0pt))[133]], [Tuple #link((page: 71, x: 0pt, y: 0pt))[71], #link((page: 90, x: 0pt, y: 0pt))[90], #link((page: 118, x: 0pt, y: 0pt))[118]], [Turing #link((page: 202, x: 0pt, y: 0pt))[202], #link((page: 205, x: 0pt, y: 0pt))[205]], [Unicode, UTF-8 #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 42, x: 0pt, y: 0pt))[42], #link((page: 45, x: 0pt, y: 0pt))[45], #link((page: 186, x: 0pt, y: 0pt))[186], #link((page: 190, x: 0pt, y: 0pt))[190]], [Unió (Union) #link((page: 48, x: 0pt, y: 0pt))[48], #link((page: 70, x: 0pt, y: 0pt))[70–72], #link((page: 112, x: 0pt, y: 0pt))[112], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 222, x: 0pt, y: 0pt))[222], #link((page: 229, x: 0pt, y: 0pt))[229]], [Vágányfék #link((page: 192, x: 0pt, y: 0pt))[192]], [Vágánykiosztás #link((page: 192, x: 0pt, y: 0pt))[192], #link((page: 196, x: 0pt, y: 0pt))[196], #link((page: 228, x: 0pt, y: 0pt))[228]], [Várakozás az első hívásra #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 14, x: 0pt, y: 0pt))[14], #link((page: 99, x: 0pt, y: 0pt))[99], #link((page: 105, x: 0pt, y: 0pt))[105–107], #link((page: 109, x: 0pt, y: 0pt))[109–110], #link((page: 236, x: 0pt, y: 0pt))[236]], [Verem #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 168, x: 0pt, y: 0pt))[168–170], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 238, x: 0pt, y: 0pt))[238]], [Versenyhelyzet #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 139, x: 0pt, y: 0pt))[139], #link((page: 141, x: 0pt, y: 0pt))[141–142], #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 217, x: 0pt, y: 0pt))[217], #link((page: 238, x: 0pt, y: 0pt))[238]], [Világkor #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 238, x: 0pt, y: 0pt))[238]], [Vishnevsky, Yuri #link((page: 211, x: 0pt, y: 0pt))[211]], [VS Code #link((page: 25, x: 0pt, y: 0pt))[25], #link((page: 126, x: 0pt, y: 0pt))[126]], [Wikipédia #link((page: 209, x: 0pt, y: 0pt))[209]],))
#pagebreak()
#csendes
#v(1fr)
#align(center)[#kor(0, zold, d: 5mm) #h(3mm) #kor(1, okker, d: 5mm) #h(3mm) #kor(2, bor, d: 5mm)
#v(2mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. A váltó mostantól a tiéd.]]
#v(1fr)