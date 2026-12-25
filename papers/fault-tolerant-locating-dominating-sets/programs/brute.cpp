// brute d n : all labelled d-regular graphs with N(0)={1..d}; least sizes for RED DET ERR over all subsets, from the definitions of Jean and Seo
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include "cond.h"
using namespace std;int n,d;unsigned A[12];long cnt;int best[3]={99,99,99};vector<vector<unsigned>>sub;
bool ok(unsigned S,int K){for(int u=0;u<n;u++){bool iu=S>>u&1;if(PC(A[u]&S)+iu<(K==2?3:2))return false;for(int v=0;v<u;v++)if(need(K,iu,S>>v&1,A[u]&S,A[v]&S,1ull<<u,1ull<<v))return false;}return true;}
void rec(int v){while(v<n&&PC(A[v])==d)v++;if(v==n){cnt++;for(int K=0;K<3;K++)for(int s=1;s<best[K]&&s<=n;s++){bool f=false;for(unsigned S:sub[s])if(ok(S,K)){f=true;break;}if(f){best[K]=s;break;}}return;}
 int r=d-PC(A[v]);vector<int>c;for(int w=v+1;w<n;w++)if(PC(A[w])<d&&!(A[v]>>w&1))c.push_back(w);if((int)c.size()<r)return;
 vector<int>p(c.size(),0);fill(p.begin(),p.begin()+r,1);do{for(size_t i=0;i<c.size();i++)if(p[i]){A[v]|=1u<<c[i];A[c[i]]|=1u<<v;}rec(v+1);for(size_t i=0;i<c.size();i++)if(p[i]){A[v]&=~(1u<<c[i]);A[c[i]]&=~(1u<<v);}}while(prev_permutation(p.begin(),p.end()));}
int main(int a,char**b){d=atoi(b[1]);n=atoi(b[2]);sub.resize(n+1);for(unsigned S=0;S<1u<<n;S++)sub[PC(S)].push_back(S);for(int w=1;w<=d;w++){A[0]|=1u<<w;A[w]|=1;}rec(1);
 printf("d %d n %d graphs %ld",d,n,cnt);const char*N[3]={"RED","DET","ERR"};for(int K=0;K<3;K++)best[K]==99?printf(" %s none",N[K]):printf(" %s %d",N[K],best[K]);printf("\n");}
