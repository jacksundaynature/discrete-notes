/* Reads lines "a b c" and prints "a b c l p", the least preperiod and the least
   period of the Grundy sequence of {a,b,c}. If the last m = max move values repeat with shift p, the
   sequence has period p from there on. The Z function of the reversed sequence gives the least such p,
   and l is the number of terms before the longest suffix with period p. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8;
static const u8 mx[16] = {0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4};
int main(void) {
  long a, b, c;
  while (scanf("%ld %ld %ld", &a, &b, &c) == 3) {
    long m = a > b ? a : b, l = -1, p = -1;
    if (c > m) m = c;
    for (long n = 8 * m + 64; p < 0 && n < 2000000000L; n *= 2) {
      u8 *g = malloc(n), *r = malloc(n);
      int *z = malloc(n * sizeof *z);
      if (!g || !r || !z) return 1;
      for (long i = 0; i < n; i++) {
        int s = 0;
        if (i >= a) s |= 1 << g[i - a];
        if (i >= b) s |= 1 << g[i - b];
        if (i >= c) s |= 1 << g[i - c];
        g[i] = mx[s];
      }
      for (long i = 0; i < n; i++) r[i] = g[n - 1 - i];
      long left = 0, right = 0;
      for (long i = 1; i < n; i++) {
        long k = 0;
        if (i < right) { k = z[i - left]; if (k > right - i) k = right - i; }
        while (i + k < n && r[k] == r[i + k]) k++;
        z[i] = k;
        if (i + k > right) { left = i; right = i + k; }
        if (k >= m) { p = i; l = n - i - k; break; }
      }
      free(g); free(r); free(z);
    }
    printf("%ld %ld %ld %ld %ld\n", a, b, c, l, p);
  }
  return 0;
}
