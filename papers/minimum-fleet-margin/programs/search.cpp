// Exhaustive search using a catalogue of three-dimensional restrictions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <vector>
using namespace std;
using List = array<int,32>;
using Word = array<int,5>;
using Counts = array<unsigned char,32>;
using Int = long long;
int dim, N, label[32], cost[2][33];
vector<int> pairs, triples, large, candidates[32];
map<array<int,3>,vector<int>> catalogue;
map<List,int> orbits;
Counts contribution[32][32];
Int prefixes, near, completed, valid, total, bestCount[2], joint;
Int below[2], passing[2], leaves[2], hits[2], normalized[2];
int best[2];

int sizeOf(int x) { return __builtin_popcount(x); }

bool separated(const Word &a, const Word &b) {
    for (int i=0; i<dim; ++i)
        if (abs(a[i]-b[i])==2) return true;
    return false;
}

// Enumerate literal words, branching even on the inner letters.
Word small[8];
void build(int s) {
    if (s==8) {
        catalogue[{label[3],label[5],label[6]}].push_back(label[7]);
        return;
    }
    for (int t=0; t<8; ++t) {
        if (sizeOf(s)==1 && (s&t)) continue;
        for (int i=0; i<3; ++i) {
            bool odd=t>>i&1;
            small[s][i]=(s>>i&1) ? (odd?3:0) : (odd?1:2);
        }
        int r=0;
        while (r<s && separated(small[r],small[s])) ++r;
        if (r==s) {
            label[s]=s&t;
            build(s+1);
        }
    }
}

int translate(int x,const vector<int>& p) {
    int y=0;
    for (int i=0; i<int(p.size()); ++i)
        if (x>>i&1) y|=1<<p[i];
    return y;
}

// Insert the whole orbit once. An assigned positive weight marks its first key.
void graphs(int pos,List key) {
    if (pos<int(pairs.size())) {
        int s=pairs[pos];
        for (int a : {0,s&-s,s^(s&-s)}) {
            key[s]=a;
            graphs(pos+1,key);
        }
        return;
    }
    if (orbits.count(key)) return;
    vector<int> p;
    for (int i=0; i<dim; ++i) p.push_back(i);
    int weight=0;
    do {
        List other{};
        for (int s:pairs) other[translate(s,p)]=translate(key[s],p);
        weight+=orbits.emplace(other,0).second;
    } while (next_permutation(p.begin(),p.end()));
    orbits.at(key)=weight;
}

bool literalCheck(const Counts& scores) {
    Word words[32]{};
    for (int s=0; s<N; ++s) {
        for (int i=0; i<dim; ++i) {
            int bit=1<<i;
            bool odd=label[s|bit]&bit;
            words[s][i]=(s&bit) ? (odd?3:0) : (odd?1:2);
        }
        for (int t=0; t<s; ++t)
            if (!separated(words[s],words[t])) return false;
    }
    for (int x=0; x<N; ++x) {
        int count=0;
        for (int s=0; s<N; ++s) {
            bool ok=true;
            for (int i=0; i<dim; ++i) {
                int shift=(x>>i)&1;
                if (words[s][i]<shift || words[s][i]>shift+2) ok=false;
            }
            count+=ok;
        }
        assert(count==scores[x]);
    }
    return true;
}

bool possible(int m,int j) {
    return dim==4 || m<=-6 || j<=-3;
}

void extend(int pos,Counts &c,int m,int j,int weight) {
    if (pos==int(large.size())) {
        ++completed;
        if (m<=-6) ++leaves[0];
        if (j<=-3) ++leaves[1];
        if (!literalCheck(c)) return;
        if (dim==4 && m!=0) assert(m>=3);
        if (dim==5) {
            int v[]={m,j};
            for (int u=0; u<2; ++u) {
                int limit=u?-3:-6;
                if (v[u]<limit) ++below[u];
                if (v[u]<=limit) {
                    ++hits[u];
                    normalized[u]+=weight;
                }
            }
        }
        ++valid;
        total+=weight;
        int value[]={m,j};
        for (int u=0; u<2; ++u) {
            if (value[u]<best[u]) {
                best[u]=value[u];
                bestCount[u]=0;
            }
            if (value[u]==best[u]) bestCount[u]+=weight;
        }
        if (m==-6 && j==-3) joint+=weight;
        return;
    }
    int s=large[pos];
    for (int a=0; a<N; ++a) if ((a&s)==a) {
        label[s]=a;
        int x=a, y=a+(N-1-s);
        int mm=m, jj=j;
        for (int z=x;;z=y) {
            int old=c[z]++;
            mm+=cost[0][old+1]-cost[0][old];
            jj+=cost[1][old+1]-cost[1][old];
            if (z==y) break;
        }
        if (possible(mm,jj)) extend(pos+1,c,mm,jj,weight);
        --c[x];
        if (x!=y) --c[y];
    }
}

struct Half {
    Counts score;
    List assignment;
};
vector<Half> halves[2];
void collect(int side,int pos,int end,Counts c) {
    if (pos==end) {
        Half h{c,{}};
        for (int s:triples) h.assignment[s]=label[s];
        halves[side].push_back(h);
        return;
    }
    int s=triples[pos];
    for (int a:candidates[s]) {
        label[s]=a;
        Counts next=c;
        for (int x=0; x<N; ++x) next[x]+=contribution[s][a][x];
        collect(side,pos+1,end,next);
    }
}

void lookup(int s) {
    vector<int> p;
    int local[32]{};
    for (int i=0; i<dim; ++i) if (s>>i&1) {
        local[1<<i]=1<<p.size();
        p.push_back(i);
    }
    array<int,3> key{};
    int k=0;
    for (int h:{3,5,6}) {
        int a=label[translate(h,p)];
        key[k++]=local[a];
    }
    candidates[s].clear();
    for (int a:catalogue.at(key)) candidates[s].push_back(translate(a,p));
}

void scan(int weight) {
    Counts base{};
    for (int s=0; s<N; ++s) if (sizeOf(s)<=2)
        for (int x=0; x<N; ++x) base[x]+=contribution[s][label[s]][x];
    for (int s:triples) lookup(s);
    for (auto &v:halves) v.clear();
    int mid=triples.size()/2;
    collect(0,0,mid,base);
    collect(1,mid,triples.size(),Counts{});
    prefixes+=halves[0].size()*halves[1].size();
    for (const Half &a:halves[0]) for (const Half &b:halves[1]) {
        int m=0,j=0;
        for (int x=0; x<N; ++x) {
            int v=a.score[x]+b.score[x];
            m+=cost[0][v];
            j+=cost[1][v];
        }
        if (!possible(m,j)) continue;
        ++near;
        passing[0]+=(m<=-6);
        passing[1]+=(j<=-3);
        Counts c{};
        for (int x=0; x<N; ++x) c[x]=a.score[x]+b.score[x];
        for (int i=0; i<int(triples.size()); ++i) {
            int s=triples[i];
            label[s]=(i<mid?a:b).assignment[s];
        }
        extend(0,c,m,j,weight);
    }
}

void solve(int d) {
    dim=d;
    N=1<<d;
    pairs.clear(); triples.clear(); large.clear(); orbits.clear();
    prefixes=near=completed=valid=total=joint=0;
    best[0]=best[1]=1000;
    for (int s=0; s<N; ++s) {
        if (sizeOf(s)==2) pairs.push_back(s);
        if (sizeOf(s)==3) triples.push_back(s);
        if (sizeOf(s)>=4 && s!=N-1) large.push_back(s);
        for (int a=0; a<N; ++a)
            for (int x=0; x<N; ++x) contribution[s][a][x]=((x&s)==a);
    }
    large.push_back(N-1);
    for (int v=0; v<=N; ++v) {
        cost[0][v]=cost[1][v]=0;
        for (int x=0; x<N; ++x) {
            int y=1<<sizeOf(x);
            cost[0][v]+=(v>y)-(v<y);
        }
        for (int i=0; i<=d; ++i)
            cost[1][v]+=(v>(1<<i))-(v<(1<<i));
    }
    graphs(0,List{});
    int reps=0;
    for (auto &entry:orbits) if (entry.second) {
        ++reps;
        for (int s=0; s<N; ++s) label[s]=entry.first[s];
        scan(entry.second);
    }
    printf("d=%d graphs=%zu representatives=%d prefixes=%lld retained=%lld leaves=%lld legal=%lld\n",
           d,orbits.size(),reps,prefixes,near,completed,valid);
    printf("labelled retained legal=%lld margin=%d count=%lld J=%d count=%lld joint=%lld\n",
           total*N,best[0],bestCount[0]*N,best[1],bestCount[1]*N,joint*N);
    if (d==4) assert(total*N==5541744 && best[0]==0 && bestCount[0]*N==16);
    if (d==5) for (int u=0; u<2; ++u) {
        printf("%s prefixes=%lld candidates=%lld legal=%lld normalized=%lld strictly_better=%lld\n",
               u?"J":"margin",passing[u],leaves[u],hits[u],normalized[u],below[u]);
        assert(below[u]==0);
    }
    if (d==5) assert(best[0]==-6 && bestCount[0]*N==67200 &&
                     best[1]==-3 && bestCount[1]*N==44160 && joint*N==44160);
}

int main() {
    dim=3;
    build(0);
    int n=0;
    for (const auto &item:catalogue) n+=item.second.size();
    printf("normalized triples=%d keys=%zu\n",n,catalogue.size());
    assert(n==93 && catalogue.size()==27);
    solve(4);
    solve(5);
}
