// usage: bal16  -- triples of balanced (8,8) rooted binary trees with equal summed decks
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
// n=16: all signed multisets of at most 3 balanced (8,8) trees vs at most 3 -- equal decks?
int main(){
  build(16); vector<int> bal; for(int t=0;t<(int)tr[16].size();t++) if(tr[16][t].b==8) bal.push_back(t);
  int N=bal.size(); map<vector<int>,int> seen; long long cnt=0,dup=0;
  for(int i=0;i<N;i++) for(int j=i;j<N;j++) for(int k=j;k<N;k++){ vector<int> d; for(int t:{bal[i],bal[j],bal[k]}) d.insert(d.end(),deck[16][t].begin(),deck[16][t].end()); sort(d.begin(),d.end()); cnt++; if(!seen.emplace(d,1).second) dup++; }
  printf("balanced trees=%d triples=%lld equal_decks=%lld\n",N,cnt,dup);
}
