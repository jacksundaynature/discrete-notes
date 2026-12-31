// Exhaustive proof of the upper bounds. Input is one increment string.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

constexpr int limit = 256;
struct Bits {
    uint64_t w[4]{};
    void put(int i) { w[i/64] |= uint64_t(1) << (i%64); }
    void drop(int i) { w[i/64] &= ~(uint64_t(1) << (i%64)); }
    bool test(int i) const { return (w[i/64] >> (i%64)) & 1; }
    int last() const {
        for (int i=3; i>=0; --i)
            if (w[i]) return 64*i + 63 - __builtin_clzll(w[i]);
        return 0;
    }
    bool meets(const Bits& b) const {
        return ((w[0]&b.w[0]) | (w[1]&b.w[1]) | (w[2]&b.w[2]) | (w[3]&b.w[3])) != 0;
    }
    Bits minus(const Bits& b) const {
        Bits r;
        for (int i=0; i<4; ++i) r.w[i] = w[i] & ~b.w[i];
        return r;
    }
    Bits join(const Bits& b) const {
        Bits r;
        for (int i=0; i<4; ++i) r.w[i] = w[i] | b.w[i];
        return r;
    }
};

// Add one part at a time, in any order.
vector<int64_t> values(int n) {
    set<int64_t> pool[19];
    pool[0].insert(1);
    for (int i=1; i<=n; ++i) {
        int64_t choose=1;
        for (int j=1; j<=i; ++j) {
            choose=choose*(i-j+1)/j;
            for (auto v:pool[i-j]) pool[i].insert(v*choose);
        }
    }
    vector<int64_t> a(1); // index zero is reserved
    a.insert(a.end(),pool[n].begin(),pool[n].end());
    return a;
}

struct Rule { int guard, high, low; };
vector<Rule> rules[limit];
vector<vector<int>> edges;
void prepare(const vector<int64_t>& a) {
    map<int64_t,vector<pair<int,int>>> prior;
    set<vector<int>> distinct;
    for (int i=1; i<int(a.size()); ++i)
        for (int j=1; j<i; ++j) {
            auto& pairs=prior[a[i]-a[j]];
            for (auto [u,v]:pairs) {
                vector<int> e{i,j,u,v};
                sort(e.begin(),e.end());
                e.erase(unique(e.begin(),e.end()),e.end());
                distinct.insert(e);
            }
            pairs.emplace_back(i,j);
        }
    int triples=0;
    for (const auto& e:distinct) {
        if (e.size()!=3 && e.size()!=4) throw logic_error("support");
        if (e.size()==3) ++triples;
        rules[e[2]].push_back({e.size()==3 ? 0 : e[3],e[1],e[0]});
        edges.push_back(e);
    }
    cout<<"supports "<<triples<<" "<<edges.size()-triples<<endl;
}

// Each stored prefix solution records the one- and two-point obstructions
// on its right. Larger right sides are handled by the available mask.
struct Entry {
    Bits points, single;
    array<Bits,limit> pairs{};
    Entry(Bits z,int k): points(z) {
        for (const auto& e:edges) {
            if (e.back()<=k || e[0]>k) continue;
            int i=0;
            while (e[i]<=k && z.test(e[i])) ++i;
            if (e[i]<=k) continue;
            if (i+1==int(e.size())) single.put(e[i]);
            if (i+2==int(e.size())) pairs[e[i]].put(e[i+1]);
        }
    }
};
vector<Entry> saved[limit];
int bound[limit], root;
Bits prefix[limit], selected, blocked[limit];
uint64_t calls=0;
vector<Bits> solutions;
bool testing;
void record(Bits z) {
    if (testing) {
        cerr<<"counterexample at prefix "<<root<<endl;
        exit(1);
    }
    solutions.push_back(z);
    if (solutions.size()>5000) throw length_error("cache limit");
}

// Trail of previous rows. Each support can change at most one row per path.
struct Undo { int row; Bits old; };
Undo undoRows[10000];
int used=0;
int stackPoint[limit];
void search(Bits available,int need,int depth) {
    ++calls;
    if (need==0) {
        record(selected);
        return;
    }
    for (;;) {
        int x=available.last();
        if (bound[x]<need) return;
        if (bound[x]==need && !saved[x].empty()) {
            Bits missing=prefix[x].minus(available);
            for (const Entry& z:saved[x]) {
                if (z.points.meets(missing) || z.single.meets(selected)) continue;
                int i=0;
                while (i<depth && !z.pairs[stackPoint[i]].meets(selected)) ++i;
                if (i==depth) record(selected.join(z.points));
            }
            return;
        }
        available.drop(x);  // exclusion continues round the loop
        Bits next=available.minus(blocked[x]);
        if (bound[next.last()]+1<need) continue;
        int mark=used;
        for (auto t:rules[x]) {
            if (t.guard && !selected.test(t.guard)) continue;
            if (!next.test(t.high) || !next.test(t.low)) continue;
            undoRows[used++]={t.high,blocked[t.high]};
            blocked[t.high].put(t.low);
        }
        selected.put(x);
        stackPoint[depth]=x;
        search(next,need-1,depth+1);
        selected.drop(x);
        while (used>mark) {
            const Undo& u=undoRows[--used];
            blocked[u.row]=u.old;
        }
    }
}

int main(int argc,char** argv) {
    if (argc!=2) return 2;
    int n=stoi(argv[1]);
    if (n<1 || n>18) return 2;
    auto a=values(n);
    int N=int(a.size())-1;
    string jumps,extra;
    if (N>=limit || !(cin>>jumps) || int(jumps.size())!=N ||
        jumps.find_first_not_of("01")!=string::npos || (cin>>extra)) return 2;
    cout<<"order "<<n<<" values "<<N<<endl;
    prepare(a);
    if (edges.size()>10000) return 2;
    set<int> skip;
    if (n==17) skip={74,100,128,153,156};
    if (n==18) skip={55,66,70,81,85,111,118,119,122,130,132,135,159,163,
                    165,170,173,175,177,182,185,190,201};
    int zeros=0;
    cout<<"prefix bound stored cumulative_calls"<<endl;
    for (root=1; root<=N; ++root) {
        prefix[root]=prefix[root-1];
        prefix[root].put(root);
        bound[root]=bound[root-1]+1;
        testing=(jumps[root-1]=='0');
        if (testing) {
            ++zeros;
            search(prefix[root],bound[root],0);
            --bound[root];
        } else if (root<=204 && !skip.count(root)) {
            solutions.clear();
            search(prefix[root],bound[root],0);
            for (auto z:solutions) saved[root].emplace_back(z,root);
        }
        cout<<root<<" "<<bound[root]<<" "<<saved[root].size()<<" "<<calls<<endl;
    }
    cout<<"verified "<<zeros<<" exclusions, upper bound "<<bound[N]<<endl;
}
