// G(n)=min over n-vertex trees of B_S(2), n<=K. Exact 512-bit integers; doubles are used only as a filter.
// profile of a tree with s vertices: values at arguments 2..K-s+2 (all that a parent can read when the whole tree has <=K vertices and root argument 2)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <algorithm>
#include <string>
#include <ctime>
using namespace std; typedef unsigned __int128 u128; const int W=8;
struct U{uint64_t w[W];};
static U one(){U r={};r.w[0]=1;return r;}
static void add(U&a,const U&b){u128 c=0;for(int i=0;i<W;i++){c+=(u128)a.w[i]+b.w[i];a.w[i]=(uint64_t)c;c>>=64;} if(c){puts("OVERFLOW");exit(1);}}
static int len(const U&a){int n=W;while(n&&!a.w[n-1])n--;return n;}
static U mul(const U&a,const U&b){U r={};int la=len(a),lb=len(b);if(la+lb>W+1){puts("OVERFLOW");exit(1);}for(int i=0;i<la;i++){u128 c=0;for(int j=0;j<lb;j++){if(i+j>=W){if((u128)a.w[i]*b.w[j]+c){puts("OVERFLOW");exit(1);}continue;}c+=(u128)a.w[i]*b.w[j]+r.w[i+j];r.w[i+j]=(uint64_t)c;c>>=64;}if(c){if(i+lb>=W){puts("OVERFLOW");exit(1);}r.w[i+lb]=(uint64_t)c;}}return r;}
static int cmp(const U&a,const U&b){for(int i=W-1;i>=0;i--)if(a.w[i]!=b.w[i])return a.w[i]<b.w[i]?-1:1;return 0;}
static double dbl(const U&a){double r=0;for(int i=W-1;i>=0;i--)r=r*18446744073709551616.0+(double)a.w[i];return r;}
static string dec(U a){string s;while(len(a)){u128 r=0;for(int i=W-1;i>=0;i--){r=(r<<64)|a.w[i];a.w[i]=(uint64_t)(r/10);r%=10;}s+=char('0'+(int)r);}reverse(s.begin(),s.end());return s;}
struct P{vector<U> v;vector<double> d;int a,i,b,j;};
vector<vector<P>> F; int K;
string show(int n,int i){ if(n==0)return "";P&p=F[n][i]; if(n==1)return "1"; if(p.a==0){string x=show(p.b,p.j);if(x[0]!='[')return to_string(atoi(x.c_str())+1);return "u"+x;} return "["+show(p.a,p.i)+" "+show(p.b,p.j)+"]";}
int main(int c,char**v){K=atoi(v[1]);double lim=c>2?atof(v[2]):1e9;F.resize(K+1);
 {P e;e.v.assign(K+3,one());e.d.assign(K+3,1.0);e.a=e.i=e.b=e.j=0;F[0].push_back(e);}
 clock_t t0=clock();
 for(int n=1;n<=K;n++){int h=K-n+2; // terms i=0..h-1 <-> child argument i+2 ; value at argument i+1 = partial sum
  struct Q{double key;int a,i,b,j;};vector<Q> q;vector<double> ref;
  // reference scale: chain (first element built from F[0] x chain)
  for(int a=0;a<=(n-1)/2;a++)for(size_t i=0;i<F[a].size();i++)for(size_t j=(2*a==n-1?i:0);j<F[n-1-a].size();j++){auto&x=F[a][i].d;auto&y=F[n-1-a][j].d;double s=0;if(ref.empty()){for(int t=0;t<h;t++){s+=x[t]*y[t];ref.push_back(s);}s=0;}double k=0;for(int t=0;t<h;t++){s+=x[t]*y[t];if(t)k+=s/ref[t];}q.push_back({k,a,(int)i,n-1-a,(int)j});}
  sort(q.begin(),q.end(),[](const Q&x,const Q&y){return x.key<y.key;});
  vector<P>&R=F[n];vector<double> d(h-1);
  for(auto&z:q){auto&X=F[z.a][z.i];auto&Y=F[z.b][z.j];double s=0;for(int t=0;t<h;t++){s+=X.d[t]*Y.d[t];if(t)d[t-1]=s;}
   bool dom=false;vector<U> ex;
   for(size_t r=0;r<R.size()&&!dom;r++){bool ok=true;for(int t=0;t<h-1;t++)if(R[r].d[t]>d[t]*(1+1e-11)){ok=false;break;}
     if(!ok)continue; if(ex.empty()){U S={};for(int t=0;t<h;t++){add(S,mul(X.v[t],Y.v[t]));if(t)ex.push_back(S);}}
     for(int t=0;t<h-1;t++)if(cmp(R[r].v[t],ex[t])>0){ok=false;break;} if(ok){dom=true;if(r>8)swap(R[r],R[r/2]);}}
   if(dom)continue;
   if(ex.empty()){U S={};for(int t=0;t<h;t++){add(S,mul(X.v[t],Y.v[t]));if(t)ex.push_back(S);}}
   P p;p.v=ex;for(auto&u:ex)p.d.push_back(dbl(u));p.a=z.a;p.i=z.i;p.b=z.b;p.j=z.j;R.push_back(p);}
  int b=0;for(size_t r=1;r<R.size();r++)if(cmp(R[r].v[0],R[b].v[0])<0)b=r;
  printf("%d %s %s front %zu cand %zu t %.1f\n",n,dec(R[b].v[0]).c_str(),show(n,b).c_str(),R.size(),q.size(),(double)(clock()-t0)/CLOCKS_PER_SEC);fflush(stdout);
  if((double)(clock()-t0)/CLOCKS_PER_SEC>lim){puts("TIME LIMIT");break;}}
}
