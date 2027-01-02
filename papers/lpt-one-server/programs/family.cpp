// Theorem 2: two jobs p=r(2s+1)+s and 2r jobs p=1. LPT by simulation; the schedule of Section 3 is checked; the lower bound is 2sn+sum of short p.
#include "srv.h"
int main(){bool ok=true;long cnt=0;for(int s=2;s<=30;s++)for(int r=1;r<=12;r++){int a=r*(2*s+1)+s,D=2*r*(2*s+1)+4*s;V p(2*r+2,1);p[0]=p[1]=a;
  vector<array<int,2>> op,iv[2];auto add=[&](int m,int S,int x){op.push_back({S,S+s});op.push_back({S+s+x,S+2*s+x});iv[m].push_back({S,S+2*s+x});};
  add(0,0,a);add(1,a,a);for(int i=0;i<r;i++){add(1,s+i*(2*s+1),1);add(0,a+2*s+i*(2*s+1),1);}
  int mx=0;for(auto*w:{&op,&iv[0],&iv[1]}){sort(w->begin(),w->end());for(size_t i=1;i<w->size();i++)ok&=(*w)[i-1][1]<=(*w)[i][0];for(auto&x:*w)mx=max(mx,x[1]);}
  Q q=sums(p,s);ok&=mx==D&&D==2*s*q.n+q.Ps&&lpt(p,s)==3*r*(2*s+1)+4*s;cnt++;}
 printf("%ld pairs (s,r): %s\n",cnt,ok?"LPT = 3r(2s+1)+4s and optimum = 2r(2s+1)+4s":"FAILED");return !ok;}
