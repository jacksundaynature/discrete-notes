// find KIND d n s seconds seed : annealing over d-regular graphs on n vertices (n<=64) with detectors 0..s-1.  KIND ID: all N[v]&S nonempty and different; LD: the same for v not in S.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <random>
#include <algorithm>
#include <vector>
using namespace std;typedef unsigned long long u64;int n,d,s;u64 A[64];bool id;
int cost(){static u64 b[64];int m=0,c=0;u64 S=s==64?~0ull:(1ull<<s)-1;for(int v=id?0:s;v<n;v++){u64 a=(A[v]|1ull<<v)&S;if(!a)c+=2;b[m++]=a;}sort(b,b+m);for(int i=1;i<m;i++)c+=b[i]==b[i-1];return c;}
int main(int q,char**a){id=a[1][0]=='I';d=atoi(a[2]);n=atoi(a[3]);s=atoi(a[4]);double T=atof(a[5]);mt19937_64 r(atoi(a[6]));
 auto tg=[&](int x,int y){A[x]^=1ull<<y;A[y]^=1ull<<x;};
 for(int i=0;i<n;i++)for(int k=1;k<=d/2;k++)if(!(A[i]>>((i+k)%n)&1))tg(i,(i+k)%n);if(d&1)for(int i=0;i<n/2;i++)tg(i,i+n/2);
 for(int i=0;i<n;i++)if(__builtin_popcountll(A[i])!=d){printf("BAD START\n");return 2;}
 int c=cost(),best=c;clock_t t0=clock();double t=1;for(long it=0;c;it++){if(it%256==0){double e=double(clock()-t0)/CLOCKS_PER_SEC;if(e>T)break;double f=fmod(e,T/4)/(T/4);t=1.0*pow(0.08,f);}
  int x=r()%n,y=r()%n,z=r()%n,w=r()%n;if(x==y||x==z||x==w||y==z||y==w||z==w)continue;if(!(A[x]>>y&1)||!(A[z]>>w&1)||(A[x]>>z&1)||(A[y]>>w&1))continue;
  tg(x,y);tg(z,w);tg(x,z);tg(y,w);int k=cost();if(k<=c||exp((c-k)/t)*18446744073709551615.0>r()){c=k;best=min(best,c);}else{tg(x,y);tg(z,w);tg(x,z);tg(y,w);}}
 if(c){printf("FAIL %s %d %d %d best %d\n",a[1],d,n,s,best);return 1;}printf("OK %s %d %d %d",a[1],d,n,s);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1)printf(" %d-%d",i,j);printf("\n");}
