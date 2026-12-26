// exact search: does an RA-free set of size n exist in AG(2,q) with form given by perp m->c/m (degen=1, true definition)?
// symmetry: E contains (0,0),(1,0) [valid: similitudes transitive on non-isotropic vectors; any RA-free set with >=3 pts has a non-isotropic pair]
// flag nc=1: additionally require E not collinear (third point fixed loop over (x,y), y!=0, all of them)
#include "gf.h"
#include <cstdint>
const int MW=16; struct B{uint64_t w[MW]={0};void set(int i){w[i>>6]|=1ULL<<(i&63);}void reset(int i){w[i>>6]&=~(1ULL<<(i&63));}
 bool operator[](int i)const{return w[i>>6]>>(i&63)&1;}int count()const{int c=0;for(int k=0;k<MW;k++)c+=__builtin_popcountll(w[k]);return c;}
 int first()const{for(int k=0;k<MW;k++)if(w[k])return k*64+__builtin_ctzll(w[k]);return -1;}
 B& operator&=(const B&o){for(int k=0;k<MW;k++)w[k]&=o.w[k];return *this;} B operator~()const{B r;for(int k=0;k<MW;k++)r.w[k]=~w[k];return r;}};
int N,n,M=1,R=0; vector<B> T; // T[x*N+s] = points y forming a right angle with {x,s}
long nodes=0; vector<int>S;
bool rec(const B&C){nodes++; if((int)S.size()>=n)return 1; if((int)(S.size()+C.count())<n)return 0;
 bool top=S.size()==2;int bi=0; B c=C; while((int)(S.size()+c.count())>=n){int x=c.first();c.reset(x);if(top&&(bi++)%M!=R)continue;B D=c;for(int s:S)D&=~T[x*N+s];S.push_back(x);if(rec(D))return 1;S.pop_back();}
 return 0;}
int main(int ac,char**v){mkfield(atoi(v[1]));int c=atoi(v[2]); if(c<0){vector<char>sq(q,0);for(int a=1;a<q;a++)sq[Mu[a][a]]=1; for(int a=1;a<q;a++)if(sq[a]==(c==-2)){c=a;break;}}n=atoi(v[3]);int nc=ac>4?atoi(v[4]):0;mkdir_(c);N=q*q; if(ac>6){M=atoi(v[5]);R=atoi(v[6]);}
 T.assign((size_t)N*N,B());
 for(int x=0;x<N;x++)for(int s=0;s<N;s++)if(x!=s)for(int y=0;y<N;y++)if(y!=x&&y!=s){
   auto ra=[&](int P,int Q,int R){int d=dirn[P][Q],e=dirn[P][R];return perp[d]==e;}; // includes isotropic collinear (d==e==perp d)
   if(ra(x,s,y)||ra(s,x,y)||ra(y,x,s))T[x*N+s].set(y);}
 // control: verify T on a known right angle
 S={0,1};B C;for(int y=2;y<N;y++)C.set(y);C&=~T[0*N+1];
 bool r=0;
 if(!nc) r=rec(C);
 else{ B c=C; for(int y=q;y<N;y++){ if(!c[y])continue; B D=c; for(int z=0;z<q;z++)D.reset(z); // no more points on y=0 except 0,1? no: restrict third pt = first off-line pt in order
     // order: points y<q are on the line; we take third point = smallest-index off-line point; allow on-line points freely
     B D2=C; for(int z=q;z<y;z++)D2.reset(z); D2.reset(y); D2&=~T[y*N+0]; D2&=~T[y*N+1]; S={0,1,y}; if(rec(D2)){r=1;break;} } }
 printf("part %d/%d ",R,M); printf("q=%d c=%d n=%d nc=%d %s nodes=%ld :",q,c,n,nc,r?"FOUND":"NONE",nodes); if(r)for(int s:S)printf(" %d,%d",s%q,s/q);puts("");}
