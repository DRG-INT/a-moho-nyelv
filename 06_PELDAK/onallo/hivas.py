"""A Juliában írt könyvtár hívása Pythonból, a szabványos ctypes modullal."""

import ctypes
import sys

# #resz hivas
konyvtar = ctypes.CDLL(sys.argv[1])
Tomb = ctypes.c_double * 5
be, ki = Tomb(1, 2, 3, 4, 5), Tomb()
konyvtar.mozgoatlag(be, ki, ctypes.c_size_t(5), ctypes.c_size_t(3))
print(list(ki))
# #vege
