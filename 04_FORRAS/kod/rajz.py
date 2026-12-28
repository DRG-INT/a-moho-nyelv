"""A könyv rajzai, első fele (1–11. fejezet). rajz.py [név …]; név nélkül mindet elkészíti, a második félét is."""

import csv
import datetime as dt
import os
import sys

from rajzseged import jelmagy, sorok
from svg import BOR, HBOR, HKEK, HOKKER, HOMOK, HZOLD, KEK, KO, OKKER, PAPIR, SBOR, SKEK, SOKKER, SZOLD, SZURKE, TINTA, ZOLD, S

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../02_ILLUSZTRACIOK")
ADAT = os.path.join(ITT, "../../05_KUTATAS/adat")


def tabla(nev):
    """Pontosvesszős mérési fájl sorai, szövegként."""
    with open(f"{ADAT}/{nev}", encoding="utf-8", newline="") as f:
        return list(csv.reader(f, delimiter=";"))


def ezres(n):
    """1234567 → 1 234 567; négyjegyűnél nincs köz, ahogy a szövegben sem."""
    return f"{n:,}".replace(",", " ") if n >= 10000 else str(n)


def napra(d):
    """Dátum törtévként."""
    a = dt.date.fromisoformat(d)
    e = dt.date(a.year, 1, 1)
    return a.year + (a - e).days / (dt.date(a.year + 1, 1, 1) - e).days


def sin(s, x1, x2, y, koz=2.6, szin=TINTA, talp=KO, r=0.75):
    """Vágány felülnézetben: két sín, alatta talpfák."""
    x = x1 + koz / 2
    while x < x2:
        s.line(x, y - r - 0.55, x, y + r + 0.55, talp, 0.75)
        x += koz
    for d in (-r, r):
        s.line(x1, y + d, x2, y + d, szin, 0.32)


def kocsi(s, x, y, w, h, fill, st, t="", sz=8, f="B", szin=None):
    """Teherkocsi oldalnézetben; (x, y) a bal alsó sarok, a kerekekkel együtt."""
    s.rect(x, y - h, w, h - 1.5, fill, st, 0.4, 0.5)
    s.line(x - 0.7, y - 1.7, x + w + 0.7, y - 1.7, st, 0.5)
    for a in (x + w * 0.2, x + w * 0.8):
        s.circ(a, y - 0.8, 0.85, TINTA)
    if t:
        s.txt(x + w / 2, y - 1.5 - (h - 1.5) / 2 + sz * 0.12, t, sz, f, "c", szin or st)


# ---------- 1. fejezet ----------
def ketnyelv():
    s = S(126, 83)
    e = {r[0]: float(r[2]) for r in tabla("m01_collatz_1M.csv")[1:]}
    b, j = 20, 113
    s.txt(0, 4, "Az egész program ideje, ezredmásodperc", 9.4, "B")

    def x(v):
        return b + v / 9000 * (j - b) * 1.06

    for i, (n, c, sc) in enumerate((("C", KEK, SKEK), ("Julia", ZOLD, SZOLD), ("Python", KO, SZURKE))):
        y = 9 + i * 8
        s.rect(b, y, x(e[n]) - b, 5.6, c, r=0.5)
        s.txt(b - 2, y + 4, n, 9, "B", "r")
        s.txt(x(e[n]) + 1.6, y + 4, ezres(round(e[n])), 9, "B", szin=sc)
    s.line(b, 7.4, b, 32.4, TINTA, 0.35)
    # nagyító: az első háromszáz ezredmásodperc
    v = x(300)
    s.poly([(b, 34), (v, 34), (126, 41), (b, 41)], HOMOK)
    s.rect(b, 41, 126 - b, 41, HOMOK)

    def z(t):
        return b + t / 300 * (126 - b - 3)

    for t in range(0, 301, 50):
        s.line(z(t), 43, z(t), 74.6, KO, 0.22)
        s.txt(z(t), 79, str(t), 8, "R", "r" if t == 300 else "c", SZURKE)
    y = 45
    s.rect(z(0), y, z(e["C"]) - z(0), 7, KEK, r=0.5)
    s.txt(b - 2, y + 4.8, "C", 9, "B", "r")
    s.txt(z(e["C"]) + 1.6, y + 4.8, "136", 9, "B", szin=SKEK)
    y = 56
    a = 0
    for t, c, n in ((80, BOR, "indulás"), (44, OKKER, "fordítás"), (127.5, ZOLD, "számolás")):
        s.rect(z(a) + 0.15, y, z(a + t) - z(a) - 0.3, 7, c, r=0.5)
        s.txt(z(a + t / 2), y + 11, n, 8.6, "R", "c")
        s.txt(z(a + t / 2), y + 4.9, str(round(t)), 9, "B", "c", TINTA if c == OKKER else PAPIR)
        a += t
    s.txt(b - 2, y + 4.8, "Julia", 9, "B", "r")
    s.txt(z(e["Julia"]) + 1.2, y + 4.8, "252", 9, "B", szin=SZOLD)
    s.line(b, 43, b, 74.6, TINTA, 0.35)
    return s


# ---------- 2. fejezet ----------
KIADAS = [
    ("0.4", "2015-10-09"),
    ("0.5", "2016-09-20"),
    ("0.6", "2017-06-19"),
    ("1.0", "2018-08-08"),
    ("1.1", "2019-01-21"),
    ("1.2", "2019-08-20"),
    ("1.3", "2019-11-26"),
    ("1.4", "2020-03-21"),
    ("1.5", "2020-08-02"),
    ("1.6", "2021-03-24"),
    ("1.7", "2021-11-30"),
    ("1.8", "2022-08-17"),
    ("1.9", "2023-05-08"),
    ("1.10", "2023-12-26"),
    ("1.11", "2024-10-08"),
    ("1.12", "2025-10-08"),
    ("1.13", "2026-09-10"),
]


def idovonal():
    s = S(126, 66)
    e0, e1, b, j = 2011.8, 2027.1, 2, 125

    def x(v):
        return b + (v - e0) / (e1 - e0) * (j - b)

    s.rect(x(2012), 20, x(2018.6) - x(2012), 12, HOMOK)
    s.rect(x(2018.6), 20, x(2027) - x(2018.6), 12, HZOLD)
    s.txt(x(2012) + 1, 48.6, "0.x: minden kiadás változtathat", 8.4, "R", szin=SZURKE)
    s.txt(x(2018.6) + 1, 48.6, "1.x: ami egyszer működött, működik", 8.4, "B", szin=SZOLD)
    sin(s, x(2012), x(2027), 28.6, 2.2)
    for ev in range(2012, 2028):
        s.line(x(ev), 32, x(ev), 34.4, SZURKE, 0.3)
        if ev < 2027:
            s.txt(x(ev + 0.5), 38, str(ev)[2:], 8.4, "R", "c", SZURKE)
    s.txt(x(2012) + 1, 6, "2012. február 14.", 8.4, "B")
    s.txt(x(2012) + 1, 10, "bemutatkozás", 8.4)
    s.line(x(2012.12), 12, x(2012.12), 27, TINTA, 0.35)
    s.circ(x(2012.12), 28.6, 1.6, TINTA)
    FEL = {"1.0": (8, "c"), "1.6": (8, "c"), "1.9": (8, "c"), "1.10": (13, "l"), "1.13": (8, "r")}
    for n, d in KIADAS:
        a = x(napra(d))
        nagy = n in FEL
        s.circ(a, 28.6, 1.9 if nagy else 1.25, BOR if n == "1.0" else ZOLD if n[0] == "1" else PAPIR, TINTA, 0.3)
        if nagy:
            y, al = FEL[n]
            s.line(a, y + 1.4, a, 26.6, TINTA, 0.35)
            s.txt(a + {"l": -0.9, "r": 2.4}.get(al, 0), y, n, 11 if n in ("1.0", "1.13") else 9.4, "X", al, SBOR if n == "1.0" else SZOLD)
    s.txt(x(napra("2015-10-09")), 24.6, "0.4", 8.4, "B", "c", SZURKE)
    # hosszú támogatás
    s.txt(0.5, 57.4, "hosszan támogatott", 8.4, "B")
    for n, a, z, y in (("1.0", "2018-08-08", "2021-12-01", 54), ("1.6", "2021-03-24", "2024-10-08", 59.6), ("1.10", "2023-12-26", "2027-01-01", 54)):
        s.rect(x(napra(a)), y, x(napra(z)) - x(napra(a)), 4.4, OKKER, r=0.6)
        s.txt((x(napra(a)) + x(napra(z))) / 2, y + 3.2, n + (" →" if n == "1.10" else ""), 8.4, "B", "c")
    return s


# ---------- 4. fejezet ----------
def szamfa():
    s = S(126, 92)

    def cs(x, y, t, elv, w=None, c=None):
        """Csomópont; x a bal széle, y a közepe. Visszaadja a jobb szélét."""
        f, sz = ("I", 9) if elv else ("KB", 8)
        w = w or s.szel(t, sz, f) + 4
        s.rect(x, y - 2.9, w, 5.8, PAPIR if elv else (c or HZOLD), SZURKE if elv else SZOLD, 0.35, 2.9 if elv else 0.5)
        s.txt(x + w / 2, y + 1.15, t, sz, f, "c", TINTA if elv else SZOLD)
        return x + w

    def ag(x1, y1, x2, y2):
        m = x1 + 2.6
        s.path(f"M{x1:.2f} {y1:.2f}H{m:.2f}V{y2:.2f}H{x2:.2f}", None, SZURKE, 0.35)

    y0 = 46
    a = cs(0, y0, "Number", True)
    ag(a, y0, 21, 86.6)
    cs(21, 86.6, "Complex{T}", False)
    ag(a, y0, 21, 40)
    r = cs(21, 40, "Real", True)
    ov = 40
    for y, t in ((10.4, "AbstractFloat"), (40, "Integer"), (67.6, "Rational{T}"), (77, "AbstractIrrational")):
        ag(r, 40, ov, y)
        k = cs(ov, y, t, "{" not in t)
        if t == "AbstractFloat":
            for i, q in enumerate(("Float16, Float32", "Float64", "BigFloat")):
                yy = 3.4 + i * 7
                ag(k, y, 76, yy)
                cs(76, yy, q, False)
        elif t == "Integer":
            for yy, q, L in ((31.4, "Signed", ("Int8, Int16, Int32", "Int64, Int128", "BigInt")), (49.4, "Unsigned", ("UInt8, UInt16, UInt32", "UInt64, UInt128"))):
                ag(k, y, 62, yy)
                m = cs(62, yy, q, True)
                for i, z in enumerate(L):
                    o = yy + (i - (len(L) - 1) / 2) * 6.9
                    ag(m, yy, 86, o)
                    cs(86, o, z, False)
            ag(k, y, 62, 59)
            cs(62, 59, "Bool", False)
        elif t == "AbstractIrrational":
            ag(k, y, 78, y)
            cs(78, y, "Irrational{:π}", False)
    return s


# ---------- 7. fejezet ----------
def olvadas():
    s = S(126, 62)

    def tomb(x, y, L, c, sc, w=8.4):
        for i, q in enumerate(L):
            s.rect(x + i * w, y, w, 7.6, c, sc, 0.4)
            s.txt(x + i * w + w / 2, y + 5.2, str(q), 9, "KB", "c", sc)
        return x + len(L) * w

    v, k, e = (3, 1, 2), (6, 2, 4), (7, 3, 5)
    s.rect(0, 0, 60, 62, HOMOK, r=1)
    s.rect(66, 0, 60, 62, HOMOK, r=1)
    s.txt(3.2, 6, "Pont nélkül, lépésenként", 9.4, "B")
    s.txt(69.2, 6, "Pontokkal, egyben", 9.4, "B")
    for x0, felso, also in ((3.2, 12, 49), (69.2, 12, 49)):
        s.txt(x0, felso + 5.2, "v", 9, "KB")
        tomb(x0 + 26, felso, v, HKEK, SKEK)
        s.txt(x0, also + 5.2, "eredmény", 8.6, "B")
        tomb(x0 + 26, also, e, HZOLD, SZOLD)
    s.txt(3.2, 35.6, "ideiglenes", 8.6, "B", szin=SBOR)
    tomb(29.2, 30.5, k, HBOR, SBOR)
    for i in range(3):
        a = 29.2 + 4.2 + i * 8.4
        s.nyil(a, 20.2, a, 30, TINTA, 0.35, 1.7)
        s.nyil(a, 38.7, a, 48.5, TINTA, 0.35, 1.7)
        s.nyil(a + 66, 20.2, a + 66, 48.5, SZOLD, 0.55, 2.2)
    s.txt(3.2, 26.6, "első ciklus: 2x", 8.4)
    s.txt(3.2, 45, "második: + 1", 8.4)
    s.rect(93, 30.2, 29.6, 8.4, PAPIR, SZOLD, 0.45, 1)
    s.txt(107.8, 35.7, "2x + 1", 9.4, "KB", "c", SZOLD)
    s.txt(69.2, 35.7, "egy ciklus", 8.4)
    return s


def oszlop():
    s = S(126, 69)
    C = ((KEK, HKEK, SKEK), (ZOLD, HZOLD, SZOLD), (OKKER, HOKKER, SOKKER), (BOR, HBOR, SBOR))
    m, x0, y0 = 8.2, 0, 6.5
    s.txt(0, 3.6, "ahogyan látod", 8.8, "B")
    for o in range(4):
        for r in range(4):
            s.rect(x0 + o * m, y0 + r * m, m, m, C[o][1], C[o][0], 0.35)
            s.txt(x0 + o * m + m / 2, y0 + r * m + m / 2 + 1.1, f"{r + 1},{o + 1}", 8.2, "K", "c", C[o][2])
    s.txt(43, 3.6, "ahogyan a memóriában fekszik", 8.8, "B")
    w, x1 = 5.2, 42.8
    for y, cim, sc in ((17, "a belső ciklus az első sorszámot lépteti", SZOLD), (45, "a belső ciklus a második sorszámot lépteti", SBOR)):
        for i in range(16):
            o, r = divmod(i, 4)
            s.rect(x1 + i * w, y, w, 8.2, C[o][1], C[o][0], 0.35)
            s.txt(x1 + i * w + w / 2, y + 5.3, f"{r + 1}{o + 1}", 7.8, "K", "c", C[o][2])
        s.txt(x1, y - 7.4, cim, 8.4, "B", szin=sc)
    s.txt(0, 47, "Az oszlopok egymás", 8.4)
    s.txt(0, 51, "után kerülnek", 8.4)
    s.txt(0, 55, "a szalagra.", 8.4)
    # bejárás: egyenletes és ugráló
    y = 25.2
    for i in range(7):
        a = x1 + i * w + w / 2
        s.iv(a, y + 0.6, a + w, y + 0.6, 0.55, SZOLD, 0.4, 1.4)
    s.txt(x1 + 8.2 * w, y + 5, "mindig a szomszéd", 8.4, "R", szin=SZOLD)
    y = 53.2
    for i in range(3):
        a = x1 + i * 4 * w + w / 2
        s.iv(a, y + 0.6, a + 4 * w, y + 0.6, 0.2, SBOR, 0.45, 1.8)
    s.path(f"M{x1 + 12.5 * w:.2f} {y + 0.6:.2f}V{y + 9.4:.2f}H{x1 + 1.5 * w:.2f}V{y + 3:.2f}", None, SBOR, 0.45, "1.2 1")
    s.poly([(x1 + 1.5 * w, y + 0.8), (x1 + 1.5 * w - 0.8, y + 2.9), (x1 + 1.5 * w + 0.8, y + 2.9)], SBOR)
    s.txt(x1 + 1.5 * w, y + 14, "négyet ugrik, aztán vissza az elejére", 8.4, "R", szin=SBOR)
    return s


# ---------- 9. fejezet ----------
def metodusok():
    s = S(126, 66)
    with open(f"{ADAT}/m11_metodusok.txt", encoding="utf-8") as f:
        L = [x.split(": ") for x in f.read().splitlines() if "–" in x.split(":")[0] and "(" not in x]
    nev = {"1–1": "1", "2–2": "2", "129–1000000": "129-től"}
    b, al, fel, w = 9, 55, 11, 11.4
    for i, (n, db) in enumerate(L):
        db = int(db)
        h = db / 1812 * (al - fel)
        x = b + i * 12.9
        s.rect(x, al - h, w, h, ZOLD if i < 4 else OKKER if i < 7 else BOR, r=0.4)
        s.txt(x + w / 2, al - h - 1.6, ezres(db), 8.8, "B", "c")
        s.txt(x + w / 2, al + 4, nev.get(n, n), 8.2, "R", "c", SZURKE)
    s.line(b - 1.5, al, 125.5, al, TINTA, 0.35)
    s.txt(b - 1.5, 63.4, "ennyi metódusa van", 8.4, "B", szin=SZURKE)
    s.txt(b - 1.5, 3.4, "függvények száma", 8.4, "B", szin=SZURKE)
    sorok(s, 126, 17, ["3072 függvény a Base modulban, a magban", "és a mindig betöltött könyvtárakban.", "Több mint a felének egyetlen metódusa van."], 8.4, al="r")
    s.txt(126, 34, "A tíz legnagyobbé a metódusok ötöde.", 8.4, "B", "r", SBOR)
    return s


# ---------- 10. fejezet ----------
def invariancia():
    s = S(126, 62)
    s.rect(0.4, 0.4, 125.2, 61.2, HOMOK, KO, 0.3, 3)
    s.txt(4, 7, "Vector", 9.6, "KB", szin=SZURKE)
    s.rect(24, 5, 74, 52, HZOLD, SZOLD, 0.6, 6)
    s.txt(61, 12.4, "Vector{<:Real}", 10.4, "KB", "c", SZOLD)
    s.txt(61, 17, "az egész csoport", 8.4, "R", "c", SZOLD)

    def pt(x, y, t, c, sc, sub=()):
        s.circ(x, y, 1.9, c, TINTA, 0.35)
        s.txt(x, y + 6, t, 8.4, "KB", "c", sc)
        sorok(s, x, y + 9.8, sub, 8, al="c")

    pt(41, 26, "Vector{Int64}", ZOLD, SZOLD)
    pt(80, 26, "Vector{Float64}", ZOLD, SZOLD)
    pt(61, 41, "Vector{Real}", BOR, SBOR, ["egyetlen típus:", "bármilyen valós szám elfér benne"])
    pt(111.5, 26, "Vector{Char}", KO, SZURKE)
    pt(111.5, 43, "Vector{String}", KO, SZURKE)
    pt(12.2, 34, "Vector{Any}", KO, SZURKE)
    return s


# ---------- 11. fejezet ----------
def racs():
    s = S(126, 82)
    T = ("Kör", "Téglalap", "Pont")
    x0, y0, w, h = 30, 17, 32, 19.6

    def alak(x, y, t, c):
        if t == "Kör":
            s.circ(x, y, 3.1, None, c, 0.8)
        elif t == "Téglalap":
            s.rect(x - 3.8, y - 2.5, 7.6, 5, None, c, 0.8)
        else:
            s.circ(x, y, 1.1, c)

    for i, t in enumerate(T):
        alak(x0 + i * w + 5.5, 10.6, t, TINTA)
        s.txt(x0 + i * w + 11, 12, t, 9.4, "B")
        alak(5, y0 + i * h + h / 2, t, TINTA)
        s.txt(10.4, y0 + i * h + h / 2 + 1.3, t, 9.4, "B")
    s.txt(x0, 3.6, "második argumentum", 8.4, "R", szin=SZURKE)
    s.txt(0, 12, "első", 8.4, "R", szin=SZURKE)
    SAJAT = {
        ("Kör", "Kör"): "alakzat.jl",
        ("Kör", "Téglalap"): "alakzat.jl",
        ("Téglalap", "Téglalap"): "alakzat.jl",
        ("Pont", "Kör"): "pont.jl",
        ("Pont", "Téglalap"): "pont.jl",
        ("Pont", "Pont"): "pont.jl",
    }
    for r, a in enumerate(T):
        for o, b in enumerate(T):
            x, y = x0 + o * w, y0 + r * h
            f = SAJAT.get((a, b))
            c, sc = (HZOLD, SZOLD) if f == "alakzat.jl" else (HOKKER, SOKKER) if f else ("#dedad0", SZURKE)
            s.rect(x + 0.5, y + 0.5, w - 1, h - 1, c, r=0.8)
            if f:
                s.txt(x + w / 2, y + 9, f"(::{a},", 8, "KB", "c", sc)
                s.txt(x + w / 2, y + 13, f"::{b})", 8, "KB", "c", sc)
            else:
                s.txt(x + w / 2, y + 9, "tartalék", 8.6, "B", "c", sc)
                s.txt(x + w / 2, y + 13, "megfordít", 8.6, "R", "c", sc)
    # a tartalékból a tükörképébe
    s.iv(x0 + w * 0.94, y0 + h * 1.18, x0 + w * 1.12, y0 + h * 0.88, 0.25, SZURKE, 0.55, 2.2)
    jelmagy(s, x0 + 0.5, 81, [(HZOLD, "az eredeti csomag"), (HOKKER, "a te kiegészítésed")], 8.4, negyzet=True)
    return s


def elosztasarany():
    s = S(126, 72)
    L = [
        ("Dylan, két fordító", (1.74, 2.51), 0),
        ("Common Lisp, három mérés", (2.03, 2.37, 2.32), 0),
        ("Cecil, Diesel", (2.07, 2.33), 0),
        ("Nice, MultiJava", (1.36, 1.50), 0),
        ("Julia, 2014", (5.86,), 1),
        ("Julia 1.13, minden", (4.16,), 2),
        ("Julia 1.13, nyilvános", (8.69,), 2),
        ("műveleti jelek, 2014", (28.13,), 1),
        ("műveleti jelek, 1.13", (50.27,), 2),
    ]
    b, j = 46, 117

    def x(v):
        return b + v / 51 * (j - b)

    y = 2
    for n, V, k in L:
        c, sc = ((KO, SZURKE), (HZOLD, SZOLD), (ZOLD, SZOLD))[k]
        s.txt(b - 2, y + 4.1, n, 8.6, "B" if k else "R", "r")
        m = sum(V) / len(V)
        s.rect(b, y, x(m) - b, 5.4, c, SZOLD if k == 1 else None, 0.4, 0.4)
        t = f"{min(V):.2f}–{max(V):.2f}" if len(V) > 1 else f"{m:.2f}"
        s.txt(x(m) + 1.4, y + 4.1, t.replace(".", ","), 8.6, "B", szin=sc)
        y += 7.4 if n not in ("Nice, MultiJava", "Julia 1.13, nyilvános") else 9.4
    s.line(b, 0.8, b, y - 1, TINTA, 0.35)
    return s


NEVEK = {f.__name__: f for f in (ketnyelv, idovonal, szamfa, olvadas, oszlop, metodusok, invariancia, racs, elosztasarany)}

if __name__ == "__main__":
    import rajz2

    MIND = NEVEK | rajz2.NEVEK
    os.makedirs(KI, exist_ok=True)
    for q in sys.argv[1:] or MIND:
        MIND[q]().ment(f"{KI}/{q}.svg")
        print(q)
