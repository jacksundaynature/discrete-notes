// C++17. Graphs by vertex extension, game scores in force units.
#include <algorithm>
#include <array>
#include <cassert>
#ifdef NDEBUG
#error Enable assertions for this calculation
#endif
#include <cstdint>
#include <iostream>
#include <fstream>
#include <unordered_set>
#include <vector>
using namespace std;

using Graph = array<int,9>;
using Code = uint64_t;
int bit(int s) { return s & -s; }
int indexOf(int b) { return __builtin_ctz(b); }
int sizeOf(int s) { return __builtin_popcount(s); }

// Order by degree and the sum of neighbor degrees. Within each class
// individualize a vertex, splitting every remaining cell by adjacency.
// Append the row to all remaining vertices in the new cell order.
Code encode(const Graph& g, const int* cells, int count, Code prefix) {
    if (!count) return prefix;
    Code best = UINT64_MAX;
    int next[9];
    for (int choices = cells[0]; choices; choices &= choices-1) {
        int v = bit(choices), adj = g[indexOf(v)], k = 0;
        for (int j=0; j<count; ++j) {
            int rest = cells[j] & ~v;
            if (rest & adj) next[k++] = rest & adj;
            if (rest & ~adj) next[k++] = rest & ~adj;
        }
        // Bits from a vertex to all later vertices are fixed by the split.
        Code code = prefix;
        for (int j=0; j<k; ++j) {
            int length = sizeOf(next[j]);
            code <<= length;
            if (next[j] & adj) code |= (1u<<length)-1;
        }
        best = min(best, encode(g, next, k, code));
    }
    return best;
}

Code canonical(const Graph& g, int n) {
    int keys[9], cells[9], count=0;
    for (int i=0; i<n; ++i) {
        int key = 100*sizeOf(g[i]);
        for (int s=g[i]; s; s &= s-1) key += sizeOf(g[indexOf(s)]);
        int j=0;
        while (j<count && keys[j]<key) ++j;
        if (j==count || keys[j]!=key) {
            for (int h=count; h>j; --h) {
                keys[h]=keys[h-1];
                cells[h]=cells[h-1];
            }
            ++count;
            keys[j]=key;
            cells[j]=0;
        }
        cells[j] |= 1<<i;
    }
    return encode(g,cells,count,0);
}

struct Game {
    int full, number=0, external=0;
    int targets[512], idle[512], power[512], stamp[19683], value[19683];
    int single[512][9];
    Game() {
        fill_n(stamp,19683,0);
        power[0]=0;
        // Sum the ternary place values of a mask.
        int weight=1;
        for (int b=1; b<512; b*=2) {
            for (int j=0; j<b; ++j) power[b+j]=weight+power[j];
            weight*=3;
        }
    }

    int prepare(const Graph& g, int n) {
        ++number;
        external=0;
        full=(1<<n)-1;
        int bound=0;
        for (int w=0; w<=full; ++w) {
            idle[w]=targets[w]=0;
            for (int s=full^w; s; s &= s-1) {
                int v=indexOf(s), x=g[v]&w;
                if (!x) idle[w]=1;
                single[w][v]=(sizeOf(x)==1 ? x : 0);
                targets[w] |= single[w][v];
            }
            // A white set can be cleared iff some force enters a clearable set.
            bool clearable = !w;
            for (int t=targets[w]; t; t &= t-1)
                if (clear[w^bit(t)]) { clearable=true; break; }
            clear[w]=clearable;
            if (clearable && idle[w]) bound=max(bound,sizeOf(w));
        }
        return bound;
    }
    bool clear[512];

    // High digit is mover's best force count, low digit the largest
    // opponent count among the ties. The base is 16.
    int solve(int w, int a, int id) {
        if (!w) return 0;
        if (stamp[id]==number) return value[id];
        int b=full^w^a, mine=0, all=targets[w];
        for (int s=a; s; s &= s-1) mine |= single[w][indexOf(s)];
        if (external && !(w & (w-1))) {
            all=w;
            if (external & 1) mine=w;
        }
        int safe=w^all, moves=safe ? safe|mine : w;
        int best=-1;
        while (moves) {
            int x=bit(moves);
            moves ^= x;
            int child=solve(w^x,b,power[w^x]+2*power[b]);
            int score=(child%16 + !!(mine&x))*16 + child/16;
            best=max(best,score);
        }
        stamp[id]=number;
        return value[id]=best;
    }
    int total(int w, int a) {
        int pair=solve(w,a,power[w]+2*power[a]);
        return pair/16+pair%16;
    }

    void residual(int f, int I) {
        for (int flags=1; flags<=3; ++flags) {
            // Group states by the external ownership on the last turn.
            int R=0,D=0;
            for (int owner=1; owner<=2; ++owner) {
              external=(flags & owner) ? 3 : 2;
              ++number;
              for (int w=0; w<=full; ++w) {
                if ((sizeOf(w)%2 ? 1 : 2)!=owner) continue;
                int colored=full^w;
                for (int a=colored;; a=(a-1)&colored) {
                    int score=total(w,a);
                    R=max(R,score);
                    if (idle[w]) D=max(D,score);
                    if (!a) break;
                }
              }
            }
            cout<<" "<<R<<","<<D;
            assert(R<=f+1 && D<=f && D<=I);
        }
        cout<<endl;
    }

};

#include "padding.h"

bool connected(const Graph& g, int n) {
    int reached=1;
    for (int todo=1; todo;) {
        int add=g[indexOf(todo)] & ~reached;
        reached |= add;
        todo=(todo^bit(todo)) | add;
    }
    return reached==(1<<n)-1;
}

int main(int argc, char** argv) {
    assert(argc==2);
    ofstream trace(argv[1]);
    assert(trace);
    static Padding pad;
    static Game game;
    int examplePeriod=0;
    pad.init(7);
    pad.test(Graph{2,5,10,20,8,0,0},examplePeriod,&trace);
    trace.close();
    assert(trace);
    assert(examplePeriod==5);
    vector<Graph> parents(1);
    const int expected[]={0,1,1,2,6,21,112,853,11117,261080};
    const int allCounts[]={0,1,2,4,11,34,156,1044,12346};
    int exceptions=0;
    for (int n=2; n<=9; ++n) {
        unordered_set<Code> seen;
        vector<Graph> graphs;
        for (auto g: parents) {
            int v=1<<(n-1);
            if (n==9 && !connected(g,n-1)) continue;
            for (int s=(n==9); s<v; ++s) {
                g[n-1]=s;
                for (int i=0; i<n-1; ++i)
                    g[i]=(g[i]&~v) | (((s>>i)&1)*v);
                if (seen.insert(canonical(g,n)).second) graphs.push_back(g);
            }
        }
        if (n<=8) {
            assert(int(graphs.size())==allCounts[n]);
            pad.init(n);
            int latest=0;
            for (const auto& core: graphs) pad.test(core,latest);
            cout<<"core "<<n<<" types "<<graphs.size()<<" latest "<<latest<<endl;
        }
        parents.swap(graphs);
        if (n<3) continue;
        int misses=0, count=0;
        for (const auto& g: parents) {
            if (!connected(g,n)) continue;
            ++count;
            int I=game.prepare(g,n);
            int f=game.total(game.full,0);
            assert(f>=1);
            if (I<=f) continue;
            ++misses;
            cout<<"graph";
            for (int i=0;i<n;++i) cout<<" "<<g[i];
            cout<<" f="<<f<<" I="<<I<<" residual";
            game.residual(f,I);
        }
        assert(count==expected[n]);
        exceptions+=misses;
        cout<<"order "<<n<<" connected "<<count<<" exceptions "<<misses<<endl;
    }
    assert(exceptions==7);
}
