#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;

using Graph = vector<set<int>>;
using Pairs = set<pair<int,int>>;
void require(bool ok) {
    if (!ok) throw runtime_error("check failed");
}
void edge(Graph& g, int x, int y) {
    g[x].insert(y);
    g[y].insert(x);
}
Graph complement(const Graph& g) {
    Graph h(g.size());
    for (int i=0; i<int(g.size()); ++i)
        for (int j=0; j<i; ++j)
            if (!g[i].count(j)) edge(h,i,j);
    return h;
}

// Compare induced graphs on the vertices matched so far.
bool extend(const Graph& g, const Graph& h, vector<int>& match, vector<bool>& used) {
    int v=match.size();
    if (v==int(g.size())) return true;
    for (int w=0; w<int(h.size()); ++w) {
        if (used[w] || g[v].size()!=h[w].size()) continue;
        bool fits=true;
        for (int i=0; i<v; ++i)
            if (g[v].count(i)!=h[w].count(match[i])) fits=false;
        if (!fits) continue;
        match.push_back(w);
        used[w]=true;
        if (extend(g,h,match,used)) return true;
        used[w]=false;
        match.pop_back();
    }
    return false;
}
bool isomorphic(const Graph& g, const Graph& h) {
    vector<int> match;
    vector<bool> used(h.size());
    return extend(g,h,match,used);
}

vector<Graph> augment(const vector<Graph>& previous) {
    map<vector<int>,vector<Graph>> groups;
    for (const auto& old: previous) {
        for (int i=0; i<10; ++i) for (int j=0; j<i; ++j) {
            if (old[i].count(j)) continue;
            Graph g=old;
            edge(g,i,j);
            vector<int> degrees;
            for (const auto& row:g) degrees.push_back(row.size());
            sort(degrees.begin(),degrees.end());
            auto& bucket=groups[degrees];
            if (none_of(bucket.begin(),bucket.end(),
                        [&](const Graph& h){return isomorphic(g,h);}))
                bucket.push_back(g);
        }
    }
    vector<Graph> result;
    for (const auto& entry:groups)
        for (const auto& g:entry.second) result.push_back(g);
    return result;
}

// 0 = white, 1 = Alice, 2 = Bob. Store final seed counts in fixed order.
// At a given colouring the past costs are additive constants, so cache
// future costs only. Mark each target by the colours that can force it.
struct Game {
    const Graph& g;
    int n;
    array<int,10> colour{};
    vector<Pairs> memo;
    bool break_ties=false;
    explicit Game(const Graph& graph):g(graph),n(graph.size()) {
        int size=1;
        for (int i=0;i<n;++i) size*=3;
        memo.resize(size);
    }
    const Pairs& solve(int key=0, int step=0) {
        auto& result=memo[key];
        if (!result.empty()) return result;
        if (step==n) {
            result.emplace(0,0);
            return result;
        }
        int player=1+step%2;
        array<int,10> target{};
        for (int u=0;u<n;++u) if (colour[u]) {
            int count=0, last=-1;
            for (int v:g[u]) if (!colour[v]) {
                ++count;
                last=v;
            }
            if (count==1) target[last] |= colour[u];
        }
        bool safe=false;
        for (int v=0;v<n;++v)
            if (!colour[v] && !target[v]) safe=true;
        int best=n+1;
        int power=1;
        for (int v=0;v<n;++v,power*=3) {
            if (colour[v]) continue;
            bool seed=!(target[v]&player);
            if (seed && safe && target[v]) continue;
            colour[v]=player;
            for (auto costs:solve(key+player*power,step+1)) {
                int& mine=player==1 ? costs.first : costs.second;
                mine+=seed;
                if (mine<best) {
                    result.clear();
                    best=mine;
                }
                if (mine==best) result.insert(costs);
            }
            colour[v]=0;
        }
        require(!result.empty());
        if (break_ties && result.size()>1) {
            // Mutant: maximise the opponent's seeds among own ties.
            auto worst=*result.rbegin();
            result={worst};
        }
        return result;
    }
};
int value(const Pairs& outcomes) {
    int best=100;
    for (auto [a,b]:outcomes) best=min(best,a+b);
    return best;
}
void dense() {
    vector<Graph> level{Graph(10)};
    vector<Pairs> types={{{4,4}},{{4,3},{4,4}},{{3,4}},{{4,3}},{{3,3}}};
    vector<vector<int>> expected={{1,0,0,0,0},{2,0,0,0,0},{4,1,0,0,0},
        {7,3,1,0,0},{10,6,6,4,0},{17,11,16,21,1}};
    size_t classes=0;
    vector<int> totals(types.size());
    cout<<"deleted classes {44} {43,44} {34} {43} {33}\n";
    for (int m=1;m<=6;++m) {
        level=augment(level);
        vector<int> counts(types.size());
        for (const auto& h:level) {
            Graph g=complement(h);
            Pairs pairs=Game(g).solve();
            auto it=find(types.begin(),types.end(),pairs);
            require(it!=types.end());
            ++counts[it-types.begin()];
        }
        require(counts==expected[m-1]);
        classes+=level.size();
        for (size_t i=0;i<types.size();++i) totals[i]+=counts[i];
        cout<<m<<" "<<level.size();
        for (int count:counts) cout<<" "<<count;
        cout<<"\n";
    }
    require(classes==111);
    require(totals==vector<int>{41,21,23,25,1});
    cout<<"Total "<<classes;
    for (int count:totals) cout<<" "<<count;
    cout<<"\n";
    Graph path(10), triangle(10);
    edge(path,0,1); edge(path,1,2); edge(path,2,3);
    edge(triangle,0,1); edge(triangle,1,2); edge(triangle,2,0);
    require(Game(complement(path)).solve()==types[1]);
    require(Game(complement(triangle)).solve()==types[0]);
    cout<<"K10 minus P4 and K10 minus K3: exact pairs confirmed\n";
}
void families() {
    int triples=0, cones=0, bridges=0;
    for (int n=4;n<=10;++n) {
        for (int a=1;a<=n/3;++a) for (int b=a;b<=(n-a)/2;++b) {
            Graph h(n);
            for (int i=0;i<n;++i) for (int j=0;j<i;++j)
                if ((i<a)==(j<a) && (i<a+b)==(j<a+b)) edge(h,i,j);
            require(value(Game(complement(h)).solve())==n-2);
            ++triples;
        }
        for (int a=2;2*a<=n-1;++a) {
            Graph h(n);
            for (int i=0;i<a;++i) for (int j=a;j<n-1;++j) edge(h,i,j);
            require(value(Game(complement(h)).solve())==n-2);
            ++cones;
        }
        for (int a=3;2*a<=n;++a) {
            Graph g(n);
            for (int i=0;i<n;++i) for (int j=0;j<i;++j)
                if ((i<a)==(j<a)) edge(g,i,j);
            edge(g,0,a);
            require(value(Game(g).solve())==n-3);
            ++bridges;
        }
    }
    cout<<"tripartite "<<triples<<", common vertex "<<cones<<", bridge "<<bridges<<"\n";
    Graph pet(10);
    for (int i=0;i<5;++i) {
        edge(pet,i,(i+1)%5);
        edge(pet,i,i+5);
        edge(pet,i+5,5+(i+2)%5);
    }
    require(Game(pet).solve()==Pairs{{3,2}});
    cout<<"Petersen {(3,2)}\n";
}
void controls() {
    for (int n=4;n<=10;++n) {
        Graph complete=complement(Graph(n));
        require(value(Game(complete).solve())==n-1);
        if (n%2==0) {
            Graph star(n);
            for (int i=1;i<n;++i) edge(star,0,i);
            auto pairs=Game(star).solve();
            require(pairs==Pairs{{n/2-1,n/2}});
        }
    }
    Graph h(5);
    edge(h,0,1);
    require(Game(complement(h)).solve()==Pairs{{2,1},{2,2}});
    cout<<"bound fails on K4..K10 and stars of even order 4..10\n";
    cout<<"K5 minus one edge: {(2,1),(2,2)}\n";
    Graph bip(6);
    for (int i=0;i<2;++i) for (int j=2;j<6;++j) edge(bip,i,j);
    require(value(Game(bip).solve())==4);
    Game mutant(bip);
    mutant.break_ties=true;
    require(value(mutant.solve())==5);
    cout<<"K2,4: standard 4, hostile tie-break 5\n";
}
int main() {
    controls();
    dense();
    families();
}
