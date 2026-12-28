/* A leghosszabb Collatz-sorozat a megadott határig: C. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static int64_t lepesek(int64_t n) {
    int64_t k = 0;
    while (n != 1) {
        n = n % 2 == 0 ? n / 2 : 3 * n + 1;
        k += 1;
    }
    return k;
}

int main(int argc, char **argv) {
    int64_t hatar = argc > 1 ? atoll(argv[1]) : 1000000, jo = 1, rekord = 0;
    for (int64_t n = 1; n <= hatar; n++) {
        int64_t k = lepesek(n);
        if (k > rekord) {
            jo = n;
            rekord = k;
        }
    }
    printf("%lld %lld\n", (long long)jo, (long long)rekord);
    return 0;
}
