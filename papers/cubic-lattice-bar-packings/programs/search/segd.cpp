// Continuum planar problem: unit segments in directions e1,e2,e1+e2 on a torus R^2/Lambda; every free chord in the 3 directions must be <=1.
// rho = N/area (affine area, unit parallelogram e1,e2 = 1).  Crossings are allowed (relaxation).
// Phi = sum over critical free chords of max(0,len-1)^2 ; a chord of maximal length passes just beside a segment endpoint OR through a crossing of two segments; both are tested.
// usage: segd N rhoTarget SECONDS seed [1 = print every rough solution, as needed by slp.py]      success = Phi<1e-10, then the exact scale-invariant value N*max(1,M)^2/area is printed and the target is lowered
#include <vector>
#include <random>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <algorithm>
using namespace std; mt19937_64 R; double U(){return (R()>>11)*0x1.0p-53;} double G(){static normal_distribution<double> g;return g(R);}
const double DX[3]={1,0,1},DY[3]={0,1,1}; int N; double A; const double CAP=3;
struct S{double x,y;int d;}; struct C{vector<S> s; double a,b,c;}; // lattice (a,0),(b,c) with a*c=A
double M; vector<S> cp;
static inline double cr(double ax,double ay,double bx,double by){return ax*by-ay*bx;}
double phi(const C&q){ cp.clear(); M=0; const double RR=CAP+1.01;
  // copies that meet the box of radius RR around the fundamental domain
  double xmin=1e9,xmax=-1e9,ymin=1e9,ymax=-1e9; for(auto&s:q.s){xmin=min(xmin,s.x);xmax=max(xmax,s.x+1);ymin=min(ymin,s.y);ymax=max(ymax,s.y+1);}
  xmin-=RR;xmax+=RR;ymin-=RR;ymax+=RR;
  for(auto&s:q.s){int j0=ceil((ymin-1-s.y)/q.c),j1=floor((ymax-s.y)/q.c);for(int j=j0;j<=j1;j++){double x=s.x+j*q.b,y=s.y+j*q.c;int i0=ceil((xmin-1-x)/q.a),i1=floor((xmax-x)/q.a);for(int i=i0;i<=i1;i++)cp.push_back({x+i*q.a,y,s.d});}}
  double F=0; const double e=1e-9;
  for(auto&s:q.s)for(int k=0;k<2;k++){double px=s.x+k*DX[s.d],py=s.y+k*DY[s.d],o=k?1:-1; // outward along s
    for(int d=0;d<3;d++)if(d!=s.d){ double f[2]={CAP,CAP},g[2]={CAP,CAP}; // side 0: outward (segment absent), side 1: inward
      for(auto&t:cp)if(t.d!=d){ double D=cr(DX[d],DY[d],DX[t.d],DY[t.d]); // solve p+eps + r*dir_d = t + u*dir_t
        for(int z=0;z<2;z++){double ee=(z?-e:e)*o,X=px+ee*DX[s.d],Y=py+ee*DY[s.d],wx=t.x-X,wy=t.y-Y; double u=cr(wx,wy,DX[d],DY[d])/D; /* sign below */ u=-cr(DX[d],DY[d],wx,wy)/D; if(u<0||u>1)continue; double r=cr(wx,wy,DX[t.d],DY[t.d])/D; if(z&&fabs(r)<1e-7)continue; if(r>=0)f[z]=min(f[z],r);else g[z]=min(g[z],-r);} }
      double L[3]={f[0]+g[0],f[1],g[1]}; for(double l:L){M=max(M,l);if(l>1)F+=(l-1)*(l-1);} } }
  // crossings of a base segment s with a copy t: chord in the third direction starting at the crossing
  for(auto&s:q.s)for(auto&t:cp)if(t.d!=s.d){ int d=3-s.d-t.d; double D=cr(DX[s.d],DY[s.d],DX[t.d],DY[t.d]),wx=t.x-s.x,wy=t.y-s.y,r=cr(wx,wy,DX[t.d],DY[t.d])/D,u=cr(wx,wy,DX[s.d],DY[s.d])/D;
    if(r<0||r>1||u<0||u>1)continue; double X=s.x+r*DX[s.d],Y=s.y+r*DY[s.d],f=CAP,g=CAP;
    for(auto&k:cp)if(k.d!=d){double E=cr(DX[d],DY[d],DX[k.d],DY[k.d]),ax=k.x-X,ay=k.y-Y,uu=cr(ax,ay,DX[d],DY[d])/E;if(uu<0||uu>1)continue;double rr=cr(ax,ay,DX[k.d],DY[k.d])/E;if(fabs(rr)<1e-7)continue;if(rr>0)f=min(f,rr);else g=min(g,-rr);}
    for(double l:{f,g}){M=max(M,l);if(l>1)F+=(l-1)*(l-1);} }
  int cnt[3]={0,0,0};for(auto&s:q.s)cnt[s.d]++; for(int d=0;d<3;d++)if(cnt[d]==N){F+=N;M=CAP;} // direction d would have entirely free lines
  return F; }
int main(int c,char**v){N=atoi(v[1]);double rho=atof(v[2]),sec=atof(v[3]);R.seed(atoi(v[4]));auto T0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-T0).count();};
 bool dump=c>5;int tr=0;double bestPhi=1e9;
 while(el()<sec){ A=N/rho; C q; q.a=sqrt(A)*exp(.35*G());q.c=A/q.a;q.b=U()*q.a;for(int i=0;i<N;i++)q.s.push_back({U()*q.a,U()*q.c,(int)(R()%3)});
  double F=phi(q); tr++; int IT=(dump?700:2500)*N; double T1=.3;
  for(int it=0;it<IT&&F>1e-11;it++){double T=it<IT*.7?T1*pow(1e-5/T1,it/(IT*.7)):0; C p=q; double sg=T>0?.6*pow(T/T1,.35):.02*pow(1e-5,U()); double w=U();
    if(w<.12){double l=exp(.3*sg*G());p.a*=l;p.c=A/p.a;p.b+=.5*sg*G();} else {int i=R()%N;auto&s=p.s[i]; if(w<.22&&T>0){s.d=R()%3;s.x+=sg*G();s.y+=sg*G();} else if(w<.32&&T>0){s.x=U()*p.a;s.y=U()*p.c;s.d=R()%3;} else {double g=sg*G();int d=R()%3;s.x+=g*DX[d];s.y+=g*DY[d]; if(U()<.3){int j=R()%N;p.s[j].x+=g*DX[d];p.s[j].y+=g*DY[d];}}}
    if(p.a<.3||p.c<.3)continue; double E=phi(p); if(E<=F||(T>0&&U()<exp((F-E)/T))){q=p;F=E;} }
  if(dump){phi(q);if(M<1.25){printf("N %d M %.4f lattice (%.10f,0),(%.10f,%.10f) segs",N,M,q.a,q.b,q.c);for(auto&s:q.s)printf(" %d:%.10f,%.10f",s.d,s.x,s.y);puts("");}continue;}
  if(F<bestPhi)bestPhi=F;
  if(F<1e-6){phi(q);double val=N*max(1.0,M)*max(1.0,M)/A; if(val<rho+1e-3){printf("N %d rho %.6f (target %.4f) t %.0f lattice (%.10f,0),(%.10f,%.10f) segs",N,val,rho,el(),q.a,q.b,q.c);for(auto&s:q.s)printf(" %d:%.10f,%.10f",s.d,s.x,s.y);puts("");fflush(stdout);rho=min(rho,val)-.01;bestPhi=1e9;}}
 } printf("end N %d tries %d open target %.4f bestPhi %.2e\n",N,tr,rho,bestPhi);}
