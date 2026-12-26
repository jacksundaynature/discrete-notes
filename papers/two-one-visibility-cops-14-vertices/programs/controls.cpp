#include <cstdio>
#include "solve.h"
Graph cyc(int n) { Graph g; g.n = n; for (int i = 0; i < n; i++) g.edge(i, (i + 1) % n); return g; }
int main() {
    printf("C4 k=1 minGas=%d (paper: 0)\n", minGas(cyc(4), 1));
    printf("C5 k=1 minGas=%d (paper: 1)\n", minGas(cyc(5), 1));
    printf("C5 k=2 minGas=%d (paper: 0)\n", minGas(cyc(5), 2));
    Graph h = cyc(14); for (int i = 0; i < 14; i += 2) h.edge(i, (i + 5) % 14);
    int e = 0, girth_ok = 1; for (int v = 0; v < 14; v++) { e += __builtin_popcount(h.adj[v]); for (int w = v + 1; w < 14; w++) if (__builtin_popcount(h.adj[v] & h.adj[w]) > 1) girth_ok = 0; }
    printf("Heawood edges=%d no4cycle=%d\n", e / 2, girth_ok);
    int m = minGas(h, 2, -1);
    printf("Heawood k=2 minGas=%d cleaned=%d (paper: cannot clean, at most 10)\n", m, 14 - m);
}
