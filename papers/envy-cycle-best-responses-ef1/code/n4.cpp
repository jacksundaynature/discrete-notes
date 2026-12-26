// n=4 agents, one strategic (relaxed: envies any set of nonempty bundles; under Preferred takes any item).
// usage: n4 m mode(0 priority,1 preferred) seconds seed
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <chrono>
#include <numeric>
#include <random>
#include <unordered_set>
#include <vector>
using namespace std;
int m,mode,me; int val[4][256]; int lst[4][8];
unordered_set<uint64_t> memo, fin;
struct S{int A[4];int used;};
static uint64_t key(const S&s){return (uint64_t)s.A[0]|((uint64_t)s.A[1]<<8)|((uint64_t)s.A[2]<<16)|((uint64_t)s.A[3]<<24)|((uint64_t)s.used<<32);}
int cyc[32][5],ncyc;
void rec(const S&s);
void step(const S&s){
  int E[4]={0,0,0,0}; int others=0;
  for(int i=0;i<4;i++){ if(i==me){ if(s.A[i]) ; continue;} for(int j=0;j<4;j++) if(val[i][s.A[i]]<val[i][s.A[j]]) E[i]|=1<<j; }
  for(int j=0;j<4;j++) if(j!=me && s.A[j]) others|=1<<j;
  for(int sub=others;;sub=(sub-1)&others){
    E[me]=sub; bool any=false;
    for(int c=0;c<ncyc;c++){ int L=cyc[c][0]; bool ok=true; for(int k=1;k<=L;k++){int a=cyc[c][k],b=cyc[c][k==L?1:k+1]; if(!(E[a]>>b&1)){ok=false;break;}}
      if(ok){ any=true; S t=s; for(int k=1;k<=L;k++){int a=cyc[c][k],b=cyc[c][k==L?1:k+1]; t.A[a]=s.A[b];} rec(t);} }
    if(!any){
      if(s.used==(1<<m)-1) fin.insert(key(s));
      else{
        int in=E[0]|E[1]|E[2]|E[3]; int src=15&~in; int env=0; for(int j=0;j<4;j++) if(E[j]) env|=1<<j;
        int c=(src&env)?(src&env):src; int who=__builtin_ctz(c);
        if(mode==1 && who==me){ for(int g=0;g<m;g++) if(!(s.used>>g&1)){S t=s;t.A[who]|=1<<g;t.used|=1<<g;rec(t);} }
        else{ int g=-1; for(int k=0;k<m;k++){int h=mode==1?lst[who][k]:k; if(!(s.used>>h&1)){g=h;break;}} S t=s;t.A[who]|=1<<g;t.used|=1<<g;rec(t); }
      }
    }
    if(!sub) break;
  }
}
void rec(const S&s){ if(!memo.insert(key(s)).second) return; step(s); }
int main(int argc,char**argv){
  m=atoi(argv[1]); mode=atoi(argv[2]); double secs=atof(argv[3]); mt19937 g(atoi(argv[4]));
  ncyc=0; for(int len=2;len<=4;len++){ int p[4]; for(int code=0;code<256;code++){int x=code;bool ok=true;for(int k=0;k<len;k++){p[k]=x&3;x>>=2;} if(x) continue; for(int k=1;k<len;k++){ if(p[k]<=p[0]) ok=false; for(int l=0;l<k;l++) if(p[k]==p[l]) ok=false;} if(ok){cyc[ncyc][0]=len;for(int k=0;k<len;k++)cyc[ncyc][k+1]=p[k];ncyc++;}} }
  int b[4][8]; auto t0=chrono::steady_clock::now(); long it=0,hits=0; unordered_set<uint64_t> printed;
  const int pal[10]={0,0,0,1,1,2,3,5,7,10};
  auto setv=[&](int i){ for(int S_=0;S_<(1<<m);S_++){int s=0;for(int k=0;k<m;k++)if(S_>>k&1)s+=b[i][k]; val[i][S_]=s;} };
  int minleak=99; int stall=0; int cur[4][8], curl[4][8];
  while(chrono::duration<double>(chrono::steady_clock::now()-t0).count()<secs){
    it++;
    bool fresh = stall>300 || it==1;
    if(fresh){ stall=0; minleak=99; me=g()%4; for(int i=0;i<4;i++){for(int k=0;k<m;k++) cur[i][k]=(g()&1)?pal[g()%10]:g()%12; iota(curl[i],curl[i]+m,0); if(mode==1) shuffle(curl[i],curl[i]+m,g);} }
    for(int i=0;i<4;i++)for(int k=0;k<m;k++){b[i][k]=cur[i][k];lst[i][k]=curl[i][k];}
    if(!fresh){ int ch=1+g()%2; while(ch--){ int i=g()%4; if(mode==1 && g()%4==0){swap(lst[i][g()%m],lst[i][g()%m]);} else b[i][g()%m]=(g()&1)?pal[g()%10]:g()%12; } }
    for(int i=0;i<4;i++) setv(i);
    memo.clear(); fin.clear(); S s={{0,0,0,0},0}; rec(s);
    // for each pair q<r: target never holds q or r; a nonempty own bundle B with q,r always together, not contained in a split bundle
    int mine=0; vector<pair<int,int>> al; // (own bundle, mask of pairs together)
    for(uint64_t k:fin){ int own=(k>>(8*me))&255; mine|=own; int tog=0,id=0; for(int q=0;q<m;q++)for(int r=q+1;r<m;r++,id++){ int pr=(1<<q)|(1<<r); for(int j=0;j<4;j++) if(j!=me && (((k>>(8*j))&255)&pr)==pr) tog|=1<<id; } al.push_back({own,tog}); }
    static int together[256]; for(int B=0;B<(1<<m);B++) together[B]=-1;
    for(auto&a:al) together[a.first]&=a.second;
    int best=99; int id=0; bool hit=false; int hq=0,hr=0;
    for(int q=0;q<m;q++)for(int r=q+1;r<m;r++,id++){
      int pr=(1<<q)|(1<<r);
      int leak=__builtin_popcount(mine&pr)*10;
      bool present[256]={0}; for(auto&a:al) present[a.first]=1;
      int minsup=9;
      for(int B=1;B<(1<<m);B++) if(present[B] && (together[B]>>id&1) && !(B&pr)){ int sup=0; for(int C=0;C<(1<<m);C++) if(present[C] && (C&B)==B && !(together[C]>>id&1)) sup++; minsup=min(minsup,sup); }
      int sc=leak+minsup; if(sc<best) best=sc; if(sc==0){hit=true;hq=q;hr=r;}
    }
    if(best<=minleak){ stall = best<minleak?0:stall+1; minleak=best; for(int i=0;i<4;i++)for(int k=0;k<m;k++){cur[i][k]=b[i][k];curl[i][k]=lst[i][k];} } else stall++;
    if(hit){ hits++; printf("HIT me %d q %d r %d |",me,hq,hr); for(int i=0;i<4;i++){for(int k=0;k<m;k++)printf("%d ",b[i][k]); printf("/ ");} printf("| "); for(int i=0;i<4;i++){for(int k=0;k<m;k++)printf("%d",lst[i][k]); printf(" ");}
      printf("|"); unordered_set<int> seenb; for(auto&a:al){ int idx=0; for(int q=0;q<hq;q++) idx+=m-1-q; idx+=hr-hq-1; int key2=a.first*2+((a.second>>idx)&1); if(seenb.insert(key2).second) printf(" %d:%d",a.first,(a.second>>idx)&1);} printf("\n"); fflush(stdout); stall=1000; if(hits>=20) break; }
  }
  fprintf(stderr,"m=%d mode=%d tried %ld hits %ld\n",m,mode,it,hits);
}
