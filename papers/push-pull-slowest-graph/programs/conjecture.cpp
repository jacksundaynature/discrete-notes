// Asynchronous push&pull: an informed/uninformed edge uv fires at rate 1/d(u)+1/d(v).  A(S)=sum over the boundary edges.
// For each graph (graph6 on stdin): E = max over starts of the mean time to inform all; M = max over connected growth orders of sum 1/A(S_k).
// Compared with the path value n-5/3.   argv1: shift subtracted from n-5/3 (control: 0.15).   Exit status 3 if a value is above the target or no graph is read.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <string>
#include <algorithm>
#include <map>
using namespace std;
struct Top{double v;string g;};
int main(int c,char**av){double sh=c>1?atof(av[1]):0;char ln[4096];map<int,long>cnt,badE,badM,eqE,eqM;map<int,vector<Top>>tE,tM;
 while(scanf("%4095s",ln)==1){int n=ln[0]-63;vector<unsigned>ad(n,0);int bit=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)if((ln[1+bit/6]-63)>>(5-bit%6)&1){ad[i]|=1u<<j;ad[j]|=1u<<i;}
  unsigned F=(1u<<n)-1;vector<double>inv(n);int mx=0;for(int i=0;i<n;i++){int d=__builtin_popcount(ad[i]);if(!d)goto next;mx=max(mx,d);inv[i]=1./d;}
  {unsigned r=1,o=0;while(r!=o){o=r;for(int i=0;i<n;i++)if(r>>i&1)r|=ad[i];}if(r!=F)continue;}
  {int m=0;for(int i=0;i<n;i++)m+=__builtin_popcount(ad[i]);double f=1;static vector<double>E,M;E.assign(F+1,0);M.assign(F+1,0);
   for(unsigned S=F-1;S>=1;S--){double A=0,e=0,b=0;for(int v=0;v<n;v++)if(!(S>>v&1)){unsigned q=ad[v]&S;if(!q)continue;double r=0;for(unsigned t=q;t;t&=t-1)r+=inv[__builtin_ctz(t)]+inv[v];r*=f;A+=r;e+=r*E[S|1u<<v];b=max(b,M[S|1u<<v]);}if(A>0){E[S]=(1+e)/A;M[S]=1/A+b;}}
   double a=0,b=0;for(int i=0;i<n;i++){a=max(a,E[1u<<i]);b=max(b,M[1u<<i]);}double T=n-5./3-sh;cnt[n]++;if(a>T+1e-9)badE[n]++;else if(a>T-1e-9)eqE[n]++;if(b>T+1e-9)badM[n]++;else if(b>T-1e-9)eqM[n]++;
   auto put=[&](vector<Top>&t,double v){t.push_back({v,ln});sort(t.begin(),t.end(),[](const Top&x,const Top&y){return x.v>y.v;});if(t.size()>5)t.pop_back();};put(tE[n],a);put(tM[n],b);}
  next:;}
 int f=cnt.empty();for(auto&p:cnt){int n=p.first;f|=badE[n]||badM[n];printf("n=%d graphs %ld target %.6f | mean: above %ld equal %ld | orders: above %ld equal %ld\n",n,p.second,n-5./3-sh,badE[n],eqE[n],badM[n],eqM[n]);printf("   mean top:");for(auto&t:tE[n])printf(" %s %.6f",t.g.c_str(),t.v);printf("\n   order top:");for(auto&t:tM[n])printf(" %s %.6f",t.g.c_str(),t.v);printf("\n");}return f?3:0;}
