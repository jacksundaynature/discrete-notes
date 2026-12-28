// Full augmented simplicial boundary matrices over F_2.
#include <algorithm>
#include <array>
#include <iostream>
#include <iterator>
#include <string>
#include <vector>
using namespace std;

using Column = vector<int>;
using Counts = array<long long, 24>;

struct Boundary {
    int adj[22] = {};
    vector<Column> pivots;
    vector<int> used;
    Counts homology;

    explicit Boundary(int n) : pivots(1 << n) {}

    // All faces including the empty face. Each independent set is
    // extended only by vertices larger than every vertex already in it.
    void visit(int face, int candidates, int size) {
        Column col, tmp;
        for (int x = face; x; x &= x-1)
            col.push_back(face ^ (x & -x));
        while (!col.empty()) {
            int row = col.front();
            auto &old = pivots[row];
            if (old.empty()) {
                old.swap(col);
                used.push_back(row);
                break;
            }
            tmp.clear();
            set_symmetric_difference(col.begin(), col.end(), old.begin(), old.end(),
                                     back_inserter(tmp), greater<int>());
            col.swap(tmp);
        }
        // Add one chain generator and subtract one in each of two
        // adjacent degrees whenever the rank increases.
        ++homology[size];
        while (candidates) {
            int v = __builtin_ctz(candidates);
            candidates &= candidates-1;
            visit(face | (1 << v), candidates & ~adj[v], size+1);
        }
    }

    Counts compute(int mask) {
        homology.fill(0);
        visit(0, mask, 0);
        for (int row : used) {
            int s = __builtin_popcount(row);
            --homology[s];
            --homology[s+1];
            pivots[row].clear();
        }
        used.clear();
        return homology;
    }
};

int orbit(int mask, int n) {
    int reverse = 0;
    for (int i = 0; i < n; ++i)
        reverse = 2*reverse + ((mask >> i) & 1);
    int a = mask, b = reverse, period = 0;
    bool reflection = false;
    do {
        if (a < mask || b < mask) return 0;
        if (b == mask) reflection = true;
        a = ((a << 1) & ((1 << n)-1)) | (a >> (n-1));
        b = ((b << 1) & ((1 << n)-1)) | (b >> (n-1));
        ++period;
    } while (a != mask);
    return reflection ? period : 2*period;
}

bool check(int t, int k, const string &fault) {
    int m = k-1, n = t*m+2;
    Boundary chain(n);
    for (int x = 0; x < n; ++x) {
        for (int y = x+1; y < n; ++y) {
            int d = y-x;
            if ((d-1)%t != 0) continue;
            if (fault != "cycle" && (d == 1 || d == n-1)) continue;
            chain.adj[x] |= 1 << y;
            chain.adj[y] |= 1 << x;
        }
    }
    Counts table[24] = {};
    int total = 0, reps = 0;
    for (int w = 1; w < (1 << n); ++w) {
        int weight = orbit(w,n);
        if (!weight) continue;
        ++reps;
        total += weight;
        int size = __builtin_popcount(w);
        auto h = chain.compute(w);
        for (int r = 0; r <= n; ++r)
            table[r][size] += weight*h[r];
    }
    if (total != (1 << n)-1 || table[1][2] != n*(m-1)/2) return false;
    cout << "t=" << t << " k=" << k << " representatives=" << reps
         << " nonempty=" << total << '\n';
    for (int r = 0; r <= n; ++r) {
        for (int s = 1; s <= n; ++s) {
            bool expected = (1 <= r && r <= t && 2*r <= s && s <= r*m)
                            || (r == t+1 && s == n);
            if (fault == "remove" && r == 2 && s == 2*m) expected = false;
            if (fault == "extend" && r == 2 && s == 2*m+1) expected = true;
            if ((table[r][s] != 0) != expected) return false;
        }
        if (r >= 1 && r <= t+1) {
            int start = r == t+1 ? n : 2*r;
            cout << "j=" << r+1 << " i_min=" << start-r-1 << " values";
            for (int s = start; s <= (r == t+1 ? n : r*m); ++s)
                cout << ' ' << table[r][s];
            cout << '\n';
        }
    }
    return table[t+1][n] == 1;
}

int main(int argc, char **argv) {
    if (argc == 2) {
        string fault = argv[1];
        if (!check(4,5,fault)) {
            cout << "rejected " << fault << '\n';
            return 1;
        }
        return 0;
    }
    for (auto pair : {make_pair(3,3), make_pair(3,5), make_pair(4,5),
                      make_pair(5,4), make_pair(5,5)}) {
        if (!check(pair.first,pair.second,"")) return 1;
    }
}
