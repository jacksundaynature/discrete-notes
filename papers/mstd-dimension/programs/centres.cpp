// Necessary number of centres s with r(s)>=t, for an MSTD set, |A|=n, affine dim 3, max r = p.
// Constraints (all necessary): exactly n odd r(s); sum r=n^2; S>=2l+2; S>=4n-6; 2l+1>=4.5n-9;
//  #(r=1)>=4 (hull vertices), #(r<=2)>=10 (vertices+edges); energy(sums)=energy(differences)>=minEn(l).
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
long minEn(int n,int l){int N=n*(n-1)/2;vector<int>cap(l),d(l,1);long c=0;for(int j=0;j<l;j++){cap[j]=j<3?1:min(n-1,j+1);c+=cap[j];}
 if(l<3||l>N||c<N)return -1;for(int k=N-l;k--;){int b=-1;for(int j=0;j<l;j++)if(d[j]<cap[j]&&(b<0||d[j]<d[b]))b=j;d[b]++;}
 long e=n*n;for(int x:d)e+=2L*x*x;return e;}
int main(int c,char**v){int n=atoi(v[1]);
 for(int p=6;p<=n-1;p++)for(int t=5;t<=p;t++){int best=1<<30,bl=0,bS=0;
  for(int l=(9*n-20+3)/4;l<=n*(n-1)/2;l++){long m=minEn(n,l);if(m<0)continue;
   for(int S=max(2*l+2,4*n-6);S<=n*(n+1)/2;S++){int K=S-n;long R=((long)n*n-n-2*K);if(R<0)continue;R/=2;
    // f[class count] : enumerate number of values: evens e4,e6,e8,e10,e12; odds o3,o5,o7,o9,o11
    // DP over surplus: maximise energy for given (#>=t)=q ; evens then odds
    int Q=20;static long f[21][400];for(auto&a:f)for(long&x:a)x=-1;f[0][0]=0;
    auto run=[&](int cnt,int lowForced,int base,int lowcap){// cnt items, value base+2u<=p ; lowForced items stay <=lowcap
      for(int i=0;i<cnt;i++){static long g[21][400];for(auto&a:g)for(long&x:a)x=-1;int mx=i<lowForced?lowcap:p;
       for(int q=0;q<=Q;q++)for(int s=0;s<=R;s++)if(f[q][s]>=0)for(int val=base;val<=mx;val+=2){int u=(val-base)/2;if(s+u>R)break;int q2=q+(val>=t);if(q2>Q)continue;g[q2][s+u]=max(g[q2][s+u],f[q][s]+(long)val*val);}
       for(int q=0;q<=Q;q++)for(int s=0;s<=R;s++)f[q][s]=g[q][s];}};
    if(R>=400){puts("size");return 1;}
    // #(r=1)>=4, #(r<=2)>=10: the ten may be split a ones (a>=4) and 10-a twos: relax to 4 ones and 6 further that are <=2; best relaxation: take twos
    run(n,4,1,1);run(K,min(6,K),2,2);
    // alternative split with more ones is covered by the second relaxation below (min over both)
    for(int alt=0;alt<=6;alt++){if(alt){for(auto&a:f)for(long&x:a)x=-1;f[0][0]=0;if(4+alt>n)break;run(n,4+alt,1,1);run(K,min(6-alt,K),2,2);}
     for(int q=0;q<=Q;q++)if(f[q][R]>=m){if(q<best){best=q;bl=l;bS=S;}break;}}
   }}
  printf("n=%d p=%d t=%d min#(r>=t)=%d at l=%d S=%d\n",n,p,t,best==1<<30?-1:best,bl,bS);fflush(stdout);} }
