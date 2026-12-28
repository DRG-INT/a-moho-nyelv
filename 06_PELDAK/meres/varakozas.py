"""Várakozási idők egy Julia-kiadással. varakozas.py <a julia parancs szavai> -- <projekt> <kimeneti csv>
Minden sor friss folyamat; az érték a futások mediánja, ezredmásodpercben."""

import os
import re
import statistics
import subprocess
import sys
import time

ITT = os.path.dirname(os.path.abspath(__file__))
k = sys.argv.index("--")
JULIA, (PROJEKT, KI) = sys.argv[1:k], sys.argv[k + 1 : k + 3]


def fut(*arg, n=7):
    ido, ki = [], ""
    for _ in range(n + 1):
        t = time.perf_counter()
        r = subprocess.run([*JULIA, "--startup-file=no", *arg], capture_output=True, text=True, check=True)
        ido.append(1000 * (time.perf_counter() - t))
        ki = r.stdout
    return statistics.median(ido[1:]), ki  # az első futás a lemezgyorsítótárat tölti


reszek = """
t0 = time_ns(); using CSV, DataFrames, Statistics; t1 = time_ns()
ut = ARGS[1]
f() = CSV.read(ut, DataFrame; delim=';', header=["nap", "fok", "vege"], skipto=2, select=[1, 2], types=Dict(:nap => String), stripwhitespace=true)
t = f(); t2 = time_ns()
g(t) = (t.e = parse.(Int, first.(t.nap, 3)); combine(groupby(t, :e), :fok => mean => :a))
g(t); t3 = time_ns(); t = f(); t4 = time_ns(); g(t); t5 = time_ns()
println(join(round.((t1 - t0, t2 - t1, t3 - t2, t4 - t3, t5 - t4) ./ 1e6; digits=1), ";"))
"""
sorok = [
    ("üres program", *fut("-e", "")[:1]),
    ("egy sor kiírás", *fut("-e", 'println("Szia")')[:1]),
    ("egyenletrendszer", *fut("-e", "print([2.0 1; 1 3] \\ [5.0, 10])")[:1]),
    ("minta a szövegben", *fut("-e", r'print(match(r"(\d+)-(\d+)", "12-34")[2])')[:1]),
]
adat = os.path.join(ITT, "..", "adat", "t_h_Budapest_18702025.csv")
L = []
for _ in range(6):
    r = subprocess.run([*JULIA, "--startup-file=no", f"--project={PROJEKT}", "-e", reszek, adat], capture_output=True, text=True, check=True)
    L.append([float(x) for x in r.stdout.strip().split(";")])
for i, n in enumerate(("csomagok betöltése", "első beolvasás", "első összesítés", "második beolvasás", "második összesítés")):
    sorok.append((n, statistics.median(q[i] for q in L[1:])))
v = subprocess.run([*JULIA, "--version"], capture_output=True, text=True, check=True).stdout
v = re.search(r"[\d.]+\S*", v)[0]
with open(KI, "a", encoding="utf-8") as f:
    for n, x in sorok:
        f.write(f"{v};{n};{x:.1f}\n")
        print(v, n, round(x, 1), sep=";")
