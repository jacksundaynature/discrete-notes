/* Exact check of the two graph transformations for every graph G on n vertices (up to isomorphism).
   usage: widths n m      (m = number of length-two paths between w and each vertex of G)
   Prints how often alpha-treewidth, alpha-pathwidth and alpha-treedepth increase by exactly one,
   and how many of the graphs for which alpha-treewidth does not increase have no edge.
   Method: dynamic programming over vertex subsets.  All values are integers.
   Treewidth and pathwidth: elimination orderings.  Treedepth: recursion over (component, ancestors),
   computed only when the transformed graph has at most 13 vertices. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned u;
static int N;
static u adj[24];
static unsigned char *al, *f;
static void alphas(void) {
    al[0] = 0;
    for (u S = 1; S < (1u << N); S++) {
        int v = __builtin_ctz(S); u R = S & (S - 1);
        int a = al[R], b = 1 + al[R & ~adj[v]];
        al[S] = a > b ? a : b;
    }
}
static u later(u S, int v) { /* vertices outside S reachable from v through S */
    u seen = 1u << v, fr = 1u << v, out = 0;
    while (fr) { int x = __builtin_ctz(fr); fr &= fr - 1; u nb = adj[x] & ~seen; seen |= nb; out |= nb & ~S; fr |= nb & S; }
    return out;
}
static int width(int path) {
    u F = (1u << N) - 1; f[0] = 0;
    for (u S = 1; S <= F; S++) {
        int best = 99;
        for (u r = S; r; r &= r - 1) {
            int v = __builtin_ctz(r); u P = S & ~(1u << v), B = 1u << v;
            if (path) { for (u q = P; q; q &= q - 1) { int x = __builtin_ctz(q); if (adj[x] & ~P) B |= 1u << x; } }
            else B |= later(P, v);
            int c = al[B] > f[P] ? al[B] : f[P];
            if (c < best) best = c;
        }
        f[S] = best;
    }
    return f[F];
}
static unsigned char *memo; /* treedepth: base-3 index, 1 = in component, 2 = ancestor */
static long p3[14];
static int td(u C, u A) { /* C is a union of components of the graph minus A */
    if (!C) return al[A];
    int worst = 0;
    while (C) {
        u K = C & -C, o = 0;
        while (K != o) { u nb = K; for (u q = K & ~o; q; q &= q - 1) nb |= adj[__builtin_ctz(q)] & C; o = K; K = nb; }
        C &= ~K;
        long id = 0; for (int i = 0; i < N; i++) id += p3[i] * ((K >> i & 1) + 2 * (A >> i & 1));
        int b = memo[id];
        if (!b) {
            b = 99;
            for (u q = K; q; q &= q - 1) { u v = q & -q; int c = td(K & ~v, A | v); if (c < b) b = c; }
            memo[id] = b;
        }
        if (b > worst) worst = b;
    }
    return worst;
}
static int treedepth(void) { memset(memo, 0, p3[N]); return td((1u << N) - 1, 0); }
static void edge(int a, int b) { adj[a] |= 1u << b; adj[b] |= 1u << a; }
int main(int argc, char **argv) {
    if (argc != 3) return 2;
    int n = atoi(argv[1]), m = atoi(argv[2]), H = n + 1 + m * n, pi[8];
    if (n < 1 || n > 6 || m < 1 || H > 19) return 2;
    int dotd = H <= 13, ne = n * (n - 1) / 2;
    al = malloc(1u << 19); f = malloc(1u << 19);
    p3[0] = 1; for (int i = 1; i < 14; i++) p3[i] = 3 * p3[i - 1];
    memo = malloc(p3[13]);
    if (!al || !f || !memo) return 2;
    long tot = 0, okT = 0, okP = 0, okD = 0, badEmpty = 0;
    for (u g = 0; g < (1u << ne); g++) {
        u ad[8] = {0}; int k = 0;
        for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++, k++) if (g >> k & 1) { ad[i] |= 1u << j; ad[j] |= 1u << i; }
        /* keep g only if it is the least code in its isomorphism class (Heap's algorithm) */
        int idx[8] = {0}, canon = 1;
        for (int i = 0; i < n; i++) pi[i] = i;
        for (int i = 0;;) {
            u h = 0; k = 0;
            for (int x = 0; x < n; x++) for (int y = x + 1; y < n; y++, k++) if (ad[pi[x]] >> pi[y] & 1) h |= 1u << k;
            if (h < g) { canon = 0; break; }
            while (i < n && idx[i] >= i) { idx[i] = 0; i++; }
            if (i >= n) break;
            int s = i & 1 ? idx[i] : 0, t = pi[s]; pi[s] = pi[i]; pi[i] = t; idx[i]++; i = 0;
        }
        if (!canon) continue;
        tot++;
        N = n; memset(adj, 0, sizeof adj); memcpy(adj, ad, sizeof ad);
        alphas(); int t0 = width(0), q0 = width(1), d0 = dotd ? treedepth() : 0;
        N = H; memset(adj, 0, sizeof adj);
        for (int i = 0; i < n; i++) for (int j = 0; j < i; j++) if (ad[i] >> j & 1) edge(i, j);
        for (int i = 0; i < n; i++) for (int q = 0; q < m; q++) { int x = n + 1 + m * i + q; edge(i, x); edge(x, n); }
        alphas(); int t1 = width(0), q1 = width(1), d1 = dotd ? treedepth() : 0;
        if (t1 == t0 + 1) okT++; else if (g == 0) badEmpty++;
        okP += q1 == q0 + 1; if (dotd) okD += d1 == d0 + 1;
    }
    printf("n=%d m=%d graphs=%ld treewidth+1=%ld pathwidth+1=%ld ", n, m, tot, okT, okP);
    if (dotd) printf("treedepth+1=%ld ", okD); else printf("treedepth+1=skipped ");
    printf("treewidth-failures=%ld of-which-edgeless=%ld\n", tot - okT, badEmpty);
    return 0;
}
