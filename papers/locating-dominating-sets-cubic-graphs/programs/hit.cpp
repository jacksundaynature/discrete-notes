// A separate graph6 decoder and a bounded transversal search.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <string>
#include <vector>

using Mask = unsigned;
static std::vector<Mask> constraints;

bool feasible(Mask chosen, Mask available, int budget) {
    Mask branch = 0, packed = 0;
    int smallest = 100, required = 0;
    for (Mask edge : constraints) {
        if (edge & chosen) continue;
        Mask candidates = edge & available;
        if (!candidates) return false;
        if (!(packed & candidates)) {
            packed |= candidates;
            if (++required > budget) return false;
        }
        int size = __builtin_popcount(candidates);
        if (size < smallest) {
            branch = candidates;
            smallest = size;
        }
    }
    if (!branch) return true;
    while (branch) {
        Mask bit = branch & -branch;
        available ^= bit;  // Later branches exclude this choice.
        if (feasible(chosen | bit, available, budget - 1)) return true;
        branch ^= bit;
    }
    return false;
}

int main(int argc, char **) {
    int flag, b, count = 0;
    Mask witness;
    std::string word;
    while (std::cin >> flag >> b >> witness >> word) {
        int n = word.at(0) - 63;
        assert(4 <= n && n <= 28);
        std::vector<Mask> adj(n, 0);
        int i = 0, j = 1;
        for (char ch : word.substr(1)) {
            assert(ch >= 63 && ch <= 126);
            for (int mask = 32; mask; mask >>= 1) {
                if ((ch - 63) & mask) {
                    assert(j < n);
                    adj[i] |= 1u << j;
                    adj[j] |= 1u << i;
                }
                if (++i == j) {
                    ++j;
                    i = 0;
                }
            }
        }
        assert(j == n);
        Mask all = (1u << n) - 1, reached = 1;
        for (int step = 0; step < n; ++step)
            for (int v = 0; v < n; ++v)
                if (reached & (1u << v)) reached |= adj[v];
        assert(reached == all);
        constraints.clear();
        bool free = true;
        for (int v = 0; v < n; ++v) {
            assert(__builtin_popcount(adj[v]) == 3);
            constraints.push_back(adj[v] | (1u << v));
            for (int u = 0; u < v; ++u) {
                Mask edge = (adj[u] ^ adj[v]) | (1u << u) | (1u << v);
                if (__builtin_popcount(edge) == 2) free = false;
                constraints.push_back(edge);
            }
        }
        assert(flag == free && !(witness & ~all) && __builtin_popcount(witness) == b);
        for (Mask edge : constraints) assert(edge & witness);
        // Control mode asks for a solution at the recorded optimum.
        if (feasible(0, all, argc > 1 ? b : b - 1)) {
            std::cout << "feasible " << n << ' ' << b << ' ' << word << '\n';
            return 1;
        }
        ++count;
    }
    assert(std::cin.eof() && count > 0);
    std::cout << "verified " << count << '\n';
}
