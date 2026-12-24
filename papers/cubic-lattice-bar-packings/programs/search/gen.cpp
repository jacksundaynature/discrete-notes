// Annealing for packings invariant under an arbitrary sublattice of index n (random Hermite normal form, half of the trials with a uniformly chosen divisor triple).
// usage: gen m k SECONDS seed rhoTarget [iterfactor]
#include <vector>
#include <random>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <algorithm>
using namespace std; typedef vector<int> V; mt19937_64 R;int m,r,n;int rnd(int q){return R()%q;}double U(){return (R()>>11)*0x1.0p-53;}
V nx[3],pv[3],occ,w[3],pos[3],lst;
void addE(int id){pos[id/n][id%n]=lst.size();lst.push_back(id);}void delE(int id){int p=pos[id/n][id%n],q=lst.back();lst[p]=q;pos[q/n][q%n]=p;lst.pop_back();}
void cell(int c,int d){occ[c]+=d;for(int i=0;i<3;i++){int s=c;for(int t=0;t<m;t++){int&x=w[i][s];if(d>0){if(!x)delE(i*n+s);x++;}else if(!--x)addE(i*n+s);s=pv[i][s];}}}
struct B{int i,s;};void put(B b,int d){int s=b.s;for(int t=0;t<m;t++){cell(s,d);s=nx[b.i][s];}}bool fre(B b){int s=b.s;for(int t=0;t<m;t++){if(occ[s])return false;s=nx[b.i][s];}return true;}
bool verify(vector<B>&bs){V o(n,0);for(auto&b:bs){int s=b.s;for(int t=0;t<m;t++){if(o[s]++)return false;s=nx[b.i][s];}}for(int i=0;i<3;i++)for(int s=0;s<n;s++){int x=s,c=0;for(int t=0;t<m;t++){c+=o[x];x=nx[i][x];}if(!c)return false;}return true;}
int main(int c,char**v){m=atoi(v[1]);r=atoi(v[2]);double sec=atof(v[3]);R.seed(atoi(v[4]));double rho=atof(v[5]);int IF=c>6?atoi(v[6]):3000;auto T0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-T0).count();};
 int lo=floor(r*m*m/rho)+1,bestE=1<<30;long tries=0,nonc=0;
 while(el()<sec){n=lo+rnd(max(2,lo/12));vector<array<int,3>>tr;vector<double>wt;double W=0;bool un=rnd(2);for(int a=1;a<=n;a++)if(n%a==0)for(int b=1;b<=n/a;b++)if(n/a%b==0){int e=n/a/b;tr.push_back({a,b,e});double q=un?1:double(a)*a*b;wt.push_back(q);W+=q;}
  double z=U()*W;size_t j=0;while(j+1<wt.size()&&(z-=wt[j])>0)j++;int d1=tr[j][0],d2=tr[j][1],d3=tr[j][2],P=rnd(d1),Q=rnd(d2),S=rnd(d1);
  auto id=[&](int x,int y,int zz){if(zz==d3){zz=0;x-=P;y-=Q;}if(y<0){y+=d2;x+=S;}if(y>=d2){y-=d2;x-=S;}x=((x%d1)+d1)%d1;return x+d1*(y+d2*zz);};
  for(int i=0;i<3;i++){nx[i].assign(n,0);pv[i].assign(n,0);}for(int zz=0;zz<d3;zz++)for(int y=0;y<d2;y++)for(int x=0;x<d1;x++){int s=x+d1*(y+d2*zz);nx[0][s]=id(x+1,y,zz);nx[1][s]=id(x,y+1,zz);nx[2][s]=id(x,y,zz+1);}
  bool ok=true;for(int i=0;i<3;i++){for(int s=0;s<n;s++)pv[i][nx[i][s]]=s;int x=0;for(int t=1;t<m;t++){x=nx[i][x];if(!x)ok=false;}}if(!ok)continue;
  tries++;nonc+=(d2*d3>1);occ.assign(n,0);lst.clear();for(int i=0;i<3;i++){w[i].assign(n,0);pos[i].assign(n,0);for(int s=0;s<n;s++)addE(i*n+s);}
  vector<B>bs;bool bad=false;for(int q=0;q<r;q++){B b;int t=0;do{b={rnd(3),rnd(n)};}while(!fre(b)&&++t<3000);if(t>=3000){bad=true;break;}bs.push_back(b);put(b,1);}if(bad)continue;
  int IT=IF*r;double Th=1.5*m;for(int it=0;it<IT&&!lst.empty();it++){double T=Th*pow(.2/Th,(double)it/IT);int E0=lst.size(),e=lst[rnd(E0)],i=e/n,s=e%n;for(int t=rnd(m);t--;)s=nx[i][s];int q=rnd(r);B old=bs[q];put(old,-1);B b;b.i=rnd(3);b.s=s;for(int t=rnd(m);t--;)b.s=pv[b.i][b.s];
   if(fre(b)){put(b,1);if((int)lst.size()<=E0||U()<exp((E0-(int)lst.size())/T)){bs[q]=b;continue;}put(b,-1);}put(old,1);}
  bestE=min(bestE,(int)lst.size());if(lst.empty()){if(!verify(bs)){puts("VERIFY FAILED");return 1;}printf("m %d k %d n %d rho %.5f density %d/%d HNF diag %d %d %d P %d Q %d S %d bars",m,r,n,double(r)*m*m/n,r*m,n,d1,d2,d3,P,Q,S);for(auto&b:bs)printf(" %d:%d,%d,%d",b.i,b.s%d1,b.s/d1%d2,b.s/d1/d2);printf(" t %.0f\n",el());fflush(stdout);lo=n+1;bestE=1<<30;}}
 printf("end m %d k %d tries %ld (d2*d3>1: %ld) next n>=%d (rho<%.4f) bestE %d\n",m,r,tries,nonc,lo,double(r)*m*m/lo,bestE);}
