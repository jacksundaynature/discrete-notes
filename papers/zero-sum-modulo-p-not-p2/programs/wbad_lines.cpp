// Level-by-level enumeration of "liftable-bad" multisets b in F_p^r\{0} up to GL_r(F_p).
// b (length k) is bad-liftable iff there are a_i = b_i + p c_i (mod p^2) such that every subset
// with sum = 0 mod p has sum = 0 mod p^2. Linear system over F_p in c (one per coordinate).
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <functional>
#include <set>
#include <vector>
using namespace std;
int P,R,V; // V = p^r
int dig[1024][8], addt[1024][1024], mulv[8][1024];
struct Sys{ // reduced rows: k unknown coefficients + R right-hand sides
  int k; vector<array<uint8_t,48>> rows; vector<int> piv;
  bool add(array<uint8_t,48> v){ // false if inconsistent
    for(size_t i=0;i<rows.size();i++){int f=v[piv[i]]; if(f) for(int j=0;j<k+R;j++) v[j]=(v[j]+(P-f)*rows[i][j])%P;}
    int q=-1; for(int j=0;j<k;j++) if(v[j]){q=j;break;}
    if(q<0){for(int j=k;j<k+R;j++) if(v[j]) return false; return true;}
    int inv=1; while((inv*v[q])%P!=1) inv++;
    for(int j=0;j<k+R;j++) v[j]=(v[j]*inv)%P;
    for(auto&r:rows){int f=r[q]; if(f) for(int j=0;j<k+R;j++) r[j]=(r[j]+(P-f)*v[j])%P;}
    rows.push_back(v); piv.push_back(q); return true;
  }
};
// decide b from scratch; subsets built by DFS over elements
static bool feasible(const vector<int>&b){
  int k=b.size(); Sys s; s.k=k;
  int n1=k/2;
  for(int last=0;last<k;last++){ // subsets whose maximum index is 'last'
    unsigned long long M=1ULL<<last;
    int sum=b[last]; int ds[8]; for(int j=0;j<R;j++) ds[j]=dig[b[last]][j];
    unsigned long long g=0;
    for(unsigned long long t=0;t<M;t++){
      if(t){int bit=__builtin_ctzll(t); g^=1ULL<<bit; int sign=(g>>bit&1)?1:-1;
        for(int j=0;j<R;j++) ds[j]+=sign*dig[b[bit]][j];}
      bool z=true; for(int j=0;j<R;j++) if(ds[j]%P){z=false;break;}
      if(!z) continue;
      array<uint8_t,48> v{}; unsigned long long x=g|(1ULL<<last);
      for(int i=0;i<k;i++) v[i]=x>>i&1;
      for(int j=0;j<R;j++) v[k+j]=(P-(ds[j]/P)%P)%P;
      if(!s.add(v)) return false;
    }
  }
  return true;
}
static vector<int> canon(const vector<int>&b){
  vector<int> supp(b); sort(supp.begin(),supp.end()); supp.erase(unique(supp.begin(),supp.end()),supp.end());
  int k=b.size(); vector<int> best; int coord[1024];
  // rank
  vector<char> in(V,0); in[0]=1; vector<int> span={0}; int rank=0;
  for(int v:supp) if(!in[v]){ vector<int> old=span; for(int c=1;c<P;c++) for(int u:old){int w=addt[u][mulv[c][v]]; in[w]=1; span.push_back(w);} rank++; }
  vector<int> cur(k);
  // choose ordered basis from support; elem[idx] = element with coordinate idx
  vector<int> elem={0}; vector<char> used(V,0); used[0]=1;
  function<void(int)> rec=[&](int d){
    if(d==rank){
      for(int i=0;i<k;i++) cur[i]=coord[b[i]];
      sort(cur.begin(),cur.end());
      if(best.empty()||cur<best) best=cur;
      return;
    }
    for(int v:supp){
      if(used[v]) continue;
      size_t n=elem.size();
      for(int c=1;c<P;c++) for(size_t i=0;i<n;i++){int w=addt[elem[i]][mulv[c][v]]; used[w]=1; coord[w]=elem.size(); elem.push_back(w);}
      rec(d+1);
      while(elem.size()>n){used[elem.back()]=0; elem.pop_back();}
    }
  };
  coord[0]=0; rec(0);
  return best;
}
int main(int argc,char**argv){
  P=atoi(argv[1]); R=atoi(argv[2]); int K=atoi(argv[3]); V=1; for(int i=0;i<R;i++) V*=P;
  for(int v=0;v<V;v++){int x=v; for(int j=0;j<R;j++){dig[v][j]=x%P; x/=P;}}
  auto enc=[&](int*d){int v=0,m=1; for(int j=0;j<R;j++){v+=d[j]*m;m*=P;} return v;};
  for(int u=0;u<V;u++){for(int v=0;v<V;v++){int d[8]; for(int j=0;j<R;j++) d[j]=(dig[u][j]+dig[v][j])%P; addt[u][v]=enc(d);}
    for(int c=0;c<P;c++){int d[8]; for(int j=0;j<R;j++) d[j]=(c*dig[u][j])%P; mulv[c][u]=enc(d);} }
  set<vector<int>> level={{}};
  for(int k=1;k<=K;k++){
    set<vector<int>> next; long long tried=0;
    for(auto&m:level) for(int v=1;v<V;v++){ if(argc>4){ bool used=false; for(int u:m) if(u==v || addt[u][v]==0) used=true; if(used) continue; }
      vector<int> c=m; c.push_back(v); tried++;
      if(!feasible(c)) continue;   // test first: cheaper than canonicalisation
      next.insert(canon(c));
    }
    level=next;
    printf("p=%d r=%d k=%d children=%lld bad=%zu",P,R,k,tried,level.size());
    if(level.size()){auto&m=*level.begin(); printf("  example:"); for(int v:m){printf(" (");for(int j=0;j<R;j++)printf("%d",dig[v][j]);printf(")");}}
    printf("  t=%.1f\n",(double)clock()/CLOCKS_PER_SEC); fflush(stdout);
    if(level.empty()) break;
  }
}
