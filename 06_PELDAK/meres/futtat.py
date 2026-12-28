"""Parancsok futásidejének mérése: futtat.py ismétlés név=parancs … (a mediánt és a legkisebbet írja ki, ezredmásodpercben)."""

import resource
import shlex
import statistics
import subprocess
import sys
import time


def egy(parancs):
    t = time.perf_counter()
    r = subprocess.run(shlex.split(parancs), capture_output=True, text=True, check=True)
    return (time.perf_counter() - t) * 1000, r.stdout.strip().split("\n")[-1]


def main():
    n = int(sys.argv[1])
    print("név;ismétlés;medián ms;legkisebb ms;legnagyobb ms;utolsó sor")
    for p in sys.argv[2:]:
        nev, _, parancs = p.partition("=")
        egy(parancs)  # bemelegítés: a fájlok a gyorstárba kerülnek
        L = [egy(parancs) for _ in range(n)]
        T = [a for a, _ in L]
        print(f"{nev};{n};{statistics.median(T):.1f};{min(T):.1f};{max(T):.1f};{L[-1][1]}", flush=True)
    m = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
    print(f"# legnagyobb memória egy futásban: {m / 1e6:.0f} MB", file=sys.stderr)


if __name__ == "__main__":
    main()
