// Canonical code of a graph on at most 15 vertices: colour refinement and individualisation;
// the code is the largest adjacency bit string over all leaves of the search tree.
#pragma once
#include "solve.h"
typedef unsigned __int128 u128;
inline void refine(const Graph& g, std::vector<uint32_t>& cells) {
    for (bool changed = true; changed;) {
        changed = false;
        for (size_t s = 0; s < cells.size() && !changed; s++)
            for (size_t c = 0; c < cells.size() && !changed; c++) {
                if (!(cells[c] & (cells[c] - 1))) continue;
                uint32_t part[17] = {0}; int distinct = 0;
                for (uint32_t x = cells[c]; x; x &= x - 1) { int v = __builtin_ctz(x); int d = __builtin_popcount(g.adj[v] & cells[s]); if (!part[d]) distinct++; part[d] |= 1u << v; }
                if (distinct > 1) {
                    std::vector<uint32_t> np; for (int d = 0; d <= 16; d++) if (part[d]) np.push_back(part[d]);
                    cells.erase(cells.begin() + c); cells.insert(cells.begin() + c, np.begin(), np.end()); changed = true;
                }
            }
    }
}
inline void search(const Graph& g, std::vector<uint32_t> cells, u128& best) {
    refine(g, cells);
    size_t c = 0; while (c < cells.size() && !(cells[c] & (cells[c] - 1))) c++;
    if (c == cells.size()) {
        u128 code = 0;
        for (int i = 0; i < g.n; i++) for (int j = i + 1; j < g.n; j++)
            code = (code << 1) | (g.adj[__builtin_ctz(cells[i])] >> __builtin_ctz(cells[j]) & 1);
        if (code > best) best = code; return;
    }
    uint32_t done = 0;
    for (uint32_t x = cells[c]; x; x &= x - 1) {
        int v = __builtin_ctz(x); bool twin = false;   // twins give the same subtree
        for (uint32_t y = done; y; y &= y - 1) { int w = __builtin_ctz(y); if ((g.adj[v] & ~(1u << w)) == (g.adj[w] & ~(1u << v))) { twin = true; break; } }
        if (twin) continue;
        done |= 1u << v;
        std::vector<uint32_t> nc = cells; nc[c] = 1u << v; nc.insert(nc.begin() + c + 1, cells[c] & ~(1u << v));
        search(g, nc, best);
    }
}
inline u128 canon(const Graph& g) { u128 best = 0; search(g, {(1u << g.n) - 1}, best); return best; }
inline Graph decode(u128 code, int n) {
    Graph g; g.n = n;
    for (int i = n - 1; i >= 0; i--) for (int j = n - 1; j > i; j--) { if (code & 1) g.edge(i, j); code >>= 1; }
    return g;
}
