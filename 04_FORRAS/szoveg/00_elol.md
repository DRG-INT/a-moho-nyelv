#0|Hogyan olvasd ezt a könyvet|

A borítón játék pályaudvar áll. A mozdony kis dombra tolja a kocsikat, onnan maguktól gurulnak tovább, és váltók terelik őket a párhuzamos vágányok egyikére. A dombnak egyetlen neve van, vágányból sok van, és mindig a kocsi rakománya dönti el, melyikre jut. Így dolgozik a Julia. Egy függvénynek egy neve van és sok vágánya, a váltót pedig az argumentumok típusa állítja.

Erről a váltóról szól a könyv. Aki érti, annak a nyelv többi része összeáll körülötte: miért gyors, miért lassú az első hívás, miért illeszkednek egymáshoz olyan csomagok, amelyeknek a szerzői sosem beszéltek egymással, és miért lesz ebből néha olyan hiba, amelyet senki sem követett el külön.

Annak készült, aki írt már programot, bármilyen nyelven. Annak, aki Pythonban, R-ben vagy MATLAB-ban számol, és unja, hogy a gyors rész mindig máshol van. Annak is, aki már Juliázik, működnek a programjai, de nem tudja, miért olyan gyorsak vagy olyan lassúak, amilyenek. Matematikából a középiskola elég; ahol több kell, ott a szöveg elmondja.

Hét részből áll. Az első az alapokat adja. A második a váltó: függvények, típusok, elosztás. A harmadik a motor, vagyis az út a forrásszövegtől a gépi kódig. A negyedik a párhuzamos munka, az ötödik a műhely csomagokkal, próbákkal, önálló programmal. A hatodikban a nyelv dolgozik: adat, ábra, egyenlet, statisztika. A hetedik mérleget készít, és nem hallgat a hibákról. A függelékben puskalap, átállási táblázatok, hibaüzenetek, szójegyzék és feladatok vannak.

## Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

**Biztos**, amit a forráskód, a hivatalos leírás vagy megismételhető próba igazol.

**Valószínű**, amit a jó források többsége elfogad, de más gépen vagy új kiadásban másképp lehet.

**Nyitott**, amiről vita van, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végi forrásjegyzékre mutatnak. A számozott tételek a függelékben egy helyen is megvannak.

## A példák

A zöld csíkkal jelölt keretek a Julia parancssorából valók. A `julia>` jel után az áll, amit te írsz, alatta az, amit a gép válaszol. Egyetlen kimenetet sem kézzel gépeltünk: egy program fejezetenként újra lefuttatta az összes bemenetet a Julia 1.13.5 változatával, és összevetette a nyomtatott válasszal. Ahol a hosszú válasz végét levágtuk, ott magában álló `⋮` jelzi, a mappák hosszú útját pedig rövidítettük. A képernyős változatból a teljes keret bemásolható, a parancssor eldobja belőle a `julia>` jeleket és a régi válaszokat.

A szürke keretek fájlokból valók, a fájl neve fölöttük áll. A legtöbb egyetlen kis csomagé, a *Homeróé*. Ez Budapest napi középhőmérsékletét olvassa és elemzi 1870-től 2025-ig, a HungaroMet nyilvános adataiból. A könyv végére lesz benne saját mértékegység, nappal címezhető adatsor, párhuzamos számítás, ábra és önálló program. A teljes forrása a könyv példamappájában van. Ami benne magyarul van elnevezve, az a miénk; ami angolul, az a nyelvé.

## A számok

A mérések egyetlen gépről származnak: Apple M2, nyolc gigabájt memória, macOS 27.3, 2026. december 28. A sebesség mindig több futás középértéke. Más gépen más szám jön ki, ezért az arány többet ér, mint az érték. Ahol a könyv mások mérését idézi, ott ezt kiírja.
