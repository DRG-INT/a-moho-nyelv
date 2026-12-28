"""A könyv rajzai, második fele (15–34. fejezet). A rajz.py hívja."""

import math

from rajz import kocsi, sin, tabla
from rajzseged import kozep, sorok
from svg import BOR, HBOR, HKEK, HOKKER, HOMOK, HZOLD, KEK, KO, OKKER, PAPIR, SBOR, SKEK, SOKKER, SZOLD, SZURKE, TINTA, ZOLD, S


# ---------- 15. fejezet ----------
def csovezetek():
    s = S(126, 58)
    A = (
        ("forrás", "3x + 1", "", HOMOK, SZURKE),
        ("süllyesztett", "2 hívás", "@code_lowered", HKEK, SKEK),
        ("típusos", "Int64", "@code_typed", HOKKER, SOKKER),
        ("LLVM", "mul, add", "@code_llvm", HBOR, SBOR),
        ("gépi kód", "2 utasítás", "@code_native", HZOLD, SZOLD),
    )
    sin(s, 0, 126, 33, 2.6)
    k = 25.6
    for i, (n, mi, mk, c, sc) in enumerate(A):
        x = i * k + 1.1
        kocsi(s, x, 32.4, 21.4, 14.5, c, sc)
        s.txt(x + 10.7, 25.4, mi, 9, "KB", "c", sc)
        s.txt(x + 10.7, 12.6, n, 9.4, "B", "c")
        if i:
            s.nyil(x - 3.6, 24, x - 0.9, 24, TINTA, 0.5, 1.8)
            s.line(x + 10.7, 36.4, x + 10.7, 41.4, sc, 0.5)
            s.txt(x + 10.7, 45.6, mk, 7.4, "KB", "c", sc)
    s.txt(12.2, 45.6, "amit te írsz", 8.4, "R", "c", SZURKE)
    for a, b, t in ((k + 1.1, 3 * k - 3.1, "a Julia fordítója"), (3 * k + 1.1, 5 * k - 3.1, "az LLVM")):
        s.path(f"M{a:.2f} 50V51.6H{b:.2f}V50", None, SZURKE, 0.35)
        s.txt((a + b) / 2, 56, t, 8.4, "R", "c", SZURKE)
    s.txt(0, 4, "f(x) = 3x + 1", 9.6, "KB")
    s.txt(126, 4, "egyszer minden típushoz", 8.4, "R", "r", SZURKE)
    return s


# ---------- 16. fejezet ----------
def varakozas():
    s = S(126, 89)
    D = {}
    for v, mi, ms in tabla("m16_varakozas.csv"):
        D.setdefault(mi, {})[v] = float(ms)
    M = ("üres program", "egyenletrendszer", "csomagok betöltése", "első beolvasás", "első összesítés")
    V = (("1.10.14", KO, SZURKE), ("1.13.5", KEK, SKEK), ("1.14.0-rc2", OKKER, SOKKER))
    b, j = 34, 118

    def x(v):
        return b + v / 1700 * (j - b)

    a = b
    for n, c, _ in V:
        s.rect(a, 0.6, 3.4, 3.4, c, r=0.3)
        a += 4.8 + s.txt(a + 4.8, 3.6, n, 8.8, "B") + 5
    for t in range(0, 1601, 400):
        s.line(x(t), 7, x(t), 83.4, KO, 0.22)
        s.txt(x(t), 87.6, str(t) + (" ms" if t == 1600 else ""), 8, "R", "c", SZURKE)
    for i, m in enumerate(M):
        y = 8.4 + i * 15.2
        s.txt(b - 2, y + 7.6, m, 8.8, "B", "r")
        for q, (n, c, sc) in enumerate(V):
            e = D[m][n]
            s.rect(b, y + q * 4.3, max(0.4, x(e) - b), 3.9, c, r=0.3)
            s.txt(x(e) + 1.2, y + q * 4.3 + 3.1, str(round(e)), 8.2, "B", szin=sc)
    s.line(b, 7, b, 83.4, TINTA, 0.35)
    return s


# ---------- 18. fejezet ----------
def memoria():
    s = S(126, 66)
    C = ((HZOLD, ZOLD, SZOLD), (HKEK, KEK, SKEK), (HOKKER, OKKER, SOKKER), (HBOR, BOR, SBOR))
    w = 6.6
    s.txt(0, 4, "struct: az értékek maguk", 9.2, "B")
    for i in range(4):
        for q, t in enumerate("xyz"):
            a = i * 3 * w + q * w
            s.rect(a, 8, w, 7.6, C[i][0], C[i][1], 0.4)
            s.txt(a + w / 2, 13, t, 9, "K", "c", C[i][2])
    s.txt(12 * w + 2, 13, "…", 10, "B")
    s.path(f"M0.3 18V19.6H{3 * w - 0.3:.2f}V18", None, SZURKE, 0.35)
    s.txt(1.5 * w, 23.6, "24 bájt", 8.4, "R", "c", SZURKE)
    s.txt(126, 11, "0,35 ms", 12, "X", "r", SZOLD)
    s.txt(126, 15.4, "összegzés", 8.2, "R", "r", SZURKE)
    s.line(0, 28, 126, 28, KO, 0.25)
    s.txt(0, 34, "mutable struct: csak a címük", 9.2, "B")
    for i in range(4):
        s.rect(i * 9.4, 38, 9.4, 6.6, HOMOK, SZURKE, 0.35)
        s.circ(i * 9.4 + 4.7, 41.3, 1, C[i][1])
    s.txt(4 * 9.4 + 2, 43, "…", 10, "B")
    hely = (58, 4, 80, 30)
    for i, a in enumerate(hely):
        y = 55
        for q, t in enumerate("xyz"):
            s.rect(a + q * 5.4, y, 5.4, 6.6, C[i][0], C[i][1], 0.4)
            s.txt(a + q * 5.4 + 2.7, y + 4.5, t, 8.4, "K", "c", C[i][2])
        s.iv(i * 9.4 + 4.7, 42.6, a + 3, y - 0.5, 0.1 if a > i * 9.4 else -0.1, C[i][1], 0.5, 1.9)
    s.txt(126, 41, "2,6 ms", 12, "X", "r", SBOR)
    s.txt(126, 45.4, "összekeverve 3,9 ms", 8.2, "R", "r", SZURKE)
    return s


# ---------- 19. fejezet ----------
def eloszlas():
    s = S(126, 64)
    A = [float(r[0]) for r in tabla("m19_eloszlas.csv")]
    b, al, fel, t0, t1 = 2, 50, 8, 100.5, 112.0

    def x(v):
        return b + (v - t0) / (t1 - t0) * 104

    n = 46
    H = [0] * n
    for v in A:
        i = int((v - t0) / 0.25)
        if i < n:
            H[i] += 1
    tul = sum(v >= t1 for v in A)
    for i, h in enumerate(H):  # gyökös lépték, hogy a lejtő is látszódjon
        m = math.sqrt(h / max(H)) * (al - fel)
        s.rect(x(t0 + i * 0.25) + 0.1, al - m, x(t0 + 0.25) - b - 0.2, m, ZOLD)
    s.rect(110, al - math.sqrt(tul / max(H)) * (al - fel), 14, math.sqrt(tul / max(H)) * (al - fel), OKKER)
    s.txt(117, al - 7.4, str(tul), 8.6, "B", "c", SOKKER)
    s.txt(117, al + 4.4, "112 fölött", 8.2, "R", "c", SZURKE)
    for t in range(101, 112, 2):
        s.line(x(t), al, x(t), al + 1.2, SZURKE, 0.3)
        s.txt(x(t), al + 4.4, str(t), 8.2, "R", "c", SZURKE)
    s.line(b, al, 124, al, TINTA, 0.35)
    s.txt(b, 60, "idő, milliomod másodperc", 8.4, "B", szin=SZURKE)
    s.txt(124, 60, "az oszlopok magassága a darabszám gyöke", 8.2, "R", "r", SZURKE)
    med = 100.96
    s.line(x(med), 5, x(med), al, TINTA, 0.45, "1.4 1")
    s.txt(x(med) + 1.4, 5.4, "középső érték: 101,0", 9, "B")
    s.txt(x(104.2), 33, "a rendszer közbeszólt", 8.4, "R", "l", SZURKE)
    s.txt(124, 26, "a leglassabb futás: 256", 8.4, "R", "r", SOKKER)
    s.nyil(117, 27.6, 117, 38.4, SOKKER, 0.4, 1.7)
    return s


# ---------- 20. fejezet ----------
def simd():
    s = S(126, 73)

    def osszeg(x, y, c, r=2.6):
        s.circ(x, y, r, PAPIR, c, 0.6)
        s.line(x - 1.2, y, x + 1.2, y, c, 0.6)
        s.line(x, y - 1.2, x, y + 1.2, c, 0.6)

    s.txt(0, 4, "Egyesével", 9.4, "B")
    k = 13.4
    for i in range(8):
        x = 6 + i * k
        s.rect(x - 3.4, 8, 6.8, 6, HOMOK, SZURKE, 0.35)
        s.txt(x, 12.2, f"v{i + 1}", 8.2, "K", "c")
        s.nyil(x, 14.4, x, 19.6, SZURKE, 0.35, 1.4)
        osszeg(x, 22.6, SBOR)
        if i < 7:
            s.nyil(x + 2.8, 22.6, x + k - 2.9, 22.6, SBOR, 0.6, 1.8)
    s.txt(126, 23.6, "nyolc kör", 8.6, "B", "r", SBOR)
    s.txt(126, 27.6, "nyolc számhoz", 8.2, "R", "r", SZURKE)
    s.line(0, 32, 126, 32, KO, 0.25)
    s.txt(0, 38, "Kötegelve", 9.4, "B")
    C = ((KEK, HKEK, SKEK), (ZOLD, HZOLD, SZOLD), (OKKER, HOKKER, SOKKER), (BOR, HBOR, SBOR))
    for i in range(4):
        x = 9 + i * 24
        c, h, sc = C[i]
        for q in range(2):
            s.rect(x + q * 8 - 8, 42, 8, 6, h, c, 0.4)
            s.txt(x + q * 8 - 4, 46.2, f"v{2 * i + q + 1}", 8.2, "K", "c", sc)
        s.nyil(x, 48.4, x, 53.4, c, 0.5, 1.6)
        osszeg(x, 56.4, c)
        s.path(f"M{x:.2f} 59V66H45", None, c, 0.5)
    osszeg(45, 69, TINTA)
    s.line(45, 66, 45, 66.6, TINTA, 0.5)
    s.txt(49.4, 70.2, "a végén a részösszegek összeadása", 8.4, "R", szin=SZURKE)
    s.txt(126, 45, "egy kör", 8.6, "B", "r", SZOLD)
    s.txt(126, 49, "nyolc számhoz", 8.2, "R", "r", SZURKE)
    return s


# ---------- 21. fejezet ----------
def szalak():
    s = S(126, 68)
    P = [(int(r[0]), float(r[2])) for r in tabla("m21_szalak.csv") if len(r) == 5]
    b, j, fel, al = 12, 104, 5, 56

    def x(n):
        return b + (n - 1) / 7 * (j - b)

    def y(v):
        return al - v / 150 * (al - fel)

    s.rect(b, fel, x(4) - b, al - fel, HZOLD)
    s.rect(x(4), fel, j - x(4), al - fel, HOMOK)
    s.txt((b + x(4)) / 2 + 12, fel + 5, "gyors magok", 8.6, "B", "c", SZOLD)
    s.txt((j + x(4)) / 2, fel + 5, "a takarékosak is", 8.6, "B", "c", SZURKE)
    for v in range(0, 151, 50):
        s.line(b, y(v), j, y(v), KO, 0.22)
        s.txt(b - 1.6, y(v) + 1.1, str(v), 8.2, "R", "r", SZURKE)
    s.poly([(x(1 + i / 10), y(P[0][1] / (1 + i / 10))) for i in range(71)], None, SZURKE, 0.5, False, "1.6 1.2")
    s.poly([(x(n), y(v)) for n, v in P], None, BOR, 0.8, False)
    for n, v in P:
        s.circ(x(n), y(v), 1.5, BOR, PAPIR, 0.4)
        s.txt(x(n) + (2 if n < 4 else 0), y(v) - {1: -1, 2: 1.6, 3: 1.6}.get(n, 2.6), f"{v:.0f}", 8.8, "B", "l" if n < 4 else "c", SBOR)
        s.txt(x(n), al + 4.4, str(n), 8.4, "R", "c", SZURKE)
    s.txt(b, 66, "szálak száma", 8.4, "B", szin=SZURKE)
    s.txt(j + 2, y(P[-1][1]) + 1, "mért", 8.6, "B", szin=SBOR)
    s.txt(j + 2, y(P[0][1] / 8) + 3, "tökéletes", 8.4, "R", szin=SZURKE)
    s.txt(0, 2.8, "ms", 8.2, "R", szin=SZURKE)
    return s


# ---------- 23. fejezet ----------
def gpu():
    s = S(126, 78)
    P = [[float(q) for q in r] for r in tabla("m23_gpu.csv")]
    b, j, fel, al = 16, 98, 3, 66

    def x(n):
        return b + (math.log10(n) - 2) / (math.log10(4e6) - 2) * (j - b)

    def y(v):
        return al - (math.log10(v) + 0.6) / (5 + 0.6) * (al - fel)

    for e, t in ((0, "1 ms"), (1, "10 ms"), (2, "0,1 s"), (3, "1 s"), (4, "10 s")):
        s.line(b, y(10**e), j, y(10**e), KO, 0.22)
        s.txt(b - 1.6, y(10**e) + 1.1, t, 8.2, "R", "r", SZURKE)
    for e, t in ((2, "száz"), (3, "ezer"), (4, "tízezer"), (5, "százezer"), (6, "millió")):
        s.line(x(10**e), al, x(10**e), al + 1.2, SZURKE, 0.3)
        s.txt(x(10**e), al + 4.6, t, 8.2, "R", "c", SZURKE)
    s.line(b, al, j, al, TINTA, 0.35)
    for k, c, sc, n1, _, v in ((1, KEK, SKEK, "egy szál", "", "54 s"), (2, OKKER, SOKKER, "nyolc szál", "", "9,5 s"), (3, BOR, SBOR, "kártya", "", "0,08 s")):
        L = [(x(r[0]), y(r[k])) for r in P]
        s.poly(L, None, c, 0.8, False)
        for a in L:
            s.circ(*a, 1.35, c, PAPIR, 0.4)
        s.txt(j + 3, L[-1][1] + 0.2, n1, 9, "B", szin=sc)
        s.txt(j + 3, L[-1][1] + 4.4, v, 8.6, "R", szin=sc)
    s.txt(b, 76, "kocsik száma", 8.4, "B", szin=SZURKE)
    return s


# ---------- 30. fejezet ----------
def fek():
    s = S(126, 76)
    D = {}
    for mu, f, ut, v in tabla("m30_fek.csv")[1:]:
        D.setdefault((mu, f != "0.0"), []).append((float(ut), float(v)))
    b, j, fel, al = 10, 106, 3, 64

    def x(u):
        return b + u / 400 * (j - b)

    def y(v):
        return al - v / 8 * (al - fel)

    s.rect(x(250), fel, x(275) - x(250), al - fel, HOKKER)
    s.txt(x(262.5), fel + 4.4, "fék", 8.8, "B", "c", SOKKER)
    for v in range(0, 9, 2):
        s.line(b, y(v), j, y(v), KO, 0.22)
        s.txt(b - 1.6, y(v) + 1.1, str(v), 8.2, "R", "r", SZURKE)
    for u in range(0, 401, 100):
        s.line(x(u), al, x(u), al + 1.2, SZURKE, 0.3)
        s.txt(x(u), al + 4.6, str(u) + (" m" if u == 400 else ""), 8.2, "R", "c", SZURKE)
    for mu, c, sc, n in (("1", KEK, SKEK, "könnyű"), ("3", ZOLD, SZOLD, "közepes"), ("6", BOR, SBOR, "nehéz")):
        s.poly([(x(u), y(v)) for u, v in D[mu, False]], None, c, 0.35, False)
        s.poly([(x(u), y(v)) for u, v in D[mu, True]], None, c, 0.95, False)
        s.txt(j + 1.6, y(D[mu, False][-1][1]) + 1.1, n, 8.6, "B", szin=sc)
    s.circ(x(400), y(1.5), 1.6, TINTA, PAPIR, 0.4)
    s.txt(j + 1.6, y(1.5) + 1.1, "cél: 1,5", 8.6, "B")
    s.line(b, al, j, al, TINTA, 0.35)
    s.txt(b, 74, "út a dombtetőtől", 8.4, "B", szin=SZURKE)
    s.txt(b + 1.6, fel + 4.4, "sebesség, m/s", 8.4, "B", szin=SZURKE)
    return s


# ---------- 34. fejezet ----------
def dontes():
    s = S(126, 94)
    K = (
        (["Van rá kész, jól karbantartott", "könyvtár egy másik nyelvben?"], "azt a nyelvet", KO, SZURKE, HOMOK),
        (["Rövid program, amely naponta", "sokszor elindul?"], "Python, shell", OKKER, SOKKER, HOKKER),
        (["Apró vagy minősített gépre", "kerül?"], "C, Rust", KEK, SKEK, HKEK),
        (["Meglévő Python-programban", "egyetlen lassú ciklus?"], "Numba, juliacall", BOR, SBOR, HBOR),
    )
    x0, d = 11, 20.5
    s.line(x0, 2, x0, 87, TINTA, 1.5)
    s.line(x0, 2, x0, 87, PAPIR, 0.7, "0.9 1.5")
    for i, (L, v, c, sc, h) in enumerate(K):
        y = 9 + i * d
        s.path(f"M{x0:.2f} {y - 5:.2f}C{x0:.2f} {y + 1.5:.2f} {x0 + 4:.2f} {y + 2:.2f} {x0 + 9:.2f} {y + 2:.2f}H88", None, c, 1.1)
        s.poly([(91.6, y + 2), (88, y + 0.1), (88, y + 3.9)], c)
        s.circ(x0, y - 5, 2.7, sc)
        s.txt(x0, y - 3.9, str(i + 1), 8.8, "B", "c", PAPIR)
        s.rect(24, y - 5.4, 57, 10.6, PAPIR)
        sorok(s, 26, y - 1.6, L, 9, "B")
        s.txt(84.6, y + 0.4, "igen", 8.2, "R", "c", SZURKE)
        kozep(s, 92.4, y - 2.6, 33.4, 9.2, h, [v], 9, "B", sc, c)
        s.txt(x0 - 2.2, y + 6.8, "nem", 8.2, "R", "r", SZURKE)
    kozep(s, 1, 84.4, 124.8, 9.2, SZOLD, ["Saját képlet, sok számolás, hosszú élet: Julia"], 10, "B", PAPIR)
    return s


NEVEK = {f.__name__: f for f in (csovezetek, varakozas, memoria, eloszlas, simd, szalak, gpu, fek, dontes)}
