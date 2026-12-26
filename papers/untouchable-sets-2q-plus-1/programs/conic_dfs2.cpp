// Second exhaustive program for Theorem 5 (written separately from ex_unt.cpp; bitset representation).
// Is there a set X of k points off the conic C: x*z = y^2 in PG(2,q) with C u X untouchable?  q prime or 9.
// By Lemma 4 the exterior point E = (0,1,0) is put into X.  Usage: conic_dfs2 q k
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <array>
using namespace std;
int q;
struct F{ // field arithmetic: prime q, or q=9 as F_3[i], i^2=-1, element a+3b
 int add(int x,int y){ if(q!=9) return (x+y)%q; return ((x%3+y%3)%3)+3*((x/3+y/3)%3);}
 int mul(int x,int y){ if(q!=9) return x*y%q; int a=x%3,b=x/3,c=y%3,d=y/3; return ((a*c-b*d)%3+3)%3+3*((a*d+b*c)%3);}
} f;
const int W=4; typedef array<uint64_t,W> B;
inline void setb(B&b,int i){b[i>>6]|=1ULL<<(i&63);} inline bool getb(const B&b,int i){return b[i>>6]>>(i&63)&1;}
inline int pc(const B&b){int s=0;for(int w=0;w<W;w++)s+=__builtin_popcountll(b[w]);return s;}
int N,K;vector<array<int,3>>pt;vector<B>lineb;vector<vector<int>>thr;vector<int>cnt;B avail;long long nodes=0;vector<int>X;
bool rec(int rem){
 nodes++;
 int best=-1,bc=1<<30,bad=0;
 for(int l=0;l<N;l++) if(cnt[l]==1){bad++; B t; for(int w=0;w<W;w++)t[w]=lineb[l][w]&avail[w]; int c=pc(t); if(c<bc){bc=c;best=l;}}
 if(rem==0) return bad==0;
 if(2LL*bad>(long long)rem*(q+3)) return false; // a point off C lies on at least (q-1)/2 secants of C, so it is on at most (q+3)/2 lines that can have exactly one point
 vector<int>cand;
 if(best>=0){ if(bc==0) return false; for(int p=0;p<N;p++) if(getb(lineb[best],p)&&getb(avail,p)) cand.push_back(p);}
 else { for(int p=0;p<N;p++) if(getb(avail,p)) cand.push_back(p);}
 B saved=avail; bool ok=false;
 for(int p:cand){
  avail[p>>6]&=~(1ULL<<(p&63));
  for(int l:thr[p])cnt[l]++; X.push_back(p);
  if(rec(rem-1)){ok=true;break;}
  X.pop_back(); for(int l:thr[p])cnt[l]--;
 }
 if(!ok) avail=saved;
 return ok;}
int main(int argc,char**argv){q=atoi(argv[1]);K=atoi(argv[2]);
 pt.push_back({0,0,1});for(int a=0;a<q;a++)pt.push_back({0,1,a});for(int a=0;a<q;a++)for(int b=0;b<q;b++)pt.push_back({1,a,b});N=pt.size();
 if(N>64*W){puts("too large");return 1;}
 lineb.assign(N,B{});thr.assign(N,{});
 for(int l=0;l<N;l++)for(int p=0;p<N;p++){int s=f.add(f.add(f.mul(pt[l][0],pt[p][0]),f.mul(pt[l][1],pt[p][1])),f.mul(pt[l][2],pt[p][2]));if(s==0){setb(lineb[l],p);thr[p].push_back(l);}}
 cnt.assign(N,0);avail=B{};int nc=0,E=-1;
 for(int p=0;p<N;p++){ if(f.mul(pt[p][0],pt[p][2])==f.mul(pt[p][1],pt[p][1])){nc++;for(int l:thr[p])cnt[l]++;} else setb(avail,p);
   if(pt[p][0]==0&&pt[p][1]==1&&pt[p][2]==0)E=p;}
 if(nc!=q+1){puts("conic size wrong");return 1;}
 int tang=0;for(int l:thr[E])tang+=cnt[l]==1; if(tang!=2){puts("E is not exterior");return 1;}
 avail[E>>6]&=~(1ULL<<(E&63));for(int l:thr[E])cnt[l]++;X.push_back(E);
 bool r=rec(K-1);
 printf("conic_dfs2 q=%d |X|=%d %s nodes=%lld",q,K,r?"FOUND":"NONE",nodes);
 if(r){printf(" :");for(int p:X)printf(" %d,%d,%d",pt[p][0],pt[p][1],pt[p][2]);}
 puts("");}
