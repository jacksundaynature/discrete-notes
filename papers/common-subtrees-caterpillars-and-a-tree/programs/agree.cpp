// Largest common agreement set of one unrooted binary tree and several caterpillars, from the definition (quartets).
// input: N s CAP, the s orders (positions of 0..N-1), then for each leaf its 0/1 path from a root edge
#include <cstdio>
#include <vector>
#include <string>
#include <cstring>
static int N,s,CAP,best=3,bs[64],S[64]; static std::vector<std::vector<int>> O,d;
static bool ok(int a,int b,int x,int y){int s1=d[a][b]+d[x][y],s2=d[a][x]+d[b][y],s3=d[a][y]+d[b][x];int t=s1>s2&&s1>s3?0:s2>s3?1:2;
  int v[4]={a,b,x,y};for(auto&o:O){int c[4];for(int i=0;i<4;i++){c[i]=0;for(int j=0;j<4;j++)c[i]+=o[v[j]]<o[v[i]];}
    bool l=c[0]<2;int u=(c[1]<2)==l?0:(c[2]<2)==l?1:2;if(u!=t)return false;}return true;}
static void ext(int n,const std::vector<int>&c){if(n>best){best=n;memcpy(bs,S,sizeof bs);}
  for(size_t i=0;i<c.size();i++){if(n+(int)(c.size()-i)<=best||best>=CAP)return;int x=c[i];S[n]=x;std::vector<int> e;
    for(size_t j=i+1;j<c.size();j++){bool g=true;for(int p=0;p<n&&g;p++)for(int q=p+1;q<n&&g;q++)g=ok(S[p],S[q],x,c[j]);if(g)e.push_back(c[j]);}ext(n+1,e);}}
int main(){if(scanf("%d%d%d",&N,&s,&CAP)!=3)return 1;O.assign(s,std::vector<int>(N));for(auto&o:O)for(int&x:o)if(scanf("%d",&x)!=1)return 1;
  std::vector<std::string> w;char buf[4096];for(int i=0;i<N;i++){if(scanf("%4095s",buf)!=1)return 1;w.push_back(buf);}
  d.assign(N,std::vector<int>(N));for(int i=0;i<N;i++)for(int j=0;j<N;j++){int k=0;while(k<(int)w[i].size()&&k<(int)w[j].size()&&w[i][k]==w[j][k])k++;d[i][j]=k;}
  std::vector<int>c(N);for(int i=0;i<N;i++)c[i]=i;ext(0,c);printf("%d",best);for(int i=0;i<best;i++)printf(" %d",bs[i]);puts("");}
