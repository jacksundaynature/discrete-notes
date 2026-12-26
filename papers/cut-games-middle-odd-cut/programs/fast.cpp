// fast CUT{1,x,y}: uses mu(v,parity)=min total excess sum(h_i-1) of a multiset of heaps with nim-sum v. usage: fast N x y ; then periods
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
int main(int a,char**v){int N=atoi(v[1]),x=atoi(v[2]),y=atoi(v[3]);int pr=a>4;
 int V=64;while(V<4*N/x+64)V*=2;const int INF=1e9;vector<int>g(N);vector<int>m[2];m[0].assign(V,INF);m[1].assign(V,INF);m[0][0]=0;
 // mu over all heaps found so far: heaps with excess e' <= e-1; larger heaps irrelevant since excess<=e-x
 vector<int>seen(V,-1);
 for(int e=0;e<N;e++){for(int i=0,j=e-1;i<=j;i++,j--)seen[g[i]^g[j]]=e;
  int p=e&1;int w=0;for(;;w++){if(w>=V){puts("V");return 1;}if(seen[w]==e||m[p][w]<=e-x||m[p^1][w]<=e-y)continue;break;}
  g[e]=w;
  vector<int>A=m[0],B=m[1];for(int u=0;u<V;u++){int t=u^w;m[p][t]=min(m[p][t],A[u]+e);m[p^1][t]=min(m[p^1][t],B[u]+e);}
 }
 if(pr){for(int e=0;e<N;e++)printf("%d%c",g[e],e<N-1?' ':'\n');return 0;}
 for(int p=1;p<=N/2;p++){int s=g[p]-g[0];if(s<=0)continue;bool ok=true;for(int i=N-p-1;i>=0;i--)if(g[i+p]-g[i]!=s){ok=false;break;}if(ok){printf("%d %d %d %d\n",x,y,p,s);return 0;}}
 // ultimate
 for(int p=1;p<=N/3;p++){int i=N-p-1,s=g[N-1]-g[N-1-p];while(i>=0&&g[i+p]-g[i]==s)i--;if(i<N/3){printf("%d %d %d %d pre %d\n",x,y,p,s,i+1);return 0;}}
 printf("%d %d none\n",x,y);}
