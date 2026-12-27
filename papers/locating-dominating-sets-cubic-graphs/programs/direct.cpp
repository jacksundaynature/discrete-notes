// Subset enumeration on short graph6 records, one graph per line.
#include <cassert>
#include <iostream>
#include <string>

using Mask = unsigned;
static unsigned seen[1 << 18];
static unsigned stamp;

int main() {
    std::string graph;
    while (std::getline(std::cin, graph)) {
        assert(!graph.empty());
        int n = graph[0] - 63;
        assert(4 <= n && n <= 18);
        assert(graph.size() == 1u + (n * (n - 1) / 2 + 5) / 6);
        Mask adj[18] = {};
        int k = 0;
        for (int i = 0; i < n; ++i) {
            for (int j = 0; j < i; ++j, ++k) {
                if ((graph[1 + k / 6] - 63) & (32 >> (k % 6))) {
                    adj[i] |= 1u << j;
                    adj[j] |= 1u << i;
                }
            }
        }
        bool free = true;
        for (int i = 0; i < n; ++i) {
            assert(__builtin_popcount(adj[i]) == 3);
            for (int j = 0; j < i; ++j) {
                if (adj[i] == adj[j] || (adj[i] | (1u << i)) == (adj[j] | (1u << j)))
                    free = false;
            }
        }
        auto valid = [&](Mask set) {
            if (++stamp == 0) {
                for (auto &entry : seen) entry = 0;
                ++stamp;
            }
            for (int v = 0; v < n; ++v) {
                if (set & (1u << v)) continue;
                Mask trace = adj[v] & set;
                if (!trace || seen[trace] == stamp) return false;
                seen[trace] = stamp;
            }
            return true;
        };
        bool found = false;
        for (int b = (n + 2) / 3; b <= n && !found; ++b) {
            Mask set = (1u << b) - 1;
            while (set < (1u << n)) {
                if (valid(set)) {
                    std::cout << free << ' ' << b << ' ' << set << ' ' << graph << '\n';
                    found = true;
                    break;
                }
                // Increment the lowest movable 1 and pack the lower ones at the right.
                Mask low = set & -set;
                Mask next = set + low;
                set = next | (((next ^ set) >> 2) / low);
            }
        }
        assert(found);
    }
    assert(std::cin.eof());
}
