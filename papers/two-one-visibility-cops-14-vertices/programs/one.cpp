// Connected graphs on up to 7 vertices that one cleaner cannot clean on its own.
#include <cstdio>
#include <set>
#include "canon.h"
int main() {
    std::vector<u128> cur = {0};
    for (int n = 2; n <= 7; n++) {
        std::set<u128> next;
        for (u128 code : cur) { Graph g = decode(code, n - 1);
            for (uint32_t s = 1; s < (1u << (n - 1)); s++) { Graph h = g; h.n = n; for (uint32_t x = s; x; x &= x - 1) h.edge(__builtin_ctz(x), n - 1); next.insert(canon(h)); } }
        cur.assign(next.begin(), next.end());
        int bad = 0;
        for (u128 code : cur) { Graph g = decode(code, n); if (minGas(g, 1) > 0) { bad++; if (n <= 6) { printf("  n=%d bad:", n); for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) if (g.adj[i] >> j & 1) printf(" %d-%d", i, j); printf("\n"); } } }
        printf("n=%d connected=%zu one-cleaner-fails=%d\n", n, cur.size(), bad);
    }
}
