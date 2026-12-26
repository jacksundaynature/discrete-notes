// Independent exact search for W(q), q = 2^k (k<=5): largest set in F_q^2 without a right triangle
// (three non-collinear points X,Y,Z with (Y-X).(Z-X)=0, standard dot product).
// Own field arithmetic (no gf.h): polynomial basis, modulus given below. Normalisation: E contains (0,0),(1,0)
// (translations and the similitudes [[a,b],[b,a]] act transitively on pairs with a non-isotropic difference;
// a set without right triangles and with more than q points has such a pair). usage: wsearch k n
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
using namespace std;
int K,Q,NP,n; int MOD[6]={0,0,0b111,0b1011,0b10011,0b100101};
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&Q)a^=MOD[K];}return r;}
const int W=16; struct BS{uint64_t w[W]={0};};
vector<BS> F; // F[x*NP+y]: points z forbidden together with x and y
long long nodes=0; int best=0; vector<int> S,bestS;
inline int cnt(const BS&b){int c=0;for(int i=0;i<W;i++)c+=__builtin_popcountll(b.w[i]);return c;}
bool rec(BS C){nodes++; if((int)S.size()>best){best=S.size();bestS=S;} if((int)S.size()>=n)return true;
 while(true){int c=cnt(C); if((int)S.size()+c<n)return false;
  int x=-1;for(int i=0;i<W;i++)if(C.w[i]){x=i*64+__builtin_ctzll(C.w[i]);break;}
  C.w[x>>6]&=~(1ULL<<(x&63)); BS D=C; for(int s:S){const BS&f=F[(size_t)x*NP+s];for(int i=0;i<W;i++)D.w[i]&=~f.w[i];}
  S.push_back(x); if(rec(D))return true; S.pop_back();}}
int main(int ac,char**av){K=atoi(av[1]);Q=1<<K;NP=Q*Q;n=atoi(av[2]);
 auto X=[&](int p){return p%Q;}; auto Y=[&](int p){return p/Q;};
 auto dot=[&](int a,int b,int c,int d){return mul(a,c)^mul(b,d);};
 auto rt=[&](int p,int r,int s){ // right angle at p, non-collinear
   int u1=X(r)^X(p),u2=Y(r)^Y(p),v1=X(s)^X(p),v2=Y(s)^Y(p);
   if((mul(u1,v2)^mul(u2,v1))==0)return false; return dot(u1,u2,v1,v2)==0;};
 F.assign((size_t)NP*NP,BS());
 for(int a=0;a<NP;a++)for(int b=0;b<NP;b++)if(a!=b)for(int c=0;c<NP;c++)if(c!=a&&c!=b)
   if(rt(a,b,c)||rt(b,a,c)||rt(c,a,b))F[(size_t)a*NP+b].w[c>>6]|=1ULL<<(c&63);
 // control: (0,0),(1,0),(0,1) is a right triangle
 if(!(F[0*NP+1].w[Q>>6]>>(Q&63)&1)){puts("control failed");return 1;}
 S={0,1}; BS C; for(int z=2;z<NP;z++)C.w[z>>6]|=1ULL<<(z&63);
 for(int i=0;i<W;i++)C.w[i]&=~F[0*NP+1].w[i];
 bool r=rec(C); printf("q=%d n=%d %s nodes=%lld largest=%d :",Q,n,r?"FOUND":"NONE",nodes,best);
 for(int s:bestS)printf(" %d,%d",X(s),Y(s)); puts("");}
