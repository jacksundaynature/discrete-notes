// Relaxed problem (labels only, no bars): labels U,W subsets of {1..k} are added over time; a label added at row t costs k-t.
// Every row t=1..k-1 must satisfy the row condition of Lemma 11 of the paper. Minimum cost r_k <= d_k. Adding a label at the first row that needs it is never worse.
// States are the pairs (U,W); the first bad row depends only on the pair. Usage: labels k [max states] [1 = control with a wrong row condition]. Integers only, k<=60.
#include <cstdio>
#include <cstdlib>
#include <queue>
#include <vector>
#include <unordered_map>
using namespace std;typedef unsigned long long L;typedef pair<L,L> P;struct H{size_t operator()(const P&p)const{L x=p.first*0x9E3779B97F4A7C15ull^(p.second+0x7F4A7C15)*0xC2B2AE3D27D4EB4Full;return x^x>>31;}};
int k,wrong=0;bool pairok(int u,int w,int s){return (u<=s&&w<=s&&u+w>=s+1-wrong)||u+w==s+k+1;}
bool good(const vector<int>&U,const vector<int>&W,int s){for(int u:U)for(int w:W)if(pairok(u,w,s))return true;return false;}
int main(int a,char**v){k=atoi(v[1]);size_t cap=a>2?atoll(v[2]):6000000;if(a>3)wrong=atoi(v[3]);int D=k-1;{int x=1,y=2;while(y<=k){D+=k+1-y;int z=x+y;x=y;y=z;}}
 vector<int>nu(k+1,0);{vector<L>F{0,1};for(int i=2;i<60;i++)F.push_back(F[i-1]+F[i-2]);for(int t=1;t<k;t++){int n=2;while((L)(1+n*n/4)*F[n+1]<(L)t+1)n++;nu[t]=n;}}
 typedef pair<int,P> Q;priority_queue<Q,vector<Q>,greater<Q>>q;unordered_map<P,int,H>c;q.push({0,{0,0}});c[{0,0}]=0;size_t pops=0;
 auto h=[&](int t,int m){int s=0;for(int i=t;i<k;i++)if(nu[i]>m)s+=nu[i]-m;return s;};
 while(!q.empty()){const int f=q.top().first;const P p=q.top().second;q.pop();vector<int>U,W;for(int i=1;i<=k;i++){if(p.first>>i&1)U.push_back(i);if(p.second>>i&1)W.push_back(i);}int m=U.size()+W.size(),t=1;while(t<k&&good(U,W,t))t++;int g=c[p];if(f>g+(t<k?h(t,m):0))continue;pops++;
  if(t==k){printf("k %d r %d D %d %s states %zu U",k,g,D,g==D?"equal":"DIFFERENT",c.size());for(int u:U)printf(" %d",u);printf(" W");for(int w:W)printf(" %d",w);puts("");return 0;}
  auto add=[&](L x,L y,int e){int G=g+e*(k-t);P r{p.first|x,p.second|y};int F=G+h(t,m+e);if(F>D)return;auto it=c.find(r);if(it==c.end()||it->second>G){c[r]=G;q.push({F,r});}};
  for(int x=1;x<=k;x++){bool gu=false,gw=false;for(int w:W)gu|=pairok(x,w,t);for(int u:U)gw|=pairok(u,x,t);if(gu)add(1ull<<x,0,1);if(gw)add(0,1ull<<x,1);}
  for(int u=1;u<=k;u++)if(!(p.first>>u&1))for(int w=1;w<=k;w++)if(!(p.second>>w&1)&&pairok(u,w,t))add(1ull<<u,1ull<<w,2);
  if(c.size()>cap){printf("k %d state limit, minimum cost so far >= %d, D %d\n",k,f,D);return 1;}}
 printf("k %d no solution of cost <= D\n",k);return 2;}
