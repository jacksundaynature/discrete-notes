// Reads a graph and answers: tip distance matrix, component diameters after deletion, unit max-flow root->h0.
// stdin: V E ; E lines "u v" ; D (deleted edge ids) ; D ids ; T tips ; T ids ; R roots ; R ids ; h0 ; flowcap ; do_diam
#include <cstdio>
#include <vector>
#include <deque>
#include <climits>
#include <algorithm>
using namespace std;
int V,E; vector<int> eu,ev; vector<vector<pair<int,int>>> adj; vector<char> del;
vector<int> bfs(int s){ vector<int> d(V,-1); deque<int> q; d[s]=0; q.push_back(s);
  while(!q.empty()){int x=q.front();q.pop_front(); for(auto [y,id]:adj[x]) if(!del[id]&&d[y]<0){d[y]=d[x]+1;q.push_back(y);} } return d; }
int main(){ scanf("%d %d",&V,&E); eu.resize(E); ev.resize(E); adj.assign(V,{});
  for(int i=0;i<E;i++){scanf("%d %d",&eu[i],&ev[i]); adj[eu[i]].push_back({ev[i],i}); adj[ev[i]].push_back({eu[i],i});}
  del.assign(E,0); int D; scanf("%d",&D); for(int i=0;i<D;i++){int x;scanf("%d",&x);del[x]=1;}
  int T; scanf("%d",&T); vector<int> tips(T); for(auto&t:tips)scanf("%d",&t);
  int R; scanf("%d",&R); vector<int> roots(R); for(auto&t:roots)scanf("%d",&t);
  int h0,cap,dodiam; scanf("%d %d %d",&h0,&cap,&dodiam);
  // tip distances
  printf("TIPS\n"); for(int i=0;i<T;i++){ auto d=bfs(tips[i]); for(int j=0;j<T;j++) printf("%d ",d[tips[j]]); printf("\n"); }
  // diameters: max finite distance over all pairs (all vertices)
  if(dodiam){ long long mx=0; for(int s=0;s<V;s++){ auto d=bfs(s); for(int x=0;x<V;x++) if(d[x]>mx) mx=d[x]; } printf("DIAM %lld\n",mx); }
  // unit-capacity max flow (undirected edges, deleted edges absent), capped at cap
  if(cap>0){ int minflow=INT_MAX;
    for(int r:roots){ // residual: for undirected unit edge, two arcs each capacity 1
      vector<int> f(E,0); // f>0 : flow eu->ev, f<0 : ev->eu
      int flow=0;
      while(flow<cap){ vector<int> par(V,-2), pe(V,-1); deque<int> q; par[r]=-1; q.push_back(r);
        while(!q.empty()&&par[h0]==-2){int x=q.front();q.pop_front();
          for(auto [y,id]:adj[x]){ if(del[id]||par[y]!=-2) continue;
            int dir = (eu[id]==x)?1:-1; // pushing x->y
            if(f[id]*dir>=1) continue; // already saturated in this direction
            par[y]=x; pe[y]=id; q.push_back(y);} }
        if(par[h0]==-2) break;
        for(int y=h0;y!=r;y=par[y]){int id=pe[y]; int x=par[y]; int dir=(eu[id]==x)?1:-1; f[id]+=dir;}
        flow++; }
      minflow=min(minflow,flow);}
    printf("MINFLOW %d\n",minflow); }
}
