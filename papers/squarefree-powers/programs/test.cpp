// A field-independent test using relative simplicial chains.
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

int size_of(int s) { return __builtin_popcount(unsigned(s)); }
int low(int s) { return s & -s; }
int index_of(int bit) { return __builtin_ctz(unsigned(bit)); }
void check(bool ok) {
    if (!ok) throw runtime_error("check failed");
}

struct Graph {
    int adj[10] = {};
    void add(int i, int j) {
        adj[i] |= 1 << j;
        adj[j] |= 1 << i;
    }
    bool connected(int s) const {
        int seen = low(s), todo = seen;
        while (todo) {
            int u = low(todo);
            todo ^= u;
            int fresh = s & adj[index_of(u)] & ~seen;
            seen |= fresh;
            todo |= fresh;
        }
        return seen == s;
    }
};

Graph decode(const string &line, int n) {
    check(int(line.size()) == 1 + (n*(n-1)/2+5)/6 && line[0] == 63+n);
    Graph g;
    int k = 0;
    for (int j=1; j<n; ++j)
        for (int i=0; i<j; ++i, ++k)
            if ((line[1+k/6]-63) & (32 >> (k%6))) g.add(i,j);
    return g;
}

struct Test {
    int all;
    vector<int> sets[11];
    unsigned char perfect[1024], face[1024], live[1024] = {};
    explicit Test(int n): all((1<<n)-1) {
        for (int s=0; s<=all; ++s) sets[size_of(s)].push_back(s);
        perfect[0] = 1;
    }

    void layer(const Graph &g, int d) {
        for (int s: sets[d]) {
            int v = low(s);
            int choices = g.adj[index_of(v)] & s;
            perfect[s] = 0;
            for (; choices; choices &= choices-1)
                if (perfect[s^v^low(choices)]) {
                    perfect[s] = 1;
                    break;
                }
        }
    }

    bool screen(const Graph &g, int d) const {
        for (int s: sets[d])
            if (perfect[s] && !g.connected(s)) return false;
        return true;
    }

    // In the quotient by faces smaller than d-1, greedily cancel
    // pairs differing at one vertex, taking all pairs for a vertex together.
    bool reduce(const vector<int> &faces, int w, int d, int start) {
        for (int f: faces) live[f] = 1;
        int left = 0;
        for (int f: faces) left += size_of(f)>=d;
        int remaining = w;
        while (left && remaining) {
            int bit = start ? start : low(remaining);
            start = 0;
            remaining ^= bit;
            for (int f: faces) {
                if ((f & bit) || !live[f] || !live[f|bit]) continue;
                live[f] = live[f|bit] = 0;
                left -= 1 + (size_of(f)>=d);
            }
        }
        for (int f: faces) live[f] = 0;
        return left == 0;
    }

    // Unit pivots and a zero residual certify rank in all characteristics.
    int unit_rank(const vector<int> &rows, const vector<int> &cols) {
        int r=rows.size(), c=cols.size(), rank=0;
        vector<vector<int>> mat(r,vector<int>(c));
        for (int i=0; i<r; ++i)
            for (int j=0; j<c; ++j) {
                int x=cols[j]^rows[i];
                if (size_of(x)==1) mat[i][j]=(size_of(rows[i] & (x-1))%2 ? -1 : 1);
            }
        while (rank<r && rank<c) {
            int u=-1, v=-1;
            for (int i=rank; i<r && u<0; ++i)
                for (int j=rank; j<c; ++j)
                    if (mat[i][j]==1 || mat[i][j]==-1) {u=i; v=j; break;}
            if (u<0) {
                // A zero residual certifies exact rank. Any other residual
                // would need more work and must stop the computation.
                for (int i=rank; i<r; ++i)
                    for (int j=rank; j<c; ++j) check(mat[i][j]==0);
                break;
            }
            swap(mat[u],mat[rank]);
            for (int i=rank; i<r; ++i) swap(mat[i][v],mat[i][rank]);
            for (int i=rank+1; i<r; ++i) {
                int factor=mat[i][rank]*mat[rank][rank];
                if (!factor) continue;
                for (int j=rank+1; j<c; ++j) {
                    long long value=mat[i][j]-1LL*factor*mat[rank][j];
                    check(-1000000000<=value && value<=1000000000);
                    mat[i][j]=int(value);
                }
            }
            ++rank;
        }
        return rank;
    }

    long long fallback=0;
    bool certify(int w, int d) {
        vector<int> faces;
        for (int k=d-1; k<=size_of(w); ++k)
            for (int f: sets[k])
                if (!(f & ~w) && face[f]) faces.push_back(f);
        if (reduce(faces,w,d,low(w))) return true;
        ++fallback;
        vector<int> by_size[11];
        for (int f: faces) by_size[size_of(f)].push_back(f);
        int above=0;
        for (int k=size_of(w); k>=d; --k) {
            int rank=unit_rank(by_size[k-1],by_size[k]);
            if (rank+above!=int(by_size[k].size())) return false;
            above=rank;
        }
        return true;
    }

    bool test(int d, int n) {
        // For the sweep, size d+2 is settled by the screen.
        // The crown control passes that screen and fails at size ten.
        for (int s: sets[d]) face[s] = !perfect[s];
        for (int s: sets[d-1]) face[s] = 1;
        for (int k=d+1; k<=n; ++k)
            for (int s: sets[k]) {
                face[s] = 1;
                for (int b=s; b; b &= b-1)
                    if (!face[s^low(b)]) {
                        face[s] = 0;
                        break;
                    }
            }
        for (int k=d+3; k<=n; ++k)
            for (int w: sets[k])
                if (!face[w] && !certify(w,d)) return false;
        return true;
    }
};

void controls() {
    Graph crown, complete, pairs;
    Test t(10);
    for (int i=0; i<10; ++i)
        for (int j=i+1; j<10; ++j) {
            complete.add(i,j);
            if (i/5 == j/5 || j==i+5) crown.add(i,j);
            if (i/2 == j/2) pairs.add(i,j);
        }
    for (auto g: {pairs, complete, crown}) {
        for (int d=2; d<=10; d+=2) t.layer(g,d);
        if (g.adj[0]==2) {
            for (int d: {6,8,10}) check(!t.screen(g,d));
            cout << "Five disjoint edges: screens 2,3,4 rejected\n";
        } else if (g.adj[0]==1022) {
            for (int d: {4,6,8}) check(t.screen(g,d+2) && t.test(d,10));
            cout << "Complete graph: powers 2,3,4 accepted\n";
        } else {
            check(t.screen(g,6) && !t.test(4,10));
            check(t.screen(g,8) && t.test(6,10));
            cout << "Complement of crown: screen 2 passed, power 2 rejected, power 3 accepted\n";
        }
    }
}

int main(int argc, char **argv) {
    if (argc==1) { controls(); return 0; }
    int n = stoi(argv[1]);
    check(n==9 || n==10);
    Test t(n);
    long long total=0, pass=0, zero=0, failures=0, pass3=0;
    long long counts[8]={};
    string line;
    while (getline(cin,line)) {
        Graph g=decode(line,n);
        ++total;
        for (int k: {2,4,6,8}) t.layer(g,k);
        pass3 += t.screen(g,8);
        bool pass2=t.screen(g,6);
        if (n==9) {
            bool triangle=false;
            for (int s:t.sets[3])
                if (!(g.adj[index_of(low(s))]&s) && !g.connected(s^low(s))) {
                    triangle=true;
                    break;
                }
            if (triangle) {
                int mask=0;
                if (pass2 && any_of(t.sets[4].begin(),t.sets[4].end(),
                                    [&](int s){return t.perfect[s];})
                    && t.test(4,n)) mask |= 1;
                if (t.screen(g,8) && t.test(6,n)
                    && any_of(t.sets[6].begin(),t.sets[6].end(),
                              [&](int s){return t.perfect[s];})) mask |= 2;
                if (any_of(t.sets[8].begin(),t.sets[8].end(),
                           [&](int s){return t.perfect[s];})) mask |= 4;
                ++counts[mask];
            }
        }
        if (!pass2) continue;
        ++pass;
        if (none_of(t.sets[6].begin(),t.sets[6].end(),
                    [&](int s){return t.perfect[s];})) { ++zero; continue; }
        if (!t.test(6,n)) {
            if (++failures<=5) cout << "Unresolved " << line << '\n';
        }
    }
    if (n==9)
        for (int i=0; i<8; ++i) cout << "mask " << i << ": " << counts[i] << '\n';
    cout << "n=" << n << " inputs=" << total << " pass2=" << pass
         << " zero3_among_pass2=" << zero << " unresolved=" << failures
         << " pass3=" << pass3 << " fallback=" << t.fallback << '\n';
    check(total==(n==9 ? 261080 : 11716571) && failures==0);
}
