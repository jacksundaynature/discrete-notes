// All connected graphs with maximum degree <= D on n = 1..N vertices, up to isomorphism
// (every connected graph has a non-cut vertex, so each arises by adding a vertex to a smaller one).
// For each n, runs the two-cleaner search. usage: gen N D
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <set>
#include "canon.h"
int main(int argc, char** argv) {
    int N = atoi(argv[1]), D = atoi(argv[2]);
    std::vector<u128> cur = {0};
    time_t t0 = time(0);
    for (int n = 2; n <= N; n++) {
        std::set<u128> next;
        for (u128 code : cur) {
            Graph g = decode(code, n - 1);
            uint32_t ok = 0; for (int v = 0; v < n - 1; v++) if (__builtin_popcount(g.adj[v]) < D) ok |= 1u << v;
            for (uint32_t s = ok; s; s = (s - 1) & ok) {
                if (__builtin_popcount(s) > D) continue;
                Graph h = g; h.n = n;
                for (uint32_t x = s; x; x &= x - 1) h.edge(__builtin_ctz(x), n - 1);
                next.insert(canon(h));
            }
        }
        cur.assign(next.begin(), next.end());
        long bad = 0, bad10 = 0; int shown = 0;
        for (u128 code : cur) {
            Graph g = decode(code, n);
            if (n >= 9 && minGas(g, 2) > 0) {
                bad++; int m = minGas(g, 2, -1); if (m >= 1 && n - m < 10) bad10++;
                if (shown++ < 20) { printf("  uncleanable n=%d minGas=%d edges:", n, m); for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) if (g.adj[i] >> j & 1) printf(" %d-%d", i, j); printf("\n"); }
            }
        }
        printf("n=%d D=%d graphs=%zu uncleanable=%ld cleaned<10=%ld time=%lds\n", n, D, cur.size(), bad, bad10, (long)(time(0) - t0)); fflush(stdout);
    }
}
