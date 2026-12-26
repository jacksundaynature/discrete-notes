// systems for ERR:IC / DET:IC: H on s detectors, traces inside, effective degree d, slack delta.  hill climbing; every hit is checked by `good` from the definitions.
// usage: sys KIND d s delta seeds [print]
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <set>
#include <string>
#include <vector>
#include <utility>
using namespace std;typedef vector<int> V;
struct R{unsigned long long x;unsigned operator()(int n){x^=x<<13;x^=x>>7;x^=x<<17;return (x>>11)%n;}};
int s,d,del;bool err;vector<V> adj;vector<V> out;
int common(const V&a,const V&b){int c=0;for(int x:a)for(int y:b)c+=x==y;return c;}
bool sep(const V&a,const V&b){int c=common(a,b);int p=a.size()-c,q=b.size()-c;return err?p+q>=3:(p>=2||q>=2);}
bool good(){vector<V> T;V deg(s);for(int v=0;v<s;v++){V t=adj[v];t.push_back(v);T.push_back(t);deg[v]=adj[v].size();}for(auto&a:out){T.push_back(a);set<int> z(a.begin(),a.end());if(z.size()!=a.size())return 0;for(int v:a)deg[v]++;}
 for(int v=0;v<s;v++)if(deg[v]!=d)return 0;for(auto&t:T)if((int)t.size()<(err?3:2))return 0;
 // only sets with a common element can fail, except two 2-sets which are separated when disjoint
 vector<V> at(s);for(size_t i=0;i<T.size();i++)for(int v:T[i])at[v].push_back(i);
 for(auto&l:at)for(size_t i=0;i<l.size();i++)for(size_t j=0;j<i;j++)if(!sep(T[l[i]],T[l[j]]))return 0;
 long n=T.size();long sl=err?(5L*d+3)*s-15*n:(6L*d+7)*s-18*n;return sl==del;}
bool cubic(int N,R&r,vector<array<int,2>>&E){for(int k=0;k<2000;k++){V p;for(int i=0;i<3*N;i++)p.push_back(i/3);for(int i=3*N-1;i>0;i--)swap(p[i],p[r(i+1)]);set<pair<int,int>> z;bool ok=1;for(int i=0;i<3*N&&ok;i+=2){int a=min(p[i],p[i+1]),b=max(p[i],p[i+1]);ok=a!=b&&z.insert({a,b}).second;}if(ok){E.clear();for(auto&e:z)E.push_back({e.first,e.second});return 1;}}return 0;}
int X;vector<array<int,2>> sp;
bool buildH(R&r){adj.assign(s,{});sp.clear();auto ed=[&](int a,int b){adj[a].push_back(b);adj[b].push_back(a);};
 if(err){int e=((-s)%5+5)%5;{int c=0;for(int f=e;2*f<=del;f+=5)c++;if(!c)return 0;e+=5*r(c);}bool any=r(2);int m=(s+e)/5;if(m<2||del<2*e||(del-2*e)%5)return 0;X=(del-2*e)/5;vector<array<int,2>>E;if(!cubic(2*m,r,E))return 0;for(size_t i=E.size()-1;i>0;i--)swap(E[i],E[r(i+1)]);int p=2*m;int kept=0;V u(2*m);
  vector<array<int,2>> K;for(auto&x:E){if(kept<e&&(any||(!u[x[0]]&&!u[x[1]]))){u[x[0]]=u[x[1]]=1;kept++;ed(x[0],x[1]);}else{if(p>=s)return 0;ed(x[0],p);ed(x[1],p);p++;}}return kept==e&&p==s;}
 // DET: delta=2e+3U+6X, s=3h-e, U = parity of the number of middle vertices
 int e=((-s)%3+3)%3;{int c=0;for(int f=e;2*f<=del;f+=3)c++;if(!c)return 0;e+=3*r(c);}int h=(s+e)/3;int mid=h-e;if(h<3||mid<0)return 0;int U=mid%2;{int c=0;for(int f=U;2*e+3*f<=del&&f<=mid;f+=2)c++;if(!c)return 0;U+=2*r(c);}int rest=del-2*e-3*U;if(rest%6)return 0;X=rest/6;
 // centres 0..h-1 with pendants h..2h-1 on random cycles of length >=3; e random edges are kept, the others get a middle vertex
 V nx(h);for(int a=0;a<h;){int l=h-a;if(l>=6&&r(2))l=3+r(l-5);for(int i=0;i<l;i++)nx[a+i]=a+(i+1)%l;a+=l;}
 V ord(h);for(int i=0;i<h;i++)ord[i]=i;for(int i=h-1;i>0;i--)swap(ord[i],ord[r(i+1)]);V kp(h);for(int i=0;i<e;i++)kp[ord[i]]=1;
 int p=2*h;V M;for(int i=0;i<h;i++){ed(i,h+i);if(kp[i])ed(i,nx[i]);else{ed(i,p);ed(nx[i],p);M.push_back(p);p++;}}
 if(p!=s)return 0;for(int i=M.size()-1;i>0;i--)swap(M[i],M[r(i+1)]);for(size_t i=U;i+1<M.size();i+=2)sp.push_back({M[i],M[i+1]});return 1;}
bool run(R&r){if(!buildH(r))return 0;vector<V> t(s,V(s,-1));V deg(s),cap(s);for(int v=0;v<s;v++){t[v][v]=-2;cap[v]=d-adj[v].size();}
 auto blk=[&](int a,int b){if(t[a][b]==-2)return false;t[a][b]=t[b][a]=-2;return true;};
 for(int v=0;v<s;v++)if(adj[v].size()<=2){V q=adj[v];q.push_back(v);for(size_t i=0;i<q.size();i++)for(size_t j=0;j<i;j++)blk(q[i],q[j]);}
 for(auto&x:sp){if(!blk(x[0],x[1]))return 0;cap[x[0]]--;cap[x[1]]--;}
 // big sets first: every detector should lie in at least two sets T_v of size >=4 (needed when s=2d for ERR, s=2d-1 for DET)
 V big(s);for(int v=0;v<s;v++)if(adj[v].size()>=3){big[v]++;for(int w:adj[v])big[w]++;}
 vector<V> four;for(int i=0;i<X;i++){V q;for(int g=0;g<400&&q.size()<4;g++){int v=r(s);if(cap[v]<=0||count(q.begin(),q.end(),v))continue;if(g<300&&big[v]>=2)continue;q.push_back(v);if(q.size()==4){bool ok=1;for(auto&f:four)if(common(f,q)>2)ok=0;for(int u=0;u<s&&ok;u++){V T=adj[u];T.push_back(u);if(!sep(T,q))ok=0;}for(auto&x:sp){V T={x[0],x[1]};if(!sep(T,q))ok=0;}if(!ok)q.clear();}}if(q.size()<4)return 0;for(int v:q){cap[v]--;big[v]++;}four.push_back(q);}
 for(int v:cap)if(v<0)return 0;
 long tot=accumulate(cap.begin(),cap.end(),0L);if(tot%3)return 0;vector<V> hi;for(int v=0;v<s;v++)if(adj[v].size()>=3){V q=adj[v];q.push_back(v);hi.push_back(q);}
 for(auto&q:four)hi.push_back(q);vector<V> hv(s);for(size_t i=0;i<hi.size();i++)for(int v:hi[i])hv[v].push_back(i);
 auto inhi=[&](int a,int b,int c){for(int i:hv[a]){auto&q=hi[i];if(count(q.begin(),q.end(),b)&&count(q.begin(),q.end(),c))return true;}return false;};
 auto rem=[&](int a,int b){int c=t[a][b];t[a][b]=t[b][a]=t[a][c]=t[c][a]=t[b][c]=t[c][b]=-1;deg[a]--;deg[b]--;deg[c]--;};
 auto anyt=[&](int a){V c;for(int b=0;b<s;b++)if(t[a][b]>=0)c.push_back(b);return c.empty()?-1:c[r(c.size())];};
 V L,pos(s,-1);auto upd=[&](int v){bool w=deg[v]<cap[v];if(w&&pos[v]<0){pos[v]=L.size();L.push_back(v);}else if(!w&&pos[v]>=0){int y=L.back();L[pos[v]]=y;pos[y]=pos[v];L.pop_back();pos[v]=-1;}};
 for(int v=0;v<s;v++)upd(v);
 long lim=600L*s*s;for(long k=0;k<lim&&L.size();k++){int x=L[r(L.size())];V f,g;for(int y=0;y<s;y++)if(t[x][y]==-1&&cap[y]>0){f.push_back(y);if(deg[y]<cap[y])g.push_back(y);}
  auto R3=[&](int a,int b){int c=t[a][b];rem(a,b);upd(a);upd(b);upd(c);};
  if(f.size()<2){int b=anyt(x);if(b>=0)R3(x,b);continue;}int y=g.size()&&r(100)<90?g[r(g.size())]:f[r(f.size())];V z,zz;for(int c:f)if(c!=y&&t[y][c]!=-2&&!inhi(x,y,c)){z.push_back(c);if(deg[c]<cap[c])zz.push_back(c);}if(z.empty())continue;int c=zz.size()&&r(100)<90?zz[r(zz.size())]:z[r(z.size())];
  if(t[y][c]>=0)R3(y,c);for(int w:{y,c})if(deg[w]>=cap[w]){int b=anyt(w);R3(w,b);}
  t[x][y]=t[y][x]=c;t[x][c]=t[c][x]=y;t[y][c]=t[c][y]=x;deg[x]++;deg[y]++;deg[c]++;upd(x);upd(y);upd(c);}
 if(L.size())return 0;out.clear();for(int a=0;a<s;a++)for(int b=a+1;b<s;b++)if(t[a][b]>b)out.push_back({a,b,t[a][b]});
 for(auto&q:four)out.push_back(q);
 for(auto&x:sp)out.push_back({x[0],x[1]});return good();}
int main(int c,char**v){err=string(v[1])=="ERR";d=atoi(v[2]);s=atoi(v[3]);del=atoi(v[4]);int S=atoi(v[5]);for(int i=0;i<S;i++){R r{88172645463325252ULL+1000003ULL*i+7919ULL*(d*1000+s)+del*104729ULL};for(int j=0;j<20;j++)r(2);if(run(r)){printf("found %d\n",i);if(c>6){for(int a=0;a<s;a++)for(int b:adj[a])if(a<b)printf("%d-%d ",a,b);printf("|");for(auto&q:out){printf(" ");for(size_t k=0;k<q.size();k++)printf(k?",%d":"%d",q[k]);}puts("");}return 0;}}puts("none");}
