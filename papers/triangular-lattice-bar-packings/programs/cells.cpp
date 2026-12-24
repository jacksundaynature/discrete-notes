// Exact check (integers only) of a weight certificate for a finite region, Section 6 of the paper.
// Region: cells with |x|,|y|,|x-y| <= n. Certificate: first line "k n S", then lines "direction x y weight", (x,y) = first cell of the bar.
// The cells are taken row by row; a state is the set of covered cells that still matter, with its least weight.
// A bar is placed at its first cell in the region; each window inside the region is tested at its last cell.
// A past covered cell is forgotten if in each direction a later past covered cell lies in every unfinished window through it.
// Pruning (optional, DUAL): for each stage i, integers Y >= 0 (windows) and Z >= 0 (cells) with
//   (sum of Y over the windows met by b) - (sum of Z over the cells of b) <= M * weight(b) for every bar b placed after stage i, checked here.
// Usage: cells CERTIFICATE [T DUAL [SP NC]]. With T: proves that no configuration has weight < T, or prints the least one.
// SP NC: before cell SP the states are split into NC parts, which are finished one after the other (less memory).
// Exit status: 0 done, 1 a configuration of weight < T exists, 2 more than 20 million states, 3 invalid input.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <array>
#include <unordered_map>
#include <algorithm>
using namespace std;typedef unsigned __int128 U;typedef long long L;
struct Hs{size_t operator()(const U&x)const{unsigned long long a=(unsigned long long)x,b=(unsigned long long)(x>>64);a^=b*0x9E3779B97F4A7C15ull;a^=a>>31;a*=0xBF58476D1CE4E5B9ull;return a^(a>>29);}};
int main(int c,char**v){FILE*f=fopen(v[1],"r");int k,n,d,x,y;L S,z;if(!f||fscanf(f,"%d %d %lld",&k,&n,&S)!=3)return 3;map<array<int,3>,L>w;while(fscanf(f,"%d %d %d %lld",&d,&x,&y,&z)==4){if(d<1||d>3||z<0||w.count({d,x,y}))return 3;w[{d,x,y}]=z;}fclose(f);
 L s[4]={0,0,0,0};for(auto&t:w)s[t.first[0]]+=t.second;for(d=1;d<=3;d++)if(s[d]!=S){printf("direction %d has sum %lld, not %lld\n",d,s[d],S);return 3;}
 int vx[4]={0,1,0,1},vy[4]={0,0,1,1};map<pair<int,int>,int>I;vector<pair<int,int>>C;for(y=-n;y<=n;y++)for(x=-n;x<=n;x++)if(abs(x-y)<=n){I[{x,y}]=C.size();C.push_back({x,y});}int N=C.size();if(N>127)return 3;
 vector<vector<pair<U,L>>>st(N);size_t used=0;for(d=1;d<=3;d++)for(x=-n-k;x<=n+k;x++)for(y=-n-k;y<=n+k;y++){U b=0;int fi=N;for(int u=0;u<k;u++){auto q=I.find({x+u*vx[d],y+u*vy[d]});if(q!=I.end()){b|=(U)1<<q->second;fi=min(fi,q->second);}}auto a=w.find({d,x,y});if(a!=w.end()){used++;if(!b&&a->second)return 3;}if(b)st[fi].push_back({b,a==w.end()?0:a->second});}
 if(used!=w.size())return 3;L T0=c>2?atoll(v[2]):-1,M=1;vector<pair<U,L>>yw;vector<vector<U>>end(N);vector<int>last(N,-1);for(d=1;d<=3;d++)for(auto&p:C){U b=0;int l=0;bool in=true;for(int u=0;u<k&&in;u++){auto q=I.find({p.first+u*vx[d],p.second+u*vy[d]});if(q==I.end())in=false;else{b|=(U)1<<q->second;l=max(l,q->second);}}if(in){yw.push_back({b,0});end[l].push_back(b);for(int i=0;i<N;i++)if(b>>i&1)last[i]=max(last[i],l);}}
 int nv=0;vector<vector<L>>YY,ZZ;if(T0>=0){f=fopen(v[3],"r");int nw;if(!f||fscanf(f,"%lld %d %d",&M,&nw,&nv)!=3||M<1||nw!=(int)yw.size())return 3;vector<U>ws(nw);for(auto&b:ws){for(int u=0;u<k;u++){if(fscanf(f,"%d",&x)!=1||x<0||x>=N)return 3;b|=(U)1<<x;}}
  map<U,int>id;for(int u=0;u<nw;u++)id[ws[u]]=u;for(auto&q:yw)if(!id.count(q.first))return 3;for(int u=0;u<nw;u++)yw[u].first=ws[u];if((int)id.size()!=nw)return 3;
  for(int i=0;i<N;i++)for(int g=0;g<nv;g++){vector<L>Y(nw),Z(N);for(auto&a:Y)if(fscanf(f,"%lld",&a)!=1||a<0)return 3;for(auto&a:Z)if(fscanf(f,"%lld",&a)!=1||a<0)return 3;
   for(int t=i+1;t<N;t++)for(auto&p:st[t]){L a=0;for(int u=0;u<nw;u++)if(ws[u]&p.first)a+=Y[u];for(int j=0;j<N;j++)if(p.first>>j&1)a-=Z[j];if(a>M*p.second)return 3;}YY.push_back(Y);ZZ.push_back(Z);}}
 vector<array<U,3>>ahead(N);for(int j=0;j<N;j++)for(d=1;d<=3;d++){U b=0;for(int u=1;u<k;u++){auto q=I.find({C[j].first+u*vx[d],C[j].second+u*vy[d]});if(q!=I.end())b|=(U)1<<q->second;}ahead[j][d-1]=b;}
 // last cell of the last window through a cell, for each direction
 vector<array<int,3>>ls(N,{-1,-1,-1});for(d=1;d<=3;d++)for(auto&p:C){int l=0;bool in=true;vector<int>g;for(int u=0;u<k&&in;u++){auto q=I.find({p.first+u*vx[d],p.second+u*vy[d]});if(q==I.end())in=false;else{g.push_back(q->second);l=max(l,q->second);}}if(in)for(int j:g)ls[j][d-1]=max(ls[j][d-1],l);}
 unordered_map<U,L,Hs>A,B;A[0]=0;double tot=0;size_t mx=0;int SP=c>5?atoi(v[4]):-1,NC=c>5?atoi(v[5]):1;L T=-1;vector<pair<U,L>>sv;int ch=0;
 int i=0;again:for(;i<N;i++){if(i==SP&&sv.empty()){sv.assign(A.begin(),A.end());sort(sv.begin(),sv.end());A.clear();for(size_t u=0;u<sv.size()/NC;u++)A.insert(sv[u]);}
  B.clear();U keep=0;for(int j=0;j<N;j++)if(j>i||last[j]>i)keep|=(U)1<<j;U bit=(U)1<<i;
  U past=((U)1<<i<<1)-1;vector<vector<pair<U,L>>>live(nv);for(int g=0;g<nv;g++)for(size_t u=0;u<yw.size();u++)if(YY[i*nv+g][u]&&(yw[u].first&~past))live[g].push_back({yw[u].first,YY[i*nv+g][u]});
  auto put=[&](U m,L co){m&=keep;if(T0>=0){if(co>=T0)return;for(int g=0;g<nv;g++){L a=0;for(auto&q:live[g])if(!(q.first&m))a+=q.second;auto&Z=ZZ[i*nv+g];for(int j=i+1;j<N;j++)if(!(m>>j&1))a-=Z[j];if(co*M+a>(T0-1)*M)return;}}
   U pm=m&past,o=pm;while(o){int j=(unsigned long long)o?__builtin_ctzll((unsigned long long)o):64+__builtin_ctzll((unsigned long long)(o>>64));o&=o-1;bool need=false;for(int t=0;t<3;t++)if(ls[j][t]>i&&!(ahead[j][t]&pm))need=true;if(!need)m&=~((U)1<<j);}
   auto r=B.try_emplace(m,co);if(!r.second&&co<r.first->second)r.first->second=co;};
  for(auto&a:A){if(B.size()+A.size()>20000000)break;U m=a.first;if(m&bit){put(m,a.second);continue;}bool ok=true;for(U b:end[i])if(!(b&m)){ok=false;break;}if(ok)put(m,a.second);for(auto&p:st[i])if(!(p.first&m))put(m|p.first,a.second+p.second);}
  if(A.size()+B.size()>20000000){printf("too many states: cell %d states %zu\n",i,A.size()+B.size());return 2;}swap(A,B);tot+=A.size();mx=max(mx,A.size());}
 for(auto&a:A)if(T<0||a.second<T)T=a.second;
 if(!sv.empty()&&++ch<NC){A.clear();for(size_t u=sv.size()*ch/NC;u<sv.size()*(ch+1)/NC;u++)A.insert(sv[u]);i=SP;goto again;}
 if(T0>=0){if(T>=0){printf("k %d: configuration of weight %lld < %lld\n",k,T,T0);return 1;}T=T0;}L p=k*T,q=S;L g=p,h=q;while(h){L r=g%h;g=h;h=r;}printf("k %d cells %d S %lld: minimum weight >= %lld proved, t(%d) >= %lld/%lld, largest layer %zu\n",k,N,S,T,k,p/g,q/g,mx);return 0;}
