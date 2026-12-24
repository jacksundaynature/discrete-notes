// Exact computation (integers only, exhaustive) of d_k, Section 3 of the paper: the least deficiency of one side of a bar.
// Fixed bar (0,0),...,(k-1,0). Region: 0 <= y <= k-1, -l <= x <= k-1+y+r (the paper uses l = r = 0).
// Exits: from (x,0) in the directions (0,1) and (1,1). If the first covered cell is at height t <= k-1, the deficiency is k-t, otherwise 0.
// Conditions: bars avoid the fixed bar, are disjoint in the region, and every window inside the region is blocked.
// Usage: side k l r CAP [maximum number of states]. All configurations of deficiency <= CAP are examined.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <unordered_map>
using namespace std;typedef unsigned __int128 U;typedef unsigned long long u6;
struct K{U m;unsigned a;bool operator==(const K&o)const{return m==o.m&&a==o.a;}};
struct Hs{size_t operator()(const K&x)const{u6 a=(u6)x.m^((u6)(x.m>>64)*0x9E3779B97F4A7C15ull)^((u6)x.a*0xD6E8FEB86659FD93ull);a^=a>>31;a*=0xBF58476D1CE4E5B9ull;return a^(a>>29);}};
int main(int c,char**v){int k=atoi(v[1]),l=atoi(v[2]),r=atoi(v[3]),cap=c>4?atoi(v[4]):1<<20;size_t lim=c>5?atoll(v[5]):4000000;int H=k-1,N=0;map<pair<int,int>,int>I;for(int y=0;y<=H;y++)for(int x=-l;x<k+y+r;x++)I[{x,y}]=N++;if(N>127||2*k>30)return 3;
 auto id=[&](int x,int y){auto q=I.find({x,y});return q==I.end()?-1:q->second;};int vx[3]={1,0,1},vy[3]={0,1,1};vector<vector<U>>st(N),en(N);vector<vector<U>>line(N);map<pair<int,int>,vector<pair<U,int>>>wl;
 for(int d=0;d<3;d++)for(int x=-l-k;x<3*k+r;x++)for(int y=-k;y<=H;y++){U b=0;int n=0,f=N,e=-1;bool bad=false;for(int u=0;u<k;u++){int X=x+u*vx[d],Y=y+u*vy[d],i=id(X,Y);if(Y==0&&X>=0&&X<k)bad=true;if(i>=0){b|=(U)1<<i;n++;f=min(f,i);e=max(e,i);}}
  if(n==k){en[e].push_back(b);wl[{d,d==0?y:d==1?x:x-y}].push_back({b,e});}if(n&&!bad)st[f].push_back(b);}
 U fixed=0;for(int x=0;x<k;x++)fixed|=(U)1<<id(x,0);
 // on each line keep, among the past covered cells that lie in unfinished windows, only the last one
 for(int i=0;i<N;i++){U past=((U)1<<i<<1)-1;for(auto&g:wl){U m=0;for(auto&w:g.second)if(w.second>i)m|=w.first&past;if(m)line[i].push_back(m);}}
 vector<vector<pair<int,int>>>ray(N);for(int x=0;x<k;x++)for(int d=1;d<3;d++)for(int t=1;t<k;t++){int i=id(x+t*vx[d],t);if(i<0)return 3;ray[i].push_back({2*x+d-1,k-t});}
 unordered_map<K,int,Hs>A,B;A[{fixed,0}]=0;
 for(int i=0;i<N;i++){B.clear();U past=((U)1<<i<<1)-1;for(auto&a:A){auto put=[&](U m){for(U w:en[i])if(!(w&m))return;int co=a.second;unsigned al=a.first.a;if(m>>i&1)for(auto&q:ray[i])if(!(al>>q.first&1)){al|=1u<<q.first;co+=q.second;}if(co>cap)return;
    U q=m&~past;for(U g:line[i]){U p=m&g;if(p){int h=(u6)(p>>64)?127-__builtin_clzll((u6)(p>>64)):63-__builtin_clzll((u6)p);q|=(U)1<<h;}}auto z=B.try_emplace(K{q,al},co);if(!z.second&&co<z.first->second)z.first->second=co;};
   U m=a.first.m;put(m);if(!(m>>i&1))for(U b:st[i])if(!(b&m))put(m|b);if(B.size()>lim){printf("too many states\n");return 2;}}
  swap(A,B);}
 int T=-1;for(auto&a:A)if(T<0||a.second<T)T=a.second;if(T<0)printf("side k %d: no configuration of deficiency <= %d\n",k,cap);else printf("side k %d: least deficiency %d\n",k,T);return 0;}
