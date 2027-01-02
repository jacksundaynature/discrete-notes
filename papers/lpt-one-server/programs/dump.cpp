// p, LPT makespan and optimum for all small instances, for the comparison with brute.py
#include "srv.h"
int main(int c,char**v){int s=atoi(v[1]),N=atoi(v[2]),P=atoi(v[3]);Opt O;V p;function<void(int)> go=[&](int mx){if(p.size()){for(int x:p)printf("%d ",x);printf("| %d %d\n",lpt(p,s),O.opt(p,s));}
 if((int)p.size()==N)return;for(int x=mx;x>=1;x--){p.push_back(x);go(x);p.pop_back();}};go(P);}
