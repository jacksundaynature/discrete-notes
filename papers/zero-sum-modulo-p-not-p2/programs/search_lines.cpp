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
int main(int argc,char**argv){
  P=atoi(argv[1]); R=atoi(argv[2]); int secs=atoi(argv[3]); V=1; for(int i=0;i<R;i++) V*=P;
  for(int v=0;v<V;v++){int x=v; for(int j=0;j<R;j++){dig[v][j]=x%P; x/=P;}}
  auto enc=[&](int*d){int v=0,m=1; for(int j=0;j<R;j++){v+=d[j]*m;m*=P;} return v;};
  for(int u=0;u<V;u++){for(int v=0;v<V;v++){int d[8]; for(int j=0;j<R;j++) d[j]=(dig[u][j]+dig[v][j])%P; addt[u][v]=enc(d);} }
  srand(12345+R); int best=0; time_t t0=time(0); long runs=0;
  while(time(0)-t0<secs){
    // greedy random maximal bad sequence with distinct lines; a few drop-and-regrow moves
    vector<int> b; for(int j=0,m=1;j<R;j++,m*=P) b.push_back(m);
    for(int round=0;round<60 && time(0)-t0<secs;round++){
      vector<int> order; for(int v=1;v<V;v++) order.push_back(v);
      for(int i=order.size()-1;i>0;i--) swap(order[i],order[rand()%(i+1)]);
      for(int v:order){ bool used=false; for(int u:b) if(u==v||addt[u][v]==0) used=true; if(used) continue;
        b.push_back(v); if(b.size()>26 || !feasible(b)) b.pop_back(); }
      if((int)b.size()>best){best=b.size(); printf("length %d run %ld t=%ld :",best,runs,(long)(time(0)-t0)); for(int v:b){printf(" ");for(int j=0;j<R;j++)printf("%d",dig[v][j]);} printf("\n"); fflush(stdout);}
      int drop=1+rand()%3; for(int i=0;i<drop && !b.empty();i++) b.erase(b.begin()+rand()%b.size());
    }
    runs++;
  }
  printf("done R=%d best=%d runs=%ld\n",R,best,runs);
}
