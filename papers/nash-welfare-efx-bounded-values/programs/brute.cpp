// Tests the EFX ratio of maximum Nash welfare allocations directly from the definitions.
// Every complete allocation is listed, every maximiser is kept, every pair of agents and every deletion is tested.
// brute n m L U            all profiles with integer values in {L,...,U}
// brute n m L U R seed     R pseudorandom profiles
// a last argument "sum" replaces the product by the sum of utilities (control)
// Verdict: L = 1: x/t >= beta_U (Theorem 1);  always: x^2 U >= t^2 L (Theorem 2). Exit status 1 if one fails.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <algorithm>
#include <random>
#include <vector>
typedef long long ll;
int n, m, L, U; bool useSum = false;
int v[8][16]; ll bx = 1, bt = 1, tests = 0, bad1 = 0, bad2 = 0, q, betaN, betaD;
void evaluate() {
  std::vector<int> own(m, 0); std::vector<std::vector<int>> best; __int128 top = -1;
  for (;;) {
    ll u[8] = {0}; for (int g = 0; g < m; g++) u[own[g]] += v[own[g]][g];
    __int128 p = useSum ? 0 : 1; bool pos = true;
    for (int i = 0; i < n; i++) { if (useSum) p += u[i]; else p *= u[i]; pos = pos && u[i] > 0; }
    if (pos) { if (p > top) { top = p; best.clear(); } if (p == top) best.push_back(own); }
    int g = 0; while (g < m && ++own[g] == n) own[g++] = 0;
    if (g == m) break;
  }
  for (auto& a : best) for (int i = 0; i < n; i++) {
    ll x = 0; for (int g = 0; g < m; g++) if (a[g] == i) x += v[i][g];
    for (int j = 0; j < n; j++) if (j != i) for (int d = 0; d < m; d++) if (a[d] == j) {
      ll t = 0; for (int g = 0; g < m; g++) if (a[g] == j && g != d) t += v[i][g];
      tests++; if (t == 0) continue;
      if (L == 1 && x * betaD < betaN * t) bad1++;
      if (x * x * U < t * t * L) bad2++;
      if (x * bt < bx * t) { bx = x; bt = t; }
    }
  }
}
int main(int c, char** a) {
  if (c > 1 && !strcmp(a[c - 1], "sum")) { useSum = true; c--; }
  if (c != 5 && c != 7) return 2;
  n = atoi(a[1]); m = atoi(a[2]); L = atoi(a[3]); U = atoi(a[4]);
  if (n < 2 || n > 6 || m < n || m > 12 || L < 1 || U < L) return 2;
  q = 1; while ((q + 1) * (q + 1) <= U) q++;
  if (U <= q * (q + 1)) { betaN = 1; betaD = q; } else { betaN = q + 1; betaD = U; }
  ll profiles = 0;
  if (c == 5) {
    for (int k = 0; k < n * m; k++) v[k / m][k % m] = L;
    for (;;) { evaluate(); profiles++; int k = 0; while (k < n * m && ++v[k / m][k % m] > U) { v[k / m][k % m] = L; k++; } if (k == n * m) break; }
  } else {
    std::mt19937 r(atoi(a[6])); int w = U - L + 1;
    for (; profiles < atoll(a[5]); profiles++) {
      int mode = r() % 3;
      for (int i = 0; i < n; i++) for (int g = 0; g < m; g++) {
        int e = r() % w;
        if (mode == 1) { int s = std::min(w, 3); e = r() % 2 ? r() % s : w - 1 - r() % s; }
        if (mode == 2 && i) e = std::max(0, std::min(w - 1, v[0][g] - L + (int)(r() % 5) - 2));
        v[i][g] = L + e;
      }
      evaluate();
    }
  }
  printf("n=%d m=%d values %d..%d%s: %lld profiles, %lld tests, minimum ratio %lld/%lld", n, m, L, U, useSum ? " (sum)" : "", profiles, tests, bx, bt);
  if (L == 1) printf(", beta = %lld/%lld", betaN, betaD);
  printf(", violations %lld, %lld\n", bad1, bad2);
  return bad1 || bad2;
}
