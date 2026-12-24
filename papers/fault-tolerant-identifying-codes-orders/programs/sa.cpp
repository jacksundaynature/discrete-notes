// sa KIND d n s seconds seed : simulated annealing over simple d-regular graphs (2-switches); detectors 0..s-1. prints edges if a code is found
#include <vector>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <random>
#include <chrono>
#include <cassert>
#include <algorithm>
using namespace std; typedef unsigned __int128 B; typedef unsigned long long u64;
static inline int pc(B x){return __builtin_popcountll((u64)x)+__builtin_popcountll((u64)(x>>64));}
int n,d,s,lo;char K;vector<B>N;B S;
int pr(int u,int v){B a=N[u]&S,b=N[v]&S;int p=pc(a&~b),q=pc(b&~a);if(K=='D')return max(0,2-max(p,q));return max(0,lo-(p+q));}
int vc(int v){return 2*max(0,lo-pc(N[v]&S));}
int total(){int c=0;for(int u=0;u<n;u++){c+=vc(u);for(int v=0;v<u;v++)c+=pr(u,v);}return c;}
int part(const int*w,int m){int c=0;for(int i=0;i<m;i++){c+=vc(w[i]);for(int v=0;v<n;v++){bool sk=v==w[i];for(int j=0;j<i;j++)sk|=v==w[j];if(!sk)c+=pr(w[i],v);}}return c;}
bool conn(){B c=1,o=0;while(c!=o){o=c;for(int v=0;v<n;v++)if(c>>v&1)c|=N[v];}return pc(c)==n;}
int main(int c,char**a){K=a[1][0];d=atoi(a[2]);n=atoi(a[3]);s=atoi(a[4]);double sec=atof(a[5]);mt19937_64 r(atoi(a[6]));lo=K=='E'?3:2;assert(n<=128&&n*d%2==0);
 S=0;for(int i=0;i<s;i++)S|=(B)1<<i;auto t0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-t0).count();};int best=1e9;long it=0;
 while(el()<sec){N.assign(n,0);vector<array<int,2>>E;for(int i=0;i<n;i++)N[i]=(B)1<<i;
  auto add=[&](int x,int y){N[x]|=(B)1<<y;N[y]|=(B)1<<x;E.push_back({x,y});};
  for(int j=1;j<=d/2;j++)for(int i=0;i<n;i++)add(i,(i+j)%n);if(d&1)for(int i=0;i<n/2;i++)add(i,i+n/2);
  int m=E.size();int cur=-1;double T0=1.2,T1=0.12;long L=400000L+ (long)n*20000;
  for(long k=0;k<L;k++){it++;if(!(k&1023)&&el()>sec)break;double T=k<3000?1e9:T0*pow(T1/T0,(double)k/L);if(k==3000||cur<0)cur=total();
   int i=r()%m,j=r()%m;if(i==j)continue;int x=E[i][0],y=E[i][1],z=E[j][0],w=E[j][1];if(r()&1)swap(z,w);if(x==z||x==w||y==z||y==w||(N[x]>>z&1)||(N[y]>>w&1))continue;
   int W[4]={x,y,z,w};int b=part(W,4);auto fl=[&](int p,int q){N[p]^=(B)1<<q;N[q]^=(B)1<<p;};fl(x,y);fl(z,w);fl(x,z);fl(y,w);int e=part(W,4)-b;
   if(e<=0||exp(-e/T)*18446744073709551615.0>r()){cur+=e;E[i]={x,z};E[j]={y,w};}else{fl(x,y);fl(z,w);fl(x,z);fl(y,w);}
   best=min(best,cur);
   if(cur==0&&k>3000){ if(total()==0&&conn()){printf("OK %s %d %d %d",a[1],d,n,s);for(auto&f:E)printf(" %d-%d",f[0],f[1]);printf("\n");return 0;}}}}
 printf("FAIL %s %d %d %d best %d it %ld\n",a[1],d,n,s,best,it);return 1;}
