// usage: g1 n0 n1  -- max number of common cards of two distinct unlabelled rooted binary trees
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
// max number of common cards (with multiplicity) of two distinct n-leaf trees
int main(int argc,char**argv){
  int N0=atoi(argv[1]), N1=atoi(argv[2]); build(N1);
  for(int n=N0;n<=N1;n++){
    int N=tr[n].size(); vector<vector<pair<int,int>>> inv(tr[n-1].size()), mine(N);
    for(int t=0;t<N;t++){ const auto&d=deck[n][t]; for(size_t i=0;i<d.size();){ size_t j=i; while(j<d.size()&&d[j]==d[i]) j++; mine[t].push_back({d[i],(int)(j-i)}); inv[d[i]].push_back({t,(int)(j-i)}); i=j; } }
    vector<int> acc(N,0), touched; int best=0; long long pairs_at_best=0;
    for(int t=0;t<N;t++){ for(auto&c:mine[t]) for(auto&e:inv[c.first]){ if(e.first<=t) continue; if(!acc[e.first]) touched.push_back(e.first); acc[e.first]+=min(c.second,e.second); }
      for(int u:touched){ if(acc[u]>best){best=acc[u];pairs_at_best=0;} if(acc[u]==best) pairs_at_best++; acc[u]=0; } touched.clear(); }
    printf("n=%d trees=%d max_common=%d min_l1_distance=%d pairs=%lld\n",n,N,best,2*(n-best),pairs_at_best); fflush(stdout);
  }
}
