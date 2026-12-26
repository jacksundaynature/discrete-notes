// chi and Gamma for small graphs: every greedy coloring is a sequence of maximal classes, and an optimal coloring can be taken greedy
#include <cstdio>
#include <vector>
#include <set>
#include <map>
#include <unordered_map>
#include <string>
#include <functional>
#include <numeric>
#include <algorithm>
using namespace std; typedef unsigned U;
struct Gr{int n;vector<vector<int>>d;vector<vector<U>>ball;};
Gr mk(int n,const vector<U>&adj){Gr g;g.n=n;g.d.assign(n,vector<int>(n,99));for(int s=0;s<n;s++){g.d[s][s]=0;vector<int>q{s};for(size_t i=0;i<q.size();i++)for(int v=0;v<n;v++)if(adj[q[i]]>>v&1&&g.d[s][v]==99){g.d[s][v]=g.d[s][q[i]]+1;q.push_back(v);}}
 g.ball.assign(n+2,vector<U>(n,0));for(int k=0;k<=n+1;k++)for(int s=0;s<n;s++)for(int v=0;v<n;v++)if(g.d[s][v]<=k)g.ball[k][s]|=1u<<v;return g;}
// all maximal subsets with pairwise distances > k (Bron and Kerbosch), calls f(X)
template<class F> void maxpack(const Gr&g,int k,U P,U X,U ex,F f){ if(!P){ if(!ex)f(X);return;} // Bron-Kerbosch on compatibility
 // pivot
 int best=-1;U bp=0;for(U t=P|ex;t;t&=t-1){int u=__builtin_ctz(t);U c=P&~g.ball[k][u];int z=__builtin_popcount(c);if(z>best){best=z;bp=c;}}
 for(U t=P&~bp;t;t&=t-1){int v=__builtin_ctz(t);U nb=~g.ball[k][v];maxpack(g,k,P&nb,X|1u<<v,ex&nb,f);P&=~(1u<<v);ex|=1u<<v;}}
struct Sol{const Gr&g;unordered_map<U,int>mx[34],mn[34];
 int go(U R,int k,bool big){if(!R)return k-1;auto&m=(big?mx:mn)[k];auto it=m.find(R);if(it!=m.end())return it->second;int r=big?0:99;
  maxpack(g,k,R,0,0,[&](U X){int z=go(R&~X,k+1,big);r=big?max(r,z):min(r,z);});return m[R]=r;}};
int main(int c,char**a){int n=atoi(a[1]);bool own=c>2;
 // graphs n     : G = corona of H for all connected graphs H with n vertices (up to isomorphism)
 // graphs n own : all connected graphs G with n vertices
 // exit status 1 if a corona has equality and H is not complete, or a complete H has no equality,
 // or if all greedy colorings of H with colors 2, 3, ... have the same largest color and the diameter of H is larger than 3
 int E=n*(n-1)/2,bad=0;long cnt=0;vector<pair<int,int>>e;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)e.push_back({i,j});map<string,int>st;vector<int>p(n);
 for(U m=0;m<(1u<<E);m++){vector<U>adj(n,0);for(int i=0;i<E;i++)if(m>>i&1){adj[e[i].first]|=1u<<e[i].second;adj[e[i].second]|=1u<<e[i].first;}
  vector<int>deg(n);bool ok=true;for(int i=0;i<n;i++){deg[i]=__builtin_popcount(adj[i]);if(i&&deg[i-1]<deg[i])ok=false;}if(!ok)continue;
  U r=1;for(int t=0;t<n;t++)for(int v=0;v<n;v++)if(r>>v&1)r|=adj[v];if(r!=(1u<<n)-1)continue;
  // keep m only if no permutation that preserves the degrees gives a smaller code
  iota(p.begin(),p.end(),0);bool smaller=false;
  function<void(int)>rec=[&](int i){if(smaller)return;if(i==n){U q=0;for(int k=0;k<E;k++)if(adj[p[e[k].first]]>>p[e[k].second]&1)q|=1u<<k;if(q<m)smaller=true;return;}
   for(int j=i;j<n;j++)if(deg[p[j]]==deg[i]){swap(p[i],p[j]);rec(i+1);swap(p[i],p[j]);}};
  rec(0);if(smaller)continue;cnt++;
  vector<U>G=adj;int N=n;if(!own){N=2*n;G.resize(N);for(int i=0;i<n;i++){G[i]|=1u<<(n+i);G[n+i]=1u<<i;}}
  Gr g=mk(N,G);Sol s{g};U full=(1u<<N)-1;int lo=s.go(full,1,false),hi=s.go(full,1,true);bool comp=__builtin_popcount(m)==E;
  if(!own){st["Gamma - chi = "+to_string(hi-lo)]++;if((lo==hi)!=comp)bad++;
   Gr h=mk(n,adj);Sol z{h};U all=(1u<<n)-1;if(z.go(all,2,false)==z.go(all,2,true)){int di=0;for(auto&r:h.d)for(int x:r)di=max(di,x);st["H alone with colors 2, 3, ...: one value, diameter "+to_string(di)]++;if(di>3)bad++;}}
  else{int mi=99,ma=0,di=0;for(auto&r:g.d)for(int x:r)di=max(di,x);maxpack(g,1,full,0,0,[&](U X){int z=__builtin_popcount(X);mi=min(mi,z);ma=max(ma,z);});
   bool wc=mi==ma;st[string(wc?"well-covered":"not well-covered")+", diameter "+to_string(di)+(lo==hi?", equal":", not equal")]++;
   if(n<=6&&((wc&&lo!=hi)||(!wc&&lo==hi))){printf("  %s, chi %d, Gamma %d, edges",wc?"well-covered, not equal":"not well-covered, equal",lo,hi);for(int k=0;k<E;k++)if(m>>k&1)printf(" %d%d",e[k].first,e[k].second);puts("");}}}
 printf("n = %d, %s: %ld connected graphs\n",n,own?"the graphs themselves":"coronas",cnt);for(auto&x:st)printf("  %s: %d\n",x.first.c_str(),x.second);return bad>0;}
