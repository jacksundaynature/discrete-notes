// Graphs on n vertices with a vertex u of degree d. Vertices: 0 = u, 1..d = N(u), then W = the other
// m = n-1-d vertices, H = G[W]. Cleaner A stays on u; then N[u] is never gaseous, so gas lives in W and
// spreads only along H. Extra edges inside N(u) or between N(u) and W then only give cleaner B more
// moves and more sight, so it is enough to test edgeless N(u). usage: lemma n d
// If that fails, keptClean looks for a two-cleaner run that keeps the gas inside W. Only if both fail,
// the full two-cleaner search is run on every graph (all edge sets inside N(u)); this did not occur.
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <set>
#include <functional>
#include "canon.h"
static int m, d, n;
// one cleaner B against gas in W, A fixed on u
bool fixedClean(const uint32_t* nbr /* N[p] restricted to W, per position */, const std::vector<std::vector<int>>& mv, const std::vector<uint32_t>& cl) {
    static std::vector<char> seen; seen.assign((size_t)n << m, 0); static std::vector<int> q; q.clear();
    uint32_t full = (1u << m) - 1;
    auto push = [&](int p, uint32_t g) { int i = (p << m) | g; if (!seen[i]) { seen[i] = 1; q.push_back(i); } return g == 0; };
    for (int p = 0; p < n; p++) if (push(p, full & ~nbr[p])) return true;
    for (size_t h = 0; h < q.size(); h++) { int p = q[h] >> m; uint32_t sp = cl[q[h] & full] & ~nbr[p]; for (int r : mv[p]) if (push(r, sp & ~nbr[r])) return true; }
    return false;
}
// Two cleaners, on the graph with no edge inside N(u), keeping the gas inside W in every state.
// Such a run remains valid when edges inside N(u) are added (they add moves; no gas ever crosses them).
bool keptClean(const std::vector<uint32_t>& adj, uint32_t W, int shift) {
    int np = 0; static int id[20][20]; std::vector<std::pair<int,int>> P;
    for (int a = 0; a < n; a++) for (int b = a; b < n; b++) { id[a][b] = id[b][a] = np++; P.push_back({a, b}); }
    uint32_t N[20]; for (int v = 0; v < n; v++) N[v] = adj[v] | (1u << v);
    std::vector<uint32_t> cov(np); std::vector<std::vector<int>> mv(np);
    for (int p = 0; p < np; p++) { cov[p] = N[P[p].first] | N[P[p].second];
        for (uint32_t x = N[P[p].first]; x; x &= x - 1) for (uint32_t y = N[P[p].second]; y; y &= y - 1) mv[p].push_back(id[__builtin_ctz(x)][__builtin_ctz(y)]); }
    static std::vector<char> seen; seen.assign((size_t)np << m, 0); static std::vector<int> q; q.clear();
    uint32_t full = (1u << n) - 1;
    auto push = [&](int p, uint32_t gas) { if (gas & ~W) return false; int i = (p << m) | (gas >> shift); if (!seen[i]) { seen[i] = 1; q.push_back(i); } return gas == 0; };
    for (int p = 0; p < np; p++) if (push(p, full & ~cov[p])) return true;
    for (size_t h = 0; h < q.size(); h++) { int p = q[h] >> m; uint32_t gas = (q[h] & ((1u << m) - 1)) << shift, sp = gas;
        for (uint32_t x = gas; x; x &= x - 1) sp |= N[__builtin_ctz(x)];
        sp &= ~cov[p];
        for (int r : mv[p]) if (push(r, sp & ~cov[r])) return true; }
    return false;
}
int main(int argc, char** argv) {
    n = atoi(argv[1]); d = atoi(argv[2]); m = n - 1 - d; time_t t0 = time(0);
    // all graphs H on m vertices
    std::vector<u128> cur = {0};
    for (int k = 2; k <= m; k++) { std::set<u128> nx; for (u128 c : cur) { Graph g = decode(c, k - 1); for (uint32_t s = 0; s < (1u << (k - 1)); s++) { Graph h = g; h.n = k; for (uint32_t x = s; x; x &= x - 1) h.edge(__builtin_ctz(x), k - 1); nx.insert(canon(h)); } } cur.assign(nx.begin(), nx.end()); }
    long nH = 0, shapes = 0, fails = 0, fails2 = 0, graphs = 0, bad = 0;
    for (u128 code : cur) {
        Graph H = decode(code, m);
        // components and whether one cleaner can clean each
        std::vector<uint32_t> comps; uint32_t left = (1u << m) - 1; bool hard = false;
        while (left) { uint32_t c = left & -left; for (;;) { uint32_t e = c; for (uint32_t x = c; x; x &= x - 1) e |= H.adj[__builtin_ctz(x)]; if (e == c) break; c = e; }
            comps.push_back(c); left &= ~c;
            Graph K; K.n = 0; int id[20]; for (uint32_t x = c; x; x &= x - 1) id[__builtin_ctz(x)] = K.n++;
            for (uint32_t x = c; x; x &= x - 1) { int v = __builtin_ctz(x); for (uint32_t y = H.adj[v]; y; y &= y - 1) K.edge(id[v], id[__builtin_ctz(y)]); }
            if (minGas(K, 1) > 0) hard = true; }
        if (!hard) continue;
        nH++;
        // automorphisms of H
        std::vector<std::vector<uint32_t>> aut; std::vector<int> p(m); for (int i = 0; i < m; i++) p[i] = i;
        do { bool ok = true; for (int i = 0; i < m && ok; i++) for (int j = i + 1; j < m; j++) if ((H.adj[i] >> j & 1) != (H.adj[p[i]] >> p[j] & 1)) { ok = false; break; }
            if (ok) { std::vector<uint32_t> img(1u << m, 0); for (uint32_t s = 1; s < (1u << m); s++) img[s] = img[s & (s - 1)] | (1u << p[__builtin_ctz(s)]); aut.push_back(img); } } while (std::next_permutation(p.begin(), p.end()));
        std::vector<uint32_t> cl(1u << m, 0); for (uint32_t s = 1; s < (1u << m); s++) { int v = __builtin_ctz(s); cl[s] = cl[s & (s - 1)] | H.adj[v] | (1u << v); }
        std::vector<uint32_t> a(d);
        std::function<void(int, uint32_t)> rec = [&](int i, uint32_t lo) {
            if (i < d) { for (uint32_t s = lo; s < (1u << m); s++) { a[i] = s; rec(i + 1, s); } return; }
            uint32_t un = 0; for (uint32_t s : a) un |= s;
            for (uint32_t c : comps) if (!(c & un)) return;   // G must be connected
            static std::vector<uint32_t> b; b = a;
            for (size_t k = 1; k < aut.size(); k++) { for (int j = 0; j < d; j++) b[j] = aut[k][a[j]]; std::sort(b.begin(), b.end()); if (b < a) return; }
            shapes++;
            uint32_t nbr[20]; std::vector<std::vector<int>> mv(n);
            std::vector<uint32_t> adjAll(n, 0); auto E = [&](int x, int y) { adjAll[x] |= 1u << y; adjAll[y] |= 1u << x; };
            for (int j = 0; j < d; j++) { E(0, 1 + j); for (int w = 0; w < m; w++) if (a[j] >> w & 1) E(1 + j, 1 + d + w); }
            for (int x = 0; x < m; x++) for (int y = x + 1; y < m; y++) if (H.adj[x] >> y & 1) E(1 + d + x, 1 + d + y);
            for (int v = 0; v < n; v++) { uint32_t cn = adjAll[v] | (1u << v); nbr[v] = cn >> (1 + d); for (uint32_t x = cn; x; x &= x - 1) mv[v].push_back(__builtin_ctz(x)); }
            if (fixedClean(nbr, mv, cl)) return;
            fails++;
            if (keptClean(adjAll, ((1u << m) - 1) << (1 + d), 1 + d)) return;
            fails2++;
            int ne = d * (d - 1) / 2;
            for (long nn = 0; nn < (1L << ne); nn++) {
                Graph g; g.n = n; for (int v = 0; v < n; v++) g.adj[v] = adjAll[v];
                int bit = 0; for (int x = 0; x < d; x++) for (int y = x + 1; y < d; y++, bit++) if (nn >> bit & 1) g.edge(1 + x, 1 + y);
                bool deg = true; for (int v = 0; v < n; v++) if (__builtin_popcount(g.adj[v]) > d) deg = false;   // u has maximum degree
                if (!deg) continue;
                graphs++;
                if (minGas(g, 2) > 0 && bad++ < 20) { printf("uncleanable minGas=%d edges:", minGas(g, 2, -1)); for (int x = 0; x < n; x++) for (int y = x + 1; y < n; y++) if (g.adj[x] >> y & 1) printf(" %d-%d", x, y); printf("\n"); fflush(stdout); }
            }
        };
        rec(0, 0);
        printf("H done: hardH=%ld shapes=%ld fixedFail=%ld keptFail=%ld fullSearched=%ld uncleanable=%ld time=%lds\n", nH, shapes, fails, fails2, graphs, bad, (long)(time(0) - t0)); fflush(stdout);
    }
    printf("DONE n=%d d=%d hardH=%ld shapes=%ld fixedFail=%ld keptFail=%ld fullSearched=%ld uncleanable=%ld time=%lds\n", n, d, nH, shapes, fails, fails2, graphs, bad, (long)(time(0) - t0));
}
