// Relaxation used in the upper bound for m=4: three colour classes of sizes A,B,C and s orders; a quartet is bad when two leaves of
// one colour are separated in every order from two leaves not of that colour.  usage: anneal3col S A B C SECONDS SEED
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <cmath>
#include <chrono>
#include <algorithm>
#include <string>
using namespace std; typedef unsigned char u8;
int s,n; vector<array<u8,4>> Q; 
struct Tr{ vector<int> L,R,P; int root; }; // nodes 0..n-1 leaves, n..2n-2 internal
vector<vector<int>> D;
void leavesOf(const Tr&t,int v,int d,vector<int>&out){ if(v<n){out.push_back(v);return;} vector<int>a,b; leavesOf(t,t.L[v],d+1,a); leavesOf(t,t.R[v],d+1,b);
  for(int x:a)for(int y:b)D[x][y]=D[y][x]=d; out=a; out.insert(out.end(),b.begin(),b.end()); }
void codeTree(const Tr&t,vector<u8>&c){ vector<int>o; leavesOf(t,t.root,0,o); for(size_t i=0;i<Q.size();i++){auto&q=Q[i]; int a=D[q[0]][q[1]]+D[q[2]][q[3]],b=D[q[0]][q[2]]+D[q[1]][q[3]],e=D[q[0]][q[3]]+D[q[1]][q[2]]; c[i]=a>b&&a>e?0:b>e?1:2;} }
void codeOrd(const vector<int>&p,vector<u8>&c){ for(size_t i=0;i<Q.size();i++){auto&q=Q[i]; int x=p[q[0]]; int r=(p[q[1]]<x)+(p[q[2]]<x)+(p[q[3]]<x); // partner of q0
   int best=-1; for(int j=1;j<4;j++){ int rj=0; for(int h=0;h<4;h++) rj+=p[q[h]]<p[q[j]]; if((rj^1)==r)best=j; } c[i]=best-1; } }
string str(const Tr&t,int v){ return v<n?to_string(v):"("+str(t,t.L[v])+","+str(t,t.R[v])+")"; }
bool inside(const Tr&t,int v,int a){ while(v!=-1){ if(v==a)return true; v=t.P[v]; } return false; }
int main(int c,char**v){ s=atoi(v[1]);int ca=atoi(v[2]),cb=atoi(v[3]),cc=atoi(v[4]);n=ca+cb+cc;double lim=atof(v[5]);mt19937 g(atoi(v[6])); vector<int> col(n);for(int i=0;i<n;i++)col[i]=i<ca?0:i<ca+cb?1:2;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int d=b+1;d<n;d++)for(int e=d+1;e<n;e++)Q.push_back({(u8)a,(u8)b,(u8)d,(u8)e});
  D.assign(n,vector<int>(n,0)); auto t0=chrono::steady_clock::now(); auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-t0).count();};
  uniform_real_distribution<double>u(0,1); int gb=1<<30; long it=0; int rs=0;
  while(el()<lim){ rs++; Tr t; t.L.assign(2*n-1,-1);t.R=t.L;t.P=t.L; { vector<int>a(n);for(int i=0;i<n;i++)a[i]=i; int nx=n; while(a.size()>1){ shuffle(a.begin(),a.end(),g); int x=a.back();a.pop_back();int y=a.back();a.pop_back(); t.L[nx]=x;t.R[nx]=y;t.P[x]=t.P[y]=nx;a.push_back(nx++);} t.root=a[0]; }
    vector<vector<int>>o(s); vector<vector<u8>>C(s+1,vector<u8>(Q.size())); for(auto&p:o){p.resize(n);for(int i=0;i<n;i++)p[i]=i;shuffle(p.begin(),p.end(),g);}
    for(int i=0;i<s;i++)codeOrd(o[i],C[i]); {for(size_t i=0;i<Q.size();i++){auto&q=Q[i];C[s][i]=9;int P[3][4]={{0,1,2,3},{0,2,1,3},{0,3,1,2}};for(int j=0;j<3;j++)for(int f=0;f<2;f++){int x=col[q[P[j][2*f]]],y=col[q[P[j][2*f+1]]],z=col[q[P[j][2-2*f]]],w=col[q[P[j][3-2*f]]];if(x==y&&z!=x&&w!=x)C[s][i]=j;}}}
    auto cost=[&]{int k=0;for(size_t i=0;i<Q.size();i++){bool e=true;for(int j=1;j<=s;j++)e&=C[j][i]==C[0][i];k+=e;}return k;};
    int cur=cost(),best=cur; long N=60000; vector<u8> nc(Q.size());
    for(long k=0;k<N&&best>0;k++,it++){ if((k&255)==0&&el()>lim)break; double Tm=3.0*pow(0.05,double(k)/N);
      int w=g()%s; if(w==s){ Tr z=t; int x; do x=g()%(2*n-1); while(x==t.root); int p=z.P[x],sb=z.L[p]==x?z.R[p]:z.L[p],gp=z.P[p]; z.P[sb]=gp; if(gp==-1)z.root=sb; else (z.L[gp]==p?z.L[gp]:z.R[gp])=sb;
          int y; do y=g()%(2*n-1); while(y==p||inside(z,y,x)); int py=z.P[y]; z.P[p]=py; if(py==-1)z.root=p; else (z.L[py]==y?z.L[py]:z.R[py])=p; z.L[p]=x;z.R[p]=y;z.P[x]=z.P[y]=p;
          codeTree(z,nc); swap(nc,C[s]); int e=cost(); if(e<=cur||u(g)<exp((cur-e)/Tm)){cur=e;t=z;} else swap(nc,C[s]); }
      else { auto z=o[w]; int a=g()%n; if(g()%2){int b=g()%n;swap(z[a],z[b]);} else { int np=g()%n,op=z[a]; for(int i=0;i<n;i++){ if(i==a)continue; if(z[i]>op)z[i]--; if(z[i]>=np)z[i]++; } z[a]=np; }
          codeOrd(z,nc); swap(nc,C[w]); int e=cost(); if(e<=cur||u(g)<exp((cur-e)/Tm)){cur=e;o[w]=z;} else swap(nc,C[w]); }
      best=min(best,cur); }
    gb=min(gb,best); if(best==0){ printf("s %d colours %d %d %d FOUND restarts %d time %.1f\n",s,ca,cb,cc,rs,el()); for(auto&p:o){vector<int>q(n);for(int i=0;i<n;i++)q[p[i]]=i;for(int x:q)printf("%d ",x);puts("");} return 0; } }
  printf("s %d colours %d %d %d not found: best %d bad quartets, restarts %d, moves %ld\n",s,ca,cb,cc,gb,rs,it); }
