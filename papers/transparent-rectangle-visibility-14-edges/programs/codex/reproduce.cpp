#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <string>
using namespace std;
using V = vector<int>;

int sizeOf(int s) { return __builtin_popcount(s); }
int low(int s) { return __builtin_ctz(s); }

void linkEdge(V& g, int a, int b) {
    g[a] |= 1 << b;
    g[b] |= 1 << a;
}

string canon(const V& g, V c) {
    int n = g.size();
    for (;;) {
        vector<pair<V,int>> rows;
        for (int i = 0; i < n; ++i) {
            V r(n+1);
            r[0] = c[i];
            for (int b = g[i]; b; b &= b-1)
                ++r[1+c[low(b)]];
            rows.push_back({r,i});
        }
        sort(rows.begin(), rows.end());
        int k = 0;
        V t(n);
        for (int i = 0; i < n; ++i) {
            if (i && rows[i].first != rows[i-1].first) ++k;
            t[rows[i].second] = k;
        }
        if (k == n-1) {
            string s;
            for (auto a : rows) for (auto b : rows)
                if (t[a.second] < t[b.second])
                    s += '0' + ((g[a.second] >> b.second) & 1);
            return s;
        }
        if (t != c) {
            c = t;
            continue;
        }
        V blocks(n);
        for (int i = 0; i < n; ++i) blocks[c[i]] |= 1 << i;
        int z = 0;
        for (int b : blocks)
            if (sizeOf(b) > 1 && (!z || sizeOf(b) < sizeOf(z)))
                z = b;
        string best;
        while (z) {
            int i = low(z);
            z &= z-1;
            for (int b = z; b; b &= b-1) {
                int j = low(b);
                if (!((g[i]^g[j]) & ~((1<<i)|(1<<j))))
                    z ^= 1 << j;
            }
            t = c;
            t[i] = k+1;
            string s = canon(g,t);
            if (best.empty() || s < best) best = s;
        }
        return best;
    }
}

bool orderOK(const V& g, int left, int used) {
    if (!left) return true;
    int can = left;
    for (int b = used; b; b &= b-1) {
        int a = g[low(b)] & left;
        if (a) can &= a;
    }
    for (int b = can; b; b &= b-1) {
        int x = b & -b;
        if (orderOK(g,left-x,used+x)) return true;
    }
    return false;
}

bool interval(const V& g) {
    int r = (1 << g.size()) - 1;
    while (r) {
        int u = r & -r;
        for (int todo = u; todo;) {
            int v = low(todo);
            todo &= todo-1;
            todo |= g[v] & ~u;
            u |= g[v];
        }
        if (!orderOK(g,u,0)) return false;
        r ^= u;
    }
    return true;
}

bool solve(const V& g) {
    vector<pair<int,int>> e;
    int n = g.size();
    for (int i = 0; i < n; ++i)
        for (int b = g[i] & ((1<<i)-1); b; b &= b-1)
            e.push_back({i,low(b)});
    int m = e.size();
    for (int pass = 0; pass < 2; ++pass)
        for (int x = 1; x < (1<<m); x += 2) {
            if ((abs(2*sizeOf(x)-m) > 1) != pass) continue;
            V a(n), b(n);
            for (int i = 0; i < m; ++i)
                linkEdge((x>>i)&1 ? a : b, e[i].first, e[i].second);
            if (interval(a) && interval(b)) return true;
        }
    return false;
}

int main() {
    V bad(8);
    for (int i = 0; i < 3; ++i)
        for (int j = 3; j < 8; ++j) linkEdge(bad,i,j);
    if (solve(bad)) return 1;

    vector<set<string>> seen(15);
    vector<vector<V>> L(15);
    auto put = [&](V g, int m) {
        if (seen[m].insert(canon(g,V(g.size()))).second)
            L[m].push_back(g);
    };
    for (int n = 3; n <= 14; ++n) {
        V g(n);
        for (int i = 0; i < n; ++i) linkEdge(g,i,(i+1)%n);
        put(g,n);
    }
    for (int m = 3; m <= 14; ++m) {
        int count = 0;
        for (auto& g : L[m]) {
            int n = g.size();
            for (int mask = 0; mask < (1<<n); ++mask)
                if (sizeOf(mask) <= 14-m) {
                    V h = g;
                    for (int b = mask; b; b &= b-1) {
                        h.push_back(0);
                        linkEdge(h,low(b),h.size()-1);
                    }
                    if (!solve(h)) return 2;
                    ++count;
                }
            for (int k = 1; k <= 14-m; ++k)
                for (int i = 0; i < n; ++i)
                    for (int j = i; j < max(n,n+k-3); ++j) {
                        if (j == i && k < 3) continue;
                        if (k == 1 && ((g[i]>>j)&1)) continue;
                        V h = g;
                        h.resize(n+k-1);
                        int u = i;
                        for (int v = n; v < h.size(); ++v) {
                            linkEdge(h,u,v);
                            u = v;
                        }
                        linkEdge(h,u,j);
                        put(h,m+k);
                    }
        }
        cout << m << " " << L[m].size() << " " << count << endl;
    }
}
