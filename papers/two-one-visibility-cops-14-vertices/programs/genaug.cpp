// Graphs of maximum degree <= 4 by canonical augmentation (no global set of the children).
// usage: genaug list N FILE                 write all connected graphs on N vertices (set-based, for N <= 12)
//        genaug ext FILE N part parts       children on N vertices of the parents with index = part mod parts,
//                                           each isomorphism class from exactly one parent; runs the search
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <set>
#include "canon.h"
const int D = 4;
static bool connectedWithout(const Graph& g, int v) {
    uint32_t all = ((1u << g.n) - 1) & ~(1u << v), c = all & -all;
    for (;;) { uint32_t e = c; for (uint32_t x = c; x; x &= x - 1) e |= g.adj[__builtin_ctz(x)] & all; if (e == c) break; c = e; }
    return c == all;
}
// degree and sorted neighbour degrees: an isomorphism invariant of a vertex
static uint64_t inv(const Graph& g, int v) {
    int cnt[16] = {0}; for (uint32_t x = g.adj[v]; x; x &= x - 1) cnt[__builtin_popcount(g.adj[__builtin_ctz(x)])]++;
    uint64_t r = __builtin_popcount(g.adj[v]); for (int d = 1; d <= D; d++) r = r * 16 + cnt[d]; return r;
}
static u128 marked(const Graph& g, int v) { u128 best = 0; search(g, {1u << v, ((1u << g.n) - 1) & ~(1u << v)}, best); return best; }
// is the last vertex in the canonically chosen orbit of removable (non-cut) vertices?
static bool accept(const Graph& h) {
    int v = h.n - 1; uint64_t iv = inv(h, v); std::vector<int> tie;
    for (int w = 0; w < v; w++) { uint64_t iw = inv(h, w); if (iw > iv) continue; if (!connectedWithout(h, w)) continue; if (iw < iv) return false; tie.push_back(w); }
    if (tie.empty()) return true;
    u128 mv = marked(h, v); for (int w : tie) if (marked(h, w) > mv) return false;
    return true;
}
template <class F> static void children(const Graph& g, F f) {
    int n = g.n + 1; uint32_t ok = 0; for (int v = 0; v < n - 1; v++) if (__builtin_popcount(g.adj[v]) < D) ok |= 1u << v;
    for (uint32_t s = ok; s; s = (s - 1) & ok) {
        if (__builtin_popcount(s) > D) continue;
        Graph h = g; h.n = n; for (uint32_t x = s; x; x &= x - 1) h.edge(__builtin_ctz(x), n - 1);
        f(h);
    }
}
int main(int argc, char** argv) {
    time_t t0 = time(0);
    if (!strcmp(argv[1], "list")) {
        int N = atoi(argv[2]); std::vector<u128> cur = {0};
        for (int n = 2; n <= N; n++) { std::set<u128> nx; for (u128 c : cur) children(decode(c, n - 1), [&](const Graph& h) { nx.insert(canon(h)); }); cur.assign(nx.begin(), nx.end()); }
        FILE* f = fopen(argv[3], "wb"); fwrite(cur.data(), sizeof(u128), cur.size(), f); fclose(f);
        printf("n=%d written=%zu time=%lds\n", N, cur.size(), (long)(time(0) - t0));
        return 0;
    }
    int N = atoi(argv[3]), part = atoi(argv[4]), parts = atoi(argv[5]);
    FILE* f = fopen(argv[2], "rb"); if (!f) return 1;
    u128 code; long idx = 0, parents = 0, graphs = 0, bad = 0;
    while (fread(&code, sizeof(u128), 1, f) == 1) {
        if (idx++ % parts != part) continue;
        parents++; std::set<u128> sib;
        children(decode(code, N - 1), [&](const Graph& h) {
            if (!accept(h)) return;
            if (!sib.insert(canon(h)).second) return;
            graphs++;
            if (minGas(h, 2) > 0) { bad++; printf("uncleanable edges:"); for (int i = 0; i < h.n; i++) for (int j = i + 1; j < h.n; j++) if (h.adj[i] >> j & 1) printf(" %d-%d", i, j); printf("\n"); fflush(stdout); }
        });
    }
    printf("DONE n=%d part=%d/%d parents=%ld graphs=%ld uncleanable=%ld time=%lds\n", N, part, parts, parents, graphs, bad, (long)(time(0) - t0));
}
