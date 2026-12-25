// find KIND d n s seconds seed   KIND RED DET ERR : annealing over d-regular graphs, detectors 0..s-1
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <ctime>
#include <random>
#include <algorithm>
#include "cond.h"
using namespace std;int n,d,s,K;u64 A[64],S;
int dom(int v){int x=PC(A[v]&S)+(v<s),k=K==2?3:2;return x<k?2*(k-x):0;}
int pr(int u,int v){return need(K,u<s,v<s,A[u]&S,A[v]&S,1ull<<u,1ull<<v);}
int cost(){int c=0;for(int u=0;u<n;u++){c+=dom(u);for(int v=0;v<u;v++)c+=pr(u,v);}return c;}
int part(const int*q){int c=0;for(int i=0;i<4;i++){int u=q[i];c+=dom(u);for(int v=0;v<n;v++){if(v==u)continue;bool sk=false;for(int j=0;j<i;j++)sk|=q[j]==v;if(!sk)c+=pr(u,v);}}return c;}
int main(int q,char**a){K=a[1][0]=='R'?0:a[1][0]=='D'?1:2;d=atoi(a[2]);n=atoi(a[3]);s=atoi(a[4]);double T=atof(a[5]);mt19937_64 r(atoi(a[6]));S=s==64?~0ull:(1ull<<s)-1;
 auto tg=[&](int x,int y){A[x]^=1ull<<y;A[y]^=1ull<<x;};
 for(int i=0;i<n;i++)for(int k=1;k<=d/2;k++)if(!(A[i]>>((i+k)%n)&1))tg(i,(i+k)%n);if(d&1)for(int i=0;i<n/2;i++)tg(i,i+n/2);
 for(int i=0;i<n;i++)if(PC(A[i])!=d){printf("BAD START\n");return 2;}
 int c=cost(),best=c;clock_t t0=clock();double t=1;for(long it=0;c;it++){if(it%256==0){double e=double(clock()-t0)/CLOCKS_PER_SEC;if(e>T)break;double f=fmod(e,T/3)/(T/3);t=1.0*pow(0.12,f);}
  int x=r()%n,y=r()%n,z=r()%n,w=r()%n;if(x==y||x==z||x==w||y==z||y==w||z==w)continue;if(!(A[x]>>y&1)||!(A[z]>>w&1)||(A[x]>>z&1)||(A[y]>>w&1))continue;
  int Q[4]={x,y,z,w},o=part(Q);tg(x,y);tg(z,w);tg(x,z);tg(y,w);int k=c-o+part(Q);if(k<=c||exp((c-k)/t)*18446744073709551615.0>r()){c=k;best=min(best,c);}else{tg(x,y);tg(z,w);tg(x,z);tg(y,w);}}
 if(!c&&cost()){printf("BUG\n");return 3;}
 if(c){printf("FAIL %s %d %d %d best %d\n",a[1],d,n,s,best);return 1;}printf("OK %s %d %d %d",a[1],d,n,s);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(A[i]>>j&1)printf(" %d-%d",i,j);printf("\n");}
