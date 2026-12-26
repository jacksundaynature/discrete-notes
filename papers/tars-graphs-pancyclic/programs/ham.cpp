// read graphs (n then adjacency bitmasks), test Hamiltonicity of TARS graph by Posa rotations.
// options: -tar  (control: TAR edges only)
#include <cstdio>
#include <cstring>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
static mt19937 rng(12345);
bool ham(const vector<vector<int>>&A,const vector<char>&M,int N,long maxsteps){
  if(N<3) return true;
  vector<int> pos(N,-1),P; P.reserve(N);
  auto adj=[&](int a,int b){return M[(size_t)a*N+b];};
  int s=rng()%N; P.push_back(s);pos[s]=0;
  for(long it=0;it<maxsteps;it++){
    int e=P.back();
    if((int)P.size()==N && adj(e,P[0])) return true;
    int k=A[e].size(); if(!k) return false;
    // prefer an unvisited neighbour of minimum residual degree
    int best=-1,bd=1<<30,cnt=0;
    for(int v:A[e]) if(pos[v]<0){int d=0;for(int w:A[v]) if(pos[w]<0)d++; if(d<bd){bd=d;best=v;cnt=1;} else if(d==bd && rng()%(++cnt)==0) best=v;}
    if(best>=0){pos[best]=P.size();P.push_back(best);continue;}
    int v=A[e][rng()%k]; int i=pos[v];
    if(i<0||i+1>=(int)P.size()-1){ if(it%7==0){reverse(P.begin(),P.end());for(int j=0;j<(int)P.size();j++)pos[P[j]]=j;} continue;}
    reverse(P.begin()+i+1,P.end()); for(int j=i+1;j<(int)P.size();j++)pos[P[j]]=j;
    if(rng()%(4*N)==0){reverse(P.begin(),P.end());for(int j=0;j<(int)P.size();j++)pos[P[j]]=j;}
  }
  return false;
}
int main(int argc,char**argv){
  bool taronly=argc>1&&!strcmp(argv[1],"-tar");
  int n; long count=0,fail=0;
  while(scanf("%d",&n)==1){
    vector<unsigned> g(n); for(auto&x:g)scanf("%u",&x);
    vector<int> id(1<<n,-1),sets;
    for(int D=0;D<(1<<n);D++){bool ok=1;for(int v=0;v<n;v++) if(!(D&((1u<<v)|g[v]))){ok=0;break;} if(ok){id[D]=sets.size();sets.push_back(D);}}
    int N=sets.size(); vector<vector<int>>A(N); vector<char>M((size_t)N*N,0);
    for(int i=0;i<N;i++){int D=sets[i];
      for(int v=0;v<n;v++){int E=D^(1<<v); if(id[E]>=0){A[i].push_back(id[E]);}
        if(!taronly && (D>>v&1)) for(int u=0;u<n;u++) if((g[v]>>u&1)&&!(D>>u&1)){int F=D^(1<<v)^(1<<u); if(id[F]>=0)A[i].push_back(id[F]);}}
      for(int j:A[i])M[(size_t)i*N+j]=1;}
    bool ok=false; for(int t=0;t<20&&!ok;t++) ok=ham(A,M,N,200L*N+20000);
    count++; if(!ok){fail++; printf("FAIL n=%d N=%d",n,N);for(auto x:g)printf(" %u",x);printf("\n");fflush(stdout); if(fail>20)break;}
  }
  printf("checked %ld graphs, not found %ld\n",count,fail);
}
