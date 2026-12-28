"""Ugyanaz a feladat Numbával: a Python-függvény is gépi kóddá fordul."""

import sys
import time

from numba import njit


@njit
def leghosszabb(n):
    legjobb, hol = 0, 0
    for k in range(1, n):
        x, lepes = k, 0
        while x != 1:
            x = x // 2 if x % 2 == 0 else 3 * x + 1
            lepes += 1
        if lepes > legjobb:
            legjobb, hol = lepes, k
    return hol, legjobb


n = int(sys.argv[1]) if len(sys.argv) > 1 else 1_000_000
for _ in range(2):  # az első hívás fordít is
    t = time.perf_counter()
    eredmeny = leghosszabb(n)
    print(*eredmeny, round(1000 * (time.perf_counter() - t), 1), "ms", file=sys.stderr)
print(*eredmeny)
