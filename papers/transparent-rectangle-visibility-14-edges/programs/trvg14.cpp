// Independent check of Conjecture 11 (transparent rectangle visibility graphs).
// Claim tested: every graph with at most 14 edges is a TRVG; K_{3,5} (15 edges) is not.
// TRVG  <=>  the edges split into two interval graphs on the same vertex set (projections to the two axes).
// Interval test here: chordal and asteroidal-triple-free (Lekkerkerker-Boland).
// Graph list: all CONNECTED graphs with e edges, e=1..14, by deleting-edge extension (add an edge, or a pendant edge);
// canonical form by colour refinement + individualisation (own code).
// Modes:  trvg14 selftest | trvg14 all | trvg14 reduce
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cstdint>
#include <vector>
#include <algorithm>
#include <unordered_set>
#include <random>
#include <chrono>
using namespace std;
typedef unsigned __int128 K;
typedef uint16_t M;
struct G { int n; M a[16]; };
static inline int pc(unsigned x){ return __builtin_popcount(x); }
struct KH{ size_t operator()(const K&k)const{ uint64_t x=(uint64_t)k, y=(uint64_t)(k>>64); x^=y*0x9E3779B97F4A7C15ULL; x^=x>>31; x*=0xBF58476D1CE4E5B9ULL; x^=x>>29; return x; } };

// ---------- canonical form ----------
static void refine(const G&g, vector<int>&c){
  int n=g.n;
  for(;;){
    vector<vector<int>> sig(n);
    for(int v=0;v<n;v++){ sig[v].push_back(c[v]); vector<int> nb; for(int u=0;u<n;u++) if(g.a[v]>>u&1) nb.push_back(c[u]); sort(nb.begin(),nb.end()); sig[v].insert(sig[v].end(),nb.begin(),nb.end()); }
    vector<vector<int>> s=sig; sort(s.begin(),s.end()); s.erase(unique(s.begin(),s.end()),s.end());
    vector<int> nc(n); for(int v=0;v<n;v++) nc[v]=lower_bound(s.begin(),s.end(),sig[v])-s.begin();
    int k0=*max_element(c.begin(),c.end())+1, k1=(int)s.size();
    c=nc; if(k1==k0) return;      // number of cells did not grow (refinement only splits cells)
  }
}
static K bestKey; static bool have;
static K leafKey(const G&g, const vector<int>&c){
  int n=g.n; vector<int> p(n); for(int v=0;v<n;v++) p[c[v]]=v;
  K k=0; for(int i=0;i<n;i++) for(int j=i+1;j<n;j++) k=(k<<1)|((g.a[p[i]]>>p[j])&1);
  return k|((K)n<<120);
}
static void search(const G&g, vector<int> c){
  refine(g,c); int n=g.n;
  vector<int> cnt(n,0); for(int v=0;v<n;v++) cnt[c[v]]++;
  int best=-1; for(int k=0;k<n;k++) if(cnt[k]>1 && (best<0||cnt[k]<cnt[best])) best=k;
  if(best<0){ K k=leafKey(g,c); if(!have||k<bestKey){bestKey=k;have=true;} return; }
  vector<int> tried;
  for(int v=0;v<n;v++) if(c[v]==best){
    bool skip=false; for(int u:tried){ if((g.a[u]&~(1<<v))==(g.a[v]&~(1<<u))){skip=true;break;} }
    if(skip) continue; tried.push_back(v);
    vector<int> d(n); for(int w=0;w<n;w++) d[w]=2*c[w]+1; d[v]=2*c[v];
    search(g,d);
  }
}
static K canon(const G&g){ have=false; vector<int> c(g.n,0); search(g,c); return bestKey; }

// ---------- interval test: chordal + AT-free ----------
static bool chordal(int n, const M*a){
  M alive=(1<<n)-1; 
  for(int step=0;step<n;step++){
    int pick=-1;
    for(int v=0;v<n&&pick<0;v++) if(alive>>v&1){
      M nb=a[v]&alive; bool ok=true;
      for(M r=nb;r&&ok;r&=r-1){ int u=__builtin_ctz(r); if((nb&~(1<<u)&~a[u])) ok=false; }
      if(ok) pick=v; }
    if(pick<0) return false; alive&=~(1<<pick);
  }
  return true;
}
static bool atfree(int n, const M*a){
  M all=(1<<n)-1; int comp[16][16];
  for(int c=0;c<n;c++){
    M rest=all&~(a[c]|(1<<c)); for(int v=0;v<n;v++) comp[c][v]=-1; int id=0;
    while(rest){ int s=__builtin_ctz(rest); M seen=1<<s, fr=seen; while(fr){ int v=__builtin_ctz(fr); fr&=fr-1; M nw=a[v]&rest&~seen; seen|=nw; fr|=nw; }
      for(M r=seen;r;r&=r-1) comp[c][__builtin_ctz(r)]=id; rest&=~seen; id++; }
  }
  for(int x=0;x<n;x++) for(int y=x+1;y<n;y++){ if(a[x]>>y&1) continue;
    for(int z=y+1;z<n;z++){ if((a[x]>>z&1)||(a[y]>>z&1)) continue;
      if(comp[z][x]>=0&&comp[z][x]==comp[z][y]&&comp[x][y]>=0&&comp[x][y]==comp[x][z]&&comp[y][x]>=0&&comp[y][x]==comp[y][z]) return false; } }
  return true;
}
static bool interval(int n, const M*a){ return chordal(n,a)&&atfree(n,a); }

// ---------- TRVG test ----------
struct Res{ bool ok; long tries; unsigned mask; };
static Res trvg(const G&g, mt19937_64&rng){
  vector<pair<int,int>> e; for(int i=0;i<g.n;i++) for(int j=i+1;j<g.n;j++) if(g.a[i]>>j&1) e.push_back({i,j});
  int m=e.size(); long tries=0;
  auto test=[&](unsigned x){ M A[16]={0},B[16]={0}; for(int i=0;i<m;i++){ M*t=(x>>i&1)?A:B; t[e[i].first]|=1<<e[i].second; t[e[i].second]|=1<<e[i].first; } tries++; return interval(g.n,A)&&interval(g.n,B); };
  if(m==0) return {true,0,0};
  for(int r=0;r<48;r++){ unsigned x=(unsigned)(rng()&((1u<<m)-1)); x&=~1u; if(test(x)) return {true,tries,x}; }
  for(unsigned x=0;x<(1u<<m);x+=2) if(test(x)) return {true,tries,x};   // edge 0 has colour B by symmetry
  return {false,tries,0};
}

// ---------- brute-force interval test for the self test: order criterion ----------
static bool ordok(int n,const M*a,M left,M used){
  if(!left) return true;
  M can=left; for(M b=used;b;b&=b-1){ M x=a[__builtin_ctz(b)]&left; if(x) can&=x; }
  for(M b=can;b;b&=b-1){ M x=b&-b; if(ordok(n,a,left&~x,used|x)) return true; }
  return false;
}
static bool interval2(int n,const M*a){ // components separately: the order criterion is applied per component
  M rest=(1<<n)-1;
  while(rest){ int s=__builtin_ctz(rest); M seen=1<<s, fr=seen; while(fr){ int v=__builtin_ctz(fr); fr&=fr-1; M nw=a[v]&~seen; seen|=nw; fr|=nw; }
    if(!ordok(n,a,seen,0)) return false; rest&=~seen; }
  return true;
}

int main(int argc,char**argv){
  mt19937_64 rng(12345); string mode=argc>1?argv[1]:"all";
  if(mode=="selftest"){
    // (1) the two interval tests agree on every labelled graph with at most 6 vertices
    long bad=0,tot=0;
    for(int n=1;n<=6;n++){ int P=n*(n-1)/2; for(unsigned x=0;x<(1u<<P);x++){ M a[16]={0}; int k=0; for(int i=0;i<n;i++) for(int j=i+1;j<n;j++,k++) if(x>>k&1){a[i]|=1<<j;a[j]|=1<<i;}
        tot++; if(interval(n,a)!=interval2(n,a)) bad++; } }
    printf("tests agree on %ld labelled graphs, disagreements %ld\n",tot,bad); if(bad) return 1;
    // (2) number of unlabelled interval graphs on n vertices, n<=7:  1,2,4,10,27,92,369
    for(int n=1;n<=7;n++){ int P=n*(n-1)/2; unordered_set<K,KH> S; for(unsigned x=0;x<(1u<<P);x++){ G g; g.n=n; memset(g.a,0,sizeof g.a); int k=0; for(int i=0;i<n;i++) for(int j=i+1;j<n;j++,k++) if(x>>k&1){g.a[i]|=1<<j;g.a[j]|=1<<i;}
        if(interval(n,g.a)) S.insert(canon(g)); } printf("interval graphs on %d vertices (unlabelled): %zu\n",n,S.size()); }
    // (3) controls
    auto kpq=[&](int p,int q){ G g; g.n=p+q; memset(g.a,0,sizeof g.a); for(int i=0;i<p;i++) for(int j=p;j<p+q;j++){g.a[i]|=1<<j;g.a[j]|=1<<i;} return g; };
    int pq[][2]={{2,6},{3,3},{3,4},{3,5},{4,4},{3,6}};
    for(auto&t:pq){ G g=kpq(t[0],t[1]); Res r=trvg(g,rng); printf("K_{%d,%d}: %s (tries %ld)\n",t[0],t[1],r.ok?"TRVG":"not TRVG",r.tries); }
    return 0;
  }
  if(mode=="dn"){ // complement of the a-th power of the n-cycle: adjacent iff cyclic distance > a
    int a=atoi(argv[2]), n=atoi(argv[3]); G g; g.n=n; memset(g.a,0,sizeof g.a); int m=0;
    for(int i=0;i<n;i++) for(int j=i+1;j<n;j++){ int d=min(j-i,n-(j-i)); if(d>a){ g.a[i]|=1<<j; g.a[j]|=1<<i; m++; } }
    Res r=trvg(g,rng); printf("D_%d^%d: %d edges, %s (colourings tried %ld)\n",n,a,m,r.ok?"TRVG":"not TRVG",r.tries); return 0; }
  // ----- enumeration of connected graphs by number of edges -----
  const int E=argc>2?atoi(argv[2]):14; vector<vector<G>> L(E+1); 
  { G g; g.n=2; memset(g.a,0,sizeof g.a); g.a[0]=2; g.a[1]=1; L[1].push_back(g); }
  for(int e=1;e<=E;e++){
    if(e<E){ unordered_set<K,KH> S;
      for(const G&g:L[e]){
        for(int u=0;u<g.n;u++) for(int v=u+1;v<g.n;v++) if(!(g.a[u]>>v&1)){ G h=g; h.a[u]|=1<<v; h.a[v]|=1<<u; if(S.insert(canon(h)).second) L[e+1].push_back(h); }
        if(g.n<16) for(int u=0;u<g.n;u++){ G h=g; h.n=g.n+1; h.a[g.n]=1<<u; h.a[u]|=1<<g.n; if(S.insert(canon(h)).second) L[e+1].push_back(h); }
      } }
    long cores=0; for(const G&g:L[e]){ bool d=true; for(int v=0;v<g.n;v++) if(pc(g.a[v])<2) d=false; cores+=d; }
    printf("edges %d: connected graphs %zu, of them minimum degree >=2: %ld\n",e,L[e].size(),cores); fflush(stdout);
  }
  if(mode=="all"){
    long total=0,maxt=0; auto t0=chrono::steady_clock::now();
    for(int e=1;e<=E;e++){ long fails=0,mt=0; for(const G&g:L[e]){ Res r=trvg(g,rng); total++; mt=max(mt,r.tries); if(!r.ok){fails++; { printf("NOT TRVG: n=%d e=%d degrees:",g.n,e); vector<int> dg; for(int v=0;v<g.n;v++) dg.push_back(pc(g.a[v])); sort(dg.rbegin(),dg.rend()); for(int d:dg) printf(" %d",d); printf("  edges:"); for(int i=0;i<g.n;i++) for(int j=i+1;j<g.n;j++) if(g.a[i]>>j&1) printf(" %d-%d",i,j); printf("\n"); }} }
      printf("edges %d: tested %zu, not TRVG %ld, max tries %ld\n",e,L[e].size(),fails,mt); fflush(stdout); }
    printf("total tested %ld, seconds %.0f\n",total,chrono::duration<double>(chrono::steady_clock::now()-t0).count());
  } else if(mode=="ineq"){
    // inequality (1): every TRVG has m <= 2n-2+t.  Checked on every graph found above (all are TRVGs), tight cases counted.
    long viol=0,tight=0,tot=0;
    for(int e=1;e<=E;e++) for(const G&g:L[e]){ long t=0; for(int i=0;i<g.n;i++) for(int j=i+1;j<g.n;j++) if(g.a[i]>>j&1) t+=pc(g.a[i]&g.a[j]&~((2<<j)-1)); // k>j
        tot++; if(e>2L*g.n-2+t) viol++; if(e==2L*g.n-2+t) tight++; }
    printf("inequality m<=2n-2+t: graphs %ld, violations %ld, tight %ld\n",tot,viol,tight);
  } else if(mode=="reduce"){
    // cores with a marked set S of size min(14-m, n): one pendant leaf at each marked vertex (heredity covers smaller sets)
    long cases=0,fails=0;
    for(int m=3;m<=E;m++){ long cm=0;
      for(const G&c:L[m]){ bool d=true; for(int v=0;v<c.n;v++) if(pc(c.a[v])<2) d=false; if(!d) continue; cm++;
        int k=min(E-m,c.n);
        for(unsigned S=0;S<(1u<<c.n);S++) if(pc(S)==k){ G h=c; for(int v=0;v<c.n;v++) if(S>>v&1){ h.a[h.n]=1<<v; h.a[v]|=1<<h.n; h.n++; }
          Res r=trvg(h,rng); cases++; if(!r.ok){fails++; printf("FAIL core m=%d\n",m);} } }
      printf("cores with %d edges: %ld, cases so far %ld, failures %ld\n",m,cm,cases,fails); fflush(stdout); }
  }
}
