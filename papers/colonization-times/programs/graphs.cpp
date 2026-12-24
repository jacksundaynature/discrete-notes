// All connected graphs up to isomorphism (orbit marking), all starting vertices, double precision.
// (1) mean completion time against (n-1)H_{n-1}   (2) with a second argument: stochastic order, discrete and continuous time
// Usage: ./graphs 8      ./graphs 7 1
#include <iostream>
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
#include <numeric>
#include <cmath>
using namespace std;
int n; vector<pair<int,int>> ed;
int main(int c,char**v){ n=atoi(v[1]); int dom=c>2?atoi(v[2]):0;
 int id[8][8]; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){id[i][j]=id[j][i]=ed.size();ed.push_back({i,j});}
 int m=ed.size(); vector<bool> seen(1ull<<m);
 vector<array<int,28>> P; vector<int> p(n); iota(p.begin(),p.end(),0);
 do{ array<int,28> a{}; for(int e=0;e<m;e++)a[e]=id[p[ed[e].first]][p[ed[e].second]]; P.push_back(a);}while(next_permutation(p.begin(),p.end()));
 double star=0; for(int i=1;i<n;i++)star+=1.0/i; star*=n-1;
 int N=1<<n; long classes=0,viol=0,eq=0,eqns=0,dv=0,cv=0; double second=0;unsigned sg=0;
 // star tails
 int K=dom?60*n:0;
 auto tails=[&](unsigned g,vector<vector<double>>&T,vector<double>&E){ // T[r][k]=P(discrete time>k)
   int adj[8]={0},d[8]; for(int e=0;e<m;e++)if(g>>e&1){adj[ed[e].first]|=1<<ed[e].second;adj[ed[e].second]|=1<<ed[e].first;}
   for(int i=0;i<n;i++)d[i]=__builtin_popcount(adj[i]);
   vector<array<double,8>> a(N); vector<double> A(N,0),X(N,0);
   for(int S=N-2;S>0;S--){ double s=1; for(int w=0;w<n;w++){a[S][w]=0; if(!(S>>w&1))for(int u=0;u<n;u++)if(S>>u&1&&adj[w]>>u&1)a[S][w]+=1.0/d[u]; A[S]+=a[S][w]; if(a[S][w]>0)s+=a[S][w]*X[S|1<<w];} X[S]=A[S]>0?s/A[S]:1e18; }
   E.assign(n,0); for(int r=0;r<n;r++)E[r]=X[1<<r];
   if(K){ T.assign(n,vector<double>(K+1)); vector<double> f(N,1),h(N); f[N-1]=0;
     for(int k=0;k<=K;k++){ for(int r=0;r<n;r++)T[r][k]=f[1<<r];
       for(int S=1;S<N-1;S++){double s=f[S]*(n-A[S]);for(int w=0;w<n;w++)if(a[S][w]>0)s+=a[S][w]*f[S|1<<w];h[S]=s/n;} h[N-1]=0; swap(f,h);} }
 };
 vector<vector<double>> T0,T; vector<double> E; unsigned sgm=0; for(int j=1;j<n;j++)sgm|=1u<<id[0][j]; tails(sgm,T0,E);
 auto conn=[&](unsigned g){int adj[8]={0};for(int e=0;e<m;e++)if(g>>e&1){adj[ed[e].first]|=1<<ed[e].second;adj[ed[e].second]|=1<<ed[e].first;}int s=1,o=0;while(s!=o){o=s;for(int i=0;i<n;i++)if(s>>i&1)s|=adj[i];}return s==N-1;};
 double mind=1; 
 for(unsigned long long g=0;g<(1ull<<m);g++){ if(seen[g])continue;
   for(auto&a:P){unsigned h=0;for(unsigned x=g;x;x&=x-1)h|=1u<<a[__builtin_ctz(x)];seen[h]=true;}
   if(!conn(g))continue; classes++;
   tails(g,T,E);
   bool isst=__builtin_popcount(g)==n-1; if(isst){int dd[8]={0};for(int e=0;e<m;e++)if(g>>e&1){dd[ed[e].first]++;dd[ed[e].second]++;}isst=*max_element(dd,dd+n)==n-1;}
   for(int r=0;r<n;r++){ if(E[r]>star+1e-9)viol++; if(fabs(E[r]-star)<=1e-9){eq++;if(!isst)eqns++;} else if(E[r]>second){second=E[r];sg=g;}
     if(K){bool b=false;for(int k=0;k<=K;k++)if(T[r][k]>T0[0][k]+1e-12)b=true; if(b)dv++;
       bool bc=false; for(double t=0.05;t<8*n;t*=1.15){ // Poissonization
          double lam=n*t,q=exp(-lam),x=0,y=0; for(int k=0;k<=K&&(k<lam||q>1e-18);k++){x+=q*T[r][k];y+=q*T0[0][k];q*=lam/(k+1);} if(x>y+1e-12)bc=true;} if(bc)cv++; }
   }}
 printf("n=%d connected classes=%ld viol=%ld eq=%ld eq_nonstar=%ld second/star=%.6f graph:",n,classes,viol,eq,eqns,second/star);
 for(int e=0;e<m;e++)if(sg>>e&1)printf(" %d%d",ed[e].first,ed[e].second);
 if(K)printf(" | discrete-dominance fail=%ld cont-dominance fail=%ld",dv,cv); puts("");
}
