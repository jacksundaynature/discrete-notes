// Independent finite-region recurrence, written from NOTE definitions before
// inspecting dpfin.cpp. Cells are sorted by (y,x). A bar can be introduced only
// at its least-index cell of R. An already covered cell allows no new bar;
// otherwise either leave it empty or introduce one of those bars disjoint from
// the current occupied mask. Check each contained k-window at its last cell.
// Retain past occupied cells only while they belong to an unchecked window.
// Equal masks have identical possible continuations, so retain minimum cost.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
struct Bar {int d,x,y,c; U m;};
int main(int argc,char**argv){
 if(argc<3){cerr<<"usage cf_file threshold [statecap] [dual_file]\n";return 2;}
 int cap=stoi(argv[2]),k,n,S;size_t statecap=argc>3?stoull(argv[3]):4000000;
 ifstream f(argv[1]);if(!(f>>k>>n>>S))return 2;
 vector<pair<int,int>> cells;map<pair<int,int>,int> id;
 for(int y=-n;y<=n;y++)for(int x=-n;x<=n;x++)if(abs(x-y)<=n){id[{x,y}]=cells.size();cells.push_back({x,y});}
 int N=cells.size();assert(N<64);array<pair<int,int>,3> ds={{{1,0},{0,1},{1,1}}};
 vector<Bar> bars;set<array<int,3>> listed;array<long long,3>sums{};
 for(int d,x,y,c;f>>d>>x>>y>>c;){assert(d>=1&&d<=3&&c>=0);assert(listed.insert({d,x,y}).second);U m=0;auto [dx,dy]=ds[d-1];for(int j=0;j<k;j++){auto it=id.find({x+j*dx,y+j*dy});if(it!=id.end())m|=U(1)<<it->second;}assert(m);bars.push_back({d,x,y,c,m});sums[d-1]+=c;}
 for(int d=1;d<=3;d++)for(int y=-n-k;y<=n+k;y++)for(int x=-n-k;x<=n+k;x++){U m=0;auto[dx,dy]=ds[d-1];for(int j=0;j<k;j++){auto it=id.find({x+j*dx,y+j*dy});if(it!=id.end())m|=U(1)<<it->second;}if(m)assert(listed.count({d,x,y}));}
 for(auto z:sums)assert(z==S);
 vector<U>windows;vector<vector<U>> ending(N);vector<vector<Bar>>starting(N);
 for(auto b:bars){starting[__builtin_ctzll(b.m)].push_back(b);if(__builtin_popcountll(b.m)==k){windows.push_back(b.m);ending[63-__builtin_clzll(b.m)].push_back(b.m);}}
 vector<U> keep(N+1);for(int i=0;i<=N;i++){for(int j=i;j<N;j++)keep[i]|=U(1)<<j;for(U w:windows)if((63-__builtin_clzll(w))>=i)keep[i]|=w;}
 // Past cells cannot collide with bars introduced in the future. In each
 // direction-line retain only its last covered past cell if that cell belongs
 // to an unchecked window. This preserves hit/unhit status of every unchecked
 // window: a later past cell on the same line lies before that window's end.
 vector<vector<U>> linepast(N);
 for(int i=0;i<N;i++){
  map<pair<int,int>,U>groups;U past=(U(1)<<(i+1))-1;
  for(auto b:bars)if(__builtin_popcountll(b.m)==k&&(63-__builtin_clzll(b.m))>i){int line=b.d==1?b.y:(b.d==2?b.x:b.x-b.y);groups[{b.d,line}]|=b.m&past;}
  for(auto [key,m]:groups)if(m)linepast[i].push_back(m);
 }
 // Checked dual lower bounds for the remaining placement problem. If Y,Z>=0
 // and each future bar b satisfies sum_{w meeting b}Y[w]-sum_{j in b}Z[j]
 // <= M*c[b], disjointness and covering every unmet window give
 // M*future_cost >= sum_{unmet w}Y[w]-sum_{free future cells}Z[j].
 struct Dual {vector<pair<U,long long>> ys;vector<long long> zs;long long zsum=0;};
 long long M=1;int G=0;vector<vector<Dual>> dual(N);
 if(argc>4){ifstream q(argv[4]);int W;q>>M>>W>>G;assert(q&&M>0&&W==(int)windows.size()&&G>=0);vector<U>ws(W);set<U>check;
  for(auto &w:ws){for(int j=0,a;j<k;j++){q>>a;assert(q&&a>=0&&a<N);w|=U(1)<<a;}assert(__builtin_popcountll(w)==k);assert(check.insert(w).second);}
  assert(check==set<U>(windows.begin(),windows.end()));
  long long inequalities=0;
  for(int i=0;i<N;i++)for(int g=0;g<G;g++){
   vector<long long>Y(W),Z(N);for(auto &a:Y){q>>a;assert(q&&a>=0);}for(auto&a:Z){q>>a;assert(q&&a>=0);}
   for(int j=i+1;j<N;j++)for(auto b:starting[j]){long long a=0;for(int w=0;w<W;w++)if(ws[w]&b.m)a+=Y[w];for(int z=0;z<N;z++)if((U(1)<<z)&b.m)a-=Z[z];assert(a<=M*b.c);inequalities++;}
   Dual D;D.zs=Z;for(int w=0;w<W;w++)if(Y[w]&&(63-__builtin_clzll(ws[w]))>i)D.ys.push_back({ws[w],Y[w]});for(int j=i+1;j<N;j++)D.zsum+=Z[j];dual[i].push_back(move(D));
  }long long extra;assert(!(q>>extra));cerr<<"validated dual inequalities="<<inequalities<<" scale="<<M<<" vectors="<<G<<"\n";
 }
 cerr<<"k="<<k<<" cells="<<N<<" bars="<<bars.size()<<" windows="<<windows.size()<<" sums="<<sums[0]<<","<<sums[1]<<","<<sums[2]<<" cap="<<cap<<"\n";
 unordered_map<U,int> cur,nxt;cur.emplace(0,0);size_t peak=1;auto start=chrono::steady_clock::now();
 int split=argc>5?stoi(argv[5]):25,batches=argc>6?stoi(argv[6]):16,best=cap+1;
 vector<pair<U,int>> seed;
 for(int batch=-1;batch<batches;batch++){
  int begin=0,finish=split;if(batch>=0){cur.clear();for(size_t j=seed.size()*batch/batches;j<seed.size()*(batch+1)/batches;j++)cur.insert(seed[j]);begin=split;finish=N;cerr<<"batch "<<batch<<" seeds "<<cur.size()<<"\n";}
 for(int i=begin;i<finish;i++){
  nxt.clear();auto add=[&](U m,int c){if(c>cap)return;for(U w:ending[i])if(!(m&w))return;m&=keep[i+1];
   for(auto&D:dual[i]){long long lb=-D.zsum;for(auto [w,a]:D.ys)if(!(m&w))lb+=a;U occ=m&(~((U(1)<<(i+1))-1));while(occ){int z=__builtin_ctzll(occ);occ&=occ-1;lb+=D.zs[z];}if(M*c+lb>M*cap)return;}
   U canonical=m&~((U(1)<<(i+1))-1);for(U line:linepast[i]){U p=m&line;if(p)canonical|=U(1)<<(63-__builtin_clzll(p));}
   auto [it,fresh]=nxt.emplace(canonical,c);if(!fresh&&c<it->second)it->second=c;if(nxt.size()>statecap){cerr<<"STOP state cap "<<statecap<<"\n";exit(3);}};
  for(auto [m,c]:cur){add(m,c);if(!(m&(U(1)<<i)))for(auto b:starting[i])if(!(m&b.m))add(m|b.m,c+b.c);}
  peak=max(peak,nxt.size());cerr<<"cell "<<i<<" states "<<nxt.size()<<"\n";
  if(nxt.size()>statecap){cerr<<"STOP state cap "<<statecap<<"\n";return 3;}cur.swap(nxt);
 }
 if(batch<0){seed.assign(cur.begin(),cur.end());cur.clear();}else if(!cur.empty()){assert(cur.size()==1&&cur.begin()->first==0);best=min(best,cur.begin()->second);}
 }
 if(best==cap+1)cout<<"NO configuration <= "<<cap<<"\n";else cout<<"EXACT_MIN "<<best<<"\n";
 cerr<<"peak="<<peak<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
