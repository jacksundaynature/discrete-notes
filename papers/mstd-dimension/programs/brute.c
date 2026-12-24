// all k-subsets of [0,n] containing 0 and n, n<=62; print normal forms (gcd 1, lexicographically <= reflection) of MSTD sets
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128; typedef unsigned long long u64;
static int k,n,a[16]; static long cnt=0; 
static inline int pc(u128 x){return __builtin_popcountll((u64)x)+__builtin_popcountll((u64)(x>>64));}
static int gcd(int x,int y){while(y){int t=x%y;x=y;y=t;}return x;}
static void leaf(u64 m,u64 pd,u128 s){ // m set without n, pd positive differences, s sums of m
  s|=(u128)m<<n|((u128)1<<(2*n)); for(int i=0;i<k-1;i++)pd|=1ULL<<(n-a[i]);
  if(pc(s)>2*__builtin_popcountll(pd)+1){a[k-1]=n;int g=0;for(int i=0;i<k;i++)g=gcd(g,a[i]);if(g>1)return;int c=0;for(int i=0;i<k&&!c;i++)c=a[i]-(n-a[k-1-i]);if(c>0)return;cnt++;for(int i=0;i<k;i++)printf(i?" %d":"%d",a[i]);printf(" : %d %d\n",pc(s),2*__builtin_popcountll(pd)+1);}}
static void go(int i,int lo,u64 m,u64 pd,u128 s){ if(i==k-1){leaf(m,pd,s);return;}
  for(int x=lo;x<=n-(k-1-i);x++){u64 q=pd;for(int j=0;j<i;j++)q|=1ULL<<(x-a[j]);a[i]=x;go(i+1,x+1,m|1ULL<<x,q,s|((u128)m<<x)|((u128)1<<(2*x)));}}
int main(int c,char**v){k=atoi(v[1]);int N0=atoi(v[2]),N=atoi(v[3]);for(n=N0;n<=N;n++){long b=cnt;a[0]=0;go(1,1,1,0,1);fprintf(stderr,"n=%d new=%ld\n",n,cnt-b);}}
