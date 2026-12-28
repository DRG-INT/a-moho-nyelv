/* Mozgóátlag C-ben. Fordítás: cc -O2 -shared -fPIC -o libatlag.dylib atlag.c (Linuxon .so) */
#include <stddef.h>

// #resz c
void mozgoatlag(const double *be, double *ki, size_t n, size_t w)
{
    double s = 0;
    for (size_t i = 0; i < n; i++) {
        s += be[i];
        if (i >= w)
            s -= be[i - w];
        ki[i] = s / (double)(i < w ? i + 1 : w);
    }
}
// #vege
