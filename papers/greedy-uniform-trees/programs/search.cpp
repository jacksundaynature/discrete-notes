// Least and second least bias b(T) over ALL trees on n vertices.   usage: search n [threads]
// Trees: level sequences of Wright, Richmond, Odlyzko and McKay.  A tree is discarded when |G(x in I) - U(x in I)|
// for one vertex x exceeds the second best bias known (this difference is a lower bound for b(T)); for the others all maximal
// independent sets are listed.  Floating point; the winners are recomputed exactly by exact.py.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <thread>
#include <mutex>
#include <atomic>
#include <algorithm>
#include <string>
using namespace std;
typedef vector<int> VI;
static int n;
static atomic<double> cut; // at least the second least bias
static mutex mu;
struct Hit{double b; VI lev;};
static vector<Hit> hits;
static atomic<long long> total{0}, full{0};

static bool split(const VI&L,int&m){bool one=false;m=-1;for(int i=0;i<(int)L.size();i++)if(L[i]==1){if(one){m=i;break;}one=true;}if(m<0)m=L.size();return true;}
static bool nextRooted(VI&L,int p=-1){
  if(p<0){p=L.size()-1;while(L[p]==1)p--;}
  if(p==0)return false;
  int q=p-1;while(L[q]!=L[p]-1)q--;
  for(int i=p;i<(int)L.size();i++)L[i]=L[i-p+q];
  return true;}
static bool nextTree(VI&L){ // makes L valid (a canonical free tree)
  int m;split(L,m);int N=L.size();
  int lh=0,rh=0;for(int i=1;i<m;i++)lh=max(lh,L[i]-1);for(int i=m;i<N;i++)rh=max(rh,L[i]);
  bool ok=rh>=lh;
  if(ok&&rh==lh){int a=m-1,b=N-m+1;if(a>b)ok=false;else if(a==b){
    int c=0;for(int i=0;i<a&&!c;i++){int x=L[1+i]-1,y=i?L[m+i-1]:0;c=x<y?-1:x>y?1:0;}if(c>0)ok=false;}}
  if(ok)return true;
  int p=m-1;int old=L[p];
  if(!nextRooted(L,p))return false;
  if(old>2){int m2;split(L,m2);int h=0;for(int i=1;i<m2;i++)h=max(h,L[i]-1);
    int len=h+1;for(int i=0;i<len;i++)L[N-len+i]=i+1;}
  return true;}

struct Poly{int d;double c[40];};
static inline void mul(Poly&r,const Poly&a){Poly t;t.d=r.d+a.d;for(int i=0;i<=t.d;i++)t.c[i]=0;
  for(int i=0;i<=r.d;i++)if(r.c[i]!=0)for(int j=0;j<=a.d;j++)t.c[i+j]+=r.c[i]*a.c[j];r=t;}
static inline double integ(Poly&r){double s=0;r.d++;for(int i=r.d;i>0;i--){r.c[i]=r.c[i-1]/i;s+=r.c[i];}r.c[0]=0;return s;} // antiderivative, value at 1

struct Work{
  int deg[40],adj[40][40],par[40],ord[40];
  void build(const VI&L){int st[40];for(int i=0;i<n;i++)deg[i]=0;
    for(int i=0;i<n;i++){st[L[i]]=i;if(i){int p=st[L[i]-1];adj[i][deg[i]++]=p;adj[p][deg[p]++]=i;}}}
  void root(int r){int h=0,t=0;ord[t++]=r;par[r]=-1;while(h<t){int x=ord[h++];for(int i=0;i<deg[x];i++)if(adj[x][i]!=par[x]){par[adj[x][i]]=x;ord[t++]=adj[x][i];}}}
  double marg(int r){ // U(r in I) - G(r in I)
    root(r);static thread_local Poly q[40];double A[40],B[40],C[40];double g=0,u=0;
    for(int k=n-1;k>=0;k--){int x=ord[k];Poly p;p.d=0;p.c[0]=1;double a=1,all=1,no=1;
      for(int i=0;i<deg[x];i++){int y=adj[x][i];if(y==par[x])continue;mul(p,q[y]);a*=B[y]+C[y];all*=A[y]+B[y];no*=B[y];}
      A[x]=a;C[x]=no;B[x]=all-no;       // in / out and dominated from below / out and not dominated from below
      double s=integ(p);if(k==0){g=s;u=A[x]/(A[x]+B[x]);}
      else{p.c[0]=1-s;q[x]=p;}}
    return u-g;}
  // law of greedy on one set I
  double prob(unsigned I){
    static thread_local Poly f[40];double m[40];double tot=1;
    for(int k=n-1;k>=0;k--){int x=ord[k];int px=par[x];bool in=I>>x&1;
      if(in){Poly p;p.d=0;p.c[0]=1;for(int i=0;i<deg[x];i++){int y=adj[x][i];if(y!=px)mul(p,f[y]);}
        m[x]=integ(p);f[x]=p;if(px<0)tot*=m[x];}
      else{Poly p;p.d=0;p.c[0]=1;double a=1;for(int i=0;i<deg[x];i++){int y=adj[x][i];if(y==px||!(I>>y&1))continue;mul(p,f[y]);a*=m[y];}
        double s=integ(p);                  // need some neighbour in I earlier
        if(px>=0&&(I>>px&1)){p.c[0]=a-s;f[x]=p;}else tot*=a-s;}}
    return tot;}
  vector<unsigned> sets;
  void rec(int k,unsigned I,unsigned dom){ // ord: parent before child
    if(k==n){for(int x=0;x<n;x++)if(!((I|dom)>>x&1))return;sets.push_back(I);return;}
    int x=ord[k];
    // x's parent's fate is checked at the end; prune: if all neighbours decided
    if(!(dom>>x&1)){unsigned d=dom;for(int i=0;i<deg[x];i++)d|=1u<<adj[x][i];rec(k+1,I|1u<<x,d);}
    if((dom>>x&1)||deg[x]>1||k==0)rec(k+1,I,dom);}
  double bias(){root(0);sets.clear();rec(0,0,0);double u=1.0/sets.size(),b=0;for(unsigned I:sets)b+=fabs(prob(I)-u);return b/2;}
};
static void run(int id,int T){
  VI L;for(int i=0;i<=n/2;i++)L.push_back(i);for(int i=1;i<(n+1)/2;i++)L.push_back(i);
  Work w;long long idx=0,cnt=0,fl=0;
  while(true){
    if(!nextTree(L))break;
    if((idx>>8)%T==id){cnt++;w.build(L);double B=cut.load()+1e-10;
      // vertices next to leaves first
      bool dead=false;
      for(int pass=0;pass<2&&!dead;pass++)for(int x=0;x<n&&!dead;x++){int lv=0;for(int i=0;i<w.deg[x];i++)lv+=w.deg[w.adj[x][i]]==1;
        bool first=lv>0&&lv>=w.deg[x]-1;if(first!=(pass==0))continue;
        if(pass==0&&lv>=3&&B<1.0/12){dead=true;break;}   // Lemma 3: bias at least 1/12
        if(fabs(w.marg(x))>B)dead=true;}
      if(!dead){fl++;double b=w.bias();if(b<cut.load()+1e-10){lock_guard<mutex>g(mu);hits.push_back({b,L});
          double x=9,y=9;for(auto&h:hits){if(h.b<x){y=x;x=h.b;}else if(h.b<y)y=h.b;}if(y<cut.load())cut=y;}}
    }
    idx++;
    if(!nextRooted(L))break;
  }
  total+=cnt;full+=fl;}
int main(int c,char**v){n=atoi(v[1]);int T=c>2?atoi(v[2]):4;
  // start value: the second best mixed spider T(k,l)
  vector<double> sp;
  for(int k=1;1+2*k<=n;k++){VI L{0};for(int i=0;i<k;i++){L.push_back(1);L.push_back(2);}while((int)L.size()<n)L.push_back(1);
    Work w;w.build(L);sp.push_back(w.bias());}
  sort(sp.begin(),sp.end());cut=sp.size()>1?sp[1]:1;
  vector<thread> t;for(int i=0;i<T;i++)t.emplace_back(run,i,T);for(auto&x:t)x.join();
  sort(hits.begin(),hits.end(),[](const Hit&a,const Hit&b){return a.b<b.b;});
  double least=hits[0].b;
  printf("n=%d trees=%lld listed_fully=%lld best_mixed_spider=%.12f least=%.12f second=%.12f%s\n",n,total.load(),full.load(),sp[0],least,hits[1].b,least<sp[0]-1e-10?"  SMALLER THAN EVERY MIXED SPIDER":"");
  for(auto&h:hits)if(h.b<=least+1e-10){printf("  %.12f levels",h.b);for(int x:h.lev)printf(" %d",x);printf("\n");}
}
