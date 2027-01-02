// All families of partitions with excess exactly r and without a partial transversal of excess >= r,
// one from each isomorphism class, built partition by partition. Usage: families r [maxsize]
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <mutex>
#include <string>
#include <thread>
#include <unordered_set>
#include <vector>
using namespace std;
typedef uint32_t Set; typedef uint64_t u64;
typedef vector<Set> Part;            // the nonsingleton classes
typedef vector<Part> Fam;
int r; vector<vector<int>> types;    // possible lists of class sizes
int pc(Set x){return __builtin_popcount(x);}
void gen(int rest,int mx,vector<int>&cur){ if(!rest){types.push_back(cur);return;} for(int a=min(rest,mx);a;a--){cur.push_back(a+1);gen(rest-a,a,cur);cur.pop_back();}}
int points(const Fam&F){Set u=0;for(auto&P:F)for(Set c:P)u|=c;return 32-(u?__builtin_clz(u):32);}
u64 mix(u64 x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
// canonical form: relabelled family, smallest over all leaves of a refinement tree. The key is the family itself, so two families
// get the same key only if they are isomorphic; the refinement is invariant, so isomorphic families get the same key.
string canon(const Fam&F){ int n=points(F); string best;
  auto refine=[&](vector<u64>&col){ size_t cells=0;
    while(1){ vector<u64> nw(n,0);
      for(auto&P:F){ u64 hp=0; u64 hc[32]; Set u=0; for(size_t i=0;i<P.size();i++){Set c=P[i]; u|=c; u64 s=mix(pc(c)); for(Set d=c;d;d&=d-1)s+=mix(col[__builtin_ctz(d)]); hc[i]=mix(s); hp+=mix(hc[i]^77);} hp=mix(hp);
        for(size_t i=0;i<P.size();i++)for(Set d=P[i];d;d&=d-1)nw[__builtin_ctz(d)]+=mix(hc[i]^(hp*3)); for(int x=0;x<n;x++)if(!(u>>x&1))nw[x]+=mix(hp^5); }
      for(int x=0;x<n;x++)nw[x]=mix(nw[x]^mix(col[x])); auto s=nw; sort(s.begin(),s.end()); size_t c=unique(s.begin(),s.end())-s.begin(); col=nw; if(c==cells)break; cells=c; }
    return cells; };
  auto cell=[&](const vector<u64>&col){ auto s=col; sort(s.begin(),s.end()); u64 pick=0; size_t sz=99; for(int i=0;i<n;){int j=i;while(j<n&&s[j]==s[i])j++; if(j-i>1&&(size_t)(j-i)<sz){sz=j-i;pick=s[i];} i=j;} return pick; };
  auto leaf=[&](const vector<u64>&col){ auto s=col; sort(s.begin(),s.end()); vector<int> pos(n); for(int x=0;x<n;x++)pos[x]=lower_bound(s.begin(),s.end(),col[x])-s.begin();
      vector<vector<Set>> G; for(auto&P:F){vector<Set> Q; for(Set c:P){Set d=0; for(Set e=c;e;e&=e-1)d|=1u<<pos[__builtin_ctz(e)]; Q.push_back(d);} sort(Q.begin(),Q.end()); G.push_back(Q);} sort(G.begin(),G.end());
      string t; for(auto&Q:G){for(Set d:Q)t.append((char*)&d,4); t.append(4,0);} return t; };
  auto child=[&](vector<u64> col,int x){col[x]=mix(col[x]^12345); return col;};
  // the leaf that is reached by always taking the first point of the chosen cell
  auto first=[&](vector<u64> col){ while(refine(col)<(size_t)n){u64 p=cell(col); int x=0; while(col[x]!=p)x++; col=child(col,x);} return leaf(col); };
  // Two children of a node whose first leaves give the same relabelled family are exchanged by an automorphism that fixes the
  // colouring of the node, so their subtrees have the same leaves and one of them is enough.
  function<void(vector<u64>)> rec=[&](vector<u64> col){
    if(refine(col)==(size_t)n){string t=leaf(col); if(best.empty()||t<best)best=t; return;}
    u64 pick=cell(col); vector<string> done; for(int x=0;x<n;x++)if(col[x]==pick){auto c=child(col,x); string t=first(c); if(find(done.begin(),done.end(),t)!=done.end())continue; done.push_back(t); rec(c);} };
  rec(vector<u64>(n,1)); return best; }
Fam decode(const string&k){Fam F;Part P;for(size_t i=0;i<k.size();i+=4){Set d;copy(&k[i],&k[i]+4,(char*)&d);if(d)P.push_back(d);else F.push_back(P),P.clear();}return F;}
// unions of j classes from j different partitions, j=0..r-1
vector<vector<Set>> unions(const Fam&F){ vector<vector<Set>> L(r); L[0]={0}; for(auto&P:F)for(int j=r-2;j>=0;j--){auto&T=L[j+1]; for(Set u:L[j])for(Set c:P)T.push_back(u|c); sort(T.begin(),T.end());T.erase(unique(T.begin(),T.end()),T.end());} return L;}
template<class Fn> void extend(const Fam&F,Fn out){ int n=points(F); auto L=unions(F);
  // a class consists of a set of old points and a number of new points; it is allowed if no choice reaches excess r
  vector<vector<pair<Set,int>>> ok(r+2);
  vector<Set> sub={0}; for(size_t i=0;i<sub.size();i++){Set a=sub[i]; if(pc(a)<r)for(int x=a?32-__builtin_clz(a):0;x<n;x++)sub.push_back(a|1u<<x);}
  for(Set a:sub)for(int s=max(2,pc(a));s<=r;s++){ bool good=true; for(int j=0;j<r&&good;j++)for(Set u:L[j])if(pc(u|a)+s-pc(a)-(j+1)>=r){good=false;break;} if(good)ok[s].push_back({a,s-pc(a)}); }
  for(auto&ty:types){ Part cur; function<void(size_t,size_t,Set,int)> rec=[&](size_t i,size_t from,Set used,int nn){ if(i==ty.size()){if(nn<=32){Fam G=F;G.push_back(cur);out(G);}return;}
      auto&V=ok[ty[i]]; if(i==0||ty[i]!=ty[i-1])from=0; for(size_t z=from;z<V.size();z++)if(!(V[z].first&used)){ Set m=V[z].first; for(int b=0;b<V[z].second;b++)m|=1u<<(nn+b); cur.push_back(m); rec(i+1,V[z].first?z+1:z,used|V[z].first,nn+V[z].second); cur.pop_back(); } };
    rec(0,0,0,n); } }
int main(int a,char**v){ r=atoi(v[1]); int mx=a>2?atoi(v[2]):99; vector<int>c; gen(r,r-1,c); // one class of size r+1 alone has excess r
  vector<string> cur={""}; 
  for(int k=1;k<=mx&&!cur.empty();k++){ const int S=64; vector<unordered_set<string>> seen(S); vector<mutex> mu(S); size_t nx=0; mutex mn; 
    auto work=[&]{ while(1){size_t i;{lock_guard<mutex>g(mn); i=nx++; } if(i>=cur.size())return; extend(decode(cur[i]),[&](const Fam&G){string t=canon(G); int h=hash<string>()(t)%S; lock_guard<mutex>g(mu[h]); seen[h].insert(t);});}};
    vector<thread> T; for(int i=0;i<4;i++)T.emplace_back(work); for(auto&t:T)t.join();
    vector<string> nw; for(auto&s:seen)for(auto&t:s)nw.push_back(t); sort(nw.begin(),nw.end()); int mp=0; for(auto&t:nw)mp=max(mp,points(decode(t)));
    printf("r=%d: %d partitions: %zu families, at most %d points\n",r,k,nw.size(),mp); 
    if(!nw.empty()&&nw.size()<=3)for(auto&t:nw){for(auto&P:decode(t)){printf("  ");for(Set d:P){for(int x=0;x<32;x++)if(d>>x&1)printf("%d",x);printf(" ");}printf(";");}puts("");}
    fflush(stdout); cur=nw; } }
