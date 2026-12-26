// Gas cleaning with 1-visibility cleaners (arXiv:2507.00941v1, Definition 9).
// State: positions of the cleaners and the gas set just after their move (or placement).
// Transition: the gas spreads to N[gas] \ N[C], then each cleaner moves within its closed
// neighbourhood to C', and the gas becomes (spread) \ N[C'].
#pragma once
#include <vector>
#include <cstdint>
#include <algorithm>
struct Graph { int n = 0; uint32_t adj[20] = {0}; void edge(int a, int b) { adj[a] |= 1u << b; adj[b] |= 1u << a; } };
// Returns the smallest gas set size over all reachable states (0 = the graph can be cleaned).
// k = 1 or 2. If stop >= 0, returns as soon as a state with gas size <= stop is found.
inline int minGas(const Graph& g, int k, int stop = 0) {
    int n = g.n; uint32_t N[20];
    for (int v = 0; v < n; v++) N[v] = g.adj[v] | (1u << v);
    static std::vector<uint32_t> cl; cl.assign(1u << n, 0);
    for (uint32_t s = 1; s < (1u << n); s++) cl[s] = cl[s & (s - 1)] | N[__builtin_ctz(s)];
    std::vector<std::pair<int,int>> P; static int id[20][20];
    for (int a = 0; a < n; a++) for (int b = (k == 2 ? a : a); b < (k == 2 ? n : a + 1); b++) { id[a][b] = id[b][a] = P.size(); P.push_back({a, b}); }
    int np = P.size(); std::vector<uint32_t> cov(np); std::vector<std::vector<int>> mv(np);
    for (int p = 0; p < np; p++) cov[p] = N[P[p].first] | N[P[p].second];
    for (int p = 0; p < np; p++) {
        int a = P[p].first, b = P[p].second;
        for (uint32_t x = N[a]; x; x &= x - 1) for (uint32_t y = (k == 2 ? N[b] : 1u); y; y &= y - 1) {
            int u = __builtin_ctz(x), w = (k == 2 ? __builtin_ctz(y) : u);
            mv[p].push_back(id[u][w]);
        }
        std::sort(mv[p].begin(), mv[p].end()); mv[p].erase(std::unique(mv[p].begin(), mv[p].end()), mv[p].end());
    }
    static std::vector<uint64_t> seen; size_t tot = (size_t)np << n; seen.assign((tot + 63) / 64, 0);
    static std::vector<uint32_t> q; q.clear();
    uint32_t full = (1u << n) - 1; int best = n;
    auto push = [&](int p, uint32_t gas) {
        size_t i = ((size_t)p << n) | gas;
        if (seen[i >> 6] >> (i & 63) & 1) return;
        seen[i >> 6] |= 1ull << (i & 63);
        int c = __builtin_popcount(gas); if (c < best) best = c;
        q.push_back((uint32_t)i);
    };
    for (int p = 0; p < np; p++) { push(p, full & ~cov[p]); if (best <= stop) return best; }
    for (size_t h = 0; h < q.size(); h++) {
        int p = q[h] >> n; uint32_t gas = q[h] & full;
        uint32_t sp = cl[gas] & ~cov[p];
        for (int r : mv[p]) { push(r, sp & ~cov[r]); if (best <= stop) return best; }
    }
    return best;
}
