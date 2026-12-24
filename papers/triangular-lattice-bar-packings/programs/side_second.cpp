#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <sys/resource.h>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=__uint128_t;
struct Hash { size_t operator()(Mask a) const { return uint64_t(a) ^ (uint64_t(a>>64)*0x9e3779b97f4a7c15ULL); } };
struct Bar { Mask cells; int x,y,d; };
int k,best; uint64_t nodes=0; bool aborted=false;
vector<pair<int,int>> cells;
map<pair<int,int>,int> index_of;
vector<Mask> windows, rays;
vector<Bar> bars;
vector<vector<int>> covering;
vector<int> path,witness;
unordered_set<Mask,Hash> seen;
chrono::steady_clock::time_point started;
double limit_seconds;
int first(Mask a) { uint64_t lo=a; return lo ? __builtin_ctzll(lo) : 64+__builtin_ctzll(uint64_t(a>>64)); }
int deficiency(Mask occupied) {
  int result=0;
  for (Mask ray:rays) if (Mask hit=occupied&ray) result+=k-cells[first(hit)].second;
  return result;
}
void search(Mask occupied) {
  ++nodes;
  if ((nodes&65535)==0) {
    double elapsed=chrono::duration<double>(chrono::steady_clock::now()-started).count();
    if (elapsed>limit_seconds) { aborted=true; return; }
  }
  if (!seen.insert(occupied).second) return;
  // Clearing this memo only repeats work; it cannot discard a configuration.
  if (seen.size()>2000000) seen.clear();
  vector<pair<int,int>> choices;
  bool unmet=false;
  for (int w=0;w<(int)windows.size();++w) if (!(windows[w]&occupied)) {
    unmet=true;
    vector<pair<int,int>> options;
    for (int b:covering[w]) if (!(bars[b].cells&occupied)) {
      int c=deficiency(occupied|bars[b].cells);
      if (c<best) options.push_back({c,b});
    }
    if (options.empty()) return;
    if (choices.empty() || options.size()<choices.size()) choices=move(options);
  }
  if (!unmet) {
    int c=deficiency(occupied);
    assert(c<best);
    best=c; witness=path;
    cerr<<"incumbent "<<best<<" nodes "<<nodes<<"\n";
    return;
  }
  sort(choices.begin(),choices.end(),[&](auto a,auto b) {
    if(a.first!=b.first) return a.first<b.first;
    int na=0,nb=0;
    for (Mask w:windows) if(!(w&occupied)) { na+=bool(w&bars[a.second].cells); nb+=bool(w&bars[b.second].cells); }
    return na>nb;
  });
  for (auto [c,b]:choices) {
    if(c>=best) continue;
    path.push_back(b); search(occupied|bars[b].cells); path.pop_back();
    if(aborted) return;
  }
}
int main(int argc,char**argv) {
  k=argc>1?atoi(argv[1]):2; limit_seconds=argc>2?atof(argv[2]):120;
  assert(k>=2 && k<=9);
  started=chrono::steady_clock::now();
  array<pair<int,int>,3> dirs={{{1,0},{0,1},{1,1}}};
  for(int y=0;y<k;++y) for(int x=0;x<k+y;++x) { index_of[{x,y}]=cells.size(); cells.push_back({x,y}); }
  assert(cells.size()<=128);
  Mask fixed=(Mask(1)<<k)-1;
  set<Mask> unique_bars,unique_windows;
  set<array<int,3>> starts;
  for(auto [x,y]:cells) for(int d=0;d<3;++d) for(int t=0;t<k;++t)
    starts.insert({x-t*dirs[d].first,y-t*dirs[d].second,d});
  for(auto [x,y,d]:starts) {
    Mask mask=0; int count=0;
    for(int t=0;t<k;++t) {
      auto it=index_of.find({x+t*dirs[d].first,y+t*dirs[d].second});
      if(it!=index_of.end()) { mask|=Mask(1)<<it->second; ++count; }
    }
    if(count==k && !(mask&fixed)) unique_windows.insert(mask);
    if(!(mask&fixed) && unique_bars.insert(mask).second) bars.push_back({mask,x,y,d});
  }
  windows.assign(unique_windows.begin(),unique_windows.end());
  for(int d=1;d<=2;++d) for(int x=0;x<k;++x) {
    Mask ray=0;
    for(int y=1;y<k;++y) ray|=Mask(1)<<index_of.at({x+(d==2?y:0),y});
    rays.push_back(ray);
  }
  covering.resize(windows.size());
  for(int w=0;w<(int)windows.size();++w) for(int b=0;b<(int)bars.size();++b)
    if(windows[w]&bars[b].cells) covering[w].push_back(b);
  best=2*k*(k-1)+1;
  cerr<<"k "<<k<<" cells "<<cells.size()<<" windows "<<windows.size()<<" masks "<<bars.size()<<"\n";
  search(fixed);
  Mask occupied=fixed;
  cout<<"k="<<k<<" status="<<(aborted?"INCOMPLETE":"EXACT")<<" minimum="<<best<<" nodes="<<nodes<<"\n";
  for(int b:witness) {
    assert(!(occupied&bars[b].cells)); occupied|=bars[b].cells;
    cout<<"bar "<<bars[b].x<<" "<<bars[b].y<<" "<<bars[b].d+1<<"\n";
  }
  for(Mask w:windows) assert(w&occupied);
  assert(deficiency(occupied)==best);
  cout<<"occupied"; for(int n=0;n<(int)cells.size();++n) if(occupied&(Mask(1)<<n)) cout<<" ("<<cells[n].first<<","<<cells[n].second<<")"; cout<<"\n";
  rusage usage{}; getrusage(RUSAGE_SELF,&usage);
  cout<<"seconds="<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<" peak_rss_bytes="<<usage.ru_maxrss<<"\n";
  return aborted?2:0;
}
