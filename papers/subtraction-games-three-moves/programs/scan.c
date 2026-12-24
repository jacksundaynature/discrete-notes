// Beyond the range of Theorem 3 (computation only): for every residue r modulo h=a+b, exact (l,p) at the four values
// q = Q-3..Q with Q = floor(b/2)+floor(b/a)+off; tests whether both are affine there and whether p <= h, c+a or c+b.
// Usage: scan a0 a1 b0 b1 off
#include <stdlib.h>
#define main lpmain
#include "lp.c"
#undef main
int main(int v,char**A){int a0=atoi(A[1]),a1=atoi(A[2]),b0=atoi(A[3]),b1=atoi(A[4]),off=atoi(A[5]);long n=0,bad=0;double mxs=0;
 for(int a=a0;a<=a1;a++)for(int b=(b0>a?b0:a+1);b<=b1;b++){int h=a+b,Q=b/2+b/a+off;double ms=0;
  for(int r=0;r<h;r++){long L[4],P[4];int ok=1,c=0;for(int i=0;i<4;i++){c=h*(Q-3+i)+r;if(!solve(a,b,c,400L*c+100000,&L[i],&P[i]))ok=0;}
   n++; if(!ok){bad++;printf("BIG %d %d r=%d c=%d\n",a,b,r,c);fflush(stdout);continue;}
   int af=1;for(int i=2;i<4;i++)if(L[i]-2*L[i-1]+L[i-2]||P[i]-2*P[i-1]+P[i-2])af=0;
   int ty=(P[3]==P[2]&&P[3]<=h)||(P[3]==c+a)||(P[3]==c+b);
   if(!af||!ty){bad++;printf("%s%s %d %d r=%d c=%d L=%ld %ld %ld %ld P=%ld %ld %ld %ld\n",af?"":"NONAFF ",ty?"":"TYPE",a,b,r,c,L[0],L[1],L[2],L[3],P[0],P[1],P[2],P[3]);fflush(stdout);}
   double s=(double)(L[3]-L[2])/h; if(s>ms)ms=s;}
  if(ms>mxs)mxs=ms; printf("# %d %d maxslope %.2f b/a %.2f\n",a,b,ms,(double)b/a);}
 printf("END classes %ld bad %ld maxslope %.2f\n",n,bad,mxs);}
