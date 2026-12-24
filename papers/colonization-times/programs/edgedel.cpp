// Statement (II): for every (G,r) and j, the minimum over orders from r and j stages of prod A is >= j!/N^j ("product viol").
// Also: M(G,r)=max over orders from r of sum 1/A_k. For every non-tree G, is there a non-bridge e with M(G-e,r)>=M(G,r)?
// Double precision, all connected graphs up to isomorphism. Usage: ./edgedel 8
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <cmath>
using namespace std;
int n,N,m;vector<pair<int,int>>ed;int id[8][8];
struct R{array<double,8> M;bool con;array<array<double,8>,8> P;};
void solve(unsigned g,R&o,bool prod){int adj[8]={0},d[8];for(int e=0;e<m;e++)if(g>>e&1){adj[ed[e].first]|=1<<ed[e].second;adj[ed[e].second]|=1<<ed[e].first;}
 int s=1,q=0;while(s!=q){q=s;for(int i=0;i<n;i++)if(s>>i&1)s|=adj[i];}o.con=s==N-1;if(!o.con)return;for(int i=0;i<n;i++)d[i]=__builtin_popcount(adj[i]);
 static vector<double>X;static vector<array<double,8>>Y;X.assign(N,0);if(prod){Y.assign(N,{});for(auto&y:Y)y.fill(1e18);Y[N-1][0]=1;}
 for(int S=N-2;S>0;S--){double A=0;int nb=0;for(int x=0;x<n;x++)if(S>>x&1){A+=(double)__builtin_popcount(adj[x]&~S)/d[x];nb|=adj[x];}nb&=~S;double mx=0;
   for(int z=nb;z;z&=z-1){int T=S|(z&-z);mx=max(mx,X[T]);if(prod)for(int j=0;j<n;j++){Y[S][j]=min(Y[S][j],Y[T][j]);if(j)Y[S][j]=min(Y[S][j],Y[T][j-1]*A);}}X[S]=1/A+mx;}
 for(int r=0;r<n;r++){o.M[r]=X[1<<r];if(prod)for(int j=0;j<n;j++)o.P[r][j]=Y[1<<r][j];}}
int main(int c,char**av){n=atoi(av[1]);N=1<<n;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=ed.size();ed.push_back({i,j});}m=ed.size();
 vector<bool>seen(1ull<<m);vector<array<int,28>>P;vector<int>p(n);iota(p.begin(),p.end(),0);
 do{array<int,28>q{};for(int e=0;e<m;e++)q[e]=id[p[ed[e].first]][p[ed[e].second]];P.push_back(q);}while(next_permutation(p.begin(),p.end()));
 long cl=0,nt=0,f1=0,f2=0,pv=0;unsigned g1=0,g2=0;double wp=1e9;vector<double>f(n,1);for(int j=1;j<n;j++)f[j]=f[j-1]*j/(n-1);
 for(unsigned g=0;g<(1ull<<m);g++){if(seen[g])continue;for(auto&q:P){unsigned h=0;for(unsigned x=g;x;x&=x-1)h|=1u<<q[__builtin_ctz(x)];seen[h]=true;}
  R a;solve(g,a,true);if(!a.con)continue;cl++;for(int r=0;r<n;r++)for(int j=1;j<n;j++){double t=a.P[r][j]/f[j];if(t<1-1e-10)pv++;}
  if(__builtin_popcount(g)==n-1)continue;nt++;array<double,8>B;B.fill(0);double mB=0;for(int e=0;e<m;e++)if(g>>e&1){R b;solve(g^(1u<<e),b,false);if(!b.con)continue;for(int r=0;r<n;r++){B[r]=max(B[r],b.M[r]);mB=max(mB,b.M[r]);}}
  bool bad=false;for(int r=0;r<n;r++)if(B[r]<a.M[r]-1e-10)bad=true;if(bad){f1++;if(!g1)g1=g;}if(mB<*max_element(a.M.begin(),a.M.begin()+n)-1e-10){f2++;if(!g2)g2=g;}}
 printf("n=%d classes=%ld nontree=%ld edge-deletion fail(fixed start)=%ld fail(max start)=%ld product viol=%ld  g1:",n,cl,nt,f1,f2,pv);for(int e=0;e<m;e++)if(g1>>e&1)printf(" %d%d",ed[e].first,ed[e].second);printf(" g2:");for(int e=0;e<m;e++)if(g2>>e&1)printf(" %d%d",ed[e].first,ed[e].second);puts("");}
