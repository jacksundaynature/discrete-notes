// Random instances with up to 40 jobs: the inequalities of Sections 4 and 5 for the LPT schedule (no optimum needed).
#include "srv.h"
int main(int c,char**v){int s=atoi(v[1]),R=atoi(v[2]);mt19937 g(s);auto ri=[&](int a,int b){return (int)(a+g()%(b-a+1));};
 long sh=0,lo=0,exc=0,bad=0;
 for(int r=0;r<R;r++){int n=ri(2,40),mx=s*ri(1,14),k=ri(0,3);V p(n);for(int&x:p){int z=ri(0,3);x=z<k?ri(1,max(1,s-1)):z==3?ri(s,5*s):ri(1,mx);}
  sort(p.rbegin(),p.rend());
  while(p.size()){vector<array<int,3>> o;int M=lpt(p,s,&o),i=0;while(o[i][1]+o[i][2]+2*s!=M)i++;   // cut after the critical job
   p.resize(i+1);if(i==0)break;Q q=sums(p,s);int X=q.E+2*s+2*s*q.n+q.Ps;
   if(p.back()<s){ if(q.nl){sh++;if(2*M>X){exc++;int l=p[q.nl-1];if(!(l>2*s&&l<3*s&&p[q.nl]>l-2*s&&2*M<=X+l-2*s))bad++;}} else if(M!=q.E)bad++;}
   else{lo++;if(q.n>=3&&2*M>=X&&4*M>=3*(q.E+2*s))bad++;}
   p.pop_back();}}
 printf("s=%d: %ld instances with a short critical job (%ld exceptional), %ld with a long one, violations %ld\n",s,sh,exc,lo,bad);return bad!=0;}
