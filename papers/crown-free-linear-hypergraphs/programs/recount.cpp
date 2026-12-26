// Variant of check.cpp with the reduction of verify.py for the first two colours; reproduces its counts.
// Build: c++ -std=c++17 -O3 -o recount recount.cpp
// Independent check of the local inequality for r=4 (Conjecture 9 of arXiv:2607.16854v3).
// For every base edge e with degrees in {1..7} and sum 1/d < 3/4, every crown-free neighbourhood of e,
// and every x in e with d(x) in {6,7}:  sum_{f through x} w(f)/k(f) > 0.
// Units: 1/5040.  Control mode (argv[1] = "nobound"): ignore the degree bounds of off-base points; must give a negative minimum.
// Build: c++ -std=c++17 -O3 -o check check.cpp
#include <cstdio>
#include <cstring>
#include <cstdint>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <functional>
typedef uint64_t u64; typedef std::vector<u64> V;
static inline int pc(u64 x){return __builtin_popcountll(x);}
int ds[4]; bool NOBOUND=false; long long cnt; int best;
V col[4];               // traces (3 off-base points, bits >=4) of the petals of colour i
int np;                 // points used (0..3 = base)
int pack(const V&t,size_t i,u64 taken){ int m=0; for(size_t j=i;j<t.size();j++) if(!(t[j]&taken)) m=std::max(m,1+pack(t,j+1,taken|t[j])); return m; }
void subsets(u64 pool,int from,u64 cur,int k,V&out,const V&N){
  out.push_back(cur); if(k==3) return;
  for(int p=from;p<np;p++){ if(!(pool>>p&1)) continue; bool bad=false; for(u64 f:N) if((f>>p&1)&&(f&cur)){bad=true;break;} if(!bad) subsets(pool,p+1,cur|1ULL<<p,k+1,out,N); }
}
// does N + P contain a crown that uses P ?
bool crownWith(const V&N,u64 P){
  V meet; for(u64 f:N) if(f&P) meet.push_back(f);
  for(size_t i=0;i<meet.size();i++) for(size_t j=i+1;j<meet.size();j++){ if(meet[i]&meet[j]) continue;           // P is the base
    for(size_t k=j+1;k<meet.size();k++) if(!(meet[k]&(meet[i]|meet[j]))) return true; }
  for(u64 L:meet){                                                                                               // P is a petal of base L
    for(size_t i=0;i<N.size();i++){ u64 F=N[i]; if(F==L||!(F&L)||(F&P)) continue;
      for(size_t j=i+1;j<N.size();j++){ u64 G=N[j]; if(G==L||!(G&L)||(G&P)||(G&F)) continue; return true; } } }
  return false;
}
int W(int d){ return d<8?420/d:0; }
std::map<int,int> memo;
int lowShare(int z,int u1,int u2,int u3){          // min actual share of a petal through x (d(x)=z), others <= u_i (8 = unbounded)
  int key=z*1000+u1*100+u2*10+u3; auto it=memo.find(key); if(it!=memo.end()) return it->second;
  int m=1000000;
  for(int a=1;a<=u1;a++)for(int b=1;b<=u2;b++)for(int c=1;c<=u3;c++){
    int t[3]={a,b,c}; int hi=0,leaf=0; for(int i=0;i<3;i++){ hi+=t[i]==8; leaf+=t[i]==1; }
    if(hi && !(hi==1 && leaf==2)) continue;        // greedy lemma: degrees >=8, >=5, >=2 on one edge give a crown
    int num=W(z)+W(a)+W(b)+W(c)-315, k=1; for(int i=0;i<3;i++) k+= t[i]==6||t[i]==7;
    m=std::min(m,12*num/k); }
  return memo[key]=m;
}
void leafEval(){
  cnt++;
  V N; N.push_back(15); for(int i=0;i<4;i++) for(u64 t:col[i]) N.push_back(t|1ULL<<i);
  int U[64]; 
  for(int v=4;v<np;v++){
    if(NOBOUND){U[v]=8;continue;}
    u64 near=0; int bv=0; for(u64 f:N) if(f>>v&1){near|=f;bv++;}
    u64 pool=(np==64?~0ULL:(1ULL<<np)-1)&~near&~15ULL;
    V subs; subsets(pool,4,0,0,subs,N);
    V ok; bool unbounded=false;
    u64 fresh=0; for(int t=np;t<np+3;t++) fresh|=1ULL<<t;
    for(u64 T:subs){ u64 P=T|1ULL<<v; int need=3-pc(T); for(int t=0;t<need;t++) P|=1ULL<<(np+t);
      if(!crownWith(N,P)){ if(!T){unbounded=true;break;} ok.push_back(T);} }
    U[v]= unbounded?8:std::min(8,bv+pack(ok,0,0));
  }
  int kc=0; for(int i=0;i<4;i++) kc+=ds[i]>=6;
  int base=12*(W(ds[0])+W(ds[1])+W(ds[2])+W(ds[3])-315)/kc;
  for(int x=0;x<4;x++) if(ds[x]>=6){
    int val=base;
    for(u64 t:col[x]){ int u[3],n=0; for(int p=4;p<np;p++) if(t>>p&1) u[n++]=U[p]; val+=lowShare(ds[x],u[0],u[1],u[2]); }
    if(val<best) best=val;
  }
}
// add the remaining petals of colour i (pairwise disjoint traces), crown-free
void colour(int i);
void petal(int i,int done,u64 used,const V&opts,size_t from,int np0){
  if(done==ds[i]-1){ colour(i+1); return; }
  for(size_t j=from;j<opts.size()+1;j++){
    u64 T = j<opts.size()? opts[j] : 0;            // index opts.size() = a petal made of new points only (repeatable)
    if(T&used) continue;
    int need=3-pc(T); u64 t=T; for(int s=0;s<need;s++) t|=1ULL<<(np+s);
    // rainbow test with two earlier colours
    bool bad=false; for(int a=0;a<i&&!bad;a++) for(int b=a+1;b<i&&!bad;b++) for(u64 F:col[a]){ if(F&t) continue; for(u64 G:col[b]) if(!(G&(t|F))){bad=true;break;} if(bad) break; }
    if(bad) continue;
    col[i].push_back(t); np+=need;
    petal(i,done+1,used|T,opts,j<opts.size()?j+1:j,np0);
    np-=need; col[i].pop_back();
  }
}
void colour(int i){
  if(i==4){ leafEval(); return; }
  V N; for(int a=0;a<i;a++) for(u64 t:col[a]) N.push_back(t);
  u64 pool=(1ULL<<np)-1 & ~15ULL;
  V opts; subsets(pool,4,0,0,opts,N); opts.erase(opts.begin());   // drop the empty set (handled separately)
  petal(i,0,0,opts,0,np);
}
int main(int argc,char**argv){
  NOBOUND=argc>1&&!strcmp(argv[1],"nobound");
  int overall=1000000; long long total=0;
  for(int d0=7;d0>=1;d0--)for(int d1=d0;d1>=1;d1--)for(int d2=d1;d2>=1;d2--)for(int d3=d2;d3>=1;d3--){
    if(W(d0)+W(d1)+W(d2)+W(d3)>=315) continue;
    ds[0]=d0;ds[1]=d1;ds[2]=d2;ds[3]=d3; cnt=0; best=1000000;
    int a=d0-1,b=d1-1;
    // recount mode: ALL matrices with rows non-increasing and columns non-decreasing (row 0 most
    // significant), row sums in [b-3,3], column sums in [a-3,3]  (the reduction used by verify.py)
    std::vector<std::vector<int>> level; std::vector<int> rows;
    std::function<void()> gen=[&](){
      if((int)rows.size()==a){
        std::vector<int> prev;
        for(int j=0;j<b;j++){ std::vector<int> c; int s=0; for(int x:rows){c.push_back(x>>j&1); s+=x>>j&1;} if(s<a-3||s>3) return; if(j&&c<prev) return; prev=c; }
        level.push_back(rows); return; }
      int top = rows.empty()? (1<<b)-1 : rows.back();
      for(int x=top;x>=0;x--){ if(pc(x)>3||pc(x)<b-3) continue; rows.push_back(x); bool ok=true; for(int j=0;j<b;j++){int c=0; for(int y:rows)c+=y>>j&1; if(c>3)ok=false;} if(ok) gen(); rows.pop_back(); }
    };
    gen();
    for(auto&m:level){
      for(int i=0;i<4;i++)col[i].clear(); col[0].assign(a,0); col[1].assign(b,0); np=4;
      for(int i=0;i<a;i++) for(int j=0;j<b;j++) if(m[i]>>j&1){ col[0][i]|=1ULL<<np; col[1][j]|=1ULL<<np; np++; }
      for(int i=0;i<2;i++) for(u64&t:col[i]) while(pc(t)<3){ t|=1ULL<<np; np++; }
      colour(2);
    }
    printf("(%d,%d,%d,%d) patterns=%zu configurations=%lld min=%d\n",d0,d1,d2,d3,level.size(),cnt,cnt?best:0); fflush(stdout);
    total+=cnt; if(cnt) overall=std::min(overall,best);
  }
  printf("total=%lld overall min=%d\n",total,overall);
}
