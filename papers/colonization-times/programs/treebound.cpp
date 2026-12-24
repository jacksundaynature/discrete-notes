// For every connected graph G and starting vertex: the smallest mean completion time over spanning trees of G, with the
// degrees of G kept as means, compared with (n-1)H_{n-1}. All spanning trees, and breadth-first trees only.
// Violations are expected: they show that this reduction to trees fails. Usage: ./treebound 6      ./treebound 7
#include <iostream>
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <cmath>
using namespace std;
int n,N; int adjg[8],d[8],par[8]; double best,bestB; int ch[8]; int dist_[8];
double X[256];
double treeE(int r){ for(int S=N-2;S>0;S--){ if(!(S>>r&1))continue; double A=0,s=1; for(int u=0;u<n;u++)if(S>>u&1){int o=ch[u]&~S; while(o){int w=__builtin_ctz(o);o&=o-1;A+=1.0/d[u];s+=X[S|1<<w]/d[u];}} X[S]=A>0?s/A:0;} return X[1<<r]; }
void rec(int r,int v,bool bfsOnly){ if(v==n){ // cycle check
   for(int x=0;x<n;x++){int y=x,c=0;while(y!=r&&c<=n){y=par[y];c++;}if(c>n)return;}
   for(int i=0;i<n;i++)ch[i]=0; bool b=true; for(int x=0;x<n;x++)if(x!=r){ch[par[x]]|=1<<x; if(dist_[x]!=dist_[par[x]]+1)b=false;}
   X[N-1]=0; double e=treeE(r); if(e<best)best=e; if(b&&e<bestB)bestB=e; return;}
 if(v==r){rec(r,v+1,bfsOnly);return;}
 for(int u=0;u<n;u++)if(adjg[v]>>u&1&&(!bfsOnly||dist_[u]==dist_[v]-1)){par[v]=u;rec(r,v+1,bfsOnly);} }
int main(int c,char**a){ n=atoi(a[1]);N=1<<n; bool bo=c>2; vector<pair<int,int>>ed;int id[8][8];
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=ed.size();ed.push_back({i,j});} int m=ed.size();
 vector<bool>seen(1u<<m); vector<array<int,28>>P;vector<int>p(n);iota(p.begin(),p.end(),0);
 do{array<int,28>q{};for(int e=0;e<m;e++)q[e]=id[p[ed[e].first]][p[ed[e].second]];P.push_back(q);}while(next_permutation(p.begin(),p.end()));
 double star=0;for(int i=1;i<n;i++)star+=1.0/i;star*=n-1; long cl=0,v1=0,v2=0;double w1=0,w2=0;unsigned g1=0,g2=0;
 for(unsigned g=0;g<(1u<<m);g++){if(seen[g])continue;for(auto&q:P){unsigned h=0;for(unsigned x=g;x;x&=x-1)h|=1u<<q[__builtin_ctz(x)];seen[h]=true;}
  for(int i=0;i<n;i++)adjg[i]=0;for(int e=0;e<m;e++)if(g>>e&1){adjg[ed[e].first]|=1<<ed[e].second;adjg[ed[e].second]|=1<<ed[e].first;}
  int s=1,o=0;while(s!=o){o=s;for(int i=0;i<n;i++)if(s>>i&1)s|=adjg[i];}if(s!=N-1)continue;cl++;
  for(int i=0;i<n;i++)d[i]=__builtin_popcount(adjg[i]);
  bool st=__builtin_popcount(g)==n-1&&*max_element(d,d+n)==n-1;
  for(int r=0;r<n;r++){ for(int i=0;i<n;i++)dist_[i]=-1;dist_[r]=0;for(int k=0;k<n;k++)for(int x=0;x<n;x++)if(dist_[x]==k)for(int y=0;y<n;y++)if(adjg[x]>>y&1&&dist_[y]<0)dist_[y]=k+1;
   best=bestB=1e18;rec(r,0,bo); if(best>star+1e-9)v1++; if(bestB>star+1e-9)v2++;
   if(!st){ if(best/star>w1){w1=best/star;g1=g;} if(bestB/star>w2){w2=bestB/star;g2=g;} } } }
 printf("n=%d classes=%ld best-tree viol=%ld worst=%.6f | best-BFS-tree viol=%ld worst=%.6f  graphs:",n,cl,v1,w1,v2,w2);
 for(int e=0;e<m;e++)if(g1>>e&1)printf(" %d%d",ed[e].first,ed[e].second);printf(" /");for(int e=0;e<m;e++)if(g2>>e&1)printf(" %d%d",ed[e].first,ed[e].second);puts("");}
