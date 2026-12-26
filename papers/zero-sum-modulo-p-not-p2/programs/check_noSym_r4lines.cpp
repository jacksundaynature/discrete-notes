// Independent check for p=3, r=4 restricted to at most one term per line {v,-v} (no GL reduction).
// Any sequence spanning F_3^4 contains a basis, moved to e1..e4 by GL; non-spanning sequences have rank at most 3.
// DFS over nondecreasing extensions; badness is inherited by subsequences, so infeasible nodes are pruned.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
static const int R=4,P=3; int L; long long nodes[32],good[32]; int best=0; std::vector<int> bestb;
struct Basis{ std::vector<std::array<signed char,24>> row; std::vector<int> piv; };
static int D(int v,int j){ static const int w[4]={1,3,9,27}; return v/w[j]%3; }
// add all equations of subsets that contain the last element
static bool extend(Basis&B,const std::vector<int>&b){
  int n=b.size(), last=n-1;
  for(long m=0;m<(1L<<last);m++){
    int s[4]={D(b[last],0),D(b[last],1),D(b[last],2),D(b[last],3)};
    for(long t=m;t;t&=t-1){int i=__builtin_ctzl(t); for(int j=0;j<R;j++) s[j]+=D(b[i],j);}
    if(s[0]%3||s[1]%3||s[2]%3||s[3]%3) continue;
    std::array<signed char,24> v{}; for(int i=0;i<last;i++) v[i]=m>>i&1; v[last]=1;
    for(int j=0;j<R;j++) v[20+j]=(s[j]/3)%3;      // equation: sum c_i + (integer sum)/3 = 0
    for(size_t r=0;r<B.row.size();r++){int f=v[B.piv[r]]; if(f) for(int k=0;k<24;k++) v[k]=(v[k]+(3-f)*B.row[r][k])%3;}
    int q=-1; for(int k=0;k<20;k++) if(v[k]){q=k;break;}
    if(q<0){ if(v[20]||v[21]||v[22]||v[23]) return false; continue; }
    if(v[q]==2) for(int k=0;k<24;k++) v[k]=(v[k]*2)%3;
    for(auto&r:B.row){int f=r[q]; if(f) for(int k=0;k<24;k++) r[k]=(r[k]+(3-f)*v[k])%3;}
    B.row.push_back(v); B.piv.push_back(q);
  }
  return true;
}
static int LO=1,HI=81;
static void dfs(std::vector<int>&b,const Basis&B,int minv){
  int n=b.size(); if(n>=L) return;
  for(int v=(n==4?LO:minv);v<(n==4?HI:81);v++){ bool used=false; for(int u:b){int neg=0; for(int j=0,m=1;j<R;j++,m*=3) neg+=(3-D(u,j))%3*m; if(v==u||v==neg) used=true;} if(used) continue;
    b.push_back(v); Basis C=B; nodes[n+1]++;
    if(extend(C,b)){ good[n+1]++; if(n+1>best){best=n+1;bestb=b;} dfs(b,C,v); }
    b.pop_back();
  }
}
int main(int argc,char**argv){
  L=atoi(argv[1]); if(argc>3){LO=atoi(argv[2]); HI=atoi(argv[3]);} std::vector<int> b; Basis B;
  for(int v:{1,3,9,27}){ b.push_back(v); if(!extend(B,b)) return 1; }
  dfs(b,B,1);
  for(int n=5;n<=L;n++) printf("length %d: tested %lld bad %lld\n",n,nodes[n],good[n]);
  printf("longest bad containing a basis: %d :",best); for(int v:bestb) printf(" (%d%d%d%d)",D(v,0),D(v,1),D(v,2),D(v,3)); printf("\n");
}
