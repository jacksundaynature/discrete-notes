// Independent check of the reduction "cover graph  <=>  st-orientation without transitive arcs" for connected graphs G0.
// H(G0): add s,t; for every v of G0 add p_v (adjacent to s and v) and q_v (adjacent to v and t).
// Variants (controls): omitp = join v to s directly, omitq = join v to t directly.
// Usage: chk201 nmax [variant]   variant: 0 = H, 1 = omit p, 2 = omit q
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <algorithm>
#include <set>
#include <queue>
using namespace std;
typedef uint64_t u64;
struct Prob { int n; vector<pair<int,int>> E; int s, t; bool st; };   // st: demand s unique source, t unique sink
struct Solver {
  const Prob& P; int m; vector<int> ord; vector<signed char> dir; vector<vector<int>> inc; u64 nodes=0;
  explicit Solver(const Prob& p):P(p){
    m=P.E.size(); inc.assign(P.n,{});
    for(int i=0;i<m;i++){ inc[P.E[i].first].push_back(i); inc[P.E[i].second].push_back(i); }
    // order edges by BFS from s (or vertex 0)
    vector<int> dist(P.n,-1); queue<int> q; int r=P.st?P.s:0; dist[r]=0; q.push(r);
    vector<vector<int>> adj(P.n); for(auto&e:P.E){adj[e.first].push_back(e.second);adj[e.second].push_back(e.first);}
    while(!q.empty()){int u=q.front();q.pop(); for(int w:adj[u]) if(dist[w]<0){dist[w]=dist[u]+1;q.push(w);} }
    ord.resize(m); for(int i=0;i<m;i++) ord[i]=i;
    sort(ord.begin(),ord.end(),[&](int a,int b){ int da=min(dist[P.E[a].first],dist[P.E[a].second]), db=min(dist[P.E[b].first],dist[P.E[b].second]); return da!=db?da<db:a<b; });
    if(!P.st) for(int i=0;i<m;i++) ord[i]=i;   // keep the given edge order (original graph first)
    dir.assign(m,-1);
  }
  // state check: acyclic, no transitive arc among assigned arcs, vertex conditions for fully assigned vertices
  bool ok() {
    int n=P.n; typedef unsigned __int128 M; M out[128], reach[128]; for(int v=0;v<n;v++) out[v]=0; if(n>128){puts("too many vertices"); exit(1);}
    for(int i=0;i<m;i++) if(dir[i]>=0){ int a=P.E[i].first,b=P.E[i].second; if(dir[i]) swap(a,b); out[a]|=(M)1<<b; }
    for(int v=0;v<n;v++) reach[v]=out[v];
    for(int k=0;k<n;k++) for(int v=0;v<n;v++) if((reach[v]>>k)&1) reach[v]|=reach[k];
    for(int v=0;v<n;v++) if((reach[v]>>v)&1) return false;                      // directed cycle
    for(int v=0;v<n;v++) for(int w=0;w<n;w++) if((out[v]>>w)&1){  // arc v->w transitive?
      for(int y=0;y<n;y++) if(y!=w && ((out[v]>>y)&1) && ((reach[y]>>w)&1)) return false; }
    if(P.st){
      for(int v=0;v<n;v++){ int in=0,ou=0,un=0;
        for(int e:inc[v]){ if(dir[e]<0){un++;continue;} int a=P.E[e].first; bool tail = (dir[e]==0)? (a==v) : (P.E[e].second==v); if(tail) ou++; else in++; }
        if(v==P.s){ if(in) return false; }
        else if(v==P.t){ if(ou) return false; }
        else { if(!un && (!in||!ou)) return false; }
        if(v==P.s||v==P.t) continue; }
    }
    return true;
  }
  // look-ahead: an unassigned edge for which one direction is impossible is forced; both impossible = conflict
  bool rec(int){
    nodes++;
    vector<int> trail;
    bool conflict=false;
    for(bool ch=true;ch&&!conflict;){ ch=false;
      for(int i=0;i<m&&!conflict;i++){ int e=ord[i]; if(dir[e]>=0) continue;
        bool okd[2]; for(int d=0;d<2;d++){ dir[e]=d; okd[d]=ok(); }
        if(!okd[0]&&!okd[1]){ dir[e]=-1; conflict=true; break; }
        if(okd[0]&&okd[1]){ dir[e]=-1; continue; }
        dir[e]=okd[0]?0:1; trail.push_back(e); ch=true; }
    }
    if(!conflict){
      int pick=-1; for(int i=0;i<m;i++) if(dir[ord[i]]<0){pick=ord[i];break;}
      if(pick<0) return true;
      for(int d=0;d<2;d++){ dir[pick]=d; if(ok()&&rec(0)) return true; }
      dir[pick]=-1;
    }
    for(int e:trail) dir[e]=-1;
    return false;
  }
  bool solve(){ return rec(0); }
};
static bool connectedG(int n,const vector<int>&adj){ int seen=1; for(bool ch=true;ch;){ ch=false; for(int v=0;v<n;v++) if(seen>>v&1){ int nw=adj[v]&~seen; if(nw){seen|=nw;ch=true;} } } return seen==(1<<n)-1; }
static vector<int> canonAdj(int n,const vector<int>&adj){
  vector<int> perm(n); for(int i=0;i<n;i++) perm[i]=i; vector<int> best; 
  // restrict to permutations sorted by degree (degree class order) for speed: still exact canonical since degree sequence is invariant
  vector<int> deg(n); for(int v=0;v<n;v++) deg[v]=__builtin_popcount(adj[v]);
  vector<int> idx(n); for(int i=0;i<n;i++) idx[i]=i; 
  sort(idx.begin(),idx.end(),[&](int a,int b){return deg[a]<deg[b];});
  // perm maps new position -> old vertex; positions are grouped by degree; permute within groups
  vector<int> p=idx; vector<pair<int,int>> groups; for(int i=0;i<n;){ int j=i; while(j<n&&deg[idx[j]]==deg[idx[i]]) j++; groups.push_back({i,j}); i=j; }
  for(auto&g:groups) sort(p.begin()+g.first,p.begin()+g.second);
  for(;;){
    vector<int> pos(n); for(int i=0;i<n;i++) pos[p[i]]=i; vector<int> na(n,0);
    for(int v=0;v<n;v++) for(int w=0;w<n;w++) if(adj[v]>>w&1) na[pos[v]]|=1<<pos[w];
    if(best.empty()||na<best) best=na;
    int gi=(int)groups.size()-1; bool adv=false;
    for(;gi>=0;gi--){ auto&g=groups[gi]; if(next_permutation(p.begin()+g.first,p.begin()+g.second)){adv=true;break;} }
    if(!adv) break;
  }
  return best;
}
int main(int argc,char**argv){
  int nmax=atoi(argv[1]); int var=argc>2?atoi(argv[2]):0;
  vector<vector<int>> cur={{0}}; // n=1
  long total=0, mism=0; int maxdiam=0, mindiam=99;
  for(int n=1;n<=nmax;n++){
    if(n>1){
      set<vector<int>> seen; vector<vector<int>> nxt;
      for(auto&g:cur) for(int S=1;S<(1<<(n-1));S++){
        vector<int> a=g; a.push_back(S); for(int v=0;v<n-1;v++) if(S>>v&1) a[v]|=1<<(n-1);
        if(!connectedG(n,a)) continue; auto c=canonAdj(n,a); if(seen.insert(c).second) nxt.push_back(c); }
      cur=nxt;
    }
    long cnt=0,yes=0,mm=0,trif=0,trinc=0; int dmax=0,dmin=99;
    for(auto&adj:cur){
      Prob G0; G0.n=n; G0.s=G0.t=-1; G0.st=false; for(int v=0;v<n;v++) for(int w=v+1;w<n;w++) if(adj[v]>>w&1) G0.E.push_back({v,w});
      bool cover=Solver(G0).solve();
      bool tf=true; for(int a=0;a<n&&tf;a++) for(int b=a+1;b<n&&tf;b++) if(adj[a]>>b&1) if(adj[a]&adj[b]) tf=false;
      trif+=tf; if(tf&&!cover) trinc++; if(!tf&&cover) {puts("BUG: cover graph with triangle"); }
      // build H
      if(var>=3){ // stage-1 gadget for diameter 3: cover <=> cover
        Prob S; S.st=false; S.s=S.t=-1; S.E=G0.E; int nv=n; vector<int> as,bs;
        for(int u=0;u<n;u++) for(int w=0;w<n;w++){ if(u==w && var!=4) continue;
          int a=nv++, b=nv++; as.push_back(a); bs.push_back(b); S.E.push_back({u,a}); S.E.push_back({w,b}); if(var!=6) S.E.push_back({a,b}); }
        if(!as.empty()){ int yA=nv++, yB=nv++; for(int a:as) S.E.push_back({yA,a}); if(var!=5) for(int b:bs) S.E.push_back({yB,b}); }
        S.n=nv; bool sc=Solver(S).solve();
        vector<vector<int>> ad(nv); for(auto&e:S.E){ad[e.first].push_back(e.second);ad[e.second].push_back(e.first);}
        int diam=0; for(int r=0;r<nv;r++){ vector<int> d(nv,-1); queue<int> q; d[r]=0;q.push(r); while(!q.empty()){int x=q.front();q.pop(); for(int w:ad[x]) if(d[w]<0){d[w]=d[x]+1;q.push(w);} } for(int v=0;v<nv;v++){ if(d[v]<0) diam=999; diam=max(diam,d[v]); } }
        cnt++; yes+=cover; if(cover!=sc) mm++; dmax=max(dmax,diam); dmin=min(dmin,diam); continue; }
      Prob H; H.st=true; H.s=n; H.t=n+1; int nv=n+2; H.E=G0.E;
      for(int v=0;v<n;v++){
        if(var==1) H.E.push_back({H.s,v}); else { int p=nv++; H.E.push_back({H.s,p}); H.E.push_back({p,v}); }
        if(var==2) H.E.push_back({v,H.t}); else { int q=nv++; H.E.push_back({v,q}); H.E.push_back({q,H.t}); }
      }
      H.n=nv;
      bool hor=Solver(H).solve();
      // diameter of H
      vector<vector<int>> ad(nv); for(auto&e:H.E){ad[e.first].push_back(e.second);ad[e.second].push_back(e.first);}
      int diam=0; for(int r=0;r<nv;r++){ vector<int> d(nv,-1); queue<int> q; d[r]=0;q.push(r); while(!q.empty()){int u=q.front();q.pop(); for(int w:ad[u]) if(d[w]<0){d[w]=d[u]+1;q.push(w);} } for(int v=0;v<nv;v++){ if(d[v]<0) diam=999; diam=max(diam,d[v]); } }
      cnt++; yes+=cover; if(cover!=hor) mm++; dmax=max(dmax,diam); dmin=min(dmin,diam);
    }
    printf("n=%d connected graphs %ld  triangle-free %ld  triangle-free non-cover %ld  cover graphs %ld  mismatches %ld  diam(H) in [%d,%d]\n",n,cnt,trif,trinc,yes,mm,dmin,dmax); fflush(stdout);
    total+=cnt; mism+=mm; maxdiam=max(maxdiam,dmax); mindiam=min(mindiam,dmin);
  }
  printf("variant %d: total %ld mismatches %ld diam range [%d,%d]\n",var,total,mism,mindiam,maxdiam);
}
