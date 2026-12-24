// exact d s KIND n [n ...]  : is there a d-regular graph with n vertices and a code of the kind with exactly s detectors?  complete search.
// 1. all graphs H on s vertices with maximum degree <= d, up to isomorphism (level by level in the number of edges; a graph is dropped only after an isomorphism to a kept one has been found).
// 2. H must satisfy the conditions between detectors.  3. all families of n-s sets A_i of detectors (the detectors seen by the non-detectors), k<=|A_i|<=d,
//    every detector u in exactly d-deg_H(u) of them, all conditions between two sets, and the degrees d-|A_i| realizable by a simple graph (Erdos-Gallai).
// KIND=COUNT: only prints the number of graphs per number of edges.
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <unordered_map>
#include <algorithm>
#include <array>
using namespace std;typedef unsigned long long u64;typedef unsigned u32;
int s,d;struct G{array<unsigned short,10>a;};
static inline int pc(u32 x){return __builtin_popcount(x);}
static u64 mix(u64 x){x^=x>>31;x*=0x9E3779B97F4A7C15ull;x^=x>>29;x*=0xBF58476D1CE4E5B9ull;return x^(x>>32);}
static u64 colors(const G&g,u64*c){for(int i=0;i<s;i++)c[i]=pc(g.a[i])+1;for(int r=0;r<4;r++){u64 e[10];for(int i=0;i<s;i++){u64 t=0;for(u32 m=g.a[i];m;m&=m-1)t+=mix(c[__builtin_ctz(m)]);e[i]=mix(c[i]*3+t);}memcpy(c,e,sizeof(u64)*s);}u64 h=0;for(int i=0;i<s;i++)h+=mix(c[i]^77);return h;}
static bool isoRec(const G&g,const G&h,const u64*cg,const u64*ch,int i,int*p,u32 used){if(i==s)return true;for(int j=0;j<s;j++)if(!(used>>j&1)&&cg[i]==ch[j]){bool ok=true;for(int k=0;k<i&&ok;k++)ok=((g.a[i]>>k&1)==(h.a[j]>>p[k]&1));if(ok){p[i]=j;if(isoRec(g,h,cg,ch,i+1,p,used|1u<<j))return true;}}return false;}
char K;int lo;
static bool compat(u32 a,u32 b){int p=pc(a&~b),q=pc(b&~a);return K=='D'?max(p,q)>=2:p+q>=lo;}
static bool graphical(vector<int>x){sort(x.rbegin(),x.rend());int m=x.size(),t=0;for(int v:x)t+=v;if(t&1)return false;int l=0;for(int k=1;k<=m;k++){l+=x[k-1];int r=k*(k-1);for(int i=k;i<m;i++)r+=min(x[i],k);if(l>r)return false;}return true;}
long nodes;vector<u32>sol;
static bool fam(vector<u32>&c,array<int,10>&need,int m,int R){nodes++;
  if(m==0){if(R)return false;vector<int>x;for(u32 a:sol)x.push_back(d-pc(a));return graphical(x);}
  if(R<lo*m||R>d*m)return false;
  // detector with positive need and fewest candidate sets
  int bu=-1,bc=1<<30;for(int u=0;u<s;u++)if(need[u]){int k=0;for(u32 a:c)k+=a>>u&1;if(k<need[u])return false;if(k<bc){bc=k;bu=u;}}
  if(bu<0)return false;                       // R=0 but sets are still missing
  vector<u32>rest=c;
  for(u32 a:c)if(a>>bu&1){                    // a is the first chosen set containing bu; sets tried before are removed
    rest.erase(find(rest.begin(),rest.end(),a));
    for(int u=0;u<s;u++)need[u]-=a>>u&1;
    vector<u32>n2;for(u32 b:rest)if(compat(a,b)){bool ok=true;for(int u=0;u<s&&ok;u++)if((b>>u&1)&&!need[u])ok=false;if(ok)n2.push_back(b);}
    sol.push_back(a);if(fam(n2,need,m-1,R-pc(a)))return true;sol.pop_back();
    for(int u=0;u<s;u++)need[u]+=a>>u&1;
  }
  return false;}
int main(int ac,char**av){d=atoi(av[1]);s=atoi(av[2]);string kind=av[3];K=kind[0];lo=K=='E'?3:2;vector<int>ns;for(int i=4;i<ac;i++)ns.push_back(atoi(av[i]));
  vector<G>lev(1);lev[0].a.fill(0);vector<G>good;long total=0;vector<long>cnt;
  while(!lev.empty()){total+=lev.size();cnt.push_back(lev.size());
    if(K!='C')for(auto&g:lev){bool ok=true;for(int i=0;i<s&&ok;i++){u32 A=g.a[i]|1u<<i;if(pc(A)<lo)ok=false;for(int j=0;j<i&&ok;j++)ok=compat(A,g.a[j]|1u<<j);}if(ok)good.push_back(g);}
    unordered_map<u64,vector<int>>B;vector<G>nx;vector<array<u64,10>>nc;
    for(auto&g:lev)for(int i=0;i<s;i++)for(int j=0;j<i;j++)if(!(g.a[i]>>j&1)&&pc(g.a[i])<d&&pc(g.a[j])<d){G h=g;h.a[i]|=1u<<j;h.a[j]|=1u<<i;array<u64,10>c{};u64 k=colors(h,c.data());auto&v=B[k];bool dup=false;int p[10];for(int x:v)if(isoRec(h,nx[x],c.data(),nc[x].data(),0,p,0)){dup=true;break;}if(!dup){v.push_back(nx.size());nx.push_back(h);nc.push_back(c);}}
    lev.swap(nx);}
  if(K=='C'){printf("graphs on %d vertices, max degree <= %d: %ld ; by edges:",s,d,total);for(long c:cnt)printf(" %ld",c);printf("\n");return 0;}
  for(int n:ns){nodes=0;bool f=false;for(auto&g:good){u32 N[10];for(int i=0;i<s;i++)N[i]=g.a[i]|1u<<i;array<int,10>need{};int R=0;for(int i=0;i<s;i++){need[i]=d-pc(g.a[i]);R+=need[i];}
      if(n<s||(n*d&1))continue;vector<u32>c;for(u32 a=1;a<1u<<s;a++)if(pc(a)>=lo&&pc(a)<=d){bool ok=true;for(int i=0;i<s&&ok;i++)ok=compat(a,N[i])&&!((a>>i&1)&&!need[i]);if(ok)c.push_back(a);}
      sol.clear();if(fam(c,need,n-s,R)){f=true;printf("%s d %d n %d s %d EXISTS | H:",kind.c_str(),d,n,s);for(int i=0;i<s;i++)for(int j=0;j<i;j++)if(g.a[i]>>j&1)printf(" %d-%d",j,i);printf(" | sets:");for(u32 a:sol)printf(" %u",a);printf("\n");break;}}
    if(!f)printf("%s d %d n %d s %d NONE | graphs H %ld, admissible %zu, nodes %ld\n",kind.c_str(),d,n,s,total,good.size(),nodes);fflush(stdout);}
}
