// The instances of Table 1: LPT makespan and optimum with a schedule.
#include "srv.h"
int main(){struct I{int s;V p;};vector<I> L={{2,{12,9,7,4,4,1,1,1,1}},{2,{17,14,7,4,4,1,1,1,1,1,1}},{3,{25,20,7,2,2,2,1,1}},{3,{31,26,7,2,1,1,1,1,1,1}},{4,{32,25,9,3,2,1,1,1}},{4,{50,43,10,3,3,3,3,2,2,2,1}},{6,{45,34,13,2,1,1,1,1}},{8,{72,57,20,7,7,6,5,4}},{12,{91,68,34,11,11,6,1}},{20,{129,90,54,19,13,13}},{10,{51,32,28,9,1,1}}};
 Opt O;for(auto&i:L){int M=lpt(i.p,i.s),T=O.opt(i.p,i.s);printf("s=%d p=",i.s);for(int x:i.p)printf("%d ",x);printf("LPT %d OPT %d ratio %.4f 3OPT-2LPT %d schedule (machine:start:p)",M,T,(double)M/T,3*T-2*M);
  auto st=O.st;sort(st.begin(),st.end());for(auto&a:st)printf(" %d:%d:%d",a[0]+1,a[1],a[2]);puts("");}}
