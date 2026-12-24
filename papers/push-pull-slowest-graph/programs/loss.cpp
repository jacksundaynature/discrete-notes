// Attack on Theorem 1.3.  Phi=|B|+1.5|R|, full push&pull rates.  For states S on a trajectory: loss L(S)=(1-drift)/A.
// Checks: (1) |B|>=2 => drift>=1 (pull part only);  (2) |B|=1, i>=2 or N=0 => L<=0;  (3) |B|=1,i=1: L<=kap*delta-1/2;  (4) sum of L+ over a trajectory <= kap*(n-1), kap=3/2-sqrt2 (or argv[1]).
// Mode 1 (default): exhaustive on stdin graphs, all trajectories by DP (max of sum L+).  Mode 2 (argv[2]=trials): random block chains, random trajectories (n up to 400).   Exit status 3 if there is a violation or no state is tested.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <algorithm>
#include <map>
using namespace std;double kap=1.5-sqrt(2.);long b1,b2,b3,b4,st,bott;double top=-9;int topn;
struct R{double L;int k;};
template<class In,class Adj>R loss(int n,const vector<vector<int>>&a,In in,Adj&ni){double A=0,dr=0,pl=0;int k=0;int ib=0,Nb=0,dl=0;
 for(int v=0;v<n;v++)if(!in(v)&&ni[v]>0){k++;int N=0;double r=double(ni[v])/a[v].size(),p=r;for(int w:a[v]){if(in(w)){r+=1./a[w].size();dl=max(dl,(int)a[w].size());}else if(!ni[w])N++;}A+=r;dr+=r*(1+N/2.);pl+=p*(1+N/2.);ib=ni[v];Nb=N;}
 double L=(1-dr)/A;st++;if(k>=2&&pl<1-1e-9)b1++;if(k==1){if(L>1e-12)bott++;if((ib>=2||Nb==0)&&L>1e-9)b2++;if(ib==1&&L>kap*dl-.5+1e-9)b3++;}return{L,k};}
void rec(double s,int n){if(s>kap*(n-1)+1e-9)b4++;if(s/(n-1)>top){top=s/(n-1);topn=n;}}
int main(int c,char**av){if(c>1&&atof(av[1])>0)kap=atof(av[1]);
 if(c<=2){char ln[99];while(scanf("%98s",ln)==1){int n=ln[0]-63,bit=0;vector<vector<int>>a(n);for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)if((ln[1+bit/6]-63)>>(5-bit%6)&1){a[i].push_back(j);a[j].push_back(i);}if(n<3)continue;unsigned F=(1u<<n)-1;vector<double>M(F+1,-1);for(int i=0;i<n;i++)M[1u<<i]=0;vector<int>ni(n);
   for(unsigned S=1;S<F;S++)if(M[S]>=0){for(int v=0;v<n;v++){ni[v]=0;for(int w:a[v])ni[v]+=S>>w&1;}double m=M[S]+max(0.,loss(n,a,[&](int v){return S>>v&1;},ni).L);for(int v=0;v<n;v++)if(!(S>>v&1)&&ni[v])M[S|1u<<v]=max(M[S|1u<<v],m);}rec(M[F],n);}}
 else{mt19937 g(7);auto U=[&](int l,int h){return uniform_int_distribution<int>(l,h)(g);};long T=atol(av[2]);
  for(long t=0;t<T;t++){vector<vector<int>>a(1);auto nw=[&]{a.push_back({});return(int)a.size()-1;};auto ed=[&](int x,int y){if(x!=y&&find(a[x].begin(),a[x].end(),y)==a[x].end()){a[x].push_back(y);a[y].push_back(x);}};
   int v=0,m0=U(2,60),bl=U(1,8);double fr=U(0,1)?.41:U(5,100)/100.;int ty=U(0,3);
   for(int b=0;b<bl;b++){int m=U(0,2)?m0:U(2,60),q=ty==3?U(0,2):ty;vector<int>x;for(int i=0;i<m;i++)x.push_back(nw());int hub=x.back();
     if(q==0){int N=max(1,int(fr*m));for(int i=0;i<m;i++){if(i<N)ed(v,x[i]);ed(hub,x[i]);}}         // v touches N vertices, all joined to the hub, hub leads on
     else if(q==1){for(int y:x)ed(v,y);hub=U(0,1)?v:hub;}                                             // v itself is the hub
     else{int N=max(1,int(fr*m));for(int i=0;i<m;i++)ed(i<N?v:x[U(0,i-1)],x[i]);for(int e=U(0,2*m);e--;)ed(x[U(0,m-1)],x[U(0,m-1)]);hub=x[U(0,m-1)];}
     int w=nw();ed(hub,w);if(U(0,3)==0)ed(x[U(0,m-1)],w);v=w;}
   int n=a.size();for(int rep=0;rep<3;rep++){vector<char>I(n,0);vector<int>ni(n,0),B;int s0=rep?U(0,n-1):0;double s=0;auto put=[&](int u){I[u]=1;for(int w:a[u])ni[w]++;};put(s0);
     int mode=U(0,1);for(int z=1;z<n;z++){s+=max(0.,loss(n,a,[&](int y){return I[y];},ni).L);B.clear();for(int y=0;y<n;y++)if(!I[y]&&ni[y])B.push_back(y);put(mode?*min_element(B.begin(),B.end()):B[U(0,B.size()-1)]);}rec(s,n);}}}
 printf("kap=%.5f states %ld bottlenecks with loss %ld | violations: (1) %ld (2) %ld (3) %ld (4) %ld | max sumL+/(n-1) = %.5f at n=%d\n",kap,st,bott,b1,b2,b3,b4,top,topn);return b1||b2||b3||b4||!st?3:0;}
