// Random graphs: (a) print graphs with the value of minGas for the independent checker,
// (b) with argument "c": random connected graphs on 12 vertices of maximum degree >= 5 must all be cleanable.
#include <cstdio>
#include <random>
#include "solve.h"
int main(int argc, char** argv) {
    std::mt19937 rng(7); bool check = argc > 1;
    long done = 0, bad = 0;
    while (done < (check ? 100000 : 400)) {
        Graph g; g.n = check ? 12 : 4 + rng() % 7; int n = g.n;
        for (int v = 1; v < n; v++) g.edge(v, rng() % v);
        int extra = rng() % (check ? 8 : 4);
        for (int k = 0; k < extra; k++) { int a = rng() % n, b = rng() % n; if (a != b) g.edge(a, b); }
        if (check) { int D = 0; for (int v = 0; v < n; v++) D = std::max(D, __builtin_popcount(g.adj[v])); if (D < 5) continue; if (minGas(g, 2) > 0) bad++; }
        else { int k = 1 + rng() % 2; printf("%d %d %d", n, k, minGas(g, k, -1)); for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++) if (g.adj[a] >> b & 1) printf(" %d-%d", a, b); printf("\n"); }
        done++;
    }
    if (check) printf("random n=12, max degree>=5: %ld graphs, uncleanable=%ld\n", done, bad);
}
