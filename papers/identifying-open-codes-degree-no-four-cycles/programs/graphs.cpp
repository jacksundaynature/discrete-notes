// Connected graphs of maximum degree at most four, through order 13.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;

using Mask = unsigned;
using Graph = vector<Mask>;
using Cells = vector<Mask>;

int bits(Mask x) { return __builtin_popcount(x); }
Mask low(Mask x) { return x & -x; }
int indexOf(Mask x) { return __builtin_ctz(x); }

bool code(const Graph& graph, Mask kept) {
    Mask seen[13];
    int count = 0;
    for (Mask row : graph) {
        Mask trace = row & kept;
        if (!trace) return false;
        for (int j = 0; j < count; ++j)
            if (seen[j] == trace) return false;
        seen[count++] = trace;
    }
    return true;
}

// Only feasible omission sets can have feasible extensions.
void extend(const Graph& graph, Mask kept, Mask available, int score, int& best) {
    best = max(best, score);
    while (score + bits(available) > best) {
        Mask bit = low(available);
        available ^= bit;
        if (code(graph, kept ^ bit))
            extend(graph, kept ^ bit, available, score + 1, best);
    }
}

int omissions(const Graph& graph) {
    Mask full = (1u << graph.size()) - 1;
    int best = 0;
    extend(graph, full, full, 0, best);
    return best;
}

// Find a transversal by branching on the first unhit constraint.
int hit(const vector<Mask>& sets, Mask chosen, int limit) {
    if (bits(chosen) >= limit) return limit;
    for (Mask row : sets) {
        if (row & chosen) continue;
        for (Mask x = row; x; x -= low(x))
            limit = min(limit, hit(sets, chosen | low(x), limit));
        return limit;
    }
    return bits(chosen);
}

int second(const Graph& graph) {
    vector<Mask> sets = graph;
    for (unsigned i = 0; i < graph.size(); ++i)
        for (unsigned j = 0; j < i; ++j)
            sets.push_back(graph[i] ^ graph[j]);
    sort(sets.begin(), sets.end(), [](Mask a, Mask b) { return bits(a) < bits(b); });
    int n = graph.size();
    return n - hit(sets, 0, n);
}

struct Counts {
    long long total = 0, ties = 0;
    int minimum = 99;

    void add(int m) {
        ++total;
        if (m < minimum) {
            minimum = m;
            ties = 0;
        }
        if (m == minimum) ++ties;
    }

    void print(const string& name, int n) const {
        cout << name << " " << n << " " << total << " " << minimum << " " << ties << endl;
    }
};

string canonical(const Graph& graph, Cells parts) {
    // Refinement uses at most 13 four-bit counts in a 64-bit integer.
    while (true) {
        Cells next;
        for (Mask cell : parts) {
            map<unsigned long long, Mask> split;
            for (Mask x = cell; x; x -= low(x)) {
                Mask row = graph[indexOf(x)];
                unsigned long long signature = 0;
                for (Mask part : parts)
                    signature = 16 * signature + bits(row & part);
                split[signature] |= low(x);
            }
            for (auto [key, group] : split) next.push_back(group);
        }
        if (next.size() == parts.size()) break;
        parts.swap(next);
    }
    // Individualize in the first unresolved cell and minimize over choices.
    for (unsigned i = 0; i < parts.size(); ++i) {
        if (bits(parts[i]) == 1) continue;
        string least;
        for (Mask x = parts[i]; x; x -= low(x)) {
            Cells child = parts;
            child[i] ^= low(x);
            child.insert(child.begin() + i, low(x));
            string candidate = canonical(graph, child);
            if (least.empty() || candidate < least) least = candidate;
        }
        return least;
    }
    string result;
    for (unsigned i = 0; i < parts.size(); ++i)
        for (unsigned j = 0; j < i; ++j)
            result += (graph[indexOf(parts[i])] & parts[j]) ? '1' : '0';
    return result;
}

bool closesSquare(const Graph& graph, Mask neighbors) {
    Mask seen = 0;
    for (Mask x = neighbors; x; x -= low(x)) {
        Mask row = graph[indexOf(x)];
        if (seen & row) return true;
        seen |= row;
    }
    return false;
}

int main() {
    cout << "class n count min_omissions minimizers" << endl;
    map<string, Graph> current;
    current[""] = {0};
    for (int n = 2; n <= 13; ++n) {
        map<string, Graph> next;
        for (const auto& entry : current) {
            const Graph& graph = entry.second;
            Mask eligible = 0;
            for (int i = 0; i < n - 1; ++i)
                if (bits(graph[i]) < 4) eligible |= 1u << i;
            for (Mask x = eligible; x; x = (x - 1) & eligible) {
                if (bits(x) > 4 || closesSquare(graph, x)) continue;
                Graph larger = graph;
                larger.push_back(x);
                for (Mask y = x; y; y -= low(y))
                    larger[indexOf(y)] |= 1u << (n - 1);
                next.emplace(canonical(larger, {(1u << n) - 1}), larger);
            }
        }
        current.swap(next);
        if (n < 5) continue;
        Counts all, trees, cyclic;
        for (const auto& entry : current) {
            const Graph& graph = entry.second;
            if (!code(graph, (1u << n) - 1)) continue;
            int m = omissions(graph);
            assert(second(graph) == m);
            all.add(m);
            int degreeSum = 0;
            for (Mask row : graph) degreeSum += bits(row);
            if (degreeSum == 2 * (n - 1)) trees.add(m);
            else cyclic.add(m);
        }
        assert(all.total == trees.total + cyclic.total);
        assert(all.minimum == (n - 2 + 6) / 7);
        all.print("all", n);
        trees.print("trees", n);
        cyclic.print("cyclic", n);
    }
}
