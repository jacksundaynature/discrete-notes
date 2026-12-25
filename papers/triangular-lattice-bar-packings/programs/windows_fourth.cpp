// Independent exhaustive certificate verifier, written before opening the supplied solvers.
// Invert the published incidence inequalities; use three unsigned 64-bit mask words.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using I=int64_t; using Key=array<int,4>; using W=array<int,3>; using Mask=array<uint64_t,3>;
constexpr int m=4; constexpr size_t LIVE_CAP=40000000, BYTE_CAP=2400000000ULL;
struct P {Key key; I cost; Mask mask;};
struct State {Mask u; I cost;};
vector<W> windows; vector<I> dual; vector<P> positions; vector<vector<int>> options;
vector<vector<State>> layers; I M=0,T=0; size_t live=0,capacity_bytes=0,peak_live=0,peak_bytes=0; uint64_t processed=0;
void require(bool b,const char*s){if(!b){cerr<<"FAIL "<<s<<"\n";exit(3);}}
bool bit(Mask a,int i){return (a[i/64]>>(i%64))&1;}
void setbit(Mask&a,int i){a[i/64]|=uint64_t(1)<<(i%64);}
int first(Mask a){for(int k=0;k<3;++k)if(a[k])return 64*k+__builtin_ctzll(a[k]);return windows.size();}
Mask diff(Mask a,Mask b){for(int k=0;k<3;++k)a[k]&=~b[k];return a;}
bool hit(Key p,W w){auto[d,e,x,y]=p;auto[t,i,j]=w;if(d==t)return false;
 if(d==1){if(t==2)return x<=i&&i<x+m&&y-m<j&&j<=y;return y-m<j&&j<=y&&x-y-e<=i-j&&i-j<x-y-e+m;}
 if(d==2){if(t==1)return y-m<i&&i<=y&&x<=j&&j<x+m;return y-m<i&&i<=y&&x-y-e<=j-i&&j-i<x-y-e+m;}
 if(t==1)return y<=j&&j<y+m&&x-m<i-j&&i-j<=x;
 return x+y+e<=i&&i<x+y+e+m&&-x-1-m<j-i&&j-i<=-x-1;
}
I dualsum(Mask a){I s=0;for(int k=0;k<3;++k)while(a[k]){int j=__builtin_ctzll(a[k]);s+=dual[64*k+j];a[k]&=a[k]-1;}return s;}
void squeeze(vector<State>&v){sort(v.begin(),v.end(),[](const State&a,const State&b){if(a.u!=b.u)return a.u<b.u;return a.cost<b.cost;});size_t n=v.size();v.erase(unique(v.begin(),v.end(),[](const State&a,const State&b){return a.u==b.u;}),v.end());live-=n-v.size();}
void append(int j,State s){auto&v=layers[j];require(live<LIVE_CAP,"live state cap");if(v.size()==v.capacity()){
 size_t nc=max(size_t(16),2*v.capacity());size_t nb=nc*sizeof(State);require(capacity_bytes+nb<BYTE_CAP,"allocation byte cap");peak_bytes=max(peak_bytes,capacity_bytes+nb);size_t old=v.capacity()*sizeof(State);v.reserve(nc);capacity_bytes+=v.capacity()*sizeof(State)-old;}
 v.push_back(s);++live;peak_live=max(peak_live,live);
 if(v.size()>=500000 && v.size()%500000==0)squeeze(v);
}
int main(int argc,char**argv){require(argc>=3,"usage cert threshold [witness file]");T=stoll(argv[2]);require(T>0&&T<1000000,"threshold");
 ifstream cf(argv[1]);int mm,n;I S;require(bool(cf>>mm>>n>>S),"header");require(mm==4&&n==141&&S==1000000,"header values");map<Key,I>C;array<array<I,2>,3>sums{};int d,e,x,y;I c;
 while(cf>>d>>e>>x>>y>>c){require(d>=1&&d<=3&&e>=0&&e<=1&&c>=0&&c<=S,"position input");require(C.emplace(Key{d,e,x,y},c).second,"duplicate position");sums[d-1][e]+=c;}require(cf.eof(),"certificate parse");for(auto a:sums)for(I s:a){cout<<"SUM "<<s<<"\n";require(s==S,"class sum");}
 set<W> Q;array<array<int,2>,3> V={{{1,0},{0,1},{1,1}}};
 for(int a=-5;a<=5;++a)for(int b=-5;b<=5;++b){int N=a*a-a*b+b*b;for(int t=1;t<=3;++t){auto[x,y]=V[t-1];int s=abs(2*(a*x+b*y)-(a*y+b*x));if(N<=7||(N==9&&(s==3||s==6))||(N==12&&s==0)||(N==13&&(s==2||s==5)))Q.insert({t,a-2*x,b-2*y});}}
 // N >= (a*a+b*b)/2, so N<=13 implies |a|,|b|<=5.
 require(Q.size()==141,"Q size");ifstream df("dual_141.txt");require(bool(df>>M)&&M>0,"dual scale");set<W> seen;int t,i,j;I z;while(df>>t>>i>>j>>z){W w={t,i,j};require(Q.count(w)&&seen.insert(w).second&&z>=0,"dual windows/coefficients");windows.push_back(w);dual.push_back(z);}require(df.eof()&&seen==Q,"dual exact Q");
 set<Key> candidates;for(auto w:windows)for(int d=1;d<=3;++d)if(d!=w[0])for(int e=0;e<2;++e){int t=w[0],i=w[1],j=w[2];
 if(d==1&&t==2)for(int x=i-m+1;x<=i;++x)for(int y=j;y<=j+m-1;++y)candidates.insert({d,e,x,y});
 if(d==1&&t==3)for(int y=j;y<=j+m-1;++y)for(int x=i-j+y+e-m+1;x<=i-j+y+e;++x)candidates.insert({d,e,x,y});
 if(d==2&&t==1)for(int y=i;y<=i+m-1;++y)for(int x=j-m+1;x<=j;++x)candidates.insert({d,e,x,y});
 if(d==2&&t==3)for(int y=i;y<=i+m-1;++y)for(int x=j-i+y+e-m+1;x<=j-i+y+e;++x)candidates.insert({d,e,x,y});
 if(d==3&&t==1)for(int y=j-m+1;y<=j;++y)for(int x=i-j;x<=i-j+m-1;++x)candidates.insert({d,e,x,y});
 if(d==3&&t==2)for(int x=i-j-m;x<=i-j-1;++x)for(int y=i-m+1-x-e;y<=i-x-e;++y)candidates.insert({d,e,x,y});}
 for(auto[k,c]:C)require(candidates.count(k),"listed position outside candidate union");
 Mask full{},zero{};for(int w=0;w<n;++w)setbit(full,w);vector<I>lambda(n,INT64_MAX);map<Mask,int>dedup;int zeros=0;I maxc=0,maxds=0;ofstream audit("independent_patterns.txt");
 for(auto k:candidates){I c=C.count(k)?C[k]:0;Mask h{};for(int w=0;w<n;++w)if(hit(k,windows[w])){setbit(h,w);lambda[w]=min(lambda[w],c);}require(h!=Mask{},"empty mask");I ds=dualsum(h);require(ds<=M*c,"dual inequality");maxds=max(maxds,ds);maxc=max(maxc,c);if(c==0){++zeros;for(int r=0;r<3;++r)zero[r]|=h[r];}
 for(int v:k)audit<<v<<' ';audit<<c;for(uint64_t v:h)audit<<' '<<v;audit<<'\n';auto it=dedup.find(h);if(it==dedup.end()){dedup[h]=positions.size();positions.push_back({k,c,h});}else if(c<positions[it->second].cost)positions[it->second]={k,c,h};}
 array<I,3>L{};for(int w=0;w<n;++w)L[windows[w][0]-1]+=lambda[w];for(I l:L)cout<<"LAMBDA "<<l<<'\n';
 cout<<"Q "<<n<<" LISTED "<<C.size()<<" CANDIDATES "<<candidates.size()<<" ZERO "<<zeros<<" PATTERNS "<<positions.size()<<"\n";cout<<"DUAL M "<<M<<" SUM "<<dualsum(full)<<" MAX_POSITION_SUM "<<maxds<<" MAX_COST "<<maxc<<"\n";
 for(int d=1;d<=3;++d)for(int e=0;e<2;++e){int xmin=999,xmax=-999,ymin=999,ymax=-999,count=0;for(auto k:candidates)if(k[0]==d&&k[1]==e){xmin=min(xmin,k[2]);xmax=max(xmax,k[2]);ymin=min(ymin,k[3]);ymax=max(ymax,k[3]);++count;}cout<<"RANGE "<<d<<' '<<e<<' '<<xmin<<' '<<xmax<<' '<<ymin<<' '<<ymax<<" COUNT "<<count<<'\n';}
 if(argc>3){ifstream wf(argv[3]);Mask cover{};I total=0;set<Key>keys;while(wf>>d>>e>>x>>y){Key k={d,e,x,y};require(candidates.count(k)&&keys.insert(k).second,"witness position");total+=C.count(k)?C[k]:0;for(int w=0;w<n;++w)if(hit(k,windows[w]))setbit(cover,w);}require(wf.eof()&&cover==full,"witness cover");cout<<"WITNESS COST "<<total<<" POSITIONS "<<keys.size()<<'\n';return 0;}
 options.resize(n);for(int p=0;p<(int)positions.size();++p)for(int w=0;w<n;++w)if(bit(positions[p].mask,w))options[w].push_back(p);
 layers.resize(n);Mask init=diff(full,zero);append(first(init),{init,0});cout.flush();bool found=false;I attained=-1;
 for(int w=0;w<n&&!found;++w){squeeze(layers[w]);for(const State s:layers[w]){++processed;if(s.cost+(dualsum(s.u)+M-1)/M>=T)continue;
 for(int p:options[w]){I cost=s.cost+positions[p].cost;if(cost>=T)continue;Mask rem=diff(s.u,positions[p].mask);int dest=first(rem);require(dest>w,"layer order");if(dest==n){found=true;attained=cost;break;}if(cost+(dualsum(rem)+M-1)/M>=T)continue;append(dest,{rem,cost});}if(found)break;}
 live-=layers[w].size();capacity_bytes-=layers[w].capacity()*sizeof(State);vector<State>().swap(layers[w]);cerr<<"LAYER "<<w<<" PROCESSED "<<processed<<" LIVE "<<live<<" BYTES "<<capacity_bytes<<'\n';}
 cout<<"RESULT threshold="<<T<<" found="<<found<<" cost="<<attained<<" processed="<<processed<<" peak_live="<<peak_live<<" peak_alloc_bytes="<<peak_bytes<<'\n';
}
