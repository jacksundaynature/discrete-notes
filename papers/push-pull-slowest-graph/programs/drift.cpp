// Checks, for every connected graph on stdin (graph6) and every reachable (connected) S:
//  drift(S)=sum_{v in B} rate_v*(|drop of Phi|), Phi=|B|+beta*|R| (B: outside with a neighbour in S, R: outside without), pull rate i_v/d_v, or pull+push.  Claim: >=1 for beta=2.
//  E_pull(v0)<=2(n-1)-deg(v0), lists graphs with max_v0 E_pull = 2n-3; E_pp(v0) max compared with n-5/3.   usage: drift beta.   Exit status 3 if a claim fails or no graph is read.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <string>
#include <map>
#include <algorithm>
using namespace std;
int main(int c,char**av){double be=c>1?atof(av[1]):2;char ln[99];struct Q{long g=0,st=0,bad=0,badpp=0,over=0,eq=0;double md=9,mpp=9,mE=-9,mP=-9;string s;};map<int,Q>q;
 while(scanf("%98s",ln)==1){int n=ln[0]-63,bit=0;vector<unsigned>a(n,0);for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)if((ln[1+bit/6]-63)>>(5-bit%6)&1){a[i]|=1u<<j;a[j]|=1u<<i;}if(n<3)continue;
  unsigned F=(1u<<n)-1;vector<double>E(F+1,0),P(F+1,0);vector<double>iv(n);for(int i=0;i<n;i++)iv[i]=1./__builtin_popcount(a[i]);Q&x=q[n];x.g++;
  vector<char>re(F+1,0);for(int i=0;i<n;i++)re[1u<<i]=1;for(unsigned S=1;S<F;S++)if(re[S])for(int v=0;v<n;v++)if(!(S>>v&1)&&(a[v]&S))re[S|1u<<v]=1;
  for(unsigned S=F-1;S;S--)if(re[S]){unsigned B=0;for(int v=0;v<n;v++)if(!(S>>v&1)&&(a[v]&S))B|=1u<<v;unsigned R=F&~S&~B;double r=0,rp=0,d=0,dp=0,e=1,ep=1;
   for(int v=0;v<n;v++)if(B>>v&1){double pl=iv[v]*__builtin_popcount(a[v]&S),ps=0;for(unsigned t=a[v]&S;t;t&=t-1)ps+=iv[__builtin_ctz(t)];int N=__builtin_popcount(a[v]&R);double dr=1+(be-1)*N;r+=pl;rp+=pl+ps;d+=pl*dr;dp+=(pl+ps)*dr;e+=pl*E[S|1u<<v];ep+=(pl+ps)*P[S|1u<<v];}
   E[S]=e/r;P[S]=ep/rp;x.st++;x.md=min(x.md,d);x.mpp=min(x.mpp,dp);x.bad+=d<1-1e-9;x.badpp+=dp<1-1e-9;}
  double mx=-9;for(int v=0;v<n;v++){double b=be*(n-1)-(be-1)*__builtin_popcount(a[v]);if(E[1u<<v]>b+1e-9)x.over++;mx=max(mx,E[1u<<v]);x.mP=max(x.mP,P[1u<<v]-(n-5./3));}
  x.mE=max(x.mE,mx-(2*n-3));if(fabs(mx-(2*n-3))<1e-9){x.eq++;x.s+=string(ln)+" ";}}
 int f=q.empty();for(auto&p:q){Q&x=p.second;f|=x.bad||x.badpp||x.over||x.mE>1e-9||x.mP>1e-9;printf("n=%d graphs %ld states %ld pull: min drift %.6f bad %ld | pushpull: min drift %.6f bad %ld | E_pull>bound %ld, max E_pull-(2n-3) %.6f, equality graphs %ld %s| max E_pp-(n-5/3) %.6f\n",p.first,x.g,x.st,x.md,x.bad,x.mpp,x.badpp,x.over,x.mE,x.eq,x.s.c_str(),x.mP);}return f?3:0;}
