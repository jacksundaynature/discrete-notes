// Statement (I) in a stronger form: from every nonempty occupied set S, the worst order has sum 1/A <= N H_u,
// where u is the number of unoccupied vertices and N=n-1. Double precision, all connected graphs up to isomorphism.
// "slow-rate S" counts the sets with A(S) < u/N. Stochastic order in discrete time with a second argument.
// Usage: ./orderS 8      ./orderS 7 1
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <cmath>
using namespace std;
int main(int c,char**av){int n=atoi(av[1]),N=1<<n;bool dom=c>2;vector<pair<int,int>>ed;int id[8][8];
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=ed.size();ed.push_back({i,j});}int m=ed.size();
 vector<bool>seen(1ull<<m);vector<array<int,28>>P;vector<int>p(n);iota(p.begin(),p.end(),0);
 do{array<int,28>q{};for(int e=0;e<m;e++)q[e]=id[p[ed[e].first]][p[ed[e].second]];P.push_back(q);}while(next_permutation(p.begin(),p.end()));
 double H[9]={0};for(int i=1;i<9;i++)H[i]=H[i-1]+1.0/i; int K=dom?50*n:0;
 vector<vector<double>> st(n+1,vector<double>(K+1)); // st[u][k]
 if(dom){vector<double>f(n+1,1);f[0]=0;for(int k=0;k<=K;k++){for(int u=0;u<=n-1;u++)st[u][k]=f[u];for(int u=n-1;u>=1;u--){double r=(double)u/(n-1)/n;f[u]=f[u]*(1-r)+f[u-1]*r;}}}
 long cl=0,tot=0,vc=0,va=0,dc=0,da=0,neg=0;double wc=0,wa=0;unsigned gc=0,ga=0;int Sc=0,Sa=0;
 for(unsigned g=0;g<(1ull<<m);g++){if(seen[g])continue;for(auto&q:P){unsigned h=0;for(unsigned x=g;x;x&=x-1)h|=1u<<q[__builtin_ctz(x)];seen[h]=true;}
  int adj[8]={0},d[8];for(int e=0;e<m;e++)if(g>>e&1){adj[ed[e].first]|=1<<ed[e].second;adj[ed[e].second]|=1<<ed[e].first;}
  auto con=[&](int S){int s=S&-S,o=0;while(s!=o){o=s;for(int i=0;i<n;i++)if(s>>i&1)s|=adj[i]&S;}return s==S;}; if(!con(N-1))continue;cl++;
  for(int i=0;i<n;i++)d[i]=__builtin_popcount(adj[i]);
  vector<double>X(N,0),A(N,0);vector<array<double,8>>a(N);
  for(int S=N-2;S>0;S--){double s=1;double mx=0;for(int w=0;w<n;w++){a[S][w]=0;if(!(S>>w&1))for(int x=0;x<n;x++)if((S&adj[w])>>x&1)a[S][w]+=1.0/d[x];A[S]+=a[S][w];if(a[S][w]>0)mx=max(mx,X[S|1<<w]);}X[S]=1/A[S]+mx;}
  vector<char> bad(N,0); if(dom){vector<double>f(N,1),h(N);f[N-1]=0;for(int k=0;k<=K;k++){for(int S=1;S<N-1;S++)if(f[S]>st[n-__builtin_popcount(S)][k]+1e-12)bad[S]=1;
     for(int S=1;S<N-1;S++){double s=f[S]*(n-A[S]);for(int w=0;w<n;w++)if(a[S][w]>0)s+=a[S][w]*f[S|1<<w];h[S]=s/n;}h[N-1]=0;swap(f,h);}}
  for(int S=1;S<N-1;S++){tot++;int u=n-__builtin_popcount(S);double r=X[S]/((n-1)*H[u]);bool co=con(S); if(A[S]<(double)u/(n-1)-1e-12)neg++;
   if(r>1+1e-10){va++;if(co)vc++;} if(bad[S]){da++;if(co)dc++;} if(r>wa){wa=r;ga=g;Sa=S;} if(co&&r>wc){wc=r;gc=g;Sc=S;}}}
 printf("n=%d classes=%ld pairs(G,S)=%ld  slow-rate S=%ld | E viol any S=%ld connected S=%ld worst any=%.5f conn=%.5f | st viol any=%ld conn=%ld\n",n,cl,tot,neg,va,vc,wa,wc,da,dc);
 auto pr=[&](const char*s,unsigned g,int S){printf("   %s S=%x edges",s,S);for(int e=0;e<m;e++)if(g>>e&1)printf(" %d%d",ed[e].first,ed[e].second);puts("");};pr("any",ga,Sa);pr("conn",gc,Sc);}
