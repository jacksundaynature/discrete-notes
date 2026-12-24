// lp.c: exact (l,p). Usage: lp a b c0 c1 step  -> "c l p"
// Reason: if the last m values (m = largest move) agree with those p places earlier, the sequence has period p from there on.
// With the Z-function of the reversed sequence, the least p with z[p]>=m is the least period, and l = N-p-z[p] is the least preperiod.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8;
static u8*g,*r; static int*z; static long cap=0;
static void grow(long N){ if(N>cap){cap=N;g=realloc(g,N);r=realloc(r,N);z=realloc(z,N*sizeof(int));} }
static const u8 mx[16]={0,1,0,2,0,1,0,3,0,1,0,2,0,1,0,4};
int solve(int a,int b,int c,long Nmax,long*L,long*P){
  int m=a>b?a:b; if(c>m)m=c;
  for(long N=(long)8*m+64;N<=Nmax;N*=2){
    grow(N);
    for(long n=0;n<N;n++){int s=0; if(n>=a)s|=1<<g[n-a]; if(n>=b)s|=1<<g[n-b]; if(n>=c)s|=1<<g[n-c]; g[n]=mx[s];}
    for(long i=0;i<N;i++)r[i]=g[N-1-i];
    long l=0,rr=0; z[0]=N;
    for(long i=1;i<N;i++){long k=0; if(i<rr){k=z[i-l]; if(k>rr-i)k=rr-i;} while(i+k<N&&r[k]==r[i+k])k++; z[i]=k; if(i+k>rr){l=i;rr=i+k;}
      if(k>=m){*P=i;*L=N-i-k;return 1;} }
  } return 0; }
int main(int v,char**A){int a=atoi(A[1]),b=atoi(A[2]),c0=atoi(A[3]),c1=atoi(A[4]),st=atoi(A[5]);
 for(int c=c0;c<=c1;c+=st){long L,P; if(solve(a,b,c,(long)4000*(c+a+b)+100000,&L,&P))printf("%d %ld %ld\n",c,L,P);else printf("%d -1 -1\n",c);} }
