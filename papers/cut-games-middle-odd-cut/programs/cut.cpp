// Grundy values of CUT(C) from the definition: split n into c+1 nonempty heaps, c in C.
// usage: cut N c1 c2 ...   prints G(1..N)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
using namespace std; typedef uint64_t u;
static u lowx(u w,int g){static const u m[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int b=0;b<6;b++)if(g>>b&1){int s=1<<b;w=((w&m[b])<<s)|((w>>s)&m[b]);}return w;}
int main(int a,char**v){int N=atoi(v[1]);vector<int>C;int K=0;for(int i=2;i<a;i++){C.push_back(atoi(v[i]));if(C.back()+1>K)K=C.back()+1;}
 int V=64;while(V<2*N)V*=2;int W=V/64;
 vector<int>G(N+1);vector<u>R((size_t)(K+1)*(N+1)*W,0);auto P=[&](int k,int n){return &R[((size_t)k*(N+1)+n)*W];};
 for(int n=1;n<=N;n++){
  for(int k=2;k<=K&&k<=n;k++){u*d=P(k,n);for(int h=1;h<=n-k+1;h++){u*s=P(k-1,n-h);int g=G[h],hi=g>>6,lo=g&63;for(int w=0;w<W;w++)if(s[w])d[w^hi]|=lowx(s[w],lo);}}
  int g=0;for(;;g++){bool f=false;for(int c:C)if(c+1<=n&&(P(c+1,n)[g>>6]>>(g&63)&1)){f=true;break;}if(!f)break;}
  G[n]=g;P(1,n)[g>>6]|=1ULL<<(g&63);printf("%d%c",g,n<N?' ':'\n');}
}
