// Independent check of a window certificate for the lower density bound of ERR:LD sets.
// Detector u reports 2 (intruder at u), 1 (at a neighbour) or 0; reports of any two cases differ in >= 3 detectors.
// Certificate: window W, integers z_t(q) / D for translations t and patterns q on A_t = {c in W : c+t in W} (order of W).
// For a code S let p be the set S seen in a translate of W.  With G = symmetries of the grid that map W to a translate of
// W and S(p) = (1/|G|) sum_{h in G} sum_t [ z_t((hp)|A_t) - z_t((hp)|A_t+t) ] / D, the average of S(p) over all translates
// of a periodic code is 0.  Hence density >= min over all admissible p of |p|/|W| - S(p).  All arithmetic is in integers.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <vector>
#include <map>
#include <set>
#include <unordered_map>
#include <algorithm>
using namespace std;
typedef pair<int,int> P2;
int main(int argc,char**argv){
  FILE*f=fopen(argv[1],"r");char g[16];int n,nr;long long D;if(!f||fscanf(f,"%15s %d %lld %d",g,&n,&D,&nr)!=4)return 1;
  vector<P2>W(n);for(auto&c:W)if(fscanf(f,"%d %d",&c.first,&c.second)!=2)return 1;
  map<P2,int>idx;for(int i=0;i<n;i++)idx[W[i]]=i; if((int)idx.size()!=n||n>30)return 1;
  vector<P2>nb={{1,0},{-1,0},{0,1},{0,-1},{1,1},{-1,-1}};
  if(!strcmp(g,"KING")){nb.push_back({1,-1});nb.push_back({-1,1});} else if(strcmp(g,"TRI"))return 1;
  set<P2>nbs(nb.begin(),nb.end());
  // constraints: the detectors whose reports differ for the two cases (u vs. nothing, u vs. v)
  auto rep=[&](P2 v,P2 d){ if(v==d)return 2; return nbs.count({v.first-d.first,v.second-d.second})?1:0; };
  set<pair<uint32_t,int>>cons;
  for(int x=-12;x<=18;x++)for(int y=-12;y<=18;y++){
    P2 u={x,y};
    for(int i=-3;i<=3;i++)for(int j=-3;j<=3;j++){
      bool none=(i==0&&j==0);P2 v={x+i,y+j};
      set<P2>cand;cand.insert(u);for(auto&s:nb)cand.insert({x+s.first,y+s.second});
      if(!none){cand.insert(v);for(auto&s:nb)cand.insert({v.first+s.first,v.second+s.second});}
      uint32_t m=0;int out=0;
      for(auto&d:cand)if(rep(u,d)!=(none?0:rep(v,d))){auto it=idx.find(d);if(it==idx.end())out++;else m|=1u<<it->second;}
      if(3-out>0&&m)cons.insert({m,3-out});
    }
  }
  // symmetries
  vector<vector<int>>G;
  for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++)for(int d=-1;d<=1;d++){
    if(abs(a*d-b*c)!=1)continue;bool ok=1;for(auto&s:nb)if(!nbs.count({a*s.first+b*s.second,c*s.first+d*s.second}))ok=0;if(!ok)continue;
    vector<P2>im;for(auto&w:W)im.push_back({a*w.first+b*w.second,c*w.first+d*w.second});
    P2 m0={1000,1000},m1={1000,1000};for(int i=0;i<n;i++){m0.first=min(m0.first,im[i].first);m0.second=min(m0.second,im[i].second);m1.first=min(m1.first,W[i].first);m1.second=min(m1.second,W[i].second);}
    vector<int>p;for(auto&q:im){auto it=idx.find({q.first-m0.first+m1.first,q.second-m0.second+m1.second});if(it==idx.end()){ok=0;break;}p.push_back(it->second);}
    if(ok)G.push_back(p);
  }
  // potentials
  map<P2,unordered_map<uint32_t,long long>>z;for(int r=0;r<nr;r++){int a,b;long long q,v;if(fscanf(f,"%d %d %lld %lld",&a,&b,&q,&v)!=4)return 1;z[{a,b}][(uint32_t)q]+=v;}
  struct Dir{vector<int>A,B;unordered_map<uint32_t,long long>*z;};vector<Dir>dirs;
  for(auto&kv:z){Dir d;d.z=&kv.second;for(int i=0;i<n;i++){auto it=idx.find({W[i].first+kv.first.first,W[i].second+kv.first.second});if(it!=idx.end()){d.A.push_back(i);d.B.push_back(it->second);}}dirs.push_back(d);}
  vector<pair<uint32_t,int>>C(cons.begin(),cons.end());
  // enumerate every admissible pattern, cell by cell
  vector<vector<pair<uint32_t,int>>>at(n);for(auto&c:C){int top=31-__builtin_clz(c.first);at[top].push_back(c);}
  long long G_=G.size(),best=0,count=0;bool first=1;
  vector<pair<uint32_t,int>>stk={{0u,0}};
  while(!stk.empty()){
    auto [p,i]=stk.back();stk.pop_back();
    if(i==n){count++;long long s=0;
      for(auto&h:G){uint32_t hp=0;for(uint32_t q=p;q;q&=q-1)hp|=1u<<h[__builtin_ctz(q)];
        for(auto&d:dirs){uint32_t a=0,b=0;for(size_t k=0;k<d.A.size();k++){a|=((hp>>d.A[k])&1u)<<k;b|=((hp>>d.B[k])&1u)<<k;}
          auto x=d.z->find(a);if(x!=d.z->end())s+=x->second;auto y=d.z->find(b);if(y!=d.z->end())s-=y->second;}}
      long long val=(long long)__builtin_popcount(p)*G_*D-(long long)n*s;   // = (|p|/n - S(p)) * n |G| D
      if(first||val<best){best=val;first=0;}
      continue;}
    for(int v=0;v<2;v++){uint32_t q=p|((uint32_t)v<<i);bool ok=1;for(auto&c:at[i])if(__builtin_popcount(q&c.first)<c.second){ok=0;break;}if(ok)stk.push_back({q,i+1});}
  }
  long long den=(long long)n*G_*D;
  printf("%s window %d cells, symmetries %lld, constraints %zu, admissible patterns %lld\n",g,n,G_,C.size(),count);
  printf("density >= %lld / %lld = %.10f\n",best,den,(double)best/den);
}
