#A|Puskalap|Ami a billentyűzet mellé kell. A bal oldalon az áll, amit beírsz, a jobb oldalon az, ami történik. A táblák kifejezéseit mind lefuttattam.

{TABLA|A parancssorban|írd be;mi történik
`?név`;a név leírása
`?"szó"`;keresés az összes leírásban
`]`;csomagkezelő, a Backspace visszahoz
`\alpha` és Tab;`α`
`ans`;az előző válasz
`sor;`;a pontosvessző elhallgattatja a választ
Ctrl és C;a futó számítás megszakítása
Ctrl és D;kilépés
`@doc név`;leírás, fájlból is
`methods(f)`;egy függvény összes változata
`@which f(x)`;melyik fut le ennél a hívásnál
`names(Modul)`;mit ad kifelé egy modul}

{TABLA|Számok|írd be;eredmény
`7 / 2`;`3.5`
`7 ÷ 2`;`3`, egész osztás, `div` a neve
`7 % 2`;`1`, a maradék, az osztandó előjelével
`mod(-7, 3)`;`2`, a maradék, az osztó előjelével
`1//3 + 1//6`;`1//2`, pontos tört
`2^10`;`1024`
`big(2)^100`;tetszőlegesen nagy egész
`1_000_000`;egymillió, az aláhúzás csak olvasni segít
`0x1f`;`31`, tizenhatos szám, `UInt8` típussal
`1e-3`;`0.001`
`3x + 2x^2`;szorzójel nélkül is szorzás
`x ≈ y`;egyenlő a kerekítési hibán belül
`1 < x <= 5`;láncolt összehasonlítás
`clamp(x, 0, 1)`;a határok közé szorítva
`round(x; digits = 2)`;két tizedesjegyre
`round(Int, 2.5)`;`2`, felezőnél a párosra kerekít}

{TABLA|Szöveg|írd be;eredmény
`"Szia, $(név)!"`;az érték bekerül a szövegbe, zárójel nélkül `név!` lenne a neve
`"$(2 + 3)"`;`"5"`
`"a" * "b"`;`"ab"`, összefűzés
`"ab"^3`;`"ababab"`
`string(1, " ", 2.5)`;`"1 2.5"`
`split("a,b", ",")`;`["a", "b"]`
`join(["a", "b"], "–")`;`"a–b"`
`replace("alma", "a" => "e")`;`"elme"`
`occursin("lm", "alma")`;`true`
`lpad(7, 3, '0')`;`"007"`
`parse(Int, "42")`;`42`
`tryparse(Int, "x")`;`nothing`, kivétel nélkül
`r"\d+"`;reguláris kifejezés
`first("mohó", 2)`;`"mo"`, betűben számol
`eachline("f.txt")`;egy fájl sorai, egyenként}

{TABLA|Tömbök|írd be;eredmény
`[1, 2, 3]`;oszlopvektor
`[1 2; 3 4]`;kétszer kettes mátrix
`zeros(3)`, `ones(2, 2)`;csupa nulla, csupa egy
`fill(7, 3)`;`[7, 7, 7]`
`rand(3)`, `randn(3)`;egyenletes és normális véletlen
`collect(1:3)`;tartományból tömb
`range(0, 1; length = 5)`;öt egyenletesen osztott pont
`[n^2 for n in 1:5 if isodd(n)]`;`[1, 9, 25]`
`a[1]`, `a[end]`;az első és az utolsó elem
`a[2:3]`;másolat két elemről
`@view a[2:3]`;ablak, másolat nélkül
`m[:, 1]`;az első oszlop
`a[a .> 1]`;amelyik nagyobb egynél
`push!(a, 4)`, `pop!(a)`;elem a végére, elem a végéről
`sort(a)`, `sort!(a)`;rendezett másolat, rendezés helyben
`sin.(a)`, `a .+ 1`;elemenként
`@. a^2 + 1`;pont minden műveletre
`sum(m; dims = 1)`;oszloponkénti összeg
`vcat(a, b)`, `hcat(a, b)`;egymás alá, egymás mellé
`findmax(a)`;a legnagyobb és a helye
`A \ b`;az `A*x = b` egyenletrendszer megoldása}

{TABLA|Szótár, halmaz, bejárás|írd be;eredmény
`d = Dict("a" => 1)`;szótár
`d["b"] = 2`;új kulcs
`get(d, "c", 0)`;`0`, ha nincs ilyen
`haskey(d, "a")`;`true`
`Set([1, 1, 2])`;két elemű halmaz
`(x = 1, y = 2).x`;`1`, nevesített egyes
`for (k, v) in d`;kulcs és érték együtt
`enumerate(a)`;sorszám és elem
`zip(a, b)`;két gyűjtemény párhuzamosan
`eachindex(a)`;a tömb saját sorszámai
`map(f, a)`, `filter(f, a)`;átalakítás, válogatás
`sum(f, a)`;összeg köztes tömb nélkül
`any(f, a)`, `all(f, a)`;van-e olyan, mind olyan-e}

{TABLA|Függvény és típus|írd be;mi lesz belőle
`f(x) = x + 1`;függvény egy sorban
`x -> x + 1`;név nélküli függvény
`f(x, y = 2; szín = "kék")`;alapérték és kulcsszó
`f(xs...)`;bármennyi argumentum
`f(x::Real)`;csak valós számra
`f(x::T, y::T) where {T}`;két egyforma típusra
`struct P; x::Int; end`;változtathatatlan típus
`mutable struct Q; x::Int; end`;változtatható típus
`struct S <: Elvont end`;altípus
`Union{Int, Missing}`;vagy ez, vagy az
`x isa Number`;típuspróba
`a |> f |> g`;ugyanaz, mint `g(f(a))`
`(f ∘ g)(x)`;ugyanaz, mint `f(g(x))`}

{TABLA|Vizsgálat és mérés|írd be;mire jó
`@time f(x)`;egyetlen futás, a fordítással együtt
`@btime f($x)`;pontos idő, BenchmarkTools
`@allocated f(x)`;hány bájtot foglalt
`@code_warntype f(x)`;a kikövetkeztetett típusok
`@code_lowered f(x)`, `@code_llvm f(x)`;a fordítás lépcsői
`@profile f(x)`;hol telik az idő
`@inferred f(x)`;hibát ad, ha a típus bizonytalan
`typeof(x)`, `supertype(T)`;mi ez, és mi van fölötte}

{TABLA|Csomagok, a `]` jel után|írd be;mi történik
`activate .`;az itteni mappa környezete
`add Név`;telepítés
`add Név@1.2`;megadott változat
`status`, `status --outdated`;mi van fent, és mi lehetne újabb
`update`;frissítés az engedett határok között
`instantiate`;a `Manifest.toml` szerinti pontos állapot
`test`;a csomag próbái
`dev ./Csomag`;helyi mappa használata
`rm Név`;eltávolítás
`gc`;a már senkinek sem kellő fájlok törlése}

#B|Átállás|Három tábla annak, aki Pythonból, R-ből vagy MATLAB-ból jön, és mindegyikhez az, ami a leginkább meglep.

A Python- és az R-oszlopot lefuttattam. A MATLAB-oszlop a nyelv leírásából való, azt nem volt mivel ellenőriznem.

{TABLA|Pythonból|Python, NumPy;Julia
`x ** 2`;`x^2`
`7 // 2`;`7 ÷ 2`, negatívnál `fld`
`a[0]`, `a[-1]`;`a[1]`, `a[end]`
`a[1:3]`;`a[2:3]`
`len(a)`;`length(a)`
`[x*x for x in a if x > 1]`;`[x*x for x in a if x > 1]`
`{"a": 1}`;`Dict("a" => 1)`
`f"{x:.2f}"`;`@sprintf("%.2f", x)`
`"a" + "b"`;`"a" * "b"`
`None`;`nothing`
`np.zeros((2, 3))`;`zeros(2, 3)`
`np.arange(0, 1, 0.1)`;`0:0.1:0.9`
`a * b`;`a .* b`
`A @ B`;`A * B`
`np.sin(a)`;`sin.(a)`
`A.sum(axis=0)`;`sum(A; dims = 1)`
`A.T`;`permutedims(A)`, számoknál `A'`
`np.linalg.solve(A, b)`;`A \ b`
`lambda x: x + 1`;`x -> x + 1`
`try … except KeyError`;`try … catch h`, benne `h isa KeyError`
`with open(f) as g`;`open(f) do g … end`
`x.append(4)`;`push!(x, 4)`
`import numpy as np`;`import LinearAlgebra as LA`}

{DOBOZ|Ami a legjobban meglep|A ciklus nem lassú, nem kell elkerülni. A tömb kivágása másol, a NumPyé ablakot ad. A mátrix oszlopfolytonos, tehát a belső ciklus a sorokon fusson. A módszer nem az objektumé: nem `a.sort()`, hanem `sort!(a)`. A fájl tetején futó kód viszont lassú, ezért függvénybe való.}

{TABLA|R-ből|R;Julia
`x <- 5`;`x = 5`
`c(1, 2, 3)`;`[1, 2, 3]`
`seq(0, 1, by = 0.25)`;`0:0.25:1`
`x[-1]`;`x[2:end]`
`x[x > 1]`;`x[x .> 1]`
`x * 2`;`x .* 2`
`paste0("a", "b")`;`"a" * "b"`
`NA`;`missing`
`mean(x, na.rm = TRUE)`;`mean(skipmissing(x))`
`function(x) x + 1`;`x -> x + 1`
`sapply(x, f)`;`map(f, x)` vagy `f.(x)`
`A %*% B`;`A * B`
`t(A)`;`permutedims(A)`
`solve(A, b)`;`A \ b`
`colSums(A)`;`sum(A; dims = 1)`
`list(a = 1, b = "x")`;`(a = 1, b = "x")`
`df[df$v > 1, ]`;`df[df.v .> 1, :]`
`table(x)`;`countmap(x)`, StatsBase
`set.seed(1)`;`Random.seed!(1)`}

{DOBOZ|Ami a legjobban meglep|A művelet magától nem elemenkénti, a pontot ki kell tenni. A függvény nem kap másolatot: ha a neve felkiáltójeles, az eredeti tömb változik meg. Negatív sorszám nem elhagyást jelent, hanem hibát ad. Az argumentumok nem lusták.}

{TABLA|MATLAB-ból|MATLAB;Julia
`a(3)`;`a[3]`
`A(:, 1)`;`A[:, 1]`
`x.^2`;`x.^2`
`A'`;`A'`
`A \ b`;`A \ b`
`[1, 2, 3]`;`[1 2 3]` sorként, `[1, 2, 3]` oszlopként
`zeros(3)`;`zeros(3, 3)`
`linspace(0, 1, 5)`;`range(0, 1; length = 5)`
`numel(A)`;`length(A)`
`size(A, 1)`;`size(A, 1)`
`~x`;`!x`
`x ~= y`;`x != y`
`% megjegyzés`;`# megjegyzés`
`@(x) x + 1`;`x -> x + 1`
`fprintf('%d\n', n)`;`println(n)`
`tic; …; toc`;`@time …`
`parfor`;`Threads.@threads for`}

{DOBOZ|Ami a legjobban meglep|Az `a = b` nem másol. Ha a `b` tömböt megváltoztatod, az `a` is változik, másolathoz `copy(b)` kell. A `zeros(3)` nem mátrix, hanem háromelemű vektor. Egy fájlban több függvény is lehet, a fájl neve semmit sem jelent.}

#C|Hibaüzenetek|A leggyakoribbak, a valódi szövegükkel. Mindegyiket előidéztem, és melléírtam, mi szokott mögötte lenni.

{TABLA|Név, típus, hívás|amit látsz;mitől;mit tégy
`UndefVarError: x not defined in Main`;elgépelt név, hiányzó `using`, vagy a függvényen belül más a hatókör;nézd meg a nevet, aztán az 5. fejezetet
`MethodError: no method matching +(::String, ::Int64)`;ilyen típusokra nincs változat;olvasd el a típusokat, gyakran szövegként jött be egy szám
`MethodError: objects of type Int64 are not callable`;zárójel egy szám után, vagy felülírtál egy függvénynevet;szorzójel kell, vagy új név
`MethodError: g(::Int64, ::Int64) is ambiguous`;két változat egyformán illik;írj egyet a közös esetre, ahogy az üzenet ajánlja
`Cannot convert an object of type String to…`;a mező vagy a tömb más típust vár;alakítsd át magad, például `parse`
`TypeError: non-boolean (Missing) used in boolean context`;hiányzó érték került egy `if` feltételébe;`coalesce(x, false)` vagy `ismissing`
`FieldError: type … has no field x`;nincs ilyen mező;`fieldnames(typeof(x))`
`setfield!: immutable struct of type P cannot be changed`;a `struct` nem módosítható;készíts újat, vagy legyen `mutable`}

{TABLA|Szám és tömb|amit látsz;mitől;mit tégy
`BoundsError: attempt to access 3-element Vector{Int64} at index [4]`;túl nagy sorszám, vagy nulláról indult a ciklus;`eachindex(a)`
`DimensionMismatch: a has size (3,), b has size (2,)`;eltérő méretek;`size` mindkettőre, aztán talán hiányzik egy pont
`InexactError: Int64(2.5)`;az érték nem fér el veszteség nélkül;mondd meg, hogyan kerekítsen: `round(Int, x)`
`DomainError with -1.0`;a függvény ott nincs értelmezve;valóban lehet negatív? akkor `sqrt(complex(x))`
`OverflowError: 21 is too large to look up in the table`;túl nagy egész;`big(21)`
`DivideError: integer division error`;egész osztás nullával;előbb ellenőrizd az osztót
`SingularException: matrix is singular`;az egyenletrendszernek nincs egyetlen megoldása;két sor vagy oszlop összefügg
`ArgumentError: reducing over an empty collection is not allowed`;üres gyűjtemény legnagyobbja;`maximum(a; init = …)`
`StringIndexError: invalid index [3], valid nearby indices [2]=>'á', [4]=>'z'`;ékezetes betű közepére mutat a sorszám;`nextind`, vagy `collect(s)`}

{TABLA|Fájl, csomag, fordítás|amit látsz;mitől;mit tégy
`KeyError: key "b" not found`;nincs ilyen kulcs;`get(d, "b", alap)`
`SystemError: opening file "nincs.txt": No such file or directory`;rossz mappa;`pwd()`, `joinpath(@__DIR__, …)`
`ArgumentError: Package … not found in current path`;nincs fent, vagy más a környezet;`] status`, aztán `] add`
`ParseError: … Expected end`;elmaradt lezárás;a nyíl a blokk *elejére* mutat
`StackOverflowError`;a függvény vég nélkül hívja magát;hiányzik a leállító feltétel
`TaskFailedException`;egy feladatban dobott kivétel;az igazi hiba a `nested task error` után áll
`WARNING: Method definition … overwritten`;kétszer töltötted be ugyanazt;`include` helyett csomag}

{LEP|Ha egyik sem segít|Olvasd el az üzenet *első* sorát, ne az utolsót
A `Stacktrace` listában keresd meg a legelső olyan sort, amelyik a te fájlodra mutat
Másold ki a legkisebb példát, amely még mindig elromlik
Indíts üres környezetet, és próbáld ki ott is
Ha ott is rossz, írd meg a csomag hibajegyei közé, a `versioninfo()` kimenetével együtt}

#D|Szójegyzék|A könyv szavai az angol eredetivel. A leírásokban az angolt fogod látni.

{TABLA|A–E|magyarul;angolul;mit jelent;fejezet
ablak;view;egy tömb része másolat nélkül;7
alaprendszer képe;system image;előre lefordított alap, ezzel indul a nyelv;16
automatikus deriválás;automatic differentiation;pontos derivált programból, képlet nélkül;12
beágyazás;inlining;a hívott függvény törzse bekerül a hívó gépi kódjába;15
bejáró;iterator;amit egy `for` végig tud járni;8
bővítmény;extension;kód, amely csak két csomag együttes jelenlétében töltődik be;25
csomag;package;változatszámmal és próbákkal ellátott kód;24
csomagtár;registry;a csomagok nyilvános jegyzéke;24
dobozolt érték;boxed value;érték, amely mellé a típusát is tárolni kell;18
duális szám;dual number;szám és deriváltja egy párban;12
előfordítás;precompilation;telepítéskor készülő gépi kód;16
elosztás;dispatch;a megfelelő metódus kiválasztása;11
elvont típus;abstract type;családnév: értéke nincs, csak alája tartozó típusai;10
első hívás ára;latency, TTFX;a fordítás miatti várakozás;16
érvénytelenítés;invalidation;kész gépi kód eldobása egy új metódus miatt;16}

{TABLA|F–M|magyarul;angolul;mit jelent;fejezet
feladat;task;félbehagyható és folytatható munka;21
foglalás;allocation;memória kérése a kupacból;18
folyamat;process;külön memóriával futó program;22
függvény;function;név, amelyhez metódusok tartoznak;9
gyenge függőség;weak dependency;csomag, amely ha ott van, jó, ha nincs, az is;25
hatókör;scope;ameddig egy név látszik;5
helyben;in place;új tömb nélkül, a régibe írva;18
kalózkodás;type piracy;idegen függvény bővítése idegen típusra;11
kétértelműség;ambiguity;két metódus egyformán illik;11
környezet;environment;a projektfájl és a jegyzék párosa;24
kupac;heap;a takarító által kezelt memória;18
köztes alak;intermediate representation;a kód a forrás és a gépi kód között;15
lebegőpontos szám;floating point;véges pontosságú valós szám;4
makró;macro;kódot kap, kódot ad;14
metódus;method;egy függvény változata adott típusokra;9
mintamunka;precompile workload;telepítéskor lefutó példa;16}

{TABLA|N–Z|magyarul;angolul;mit jelent;fejezet
nyesés;trimming;a nem használt kód kihagyása a programból;28
nyelvtani kiadás;edition;melyik szabály szerint olvassa a gép a fájlt;35
paraméteres típus;parametric type;típus, amelynek argumentuma van;10
párhuzamosság;parallelism;egyszerre több magon végzett munka;21
pontozás;broadcasting;művelet elemenként;7
szakosítás;specialization;külön gépi kód minden típushoz;15
szál;thread;közös memórián dolgozó végrehajtó;21
szerződés;interface;mely függvényeket kell megírni egy új típushoz;13
takarító;garbage collector;visszaveszi a már nem kellő memóriát;18
tulajdonság;trait;besorolás család helyett, függvénnyel;13
típuskövetkeztetés;type inference;a típusok kitalálása futás előtt;15
típusstabilitás;type stability;a válasz típusa a bemenet típusából kiderül;17
többszörös elosztás;multiple dispatch;választás minden argumentum típusa szerint;11
túlcsordulás;overflow;az egész szám körbefordul;4
vektorutasítás;SIMD;egy utasítás, több szám;20
verem;stack;a függvényhívások gyors memóriája;18
versenyhelyzet;data race;két szál ugyanazt írja, rend nélkül;21
világ kora;world age;melyik metódusokat látja egy futó hívás;15}

#E|Mérések és a gép|Minden szám, amelyet a könyv maga mért, egy helyen. Az abszolút érték a te gépeden más lesz, az arány valószínűleg hasonló.

{TABLA|A gép|mi;melyik
gép;Apple M2, négy gyors és négy takarékos mag, nyolc gigabájt memória
rendszer;macOS 27.3
Julia;1.13.5, hivatalos fordítás, az összehasonlításban 1.10.14 és 1.14.0-rc2
Python, R, C;Python NumPyval és Numbával, R 4.6.2, Apple clang `-O2`
napja;2026. december 28.}

{TABLA|Nyelvek egymás mellett|feladat;Julia;más;fejezet
Collatz egymillióig, egész program;252 ms;C 136 ms, Python 8351 ms;1
ugyanaz tízmillióig;1638 ms;C 1525 ms;1
csúszó átlag, egymillió elem;1,73 ms;C 1,75 ms;27
`cos` egyetlen hívása;5,2 ns;C-ből hívva 3,75 ns, Pythonból hívva 220 ns;27
ugyanaz a ciklus lefordítva;127,5 ms;Numba 123,0 ms;19
Metropolis, egymillió lépés;0,07 s;Python 5,54 s;31
Kálmán-szűrő, naiv kód;11,8 µs;az ESA gépén MATLAB 11,4 µs, Julia 72,6 µs;32
üres program indulása;78 ms;Python 15 ms, R 116 ms;34
üres program memóriája;181 MB;Python 11 MB, R 64 MB;34}

{TABLA|Várakozás, ezredmásodperc|mit;1.10.14;1.13.5;1.14.0-rc2
üres program;137,7;79,4;24,0
egyenletrendszer;693,9;450,9;83,8
CSV és DataFrames betöltése;652,7;411,1;157,1
első beolvasás;1035,8;1655,1;403,9
első összesítés;57,5;373,9;89,0
második beolvasás;3,7;2,6;2,4}

{TABLA|Mennyit ér egy javítás|mit;előtte;utána;fejezet
globális helyett helyi változó;74 ms;4,5 ms;5
sorok helyett oszlopok szerint, 4000 × 4000;33,6 ms;14,1 ms;7
elvont mező helyett paraméteres;31,5 ms;0,12 ms;17
`Dict{String,Any}` helyett struktúra;70,4 ms;0,86 ms;17
bedobozolt helyett tiszta változó;12,6 ms;0,09 ms;17
másolat helyett ablak, csúszó átlag;1,31 ms;0,46 ms;18
ablak helyett futó összeg;0,46 ms;0,05 ms;18
fájlolvasó, átírva;99,6 ms;6,4 ms;19
összeg vektorutasítással;0,86 ms;0,11 ms;20
mintamunka a parancshoz;767 ms;125 ms;16
sor szerinti helyett oszlop szerinti bejárás, tábla;10,4 ms;0,20 ms;29}

{TABLA|Sok kéz|mit;idő;fejezet
kétszázezer újraminta egy szálon;145,6 ms;21
ugyanaz 2, 3, 4 szálon;77,4, 53,8 és 41,2 ms;21
ugyanaz 6 és 8 szálon;36,0 és 31,1 ms;21
négy külön folyamat indítása;3,16 s;22
egy üres hívás másik folyamatban;93 µs;22
nyolcvan megabájt átküldése;9,7 ms;22
egymillió kocsi egy szálon;13,5 s;23
ugyanaz nyolc szálon;2,2 s;23
ugyanaz a grafikus kártyán;0,019 s;23
az egy szálas, kötegelt változat;3,8 s;23}

{TABLA|Önálló program|mit;méret;indulás
nyesett köszönés;1,35 MB, a mellé tett könyvtárakkal 51 MB;23 ms
nyesett `homero`, adatokkal;2,9 MB, a könyvtárakkal 42 MB;33 ms
ugyanaz a parancs Juliával;–;161 ms}

## Hogyan készültek

A rövid műveletek ideje a `BenchmarkTools` csomag legkisebb vagy középső értéke. A hosszabbaké legalább kilenc friss folyamat mediánja, a mért program mellett más nagy munka nem futott. A Python a számításnál egyetlen szálat kapott. Ahol két változat eredményét hasonlítottam össze, ott előbb egyenlőségvizsgálat állt.

A mérések nyers adatai és a mérőprogramok a könyv `05_KUTATAS/adat` és `06_PELDAK/meres` mappájában vannak. A HungaroMet adatai a szolgálat honlapjáról valók. Az ő kérésük, hogy a forrás mindig szerepeljen: *Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.*

#F|Feladatok|Huszonegy feladat, a fejezetek sorrendjében. Mindegyiknek van ellenőrizhető eredménye, tehát magadtól is megtudod, jó-e.

A megoldások kész programként a `06_PELDAK/feladatok/megoldasok.jl` fájlban állnak. Minden eredményhez próba is tartozik.

## Alapok

{LEP|1@1–5. feladat, az első nyolc fejezethez|Mekkora a legnagyobb faktoriális, amely `Int` típusban elfér? Mit csinál a `factorial(21)`, és mit a `prod(1:21)`?
Add össze tízszer a `0.1` értéket ciklussal. Miért nem egy lesz? Kapj pontosan egyet úgy, hogy csak a típust cseréled ki.
Írj `palindróma(s)` függvényt, amely nem törődik a szóközzel, az írásjellel és a nagybetűvel. Próbáld ki ezzel: *Indul a görög aludni.*
Készíts tízszer tízes szorzótáblát egyetlen sorban, ciklus nélkül. Mennyi az összes szám összege, és mennyi a főátlóé?
Hány olyan nap volt Budapesten 1870 óta, amikor a középhőmérséklet pontosan 0,0 °C volt?}

## Az elosztó és a motor

{LEP|6@6–12. feladat, a 9–18. fejezethez|Írd meg a kő, papír, ollót `if` nélkül, három típussal. Hány metódus kell hozzá legkevesebb?
Készíts végtelen bejárót a Fibonacci-számokhoz (1, 2, 3, 5, …). Mennyi a négymilliónál kisebb páros tagok összege?
Írj olyan tömbtípust, amelynek a vége után újra az eleje jön: `k[0]` az utolsó elem. Hány metódus után működik rá a `sum` és a pont?
Legyen `melyik(::Int, _)` és `melyik(_, ::Int)`. Mit ad `melyik(1, 2)`? Javítsd meg egyetlen új sorral.
Miért bizonytalan a típusa ennek: `f(x) = x > 0 ? x : 0`? Javítsd ki.
Hány bájtot foglal `sum(abs.(v))`, és hányat `sum(abs, v)`, ha `v` tízezer elemű?
Írj `részösszeg!(v)` függvényt, amely foglalás nélkül cseréli le a vektort a részösszegeire.}

## Sok kéz és a műhely

{LEP|13@13–16. feladat, a 21–27. fejezethez|Becsüld meg a π értékét tízmillió véletlen ponttal, több szálon. Az eredmény ne függjön attól, hány szál van.
Számolj el százezerig nyolc szálon egy közös számlálóval. Rontsd el szándékosan, aztán javítsd meg.
Hívd meg a C `strlen` függvényét a *mohó* szóra. Miért nem annyi, mint a `length`?
Írj saját kivételt, amely a rossz évszám mellé azt is kiírja, melyik évek jók.}

## A munka

{LEP|17@17–21. feladat, a 29–31. fejezethez|Melyik hónap melegedett Budapesten a legtöbbet 1961–1990 és 1991–2020 között, és melyik a legkevesebbet?
Mikor volt a leghosszabb időszak, amikor minden nap fagypont alatt maradt a középhőmérséklet?
Számold ki a kettő köbgyökét Newton módszerével úgy, hogy a deriváltat a gép adja.
Mennyi az esélye, hogy huszonhárom ember közül kettő egy napon született? Képlettel és húszezer próbával.
Fizess ki hat forintot 4, 3 és 1 forintos érmékkel, mindig a legnagyobbat adva. Miért rossz ez itt, és miért jó a magyar érméknél?}

{TABLA|Eredmények|feladat;eredmény
1.;2 432 902 008 176 640 000. A `prod(1:21)` már negatív
2.;0,9999999999999999. A `1//10` típussal pontosan 1
3.;igaz, betűnként visszafelé is ugyanaz
4.;3025 és 385
5.;86
6.;négy: három nyerő párosítás és egy általános `false`
7.;4 613 732
8.;háromé: `size`, `getindex` és `checkbounds`
9.;`MethodError`, mert kétértelmű. Kell egy `melyik(::Int, ::Int)`
10.;tört vagy egész is lehet. A `0` helyére `zero(x)` való
11.;valamivel több mint 80 000 bájt, illetve nulla
12.;az 1-től 100-ig terjedő számoknál az utolsó elem 5050
13.;a megoldás hatvannégy számozott véletlenforrásával 3,14016
14.;elemi művelettel 100 000, nélküle általában kevesebb
15.;5 és 4: az `ó` két bájt
16.;`RosszÉv: 1492 nincs az adatokban, 1870–2025 kell`
17.;az augusztus, 1,88 fokkal, illetve az október, 0,27 fokkal
18.;1929. január 7-től ötven nap
19.;1,259921
20.;50,7 százalék, a próbában 51,1
21.;mohón három érme, jól kettő. A magyar sorral 1000 forintig jó}
