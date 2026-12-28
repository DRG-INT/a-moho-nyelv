# A mohó nyelv

Könyv a Julia programnyelvről. Írta: Lizicska Péter Pál. Minősítés: doktrína.

## Mit nyiss meg?

| fájl | mire való |
| --- | --- |
| `00_KESZ_KONYV/Julia_konyv.pdf` | olvasásra, borítóval és előzékekkel |
| `00_KESZ_KONYV/Julia_konyv.html` | egyetlen fájl, hálózat nélkül is működik, telefonon is |
| `00_KESZ_KONYV/Julia_konyv_nyomdai_belivek.pdf` | nyomdának, 3 mm kifutóval |
| `01_BORITO_ELOZEK/borito_puha.pdf`, `borito_kemenytablas.pdf` | borítóív, gerinccel |
| `01_BORITO_ELOZEK/elozek_elso.pdf`, `elozek_hatso.pdf` | előzékek |

A lap mérete 170 × 240 mm. A gerinc vastagsága 115 grammos papírral számolva készült; más papírnál a nyomda adatával újra kell számolni.

## Mappák

- `02_ILLUSZTRACIOK`: a könyv rajzai, SVG-ben.
- `03_KEPEK_RENDEREK`: fényképek a szerzőjükkel és a licencükkel (`fotok/fotok.json`), számítógépes jelenetek.
- `04_FORRAS/szoveg`: a kézirat, fejezetenként egy fájl.
- `04_FORRAS/kod`: a tördelés, az ábrák, a borító és az ellenőrzés programjai.
- `05_KUTATAS`: a mérések és az ábrák adatai. A kutatási jegyzetek és a letöltött lapok nem részei a nyilvános tárnak.
- `06_PELDAK`: a könyvben szereplő programok.

## A példaprogramok

| mappa | mi ez |
| --- | --- |
| `06_PELDAK/Homero` | a könyv saját csomagja a 25. fejezetből, a próbáival |
| `06_PELDAK/elso`, `elosztas`, `szamok`, `motor`, `sokkez`, `gpu` | az 1–23. fejezet programjai |
| `06_PELDAK/hidak`, `onallo` | hívások más nyelvekből, és az önálló program |
| `06_PELDAK/adatok`, `egyenletek`, `tanulas` | a hatodik rész feladatai: táblázat, vágányfék, becslés |
| `06_PELDAK/feladatok` | a huszonegy feladat megoldása, próbákkal |
| `06_PELDAK/meres` | a mérések programjai |
| `06_PELDAK/adat` | a hőmérsékleti és csapadéksorok, a forrásukkal |

A példák Julia 1.13.5-tel készültek. Futtatás a könyv mappájából:

```sh
julia --project=06_PELDAK/konyv -e 'using Pkg; Pkg.instantiate()'
julia --project=06_PELDAK/Homero -e 'using Pkg; Pkg.test()'
cd 06_PELDAK && julia -t 4 --project=konyv feladatok/megoldasok.jl
```

A `gpu` mappa programjai Apple-gépre készültek, más kártyához a `Metal` csomagot kell kicserélni.

A parancssori példák kimenete is ellenőrizhető. Ez a 4. és az 5. fejezetet futtatja le, és összeveti a könyvvel:

```sh
julia --project=06_PELDAK/konyv 04_FORRAS/kod/replproba.jl ell 04 05
```

## A könyv újraépítése

```sh
cd 04_FORRAS/kod
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden
.venv/bin/python epit.py gyors    # az ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, források, jelölés
.venv/bin/python lint_kesz.py     # a kész PDF és HTML
.venv/bin/ruff check . && .venv/bin/ruff format --check .
```

A hátsó előzéket Julia rajzolja. Ha a `julia` parancs nem érhető el, az építés a meglévő képet használja. A programrészleteket az építés a `06_PELDAK` forrásfájljaiból emeli át, ezért a két mappa összetartozik.

## Licencek

A szöveg és a rajzok: © Lizicska Péter Pál, 2026. A programrészletek az MIT-licenc feltételeivel használhatók. A fényképek szerzője és licence az I függelékben áll. Betűk: Source Serif 4 (átalakított metszet, ezért más néven: Konyv Serif) és Recursive, SIL Open Font License; a licenc szövege a `04_FORRAS/betuk/eredeti` mappában van.

Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt. Az adatok csak változtatás nélkül adhatók tovább, a részletek a `06_PELDAK/adat/FORRAS.md` fájlban vannak.

A könyv független kiadvány, a Julia fejlesztői nem adták ki és nem hagyták jóvá.
