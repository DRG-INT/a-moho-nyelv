"""Borítók (puha, keménytáblás), előzékek, részelválasztók és fejezetsávok. borito.py [oldalszám]"""

import collections
import csv
import math
import os
import re
import shutil
import subprocess
import sys

import typst
from PIL import Image, ImageOps

from elemzo import ALCIM, CIM, RESZEK, SZERZO
from svg import PAPIR, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
KEP = GY + "/03_KEPEK_RENDEREK/kesz"
JULIA = os.environ.get("JULIA", "julia")
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
NF = 35
RSZIN = ["#14614a", "#2c4c8e", "#7a5a0c", "#8f1d46", "#2b2d42", "#0f6470", "#93421a"]
GERINC = "#8f1d46"
KERDES = "Hány vágány kell egy függvénynek?"
HAT = [
    "2012-ben négy ember olyan nyelvet kért, amely gyors, mint a C, és kényelmes, mint a Python. Ez a könyv megméri, mennyit kaptak meg belőle.",
    "Harmincöt fejezet az első összeadástól a grafikus kártyáig. Minden példa lefutott, minden szám mérés. A fejezetek végén számozott tételek mondják meg, mi biztos, mi valószínű, és mi nyitott.",
    "A függelékben puskalap, átállás Pythonról, R-ről és MATLAB-ról, meg huszonegy feladat megoldással.",
]
FENY = "#fcfaf5"


def reszszam(n):
    """Az n. fejezet részének sorszáma, nullától."""
    return max(k for k, x in enumerate(RESZEK) if x[2] <= n)


# ---------- vágány és kocsi felülnézetből ----------
def ut(*L):
    """Pontsor egyenesekből és görbékből. Az első elem pont, a többi pont (egyenes) vagy három pont (Bézier-görbe)."""
    ki = [L[0]]
    for q in L[1:]:
        if len(q) == 2:
            ki.append(q)
            continue
        a, (b, c, d) = ki[-1], q
        for k in range(1, 25):
            t = k / 24
            w = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t**3)
            ki.append(tuple(sum(f * p[i] for f, p in zip(w, (a, b, c, d), strict=True)) for i in (0, 1)))
    return ki


def vagany(s, P, op, m=1.0, szin=FENY):
    """Két sín és alattuk a talpfák egy pontsor mentén; m: nagyítás."""

    def d(q):
        return "M" + "L".join(f"{x:.2f} {y:.2f}" for x, y in q)

    s.o.append(f'<path d="{d(P)}" fill="none" stroke="{szin}" stroke-width="{3.7 * m:.2f}" stroke-dasharray="{0.6 * m:.2f} {1.0 * m:.2f}" opacity="{op}"/>')
    for e in (-1.1 * m, 1.1 * m):
        q = []
        for k, (x, y) in enumerate(P):
            (a, b), (c, f) = P[max(0, k - 1)], P[min(len(P) - 1, k + 1)]
            h = math.hypot(c - a, f - b)
            q.append((x - e * (f - b) / h, y + e * (c - a) / h))
        s.o.append(f'<path d="{d(q)}" fill="none" stroke="{szin}" stroke-width="{0.34 * m:.2f}" opacity="{min(1, op * 2.2):.2f}"/>')


def rakomany(s, fajta, x, y, r, szin, vonal):
    """A hét rakomány felülnézete: golyó, kocka, henger, kúp, gyűrű, hatszög, gúla."""
    lw = r * 0.16
    if fajta == 0:
        s.circ(x, y, r, szin)
        s.circ(x - r * 0.32, y - r * 0.32, r * 0.2, vonal, op=0.7)
    elif fajta == 1:
        s.rect(x - r * 0.88, y - r * 0.88, r * 1.76, r * 1.76, szin, r=r * 0.12)
    elif fajta == 2:
        s.circ(x, y, r, szin)
        s.circ(x, y, r * 0.66, None, vonal, lw)
    elif fajta == 3:
        s.circ(x, y, r, szin)
        s.circ(x, y, r * 0.2, vonal)
    elif fajta == 4:
        s.circ(x, y, r * 0.72, None, szin, r * 0.56)
    elif fajta == 5:
        s.poly([(x + r * math.cos(math.pi * k / 3), y + r * math.sin(math.pi * k / 3)) for k in range(6)], szin)
    else:
        a = r * 0.92
        s.poly([(x - a, y - a), (x + a, y - a), (x + a, y + a), (x - a, y + a)], szin)
        s.line(x - a, y - a, x + a, y + a, vonal, lw)
        s.line(x - a, y + a, x + a, y - a, vonal, lw)


def kocsi(s, fajta, x, y, h, w, szin, hatter, op=1.0):
    """Kocsi, középpontja (x, y), hossza h a vágány irányában, szélessége w."""
    s.rect(x - h / 2, y - w / 2, h, w, hatter, r=w * 0.12)
    s.o.append(f'<g opacity="{op}">')
    s.rect(x - h / 2, y - w / 2, h, w, hatter, szin, w * 0.09, w * 0.12)
    rakomany(s, fajta, x, y, w * 0.33, szin, hatter)
    s.o.append("</g>")


def savok():
    """Fejezetenként egy sáv: hét vágány a hét résznek, rajtuk minden eddigi fejezetért egy kocsi."""
    os.makedirs(KI + "/sav", exist_ok=True)
    veg = [x[2] for x in RESZEK[1:]] + [NF + 1]
    for n in range(1, NF + 1):
        c = RSZIN[reszszam(n)]
        s = S(176, 58, c)
        s.kivag(0, 0, 176, 58)
        ys = [9.5 + 6.5 * k for k in range(7)]
        kozep, be = ys[3], 62
        for k, y in enumerate(ys):
            itt = k == reszszam(n)
            P = ut((be, kozep), ((be + 13, kozep), (be + 11, y), (be + 25, y)), (177, y)) if y != kozep else ut((-1, kozep), (177, kozep))
            vagany(s, P, 0.34 if itt else 0.17)
        for i in range(1, n + 1):
            k = reszszam(i)
            kocsi(s, k, 96.5 + (i - RESZEK[k][2]) * 9.7, ys[k], 8.6, 5.2, "#f6c65b" if i == n else FENY, c, 1 if i == n else 0.62)
        s.vege()
        s.ment(f"{KI}/sav/fej_{n:02d}.svg")
    assert all(96.5 + (v - 1 - r[2]) * 9.7 < 172 for v, r in zip(veg, RESZEK, strict=True))


def mintak():
    """Részelválasztók: fent a hét vágány, rajtuk az eddigi részek kocsijai, lent a kitérők."""
    for r in range(1, len(RESZEK) + 1):
        c = RSZIN[r - 1]
        s = S(176, 246)
        s.kivag(0, 0, 176, 246)
        xs = [25 + 21 * k for k in range(7)]
        for k, x in enumerate(xs):
            vagany(s, ut((x, -1), (x, 56)), 0.32 if k == r - 1 else 0.16, 1.9)
            s.rect(x - 4.6, 56, 9.2, 2, FENY, r=0.4, op=0.7 if k == r - 1 else 0.3)
            if k < r:
                van = (RESZEK[k + 1][2] if k + 1 < len(RESZEK) else NF + 1) - RESZEK[k][2]
                for i in range(min(van, 4)):
                    s.o.append(f'<g transform="translate({x} {47.5 - i * 14.2}) rotate(90)">')
                    kocsi(s, k, 0, 0, 12.6, 8.4, "#f6c65b" if k == r - 1 else FENY, c, 1 if k == r - 1 else 0.45)
                    s.o.append("</g>")
            P = ut((xs[3], 247), (xs[3], 238), ((xs[3], 214), (x, 224), (x, 200)), (x, 188)) if k != 3 else ut((x, 247), (x, 188))
            vagany(s, P, 0.3 if k == r - 1 else 0.14, 1.9)
        s.vege()
        s.ment(f"{KI}/minta_resz_{r}.svg")


# ---------- első előzék: a típusok fája vágányrajzként ----------
CSALAD = (
    ("számok", "#7fd3a8"),
    ("tömbök és mátrixok", "#8fb0f0"),
    ("szöveg", "#f2c14e"),
    ("hibák", "#ec8fae"),
    ("be- és kivitel, folyamatok", "#5fc9d2"),
    ("a fordító belseje", "#f0986a"),
    ("minden más", "#d5d2c8"),
)
OS = {
    "Number": 0,
    "AbstractArray": 1,
    "Factorization": 1,
    "AbstractQ": 1,
    "IndexStyle": 1,
    "BroadcastStyle": 1,
    "AbstractString": 2,
    "AbstractChar": 2,
    "MarkdownElement": 2,
    "Exception": 3,
    "IO": 4,
    "AbstractCmd": 4,
    "IOServer": 4,
}
MODUL = ((r"Compiler", 5), (r"LinearAlgebra|Broadcast|SparseArrays", 1), (r"Markdown|Unicode|Regex", 2), (r"Filesystem|Libc|Sockets|FileWatching|Process", 4))


def elozek():
    """Tíz oszlopban a teljes típusfa: minden elágazás kitérő, minden konkrét típus vágányvég."""
    with open(GY + "/05_KUTATAS/adat/m10_tipusfa.csv", encoding="utf-8") as f:
        sorok = [q for q in csv.reader(f, delimiter=";")][1:]
    ch, info = collections.defaultdict(list), {}
    for a, b, _, elvont, nev, modul in sorok:
        ch[a].append(b)
        info[b] = (nev, modul, elvont == "1")
    gy = sorok[0][0]
    ch[gy] = [x for x in ch[gy] if info[x][0] != "Function"]

    def meret(x):
        return 1 + sum(meret(c) for c in ch[x])

    def csalad(x):
        nev, modul, _ = info[x]
        return OS.get(nev, next((c for m, c in MODUL if re.search(m, modul)), 6))

    def rend(x):
        return (csalad(x), meret(x) == 1, -meret(x), info[x][0].lower())

    L = []

    def le(x, m, c):
        L.append((x, m, c))
        for g in sorted(ch[x], key=lambda q: (-meret(q), info[q][0].lower())):
            le(g, m + 1, c)

    for x in sorted(ch[gy], key=rend):
        le(x, 0, csalad(x))
    assert len(L) == 887, len(L)

    s = S(346, 246, "#1a1d2e")
    oszl, sor = 10, math.ceil(len(L) / 10)
    fel, lep, be = 21.5, 201 / sor, 3.1
    x0 = [12 + 32.2 * k + (6 if k > 4 else 0) for k in range(oszl)]
    # a fővonal: az Any
    vagany(s, ut((-1, 11.5), (x0[-1] - 3, 11.5)), 0.5, 1.0)
    s.txt(12, 8.2, "Any", 13, "X", szin=FENY)
    for k in range(oszl):
        R = L[k * sor : (k + 1) * sor]
        fx = x0[k]
        utolso = max(i for i, q in enumerate(R) if q[1] == 0)
        s.path(f"M{fx - 3} 11.5C{fx - 0.6} 11.5 {fx} 13 {fx} 16V{fel + utolso * lep - 1.2:.2f}", None, FENY, 0.7, op=0.75)
        nyitott = {}  # mélység → a szülő kitérőjének magassága ebben az oszlopban
        for i, (x, m, c) in enumerate(R):
            nev, _, elvont = info[x]
            y, szin = fel + i * lep, CSALAD[c][1]
            a = fx + m * be
            if m and m - 1 not in nyitott:
                nyitott[m - 1] = fel - 3
            if m:
                s.line(a, nyitott[m - 1], a, y - 0.9, szin, 0.32)
                nyitott[m - 1] = y - 0.9
            s.path(f"M{a:.2f} {y - 1.2:.2f}Q{a:.2f} {y:.2f} {a + 1.2:.2f} {y:.2f}H{a + 2.3:.2f}", None, szin if m else FENY, 0.32)
            if ch[x]:
                s.circ(a + be, y, 0.62, szin)
                nyitott[m] = y
            else:
                s.line(a + 2.4, y - 0.62, a + 2.4, y + 0.62, szin, 0.45)
            for j in [q for q in nyitott if q > m]:
                del nyitott[j]
            t, sz, b = nev, 5.0, "B" if elvont else "R"
            hely = 31.4 - (m * be + 4.3)
            while s.szel(t, sz, b) > hely and sz > 3.7:
                sz -= 0.1
            while s.szel(t, sz, b) > hely:
                t = t.rstrip("…")[:-1] + "…"
            s.txt(a + 4.1, y + sz * 0.118, t, sz, b, szin=szin)
    s.txt(12, 230.0, "A teljes vágányrajz", 17, "X", szin=FENY)
    s.txt(75, 228.7, "888 típus egy frissen indított Julia 1.13.5-ben,", 8.6, "R", szin="#d5d2c8")
    s.txt(75, 233.0, "a függvények saját típusai nélkül. A pötty elágazás,", 8.6, "R", szin="#d5d2c8")
    s.txt(75, 237.3, "a harántvonal vágányvég.", 8.6, "R", szin="#d5d2c8")
    x = 184.5
    for i, (n, c) in enumerate(CSALAD):
        u, v = x + (0, 47, 87, 118)[i % 4], 228.7 + (i // 4) * 6
        s.circ(u + 1, v - 1, 1.3, c)
        s.txt(u + 3.6, v, n, 8.6, "R", szin=FENY)
    s.ment(KI + "/elozek_elso.svg")


# ---------- hátsó előzék: 156 év napjai ----------
def elozek2():
    """A rajzot Julia készíti (06_PELDAK/adatok/elozek.jl), itt csak a felirat és a tengely kerül köré."""
    ppm = KI + "/elozek.ppm"
    if shutil.which(JULIA):
        subprocess.run([JULIA, "--startup-file=no", GY + "/06_PELDAK/adatok/elozek.jl", ppm], check=True, stdout=subprocess.DEVNULL)
        with Image.open(ppm) as k:
            k.quantize(128, dither=Image.Dither.NONE).save(KI + "/elozek_napok.png", optimize=True)
        os.remove(ppm)
    x, y, w, h = 17, 16, 317, 196
    s = S(346, 246)
    honap = [
        ("január", 0),
        ("február", 31),
        ("március", 60),
        ("április", 91),
        ("május", 121),
        ("június", 152),
        ("július", 182),
        ("augusztus", 213),
        ("szeptember", 244),
        ("október", 274),
        ("november", 305),
        ("december", 335),
    ]
    for n, d in honap:
        s.line(x + w * d / 366, y - 4.6, x + w * d / 366, y - 0.6, "#8a8878", 0.25)
        s.txt(x + w * d / 366 + 1, y - 2, n, 8.4, "R", szin=TINTA)
    for ev in range(1870, 2026, 10):
        s.txt(x - 1.4, y + h * (ev - 1870 + 0.5) / 156 + 1, str(ev), 7.6, "R", "r", TINTA)
    s.txt(x, 226, "Százötvenhat év Budapesten", 17, "X", szin=TINTA)
    s.tor(
        x,
        231.6,
        "Egy sor egy év, egy oszlop egy naptári nap, 1870-től 2025-ig. A szín azt mutatja, mennyivel tért el a napi középhőmérséklet az 1961 és 1990 közötti évek átlagától.",
        145,
        8.6,
        "R",
        szin=TINTA,
    )
    for i, (n, c) in enumerate((("−12 °C", "#1c2d62"), ("−8", "#3a5db0"), ("−4", "#95acd6"), ("0", "#ece7dc"), ("+4", "#f0b060"), ("+8", "#c94e2c"), ("+12 °C", "#78142c"))):
        u = 184 + i * 21.4
        s.rect(u, 221.6, 21.4, 4.6, c)
        s.txt(u + 10.7, 230, n, 8.4, "R", "c", TINTA)
    s.txt(184, 235.6, "Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.", 8.6, "R", szin=TINTA)
    s.txt(184, 239.6, "A képet Julia számolta: 06_PELDAK/adatok/elozek.jl", 8.6, "R", szin=TINTA)
    s.ment(KI + "/elozek_hatso.svg")
    return x, y, w, h


def ty(t):
    return t.replace("'", "’")


def forditsd(nev, t):
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def elozekpdf(racs):
    x, y, w, h = racs
    forditsd(
        "elozek_elso",
        f'#set document(title: "{CIM}, előzék", author: "{SZERZO}")\n#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("#1a1d2e"))\n#image("/01_BORITO_ELOZEK/elozek_elso.svg", width: 346mm)\n',
    )
    forditsd(
        "elozek_hatso",
        f"""#set document(title: "{CIM}, előzék", author: "{SZERZO}")
#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("{PAPIR}"))
#place(top + left, dx: {x}mm, dy: {y}mm, image("/01_BORITO_ELOZEK/elozek_napok.png", width: {w}mm, height: {h}mm, fit: "stretch", scaling: "pixelated"))
#image("/01_BORITO_ELOZEK/elozek_hatso.svg", width: 346mm)
""",
    )


def kepek():
    """A renderek a helyükre, a keménytáblás kötéshez 18 mm tükrözött behajtással."""
    os.makedirs(KEP, exist_ok=True)
    for n in ("boritokep", "hatkep", "cimkep"):
        with Image.open(f"{GY}/03_KEPEK_RENDEREK/{n}.jpg") as k:
            k.convert("RGB").save(f"{KEP}/{n}.jpg", quality=92, optimize=True)
    shutil.copyfile(f"{KEP}/boritokep.jpg", KI + "/boritokep.jpg")
    for n, bal, jobb in (("boritokep", 0, 180), ("hatkep", 180, 0)):
        with Image.open(f"{KEP}/{n}.jpg") as k:
            w, h = k.size
            v = Image.new("RGB", (w + bal + jobb, h + 360))
            f, t = ImageOps.flip(k), ImageOps.mirror(k)
            v.paste(k, (bal, 180))
            v.paste(t.crop((0, 0, jobb, h)) if jobb else t.crop((w - bal, 0, w, h)), (w if jobb else 0, 180))
            v.paste(f.crop((0, h - 180, w, h)), (bal, 0))
            v.paste(f.crop((0, 0, w, 180)), (bal, h + 180))
            sarok = v.crop((w - 180, 0, w, h + 360)) if jobb else v.crop((bal, 0, bal + 180, h + 360))
            sarok = ImageOps.mirror(sarok)
            for a, b in ((0, 180), (h + 180, h + 360)):
                v.paste(sarok.crop((0, a, 180, b)), (w if jobb else 0, a))
            v.save(f"{KI}/{n}_behajtas.jpg", quality=90)


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás, perem: a kötés nyílása."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    if perem:
        kepek = f'#place(top + left, image("/01_BORITO_ELOZEK/hatkep_behajtas.jpg", width: 194mm))\n#place(top + left, dx: {ex}mm, image("/01_BORITO_ELOZEK/boritokep_behajtas.jpg", width: 194mm))'
    else:
        kepek = f'#place(top + left, image("/03_KEPEK_RENDEREK/kesz/hatkep.jpg", width: 176mm))\n#place(top + left, dx: {ex - 3}mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))'
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("{TINTA}"))
#set document(title: "{CIM}, borító", author: "{SZERZO}")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("{PAPIR}"), hyphenate: false)
#set par(justify: false)
{kepek}
#place(top + left, dx: {kif + w}mm, rect(width: {ger}mm, height: {H + 1}mm, fill: rgb("{GERINC}")))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 13}mm, text(size: 14pt, weight: 500)[{SZERZO}])
#place(top + left, dx: {ex + perem + 15}mm, dy: {kif + 24}mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 58pt, weight: 800)[{CIM}])
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 44}mm, text(size: 14pt, weight: 500)[{ALCIM}])
#place(top + left, dx: {kif + 18}mm, dy: {kif + 16}mm, block(width: {w - 36 - perem}mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[{KERDES}]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 10.6pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  {(chr(10) * 2).join(ty(x) for x in HAT)}

  #text(font: "Recursive Sans", size: 10pt, weight: 500)[Minősítés: doktrína]
])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.5):.1f}pt, weight: 800)[{CIM}] #h(1fr) #text(size: {min(12, ger):.1f}pt)[{SZERZO}]]))))
"""
    forditsd(nev, t)


def main(n):
    kepek()
    mintak()
    savok()
    elozek()
    elozekpdf(elozek2())
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 256)
