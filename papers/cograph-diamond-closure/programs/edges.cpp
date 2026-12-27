// Exhaustive unlabeled cographs by twin duplication. Each vertex is a bit.
#include <algorithm>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

using Graph = vector<int>;  // indexed by singleton masks
int size_of(int mask) { return __builtin_popcount(unsigned(mask)); }
int low(int mask) { return mask & -mask; }
void check(bool ok) {
    if (!ok) throw runtime_error("comparison failed");
}

struct Node {
    int vertices;
    bool join;
    vector<Node> parts;
    string key;
    int time;

    Node(const Graph& g, int x) : vertices(x), join(false), time(0) {
        if (size_of(x) == 1) {
            key = "x";
            return;
        }
        // Try components of the graph, then components of its complement.
        for (bool reverse : {false, true}) {
            int remaining = x;
            vector<int> blocks;
            while (remaining) {
                int todo = low(remaining);
                int block = 0;
                while (todo) {
                    int v = low(todo);
                    block |= v;
                    remaining ^= v;
                    int neighbors = reverse ? ~g[v] : g[v];
                    todo = (todo ^ v) | (remaining & neighbors);
                }
                blocks.push_back(block);
            }
            if (blocks.size() < 2) continue;
            join = reverse;
            vector<string> keys;
            for (int block : blocks) {
                parts.emplace_back(g, block);
                keys.push_back(parts.back().key);
                time = max(time, parts.back().time);
            }
            time += size_of(x) - 1;
            sort(keys.begin(), keys.end());
            key = join ? "J(" : "U(";
            for (const auto& child : keys) key += child;
            key += ")";
            return;
        }
        throw runtime_error("invalid cograph");
    }

    int predict(int i, int a) const {
        if (parts.empty()) return 0;
        int support = join ? vertices ^ a : a | i;
        int slowest = 0;
        for (const Node& child : parts) {
            if (!(child.vertices & support)) continue;
            if ((support & child.vertices) == support)
                return child.predict(i, a & child.vertices);
            slowest = max(slowest, child.time);
        }
        return size_of(support) - 1 + slowest;
    }
};

// Process each edge once. A triggering pair is used when its later member
// leaves the queue. Only partners from the same or an earlier round count.
void simulate(const Graph& g, const Node& root) {
    int n = size_of(root.vertices);
    int limit = 1 << n;
    vector<int> seen(n * limit, -1);
    vector<int> queue;
    auto add = [&](int i, int a, int t) {
        int address = __builtin_ctz(unsigned(i)) * limit + a;
        if (seen[address] >= 0) return;
        seen[address] = t;
        queue.push_back(address);
    };
    for (int i = 1; i < limit; i *= 2) add(i, g[i], 0);
    for (size_t k = 0; k < queue.size(); ++k) {
        int edge = queue[k];
        int i = 1 << (edge / limit);
        int a = edge % limit;
        int t = seen[edge];
        check(t == root.predict(i, a));
        for (int j = 1, offset = 0; j < limit; j *= 2, offset += limit) {
            if (j == i) continue;
            // The partner shares the head if j is in a, else the tail.
            int b = (a & j) ? (a ^ j ^ i) : a;
            int partner = seen[offset + b];
            if (partner < 0 || partner > t) continue;
            add(i, a ^ j, t + 1);
            add(j, b ^ i, t + 1);
        }
    }
    check(int(queue.size()) == n * (limit / 2));
    check(seen[queue.back()] == root.time);
}

int main() {
    map<string, Graph> graphs = {{"x", Graph(2)}};
    cout << "n graphs edges min at_min max at_max distinct\n";
    for (int n = 1; n <= 10; ++n) {
        int limit = 1 << n;
        map<int, int> histogram;
        for (const auto& entry : graphs) {
            const Graph& g = entry.second;
            Node root(g, limit - 1);
            simulate(g, root);
            ++histogram[root.time];
        }
        int first = n - 1, last = n * (n - 1) / 2;
        check(histogram.begin()->first == first && histogram.rbegin()->first == last);
        check(int(histogram.size()) == last - first + 1);
        check(histogram.at(first) == min(n, 2) && histogram.at(last) == min(n, 2));
        cout << n << ' ' << graphs.size() << ' ' << graphs.size() * n * (limit / 2)
             << ' ' << first << ' ' << histogram.at(first) << ' ' << last
             << ' ' << histogram.at(last) << ' ' << histogram.size() << '\n';
        if (n == 10) break;
        map<string, Graph> next;
        for (const auto& entry : graphs) {
            for (int v = 1; v < limit; v *= 2) {
                for (bool adjacent : {false, true}) {
                    Graph h = entry.second;
                    h.resize(2 * limit);
                    h[limit] = h[v] | (adjacent ? v : 0);
                    for (int bits = h[limit]; bits; bits ^= low(bits))
                        h[low(bits)] |= limit;
                    Node enlarged(h, 2 * limit - 1);
                    next.emplace(enlarged.key, std::move(h));
                }
            }
        }
        graphs.swap(next);
    }
}
