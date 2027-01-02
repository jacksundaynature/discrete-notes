// Enumerates all rooms with exactly N sides, one side after the other.  Usage: rooms T|S N [threads [full]]   (full: all lines  tiling N sources posts count)
// Lattice points: A = both coordinates even, B = both odd, C = mixed.  T: tiling by isosceles right triangles
// (horizontal, vertical and, at A and B, diagonal sides); S: square tiling (horizontal and vertical sides).
// A room is a simple polygon whose vertices are lattice points and whose sides contain no B or C in their interior;
// every interior B or C is a post, every interior A a source.  Rooms are counted up to translations by even vectors;
// "types" are counted up to all isometries of the tiling that preserve the A-points.
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <set>
#include <thread>
#include <vector>
using namespace std;
typedef vector<pair<int,int>> Poly;
static const int DX[8]={1,1,0,-1,-1,-1,0,1}, DY[8]={0,1,1,1,0,-1,-1,-1}, O=48;
static bool S; static int N;
static inline int type(int x,int y){ x&=1; y&=1; return (!x&&!y)?0:(x&&y)?1:2; }      // 0 A, 1 B, 2 C
struct Work {
  int px[64],py[64]; bool occ[96][96]; int sx,sy;
  long total=0; map<pair<int,int>,long> cnt; map<int,set<Poly>> least; map<int,int> leastk; int slack=1000;
  // least[m]: types with at least m sources (m = 2) and the fewest posts; least[-1]: types with the most sources
  int maxM=0; set<Poly> most;
  Poly canon(){ Poly best; for(int g=0;g<8;g++){ Poly q(N); int mx=1000,my=1000;
      for(int i=0;i<N;i++){ int x=px[i]-O,y=py[i]-O; if(g&1)x=-x; if(g&2)y=-y; if(g&4)swap(x,y); q[i]={x,y}; mx=min(mx,x); my=min(my,y); }
      mx-=((mx%2)+2)%2; my-=((my%2)+2)%2; for(auto&p:q){p.first-=mx;p.second-=my;}
      long a=0; for(int i=0;i<N;i++){auto&u=q[i];auto&v=q[(i+1)%N];a+=u.first*v.second-u.second*v.first;} if(a<0)q=Poly(q.rbegin(),q.rend());
      int s=0; for(int i=1;i<N;i++) if(q[i]<q[s])s=i; Poly r; for(int i=0;i<N;i++)r.push_back(q[(s+i)%N]); if(best.empty()||r<best)best=r; }
    return best; }
  void finish(){ long a=0; int x0=1000,x1=0,y0=1000,y1=0;
    for(int i=0;i<N;i++){ int j=(i+1)%N; a+=px[i]*py[j]-px[j]*py[i]; x0=min(x0,px[i]);x1=max(x1,px[i]);y0=min(y0,py[i]);y1=max(y1,py[i]); }
    if(a<0) return;                                    // each polygon is met in both directions
    total++; int M=0,k=0,ax=1000,bx=0,ay=1000,by=0,au=1000,bu=-1000,av=1000,bv=-1000;
    for(int y=y0+1;y<y1;y++) for(int x=x0+1;x<x1;x++){ if(occ[x][y]) continue; bool in=false;
      for(int i=0;i<N;i++){ int j=(i+1)%N; if((py[i]>y)!=(py[j]>y)){ long n=(long)(y-py[i])*(px[j]-px[i]),d=py[j]-py[i],l=(long)(x-px[i])*d; if(d>0?l<n:l>n) in=!in; } }
      if(!in) continue; if(type(x,y)) {k++; continue;}
      M++; ax=min(ax,x);bx=max(bx,x);ay=min(ay,y);by=max(by,y);au=min(au,x+y);bu=max(bu,x+y);av=min(av,x-y);bv=max(bv,x-y); }
    if(!M) return; cnt[{M,k}]++;
    slack=min(slack,S? 2*N-3*(bu-au+bv-av) : N-(bx-ax)-(by-ay));
    if(M>=2 && (!leastk.count(2)||k<=leastk[2])){ if(!leastk.count(2)||k<leastk[2]){leastk[2]=k;least[2].clear();} least[2].insert(canon()); }
    if(M>=maxM){ if(M>maxM){maxM=M;most.clear();} if(most.size()<100000) most.insert(canon()); } }
  void rec(int n,int d,int part,int parts){ int x=px[n-1],y=py[n-1],t=type(x,y);
    for(int e=0;e<8;e++){ if(n>1&&((e-d)&3)==0) continue; if((e&1)&&(S||t==2)) continue;
      for(int L=1;L<=2;L++){ int ix=x+DX[e],iy=y+DY[e]; if(L==2&&type(ix,iy)) break; int X=x+L*DX[e],Y=y+L*DY[e];
        if(X==sx&&Y==sy){ if(n==N){ int ux=px[1]-sx,uy=py[1]-sy; if(ux*DY[e]!=uy*DX[e]){ bool o=occ[ix][iy]; if(L==2)occ[ix][iy]=true; finish(); occ[ix][iy]=o; } } break; }
        if(occ[X][Y]||Y<sy||(Y==sy&&X<sx)) break;      // the start is the lowest vertex, the leftmost one of these
        if(n<N){ int m=N-n; if(abs(X-sx)+abs(Y-sy)>2*m+2) continue;      // Lemma 2 of the paper (weaker form)
          if(n==4&&parts>1){ static thread_local long c=0; if((c++)%parts!=part) continue; }
          px[n]=X;py[n]=Y; if(L==2)occ[ix][iy]=true; occ[X][Y]=true; rec(n+1,e,part,parts); occ[X][Y]=false; if(L==2)occ[ix][iy]=false; } } } }
  void run(int part,int parts){ memset(occ,0,sizeof occ); for(int a=0;a<2;a++)for(int b=0;b<2;b++){ sx=O+a;sy=O+b;px[0]=sx;py[0]=sy;occ[sx][sy]=true;rec(1,-1,part,parts);occ[sx][sy]=false; } }
};
static void show(const Poly&p){ for(auto&v:p)printf("(%d,%d)",v.first,v.second); puts(""); }
int main(int c,char**v){ S=v[1][0]=='S'; N=atoi(v[2]); int P=c>3&&N>5?atoi(v[3]):1; vector<Work> w(P); vector<thread> t;
  for(int i=0;i<P;i++) t.emplace_back([&,i]{w[i].run(i,P);}); for(auto&x:t)x.join();
  Work&r=w[0]; for(int i=1;i<P;i++){ Work&q=w[i]; r.total+=q.total; r.slack=min(r.slack,q.slack); for(auto&p:q.cnt)r.cnt[p.first]+=p.second;
    if(q.leastk.count(2)){ int k=q.leastk[2]; if(!r.leastk.count(2)||k<r.leastk[2]){r.leastk[2]=k;r.least[2]=q.least[2];} else if(k==r.leastk[2]) r.least[2].insert(q.least[2].begin(),q.least[2].end()); }
    if(q.maxM>r.maxM){r.maxM=q.maxM;r.most=q.most;} else if(q.maxM==r.maxM) r.most.insert(q.most.begin(),q.most.end()); }
  if(c>4){ for(auto&p:r.cnt)printf("%s %d %d %d %ld\n",v[1],N,p.first.first,p.first.second,p.second); return 0; }
  printf("%s N=%d: %ld polygons; most sources %d",v[1],N,r.total,r.maxM);
  if(r.maxM) printf(" (%zu types); %s = %d",r.most.size(),S?"min 2N-3(U+V)":"min N-w-h",r.slack); puts("");
  map<int,map<int,long>> q; for(auto&p:r.cnt)q[p.first.first][p.first.second]=p.second;
  for(auto&m:q){ printf("  %d source%s, rooms by number of posts:",m.first,m.first>1?"s":""); int z=0; for(auto&p:m.second){ if(z++==4){printf(" ...");break;} printf(" %d:%ld",p.first,p.second); } puts(""); }
  if(r.leastk.count(2)){ printf("  two or more sources, fewest posts %d, types %zu",r.leastk[2],r.least[2].size()); if(r.least[2].size()>6){printf(", e.g. ");show(*r.least[2].begin());} else {puts(":"); for(auto&p:r.least[2]){printf("    ");show(p);}} }
  if(r.maxM>2&&r.most.size()<=2) for(auto&p:r.most){ printf("  most sources: "); show(p); }
}
