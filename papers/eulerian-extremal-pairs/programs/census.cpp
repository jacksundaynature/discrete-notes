// Exact ten-state enumeration. Use row growth to filter, then search subsets.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>

using namespace std;
constexpr int n = 10;
using Map = array<int, n>;
using Row = array<int64_t, n>;
int k;

Row push(const Row& v, const Map& f) {
    Row w{};
    for (int i = 0; i < n; ++i) w[f[i]] += v[i];
    return w;
}

// Reduce against earlier pivots. Normalize after each elimination.
struct Basis {
    Row rows[n];
    int pivot[n];
    int rank = 0;

    bool insert(Row v) {
        for (int i = 0; i < rank; ++i) {
            int p = pivot[i];
            if (!v[p]) continue;
            int64_t scale = rows[i][p], factor = v[p], g = 0;
            for (int j = 0; j < n; ++j) {
                v[j] = scale * v[j] - factor * rows[i][j];
                g = gcd(g, v[j]);
            }
            if (!g) return false;
            for (auto& t : v) t /= g;
        }
        for (int j = 0; j < n; ++j) {
            if (v[j]) {
                rows[rank] = v;
                pivot[rank++] = j;
                return true;
            }
        }
        return false;
    }
};

bool slowGrowth(const Map& a, const Map& b, const Row& d, const Row& da) {
    Row db = push(d, b);
    // d*a vanishes on B and d*b on A. If both are nonzero,
    // dependence forces constant entries on the respective doubled targets.
    if (da != Row{} && db != Row{}) {
        for (int i = 1; i < k; ++i)
            if (da[i] != da[0] || db[k+i] != db[k]) return false;
        for (int i = 2*k; i < n; ++i)
            if (da[0]*db[i] - db[k]*da[i] != 0) return false;
    }
    Basis space;
    space.insert(d);
    Row frontier = d;
    for (int step = 1; step <= n-2; ++step) {
        Row u = push(frontier, a), v = push(frontier, b);
        bool left = space.insert(u);
        bool right = space.insert(v);
        if (left == right) return false;
        frontier = left ? u : v;
    }
    return true;
}

int inverse(int s, const Map& f) {
    int result = 0;
    for (int i = 0; i < n; ++i)
        if (s & (1 << f[i])) result |= 1 << i;
    return result;
}

int firstChange(int s, const Map& a, const Map& b) {
    bool visited[1<<n]{};
    int queue[1<<n], head = 0, tail = 1;
    visited[s] = true;
    queue[0] = s;
    for (int length = 1; head < tail; ++length) {
        int stop = tail;
        while (head < stop) {
            int u = queue[head++];
            int v = inverse(u, a);
            if (__builtin_popcount(v) != __builtin_popcount(s)) return length;
            for (int t : {v, inverse(u, b)}) {
                if (!visited[t]) {
                    visited[t] = true;
                    queue[tail++] = t;
                }
            }
        }
    }
    return -1;
}

// Ranks of distinct permutations of the sorted first letter.
// ways[mask] counts arrangements of the remaining indexed entries.
// Always remove the earliest remaining copy of an equal value.
struct Index {
    Map sorted;
    int ways[1<<n]{};
    explicit Index(Map f) : sorted(f) {
        ways[0] = 1;
        for (int m = 1; m < (1<<n); ++m)
            for (int i = 0; i < n; ++i)
                if (allowed(m,i)) ways[m] += ways[m ^ (1<<i)];
    }
    bool allowed(int m, int i) const {
        return (m & (1<<i)) && (!i || sorted[i]!=sorted[i-1] || !(m & (1<<(i-1))));
    }
    int rank(const Map& f) const {
        int m = (1<<n)-1, result = 0;
        for (int v : f) {
            for (int i = 0; i < n; ++i) {
                if (!allowed(m,i)) continue;
                if (sorted[i] == v) {
                    m ^= 1<<i;
                    break;
                }
                result += ways[m ^ (1<<i)];
            }
        }
        assert(m == 0);
        return result;
    }
};

void census() {
    Map a{}, initialB{}, p{};
    Row d{};
    for (int i = 0; i < n; ++i) {
        p[i] = i;
        a[i] = i < 2*k ? i/2 : i;
        initialB[i] = i < 2*k ? k+i/2 : i;
        d[i] = (i<k) - (k<=i && i<2*k);
    }
    Index index(a);
    vector<bool> marked(index.ways[(1<<n)-1]);
    vector<Map> group;
    do {
        if (*max_element(p.begin(),p.begin()+k)<k &&
            *min_element(p.begin()+k,p.begin()+2*k)>=k &&
            *max_element(p.begin()+k,p.begin()+2*k)<2*k)
            group.push_back(p);
    } while (next_permutation(p.begin(), p.end()));
    int reps = 0, pos = 0, flags = 0;
    int64_t total = 0;
    int hits[6]{};
    do {
        if (marked[pos++]) continue;
        ++reps;
        for (const Map& g : group) {
            Map conjugate;
            for (int i=0; i<n; ++i) conjugate[g[i]] = g[a[i]];
            marked[index.rank(conjugate)] = true;
        }
        Row da = push(d,a);
        Map b = initialB;
        do {
            ++total;
            if (!slowGrowth(a,b,d,da)) continue;
            ++flags;
            for (int s=1; s<(1<<n); ++s) {
                int m = __builtin_popcount(s);
                if (m<=5 && firstChange(s,a,b)==9) ++hits[m];
            }
        } while (next_permutation(b.begin(),b.end()));
    } while (next_permutation(a.begin(),a.end()));
    assert(pos == int(marked.size()));
    cout << k << " " << reps << " " << total << " " << flags;
    for (int m=1; m<=5; ++m) cout << " " << hits[m];
    cout << endl;
}

int main() {
    cout << "k reps tables flags size1 size2 size3 size4 size5" << endl;
    k = 3;
    Map a = {0,1,2,0,1,2,6,7,8,9};
    Map b = {6,7,8,3,4,5,4,5,9,3};
    Row d = {1,1,1,-1,-1,-1,0,0,0,0};
    assert(slowGrowth(a,b,d,push(d,a)));
    assert(firstChange((1<<2)+(1<<5)+(1<<8),a,b)==9);
    Map blocked = {3,4,5,3,4,5,6,7,8,9};
    assert(!slowGrowth(a,blocked,d,push(d,a)));
    for (k=2; k<=5; ++k) census();
    return 0;
}
