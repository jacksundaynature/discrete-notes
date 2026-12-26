// Exhaustive over all C(31,11) subsets of PG(2,5): count untouchable ones (no line meets the set in exactly 1 point).
// Control: the same enumeration for size 10 (2q) must find untouchable sets (Heger-Nagy: 2q exists for q>=4).
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <array>
using namespace std;
int main(int c,char**v){int q=5,K=atoi(v[1]);vector<array<int,3>>P;P.push_back({0,0,1});for(int a=0;a<q;a++)P.push_back({0,1,a});for(int a=0;a<q;a++)for(int b=0;b<q;b++)P.push_back({1,a,b});
 int N=P.size();vector<uint32_t>L(N,0);for(int l=0;l<N;l++)for(int p=0;p<N;p++)if((P[l][0]*P[p][0]+P[l][1]*P[p][1]+P[l][2]*P[p][2])%q==0)L[l]|=1u<<p;
 long long tot=0,good=0;int idx[32];for(int i=0;i<K;i++)idx[i]=i;
 while(true){uint32_t m=0;for(int i=0;i<K;i++)m|=1u<<idx[i];tot++;bool ok=true;for(int l=0;l<N;l++)if(__builtin_popcount(L[l]&m)==1){ok=false;break;}good+=ok;
  int i=K-1;while(i>=0&&idx[i]==N-K+i)i--;if(i<0)break;idx[i]++;for(int j=i+1;j<K;j++)idx[j]=idx[j-1]+1;}
 printf("PG(2,5): subsets of size %d tested %lld, untouchable %lld\n",K,tot,good);}
