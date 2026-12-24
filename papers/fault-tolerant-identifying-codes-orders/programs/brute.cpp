// brute d n : all labelled d-regular graphs on n vertices with N(0)={1..d}; for every kind the least size of a code, over all subsets.  no theory used.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;typedef unsigned u32;int n,d;u32 A[12];long cnt;int best[3]={99,99,99};vector<vector<u32>>sub;
static inline int pc(u32 x){return __builtin_popcount(x);}
bool ok(const u32*N,u32 S,int k){int lo=k==2?3:2;for(int i=0;i<n;i++)if(pc(N[i]&S)<lo)return false;for(int i=0;i<n;i++)for(int j=0;j<i;j++){int p=pc(N[i]&~N[j]&S),q=pc(N[j]&~N[i]&S);if(k==1?max(p,q)<2:p+q<lo)return false;}return true;}
void rec(int v){while(v<n&&pc(A[v])==d)v++;if(v==n){cnt++;u32 N[12];for(int i=0;i<n;i++)N[i]=A[i]|1u<<i;
   for(int k=0;k<3;k++){if(!ok(N,(1u<<n)-1,k))continue;for(int s=1;s<best[k]&&s<=n;s++){bool f=false;for(u32 S:sub[s])if(ok(N,S,k)){f=true;break;}if(f){best[k]=s;break;}}}return;}
  int r=d-pc(A[v]);vector<int>c;for(int w=v+1;w<n;w++)if(pc(A[w])<d&&!(A[v]>>w&1))c.push_back(w);if((int)c.size()<r)return;
  vector<int>p(c.size(),0);fill(p.begin(),p.begin()+r,1);do{for(size_t i=0;i<c.size();i++)if(p[i]){A[v]|=1u<<c[i];A[c[i]]|=1u<<v;}rec(v+1);for(size_t i=0;i<c.size();i++)if(p[i]){A[v]&=~(1u<<c[i]);A[c[i]]&=~(1u<<v);}}while(prev_permutation(p.begin(),p.end()));}
int main(int a,char**b){d=atoi(b[1]);n=atoi(b[2]);sub.resize(n+1);for(u32 S=0;S<1u<<n;S++)sub[pc(S)].push_back(S);for(int w=1;w<=d;w++){A[0]|=1u<<w;A[w]|=1;}rec(1);
 printf("d %d n %d graphs %ld least sizes",d,n,cnt);const char*K[3]={"RED","DET","ERR"};for(int k=0;k<3;k++)if(best[k]<99)printf(" %s %d",K[k],best[k]);else printf(" %s none",K[k]);printf("\n");}
