// Round-robin order, two agents, start at the truthful bids: depth-first search for cycles of profitable adjacent swaps (any profitable swap, not only best responses).
// arguments: m, step, offset (every step-th pair of true orders from offset; agent 1 is always 0,1,...,m-1). m <= 9. Written before the proof was found; the proof does not use it.
#include <vector>
#include <algorithm>
#include <numeric>
#include <unordered_map>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
using namespace std;int m;typedef uint64_t U;
static inline int S(U a,U b){int u=0,s=0;U x=a,y=b;for(int t=0;t<m;t++){if(t%2==0){while(u>>(x&15)&1)x>>=4;u|=1<<(x&15);s|=1<<(x&15);}else{while(u>>(y&15)&1)y>>=4;u|=1<<(y&15);}}return s;}
static inline U sw(U a,int j){U d=((a>>(4*j))^(a>>(4*j+4)))&15;return a^(d<<(4*j))^(d<<(4*j+4));}
int main(int c,char**v){m=atoi(v[1]);int st=atoi(v[2]),of=atoi(v[3]);vector<int>p(m);iota(p.begin(),p.end(),0);U a0=0;for(int i=0;i<m;i++)a0|=(U)i<<(4*i);long n=0,tot=0,cyc=0;int best=0;size_t mx=0;
 do{if((n++)%st!=of)continue;int r[16];U b0=0;for(int i=0;i<m;i++){r[p[i]]=i;b0|=(U)p[i]<<(4*i);}
  unordered_map<U,int>dep;struct F{U a,b;int s,e,d;};vector<F>k;auto key=[&](U a,U b){return a<<32|b;};k.push_back({a0,b0,S(a0,b0),0,0});dep[key(a0,b0)]=-1;bool bad=false;
  while(!k.empty()){F&f=k.back();if(f.e==2*(m-1)){dep[key(f.a,f.b)]=f.d;int d=f.d;k.pop_back();if(!k.empty())k.back().d=max(k.back().d,d+1);else best=max(best,d);continue;}
   int e=f.e++;U a=f.a,b=f.b;if(e<m-1)a=sw(a,e);else b=sw(b,e-m+1);int s=S(a,b);if(s==f.s)continue;int in=s&~f.s,ou=f.s&~s;if(__builtin_popcount(in)!=1||__builtin_popcount(ou)!=1){puts("NOT SINGLE");return 1;}int i=__builtin_ctz(in),o=__builtin_ctz(ou);if(e<m-1?i>o:r[o]>r[i])continue;auto it=dep.find(key(a,b));if(it==dep.end()){dep[key(a,b)]=-1;k.push_back({a,b,s,0,0});}else if(it->second==-1){bad=true;break;}else f.d=max(f.d,it->second+1);}
  cyc+=bad;tot++;mx=max(mx,dep.size());}while(next_permutation(p.begin(),p.end()));
 printf("m=%d truthful starts %ld truths, cycles %ld, longest %d, max reachable states %zu\n",m,tot,cyc,best,mx);}
