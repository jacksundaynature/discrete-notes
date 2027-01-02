// Second enumeration, for a comparison with rooms.cpp; no shared code.  Usage: walk T|S N
// It walks along unit edges of the tiling instead of whole sides, prunes only with "a side moves each coordinate by at
// most 2", and finds the interior by a flood fill of the triangles from outside instead of a ray test.  Every room is
// also tested against Pick's theorem and (on T) against equation (4.2) of de Winter and Tokarsky.
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <vector>
using namespace std;
const int Z=72, H=36; int N; bool sq; map<pair<int,int>,long> res;
struct Pt{int x,y;}; vector<Pt> path; vector<bool> corner; bool used[Z][Z];
// edges: h[x][y] from (x,y) to (x+1,y), v[x][y] from (x,y) to (x,y+1), g[x][y] the diagonal of the square [x,x+1]x[y,y+1]
bool h[Z][Z],v[Z][Z],g[Z][Z];
bool mainDiag(int x,int y){ return ((x+y)&1)==0; }
bool isA(int x,int y){ return !(x&1)&&!(y&1); }
bool* edge(int x,int y,int a,int b){ int lx=min(x,a),ly=min(y,b); if(y==b) return &h[lx][y]; if(x==a) return &v[x][ly];
  bool rising=(a-x)==(b-y); if(rising!=mainDiag(lx,ly)) return nullptr; return &g[lx][ly]; }
// triangles: index 0 = the one below the diagonal (contains the bottom edge), 1 = the one above
bool out[Z][Z][2];
void fill(int x0,int y0,int x1,int y1){ for(int x=x0;x<x1;x++)for(int y=y0;y<y1;y++)out[x][y][0]=out[x][y][1]=false;
  vector<array<int,3>> st; auto push=[&](int x,int y,int t){ if(x<x0||y<y0||x>=x1||y>=y1||out[x][y][t])return; out[x][y][t]=true; st.push_back({x,y,t}); };
  push(x0,y0,0); while(!st.empty()){ auto [x,y,t]=st.back(); st.pop_back(); if(!g[x][y])push(x,y,1-t); bool m=mainDiag(x,y);
    if(t==0){ if(!h[x][y])push(x,y-1,1); } else { if(!h[x][y+1])push(x,y+1,0); }
    // rising diagonal: triangle 0 also has the right edge, 1 the left edge; falling diagonal: the other way round
    bool right=(t==0)==m; if(right){ if(!v[x+1][y]) push(x+1,y,mainDiag(x+1,y)?1:0); } else { if(!v[x][y]) push(x-1,y,mainDiag(x-1,y)?0:1); } } }
void finish(){ long a=0; int n=path.size(),x0=Z,x1=0,y0=Z,y1=0; for(int i=0;i<n;i++){ Pt p=path[i],q=path[(i+1)%n]; a+=(long)p.x*q.y-(long)p.y*q.x; x0=min(x0,p.x);x1=max(x1,p.x);y0=min(y0,p.y);y1=max(y1,p.y); }
  if(a<0) return; fill(x0-1,y0-1,x1+1,y1+1); int M=0,kB=0,kC=0,T=0,f=0,U=0,Q=0;
  auto in=[&](int x,int y,int t){return !out[x][y][t];};
  for(int x=x0-1;x<=x1;x++)for(int y=y0-1;y<=y1;y++)T+=in(x,y,0)+in(x,y,1);
  for(int x=x0;x<=x1;x++)for(int y=y0;y<=y1;y++){ if(used[x][y]) { bool cn=true; for(int i=0;i<n;i++)if(path[i].x==x&&path[i].y==y)cn=corner[i]; if(!cn)f++;
        if((x+y)&1){ int c=0; if(x&1){ c=in(x-1,y,0)+in(x,y,0)+in(x-1,y-1,1)+in(x,y-1,1);} else { c=in(x,y,mainDiag(x,y)?1:0)+in(x,y-1,mainDiag(x,y-1)?1:0)+in(x-1,y,mainDiag(x-1,y)?0:1)+in(x-1,y-1,mainDiag(x-1,y-1)?0:1);} if(c==1)Q++; }
        continue; }
      if(!in(x,y,0)) continue; if(isA(x,y))M++; else if(x&1&&y&1)kB++; else kC++; }
  (void)U; if(T!=a||a!=2L*(M+kB+kC)+n-2){ puts("PICK FAILS"); exit(1); }
  if(!sq){ int d3=N-(10*M+2+2*f+Q-4*kC-2*kB); if(d3<0||d3%3){ printf("(4.2) FAILS %d\n",d3); exit(1);} }
  if(M)res[{M,kB+kC}]++; res[{0,0}]++; }
void go(int x,int y,int dx,int dy,int sides){ // at (x,y), arrived with direction (dx,dy), sides begun so far
  for(int ex=-1;ex<=1;ex++)for(int ey=-1;ey<=1;ey++){ if(!ex&&!ey)continue; if(sq&&ex&&ey)continue; if(ex==-dx&&ey==-dy)continue; bool straight=ex==dx&&ey==dy; if(straight&&!isA(x,y))continue;
    int s=sides+(straight?0:1); if(s>N)continue; int X=x+ex,Y=y+ey; bool*e=edge(x,y,X,Y); if(!e)continue; Pt o=path[0];
    if(X==o.x&&Y==o.y){ if(s!=N)continue; int fx=path[1].x-o.x,fy=path[1].y-o.y; if(fx==ex&&fy==ey)continue; corner.back()=!straight; *e=true; finish(); *e=false; continue; }
    if(used[X][Y]||Y<o.y||(Y==o.y&&X<o.x))continue; int rem=2*(N-s)+1; if(abs(X-o.x)>rem||abs(Y-o.y)>rem)continue;
    corner.back()=!straight; *e=true; used[X][Y]=true; path.push_back({X,Y}); corner.push_back(true); go(X,Y,ex,ey,s); path.pop_back(); corner.pop_back(); used[X][Y]=false; *e=false; } }
int main(int c,char**a){ sq=a[1][0]=='S'; N=atoi(a[2]); for(int i=0;i<2;i++)for(int j=0;j<2;j++){ path={{H+i,H+j}}; corner={true}; used[H+i][H+j]=true; go(H+i,H+j,0,0,0); used[H+i][H+j]=false; }
  for(auto&p:res) if(p.first.first) printf("%s %d %d %d %ld\n",a[1],N,p.first.first,p.first.second,p.second); fprintf(stderr,"%ld polygons\n",res[{0,0}]); }
