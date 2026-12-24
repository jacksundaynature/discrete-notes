// Exact check (integers only) of a weight certificate for windows, Section 4 of the paper.
// The windows are taken in a fixed order; a state is the set of windows hit so far, with its least weight.
// At the first window not yet hit, all positions that hit it are tried.
// Pruning: integers y_w >= 0 with (sum of y_w over the windows hit by a position) <= M * (its weight), checked here,
// show that the remaining weight is at least (sum of y_w over the windows not hit) / M.
// The positions are listed with the formulas of Lemma 5.
// Usage: windows CERTIFICATE T DUAL [maximum number of states, in millions]
// Exit status: 0 proved minimum >= T, 1 a cover of weight < T exists, 2 too many states, 3 invalid input.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <array>
#include <algorithm>
#include <unordered_map>
using namespace std;typedef unsigned __int128 U;typedef long long L;typedef array<int,3> W3;
struct Hs{size_t operator()(const U&x)const{unsigned long long a=(unsigned long long)x,b=(unsigned long long)(x>>64);a^=b*0x9E3779B97F4A7C15ull;a^=a>>31;a*=0xBF58476D1CE4E5B9ull;return a^(a>>29);}};
int main(int c,char**v){FILE*f=fopen(v[1],"r");L T=atoll(v[2]);double cap=c>4?atof(v[4])*1e6:3e7;int m,n;L S;if(!f||fscanf(f,"%d %d %lld",&m,&n,&S)!=3)return 3;map<array<int,4>,L>w;int d,e,x,y;L z;while(fscanf(f,"%d %d %d %d %lld",&d,&e,&x,&y,&z)==5){if(z<0||w.count({d,e,x,y}))return 3;w[{d,e,x,y}]=z;}fclose(f);
 map<pair<int,int>,L>s;for(auto&t:w)s[{t.first[0],t.first[1]}]+=t.second;if(s.size()!=6)return 3;for(auto&t:s)if(t.first.first<1||t.first.first>3||t.first.second<0||t.first.second>1||t.second!=S)return 3;
 int vx[4]={0,1,0,1},vy[4]={0,0,1,1},h=m/2;vector<pair<array<int,3>,W3>>q;for(int t=1;t<=3;t++)for(int i=-n;i<=n;i++)for(int j=-n;j<=n;j++)if(abs(i-j)<=n)q.push_back({{2*(i+j),i-j,t},{t,i-h*vx[t],j-h*vy[t]}});
 sort(q.begin(),q.end());int N=q.size();if(N>127)return 3;map<W3,int>I;for(int i=0;i<N;i++)I[q[i].second]=i;
 int R=n+4*m+4;map<U,L>P;size_t used=0;for(d=1;d<=3;d++)for(e=0;e<2;e++)for(x=-2*R;x<=2*R;x++)for(y=-2*R;y<=2*R;y++){U b=0;auto A=[&](int t,int i,int j){auto k=I.find({t,i,j});if(k!=I.end())b|=(U)1<<k->second;};
  for(int g=0;g<m;g++)for(int l=0;l<m;l++){if(d==1){int j=y-g;A(2,x+l,j);A(3,j+x-y-e+l,j);}if(d==2){int i=y-g;A(1,i,x+l);A(3,i,i+x-y-e+l);}if(d==3){int j=y+g;A(1,j+x-l,j);int i=x+y+e+g;A(2,i,i-x-1-l);}}
  auto k=w.find({d,e,x,y});L co=k==w.end()?0:k->second;if(k!=w.end())used++;if(!b){if(co)return 3;continue;}auto p=P.find(b);if(p==P.end())P[b]=co;else p->second=min(p->second,co);}
 if(used!=w.size())return 3;
 vector<L>Y(N);f=fopen(v[3],"r");L M;if(!f||fscanf(f,"%lld",&M)!=1||M<1)return 3;int t,i,j;for(int k=0;k<N;k++){if(fscanf(f,"%d %d %d %lld",&t,&i,&j,&z)!=4||z<0||!I.count({t,i,j}))return 3;Y[I[{t,i,j}]]=z;}L tot=0;for(L a:Y)tot+=a;
 for(auto&p:P){L a=0;for(int k=0;k<N;k++)if(p.first>>k&1)a+=Y[k];if(a>M*p.second)return 3;}
 vector<vector<pair<U,L>>>by(N);for(auto&p:P)for(int k=0;k<N;k++)if(p.first>>k&1)by[k].push_back(p);
 vector<unordered_map<U,L,Hs>>D(N+1);D[0][0]=0;double st=0;size_t mx=0;L best=-1;U full=((U)1<<N)-1;
 for(int k=0;k<N;k++){st+=D[k].size();mx=max(mx,D[k].size());for(auto&a:D[k])for(auto&p:by[k]){U b=a.first|p.first;L co=a.second+p.second;if(co>=T)continue;if(b==full){if(best<0||co<best)best=co;continue;}
   L r=0;U o=full&~b;int g=-1;for(int u=k+1;u<N;u++)if(o>>u&1){if(g<0)g=u;r+=Y[u];}if(co*M+r>(T-1)*M)continue;auto it=D[g].try_emplace(b,co).first;if(co<it->second)it->second=co;}
  unordered_map<U,L,Hs>().swap(D[k]);double live=0;for(int u=k+1;u<N;u++)live+=D[u].size();if(live>cap){printf("too many states: window %d states %.0f\n",k,live);return 2;}}
 if(best>=0){printf("cover of weight %lld < %lld\n",best,T);return 1;}
 printf("windows %d patterns %zu S %lld: minimum weight >= %lld proved, states %.0f\n",N,P.size(),S,T,st);return 0;}
