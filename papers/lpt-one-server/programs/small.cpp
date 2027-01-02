// All instances with n<=N jobs and p<=P for one s. Checks Theorem 1, the two lower bounds, Lemma 2 and the inequalities of Sections 4, 5.
#include "srv.h"
int main(int c,char**v){int s=atoi(v[1]),N=atoi(v[2]),P=atoi(v[3]);long cnt=0,bad=0,exc=0;int mn=1<<30,bM=0,bT=1;V best,bmn;Opt O;V p;
 function<void(int)> go=[&](int mx){ if(p.size()){
   cnt++;vector<array<int,3>> o;int M=lpt(p,s,&o),T=O.opt(p,s);Q q=sums(p,s);
   if(2*M>=3*T)bad++; if(2*T<q.E+2*s||T<2*s*q.n+q.Ps)bad++;
   for(int x:p)if(q.n>=3&&x>2*s&&x<3*s&&3*T<q.E+2*s+2*s*q.n+q.Ps+x-2*s){bad++;break;}
   bool crit=o.back()[1]+p.back()+2*s==M;
   if(crit){int X=q.E+2*s+2*s*q.n+q.Ps; // 2(A+B/2)
     if(p.back()<s){if(2*M>X){exc++;int l=p[q.nl-1];if(!(q.nl>=1&&l>2*s&&l<3*s&&2*M<=X+l-2*s))bad++;}}
     else if(q.n>=3&&2*M>=X&&4*M>=3*(q.E+2*s))bad++;}
   if(3*T-2*M<mn){mn=3*T-2*M;bmn=p;} if((long)M*bT>(long)bM*T){bM=M;bT=T;best=p;}}
  if((int)p.size()==N)return; for(int x=mx;x>=1;x--){p.push_back(x);go(x);p.pop_back();}};
 go(P);printf("s=%d n<=%d p<=%d: %ld instances, violations %ld, exceptional %ld, largest ratio %d/%d at",s,N,P,cnt,bad,exc,bM,bT);for(int x:best)printf(" %d",x);
 printf(", least 3OPT-2LPT %d at",mn);for(int x:bmn)printf(" %d",x);puts("");return bad!=0;}
