// all connected graphs on k+1 vertices from connected graphs on k vertices (every connected graph has a non-cut vertex)
#include <cstdio>
#include <vector>
#include <algorithm>
#include <unordered_set>
using namespace std;
typedef unsigned long long u64;
u64 canon(int n,const vector<unsigned>&g){
  vector<u64> c(n),d(n); for(int v=0;v<n;v++)c[v]=__builtin_popcount(g[v]);
  for(int r=0;r<3;r++){for(int v=0;v<n;v++){u64 h=0,x=0;for(int u=0;u<n;u++)if(g[v]>>u&1){u64 z=(c[u]+0x9e3779b97f4a7c15ULL)*0xbf58476d1ce4e5b9ULL;z^=z>>31;h+=z;}
      x=(c[v]*1000003ULL)^h; x*=0x94d049bb133111ebULL; d[v]=x^(x>>29);} c=d;}
  vector<int> p(n); for(int i=0;i<n;i++)p[i]=i;
  sort(p.begin(),p.end(),[&](int a,int b){return c[a]<c[b];});
  u64 best=~0ULL;
  // permute inside colour cells
  vector<pair<int,int>> cells; for(int i=0;i<n;){int j=i;while(j<n&&c[p[j]]==c[p[i]])j++;cells.push_back({i,j});sort(p.begin()+i,p.begin()+j);i=j;}
  while(true){
    u64 code=0;int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++) if(g[p[i]]>>p[j]&1) code|=1ULL<<b;
    if(code<best)best=code;
    int k=cells.size()-1; for(;k>=0;k--){ if(next_permutation(p.begin()+cells[k].first,p.begin()+cells[k].second))break; }
    if(k<0)break;
  }
  return best;
}
int main(){
  int n; unordered_set<u64> seen;
  while(scanf("%d",&n)==1){
    vector<unsigned> g(n);for(auto&x:g)scanf("%u",&x);
    for(unsigned S=1;S<(1u<<n);S++){
      vector<unsigned> h=g; h.push_back(S); for(int v=0;v<n;v++)if(S>>v&1)h[v]|=1u<<n;
      u64 k=canon(n+1,h); if(seen.insert(k).second){printf("%d",n+1);for(auto x:h)printf(" %u",x);printf("\n");}
    }
  }
}
