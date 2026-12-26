// m=3 bucket collisions for unlabelled rooted binary trees, (n-1)-buckets.
// usage: m3 n  -- all multisets {T1,T2,T3} of n-leaf trees with equal summed decks
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <random>
#include <string>
#include <utility>
#include <vector>
using namespace std;
typedef uint64_t u64;
struct T { int a, x, b, y; };                       // children: (size,id) with (a,x) >= (b,y)
static vector<vector<T>> tr(32);
static vector<map<pair<pair<int,int>,pair<int,int>>,int>> idx(32);
static vector<vector<vector<int>>> deck(32);        // deck[n][t] = sorted card ids (n entries)
static int mk(int a,int x,int b,int y){ if(make_pair(a,x)<make_pair(b,y)){swap(a,b);swap(x,y);} return idx[a+b].at({{a,x},{b,y}}); }
static string nwk(int n,int t){ if(n==1) return "."; const T&u=tr[n][t]; return "("+nwk(u.a,u.x)+nwk(u.b,u.y)+")"; }
static void build(int N){
  tr[1].push_back({0,0,0,0}); deck[1].push_back({});
  for(int n=2;n<=N;n++){
    for(int b=1;2*b<=n;b++){ int a=n-b;
      for(int x=0;x<(int)tr[a].size();x++) for(int y=0;y<(int)tr[b].size();y++){
        if(a==b && x<y) continue;
        idx[n][{{a,x},{b,y}}]=tr[n].size(); tr[n].push_back({a,x,b,y}); } }
    for(const T&u:tr[n]){ vector<int> d;
      if(u.a==1) d.push_back(u.y); else for(int c:deck[u.a][u.x]) d.push_back(mk(u.a-1,c,u.b,u.y));
      if(u.b==1) d.push_back(u.x); else for(int c:deck[u.b][u.y]) d.push_back(mk(u.a,u.x,u.b-1,c));
      sort(d.begin(),d.end()); deck[n].push_back(d); }
  }
}
int main(int argc,char**argv){
  int n=atoi(argv[1]); build(n);
  int N=tr[n].size(); mt19937_64 rng(12345); vector<u64> w(tr[n-1].size()); for(auto&v:w) v=rng();
  vector<pair<u64,int>> h(N); for(int t=0;t<N;t++){ u64 s=0; for(int c:deck[n][t]) s+=w[c]; h[t]={s,t}; }
  sort(h.begin(),h.end()); vector<u64> H(N); for(int i=0;i<N;i++) H[i]=h[i].first;
  int dupdeck=0; for(int i=1;i<N;i++) if(H[i]==H[i-1]) dupdeck++;
  double total=(double)N*(N+1)*(N+2)/6; int P=1; while(total/P>6e7) P*=2;
  int sh=__builtin_ctz(P);
  fprintf(stderr,"n=%d trees=%d triples=%.3g passes=%d equal-single-decks=%d\n",n,N,total,P,dupdeck);
  long long repeated=0, prim=0, shared=0, falsehit=0; int shown=0;
  vector<u64> S; S.reserve((size_t)(total/P*1.1)+1000);
  // visit(f): all i<=j<=k with H[i]+H[j]+H[k] (mod 2^64) in [lo,lo+len]
  for(int p=0;p<P;p++){
    u64 lo = P==1?0:((u64)p)<<(64-sh); u64 len = P==1?~(u64)0:(((u64)1)<<(64-sh))-1;
    auto visit=[&](auto f){
      for(int i=0;i<N;i++) for(int j=i;j<N;j++){
        u64 base=H[i]+H[j]; u64 a=lo-base, b=a+len;
        auto run=[&](u64 from,u64 to){ auto it=lower_bound(H.begin()+j,H.end(),from);
          for(int k=it-H.begin();k<N && H[k]<=to;k++) f(base+H[k],i,j,k); };
        if(a<=b) run(a,b); else { run(a,~(u64)0); run(0,b); }
      } };
    S.clear(); visit([&](u64 s,int,int,int){ S.push_back(s); });
    sort(S.begin(),S.end());
    vector<u64> D; for(size_t q=1;q<S.size();q++) if(S[q]==S[q-1] && (D.empty()||D.back()!=S[q])) D.push_back(S[q]);
    if(D.empty()) continue;
    map<u64,vector<vector<int>>> G;
    visit([&](u64 s,int i,int j,int k){ if(binary_search(D.begin(),D.end(),s)){ vector<int> t={h[i].second,h[j].second,h[k].second}; sort(t.begin(),t.end()); G[s].push_back(t);} });
    for(auto&kv:G){
      auto&v=kv.second; repeated++;
      auto sumdeck=[&](const vector<int>&t){ vector<int> d; for(int x:t) d.insert(d.end(),deck[n][x].begin(),deck[n][x].end()); sort(d.begin(),d.end()); return d; };
      vector<vector<int>> SD; for(auto&t:v) SD.push_back(sumdeck(t));
      for(size_t q=0;q<v.size();q++) for(size_t r=q+1;r<v.size();r++){
        if(SD[q]!=SD[r]){ falsehit++; continue; }
        vector<int> c; set_intersection(v[q].begin(),v[q].end(),v[r].begin(),v[r].end(),back_inserter(c));
        if(c.empty()){ prim++; if(shown<12){ shown++; printf("PRIM"); for(int x:v[q]) printf(" %s",nwk(n,x).c_str()); printf("  =  "); for(int x:v[r]) printf(" %s",nwk(n,x).c_str()); printf("\n"); } }
        else shared++; }
    }
  }
  printf("n=%d trees=%d repeated_hash_values=%lld disjoint_pairs=%lld pairs_sharing_a_tree=%lld hash_only=%lld\n",n,N,repeated,prim,shared,falsehit);
}
