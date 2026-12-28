"""A leghosszabb Collatz-sorozat a megadott határig: tiszta Python."""

import sys


def lepesek(n):
    k = 0
    while n != 1:
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        k += 1
    return k


def leghosszabb(hatar):
    jo, rekord = 1, 0
    for n in range(1, hatar + 1):
        k = lepesek(n)
        if k > rekord:
            jo, rekord = n, k
    return jo, rekord


print(*leghosszabb(int(sys.argv[1])))
