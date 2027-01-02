// Exhaustive check from the definitions.
//   exhaustive graphs n Smax : all 2^(n(n-1)/2) snapshots on n vertices
//   exhaustive paths  n Smax : snapshots that are a single u-v path with n vertices or fewer
// A state is the vector of hop counts (fewest edges of a strict journey from u), up to permutation of the
// vertices other than u and v; the value n stands for "not reached". For every S the program computes the set
// of all pairs (state, total cost) that S snapshots can produce, where the cost of a snapshot is
//   variant A: the distance of u and v (paths mode: the length of the path),
//   variant B: the diameter of the snapshot, only connected snapshots allowed (graphs mode).
// It then compares the largest possible hop count of v with the formulas of Theorems 2 and 3.
#include <bits/stdc++.h>
using namespace std;
typedef vector<int> V; typedef bitset<512> B;
int n,Smax; 
struct Sys{ map<V,int> id; vector<V> st; vector<vector<pair<int,int>>> tr; };
int norm(Sys&s,V h){ sort(h.begin()+1,h.end()); auto it=s.id.find(h); if(it!=s.id.end()) return it->second;
  int i=s.st.size(); s.id[h]=i; s.st.push_back(h); return i; }   // h[0]=v, h[1..]=others
long fl(long a,long b){ long q=a/b; if(a%b&&((a<0)!=(b<0))) q--; return q; }
long bad=0;
void compare(const char*name,vector<vector<pair<int,int>>>&tr,Sys&s,int start){
  // average version
  long cases=0;
  { vector<B> cur(s.st.size()); cur[start][0]=1;
    for(int S=1;S<=Smax;S++){ vector<B> nx(s.st.size());
      for(size_t i=0;i<tr.size();i++) if(cur[i].any()) for(auto&p:tr[i]) nx[p.second]|=cur[i]<<p.first;
      cur=nx; if(S<n-1) { bool unreached=false; for(size_t i=0;i<cur.size();i++) if(cur[i].any()&&s.st[i][0]==n) unreached=true; if(!unreached){bad++;puts("  reached too early");} continue; }
      for(int D=2*S;D<=S*(n-1);D++){ int mx=0; for(size_t i=0;i<cur.size();i++) if(cur[i][D]) mx=max(mx,s.st[i][0]);
        long f=min<long>(n-1,fl(D-2*S,S-n+2)+2); cases++; if(mx!=f){ if(bad++<5) printf("  MISMATCH %s n=%d S=%d D=%d found %d formula %ld\n",name,n,S,D,mx,f);} } } }
  printf("n=%d variant %s: Theorem 2 agrees in %ld cases (S,D), S<=%d\n",n,name,cases,Smax); cases=0;
  for(int ex=0;ex<2;ex++) for(int k=2;k<=n-1;k++){ vector<char> cur(s.st.size(),0); cur[start]=1;
    for(int S=1;S<=Smax;S++){ vector<char> nx(s.st.size(),0);
      for(size_t i=0;i<tr.size();i++) if(cur[i]) for(auto&p:tr[i]) if(ex?p.first==k:p.first<=k) nx[p.second]=1;
      cur=nx; if(S<n-1) continue; int mx=0; for(size_t i=0;i<cur.size();i++) if(cur[i]) mx=max(mx,s.st[i][0]);
      long f=min<long>(n-1,(long)(k-2)*(S-k+1)/(S-n+2)+2); cases++; if(mx!=f){ if(bad++<5) printf("  MISMATCH %s n=%d S=%d k=%d found %d formula %ld\n",name,n,S,k,mx,f);} } }
  printf("n=%d variant %s: Theorem 3 agrees in %ld cases (k,S, cost <=k or =k)\n",n,name,cases);
}
int main(int c,char**a){ string mode=a[1]; n=atoi(a[2]); Smax=atoi(a[3]); Sys s; V h0(n-1,n); int start=norm(s,h0);
  vector<vector<pair<int,int>>> A,Bt;
  if(mode=="graphs"){ // vertex 0=u, 1=v
    vector<pair<int,int>> E; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)E.push_back({i,j});
    long G=1L<<E.size(); vector<vector<int>> adj(G,vector<int>(n,0)); vector<int> duv(G),diam(G);
    for(long g=0;g<G;g++){ auto&x=adj[g]; for(size_t e=0;e<E.size();e++) if(g>>e&1){x[E[e].first]|=1<<E[e].second;x[E[e].second]|=1<<E[e].first;}
      int dm=0; duv[g]=-1; bool con=true; for(int r=0;r<n;r++){ int seen=1<<r,fr=seen,d=0; if(r==0&&false)continue; while(true){ int nf=0; for(int i=0;i<n;i++) if(fr>>i&1) nf|=x[i]; nf&=~seen; if(!nf)break; d++; seen|=nf; fr=nf; if(r==0&&(nf>>1&1)) duv[g]=d; } if(seen!=(1<<n)-1)con=false; dm=max(dm,d);} diam[g]=con?dm:-1; }
    for(size_t i=0;i<s.st.size();i++){ V h=s.st[i]; set<pair<int,int>> ta,tb; vector<int> H(n); H[0]=0; for(int j=1;j<n;j++)H[j]=h[j-1];
      for(long g=0;g<G;g++) if(duv[g]>0){ V r(n-1); for(int w=1;w<n;w++){ int b=H[w]; for(int x=0;x<n;x++) if(adj[g][w]>>x&1) b=min(b,H[x]+1); r[w-1]=b; }
        int q=norm(s,r); ta.insert({duv[g],q}); if(diam[g]>0) tb.insert({diam[g],q}); }
      A.push_back({ta.begin(),ta.end()}); Bt.push_back({tb.begin(),tb.end()}); }
    printf("n=%d: %ld snapshots, %zu states\n",n,G,s.st.size());
    compare("A",A,s,start); // cost = distance; snapshots with cost 1 (edge uv) give a journey of one edge
    compare("B",Bt,s,start);
  } else {
    for(size_t i=0;i<s.st.size();i++){ V h=s.st[i]; set<pair<int,int>> ta; map<int,int> cnt; for(int j=1;j<n-1;j++)cnt[h[j]]++; V seq;
      function<void()> rec=[&](){ // close the path with v
        { V p; p.push_back(0); for(int x:seq)p.push_back(x); p.push_back(h[0]); V q=p; for(size_t t=1;t<p.size();t++){ q[t]=min(q[t],p[t-1]+1); if(t+1<p.size()) q[t]=min(q[t],p[t+1]+1);} 
          V r; r.push_back(q.back()); for(size_t t=1;t+1<q.size();t++) r.push_back(q[t]); for(auto&e:cnt) for(int z=0;z<e.second;z++) r.push_back(e.first); ta.insert({(int)p.size()-1,norm(s,r)}); }
        vector<int> ks; for(auto&e:cnt) if(e.second) ks.push_back(e.first);
        for(int x:ks){ cnt[x]--; seq.push_back(x); rec(); seq.pop_back(); cnt[x]++; } };
      rec(); A.push_back({ta.begin(),ta.end()}); }
    printf("n=%d: paths only, %zu states\n",n,s.st.size()); compare("A",A,s,start);
  }
  puts(bad?"FAILED":"all cases agree"); return bad!=0; }
