// Independent enumeration of forward graphs with a spanning path.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U = uint64_t;
using Edge = pair<int,int>;
using Poly = array<unsigned,37>;
int bit(int i) { return 1<<i; }
int sizeOf(int s) { return __builtin_popcount(s); }
int low(int s) { return __builtin_ctz(s); }

struct Graph {
    int n, out[9]{}, in[9]{};
    explicit Graph(int order): n(order) {}
    void flip(int i,int j) {
        out[i]^=bit(j);
        in[j]^=bit(i);
    }
    int balance() const {
        int ans=0;
        for(int i=0;i<n;i++) ans+=sizeOf(out[i])*sizeOf(out[i])-sizeOf(in[i])*sizeOf(in[i]);
        return ans;
    }
};

vector<Edge> edges(int n) {
    vector<Edge> e;
    for(int j=1;j<n;j++) for(int i=0;i<j;i++) e.emplace_back(i,j);
    return e;
}

// Permutation enumerator at 2 for every forward graph up to order 7.
// Rows are indexed by the triangular edge mask, with no mandatory edges.
vector<U> perm[8];
void prepare(int n) {
    perm[0]={1};
    for(int d=1;d<=n;d++) {
        auto e=edges(d);
        auto &tab=perm[d];
        tab.resize(bit(e.size()));
        for(int v=0;v<d;v++) {
            int keep[2][2048]{}, head[2][2048]{};
            int pos=0;
            for(int i=0;i<(int)e.size();i++) {
                auto [a,b]=e[i];
                int part=i/11, mask=bit(i%11);
                for(int s=mask;s<2048;s=(s+1)|mask) {
                    if(a==v) ++head[part][s];
                    else if(b!=v) keep[part][s]|=bit(pos);
                }
                if(a!=v && b!=v) ++pos;
            }
            for(int s=0;s<(int)tab.size();s++) {
                int x=s&2047,y=s>>11;
                tab[s]+=perm[d-1][keep[0][x]|keep[1][y]]<<(head[0][x]+head[1][y]);
            }
        }
    }
}

// Precompute the effect of deleting each pair on chunks of the optional mask.
struct PairTest {
    int a,b,base=0;
    int lookup[3][1024]{};
    PairTest(int i,int j,int n):a(i),b(j) {
        int pos=0,index=0;
        for(auto [v,w]:edges(n)) {
            bool keep=v!=i && v!=j && w!=i && w!=j;
            if(w==v+1) {
                if(keep) base|=bit(pos);
            } else {
                int mask=bit(index%10);
                if(keep) for(int s=mask;s<1024;s=(s+1)|mask) lookup[index/10][s]|=bit(pos);
                ++index;
            }
            pos+=keep;
        }
    }
    int project(int x) const {
        return base|lookup[0][x&1023]|lookup[1][(x>>10)&1023]|lookup[2][x>>20];
    }
};

// Set partitions ordered by color. A composition is encoded by its partial sums,
// including the full sum. The class key encodes the sorted composition.
struct Table {
    Poly c[512][512];
    int key[512]{};
    int cross[512][512];
    bool stable[512];
    Table() {
        for(int i=1;i<512;i++) {
            vector<int> parts;
            for(int r=i;r;r>>=low(r)+1) parts.push_back(low(r)+1);
            sort(parts.begin(),parts.end());
            int length=0;
            for(int a:parts) {
                length+=a;
                key[i]|=bit(length-1);
            }
        }
    }
    bool symmetric(const Graph &g,int vertices,bool filter=true) {
        int n=sizeOf(vertices);
        stable[0]=true;
        c[0][0][0]=1;
        for(int s=0;s<=vertices;s++) {
            if(s&~vertices) continue;
            if(s) {
                int v=low(s);
                stable[s]=stable[s&(s-1)] && !((g.out[v]|g.in[v])&s);
            }
            cross[0][s]=0;
            for(int t=s;t;t=(t-1)&s) {
                // Computed explicitly to avoid order dependencies between subsets.
                int asc=0;
                for(int r=t;r;r&=r-1) asc+=sizeOf(g.out[low(r)]&(s^t));
                cross[t][s]=asc;
            }
        }
        // Check all one-pair placements first using exact integer values at 2.
        U p[512]={1}, one[512][9]{};
        for(int s=1;s<=vertices;s++) if(!(s&~vertices)) {
            for(int r=s;r;r&=r-1) {
                int v=low(r),rest=s^bit(v);
                int shift=sizeOf(g.out[v]&s);
                p[s]+=p[rest]<<shift;
                for(int i=1;i<sizeOf(s)-1;i++) one[s][i]+=one[rest][i-1]<<shift;
                for(int t=rest & (bit(v)-1);t;t&=t-1) {
                    int pair=bit(v)|bit(low(t));
                    if(stable[pair]) one[s][0]+=p[s^pair]<<cross[pair][s];
                }
            }
        }
        for(int i=1;i<n-1;i++) if(filter && one[vertices][i]!=one[vertices][0]) return false;
        int reference[512]={};
        for(int s=1;s<=vertices;s++) if(!(s&~vertices)) {
            int d=sizeOf(s);
            for(int i=bit(d-1);i<bit(d);i++) c[s][i].fill(0);
            for(int t=s;t;t=(t-1)&s) if(stable[t]) {
                int rem=s^t, k=sizeOf(t), shift=cross[t][s];
                int first=rem ? bit(d-k-1) : 0;
                for(int j=first;j<bit(d-k);j++) {
                    Poly &dest=c[s][(j<<k)|bit(k-1)];
                    const Poly &src=c[rem][j];
                    for(int a=0;a<=(d-k)*(d-k-1)/2;a++) dest[a+shift]+=src[a];
                }
            }
        }
        for(int i=bit(n-1);i<bit(n);i++) {
            int &j=reference[key[i]];
            if(!j) j=i;
            if(c[vertices][i]!=c[vertices][j]) return false;
        }
        return true;
    }
};
static Table table;
bool symmetric(const Graph &g) {return table.symmetric(g,bit(g.n)-1,false);}
void controls() {
    Graph fork(3);
    fork.flip(0,1); fork.flip(0,2);
    assert(!symmetric(fork));
    assert(table.c[7][5][2]==1 && table.c[7][6][0]==1);
    Graph rev(3);
    rev.flip(1,0); rev.flip(2,0);
    assert(!symmetric(rev));
    assert(table.c[7][5][0]==1 && table.c[7][6][2]==1);
    Graph g(5);
    for(int i=0;i<4;i++) g.flip(i,i+1);
    g.flip(0,3);
    assert(!g.balance() && !symmetric(g));
    assert(table.c[31][18][2]==1 && table.c[31][20][3]==1);
    assert(table.symmetric(g,30));
    Graph h(9);
    for(int i=0;i<6;i++) h.flip(i,i+1);
    h.flip(7,6);h.flip(7,8);
    assert(!symmetric(h));
    assert(table.c[511][264][5]==1 && table.c[511][272][3]==1);
    h.flip(7,6);h.flip(6,7);
    assert(symmetric(h));
    h.flip(0,2);
    assert(symmetric(h));
    cout<<"Controls passed: two forks, five-vertex chord, bent path, directed path, triangle extension.\n";
}
void scan(int n) {
    Graph g(n);
    vector<Edge> chords;
    vector<PairTest> pairs;
    for(auto [i,j]:edges(n)) {
        if(j==i+1) g.flip(i,j);
        else {
            chords.emplace_back(i,j);
            pairs.emplace_back(i,j,n);
        }
    }
    int delta=g.balance(),total=bit(chords.size());
    int balanced=0,endpoints=0,accepted=0,failLeft=0,failRight=0;
    bool reachedControl=false;
    int out[9]{},in[9]{};
    for(int i=0;i<n;i++) {
        out[i]=sizeOf(g.out[i]); in[i]=sizeOf(g.in[i]);
    }
    for(int t=0;t<total;t++) {
        int mask=t^(t>>1);
        if(t) {
            int k=low(t);
            auto [i,j]=chords[k];
            int sign=(mask&bit(k))?1:-1;
            delta+=2*sign*(out[i]-in[j]);
            out[i]+=sign; in[j]+=sign;
            g.flip(i,j);
        }
        if(delta) continue;
        ++balanced;
        U left=0,right=0;
        for(int k=0;k<(int)pairs.size();k++) if(!(mask&bit(k))) {
            const auto &p=pairs[k];
            U w=perm[n-2][p.project(mask)];
            left+=w<<(out[p.a]+out[p.b]);
            right+=w<<(in[p.a]+in[p.b]);
        }
        if(left!=right) continue;
        ++endpoints;
        if(n==5 && mask==bit(1)) {
            reachedControl=true;
            assert(!symmetric(g));
        }
        if(!table.symmetric(g,bit(n)-1)) continue;
        ++accepted;
        failLeft+=!table.symmetric(g,bit(n)-2,false);
        failRight+=!table.symmetric(g,bit(n-1)-1,false);
    }
    cout<<n<<" "<<total<<" "<<balanced<<" "<<endpoints<<" "<<accepted<<" "<<failLeft<<" "<<failRight<<endl;
    assert(!failLeft && !failRight);
    if(n==5) assert(reachedControl);
    if(n==9) assert(accepted==1437);
}
int main() {
    controls();
    prepare(7);
    cout<<"n candidates balanced endpoints symmetric source_fail sink_fail\n";
    for(int n=3;n<=9;n++) scan(n);
}
