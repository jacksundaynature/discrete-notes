// Search program for the patterns of data/cert.json.  Environment variables REPN (nodes per restart), SEED.
// ERR:IC, detector order of AMR-2026-077 (period 5: a_i, b_i, m(a_i b_i), m(a_i a_{i+1}), m(b_i b_{i+1})).
// Search a P-periodic (P = 5k) family of short triples, span < D, every pair orbit used at most once,
// no pair inside the closed neighbourhood of a degree-2 detector, no triple inside the closed neighbourhood
// of a degree-3 detector; degree R at a_i,b_i and R+1 at middle vertices.
// usage: per k R D [maxnodes]
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <array>
#include <algorithm>
using namespace std;
int P,R,D;long maxn,nodes=0;
int pid(int p,int dl){return ((p%P+P)%P)*D+dl;}
vector<int> need,skip,slack;vector<char> forb,used;vector<array<int,3>> tri; // tri as pair ids? store (x,a,b)
vector<array<int,3>> tp,tv; // pair ids and vertex residues of each triple orbit
vector<vector<int>> byPair; vector<int> sol; vector<int> deg;
int res(int x){return (x%P+P)%P;}
bool canAdd(int i){auto&p=tp[i];for(int q:p)if(used[q])return 0;int c[3];for(int k=0;k<3;k++){int v=tv[i][k];int m=0;for(int l=0;l<3;l++)m+=tv[i][l]==v;if(deg[v]+m>need[v])return 0;}return 1;}
void add(int i,int s){for(int q:tp[i])used[q]=s;for(int v:tv[i])deg[v]+=s?1:-1;}
// partner pairs of vertex v: pair orbits (v,dl) and (v-dl,dl)
bool rec(){
  if(++nodes>maxn)return 0;
  // choose vertex with deficit and fewest options
  int bv=-1;long bo=1e18;int bpair=-1;
  for(int v=0;v<P;v++){int def=need[v]-deg[v];if(def==0)continue;
    // free pair orbits at v
    int fr=0;int firstq=-1;
    for(int dl=1;dl<D;dl++)for(int sgn=0;sgn<2;sgn++){int q=sgn?pid(v-dl,dl):pid(v,dl);if(forb[q]||used[q])continue;fr++;if(firstq<0)firstq=q;}
    int sk=fr-2*def; if(sk<0)return 0; // not enough partners
    long o=sk*1000+fr;if(o<bo){bo=o;bv=v;bpair=firstq;}
  }
  if(bv<0){for(int v=0;v<P;v++)if(deg[v]!=need[v])return 0;return 1;}
  if(bo<1000){int bc=1<<30;for(int v=0;v<P;v++){int def=need[v]-deg[v];if(!def)continue;int fr=0;
      for(int dl=1;dl<D;dl++)for(int sg=0;sg<2;sg++){int q=sg?pid(v-dl,dl):pid(v,dl);if(!forb[q]&&!used[q])fr++;}
      if(fr!=2*def)continue;
      for(int dl=1;dl<D;dl++)for(int sg=0;sg<2;sg++){int q=sg?pid(v-dl,dl):pid(v,dl);if(forb[q]||used[q])continue;int cnt=0;for(int i:byPair[q])if(canAdd(i))cnt++;if(cnt<bc){bc=cnt;bpair=q;}}}
    if(bc==0)return 0;}
  // branch on pair bpair at vertex bv: covered by a triple, or left unused
  for(int i:byPair[bpair])if(canAdd(i)){add(i,1);sol.push_back(i);if(rec())return 1;sol.pop_back();add(i,0);if(nodes>maxn)return 0;}
  // leave unused: mark used (blocked)
  used[bpair]=2; bool ok=rec(); if(ok)return 1; used[bpair]=0; return 0;
}
int main(int c,char**v){int k=atoi(v[1]);R=atoi(v[2]);D=atoi(v[3]);maxn=c>4?atol(v[4]):20000000;P=5*k;
  need.resize(P);for(int x=0;x<P;x++)need[x]=(x%5<2)?R:R+1;deg.assign(P,0);
  forb.assign(P*D,0);used.assign(P*D,0);
  auto fp=[&](int x,int y){if(x>y)swap(x,y);int dl=y-x;if(dl<D)forb[pid(x,dl)]=1;};
  set<array<int,3>> ft; // forbidden triples, canonical (res(min), offsets)
  auto addft=[&](vector<int> N){sort(N.begin(),N.end());for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int cc=b+1;cc<4;cc++){int x=N[a];ft.insert({res(x),N[b]-x,N[cc]-x});}};
  for(int i=0;i<P;i+=5){int a=i,b=i+1,m=i+2,ma=i+3,mb=i+4,a2=i+5,b2=i+6;
    fp(a,b);fp(a,m);fp(b,m); fp(a,ma);fp(ma,a2);fp(a,a2); fp(b,mb);fp(mb,b2);fp(b,b2);
    addft({a,m,ma,i-2});addft({b,m,mb,i-1});}
  for(int x=0;x<P;x++)for(int al=1;al<D;al++)for(int be=al+1;be<D;be++){
    array<int,3> p={pid(x,al),pid(x+al,be-al),pid(x,be)};if(p[0]==p[1]||p[1]==p[2]||p[0]==p[2])continue;
    bool bad=0;for(int q:p)bad|=forb[q];if(bad||ft.count({x,al,be}))continue;
    tp.push_back(p);tv.push_back({x,res(x+al),res(x+be)});}
  byPair.assign(P*D,{});for(size_t i=0;i<tp.size();i++)for(int q:tp[i])byPair[q].push_back(i);
  unsigned long long rs=88172645463325252ULL^(getenv("SEED")?atoll(getenv("SEED"))*0x9E3779B97F4A7C15ULL:0ULL);auto rnd=[&](int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (int)((rs>>11)%n);};
  long total=maxn;long repn=getenv("REPN")?atol(getenv("REPN")):total;bool ok=0;long tn=0;
  for(int rep=0;tn<total&&!ok;rep++){for(auto&l:byPair)for(int i=(int)l.size()-1;i>0;i--)swap(l[i],l[rnd(i+1)]);
    fill(used.begin(),used.end(),0);fill(deg.begin(),deg.end(),0);sol.clear();nodes=0;maxn=repn;ok=rec();tn+=nodes;if(!ok&&nodes<=maxn){break;}}
  nodes=tn;maxn=total;printf("k %d R %d D %d triples %zu nodes %ld %s\n",k,R,D,tp.size(),nodes,ok?"FOUND":(nodes>maxn?"LIMIT":"NONE"));
  if(ok){for(int i:sol){int x=tv[i][0];int al=tp[i][0]%D,be=tp[i][2]%D;printf("(%d,%d,%d) ",x,x+al,x+be);}printf("\n");}
}
