// Randomised search: sets of size n in PG(2,p), p prime, invariant under (a power of) a random element of PGL(3,p) of order divisible by o, minimising the number of tangent lines. usage: untg p n 0 seconds seed o
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <chrono>
#include <array>
using namespace std;
int q;int ad(int a,int b){if(q==9)return (a%3+b%3)%3+3*((a/3+b/3)%3);return(a+b)%q;}
int mu(int a,int b){if(q==9){int x=a%3,y=a/3,u=b%3,v=b/3;return (x*u+2*y*v)%3+3*((x*v+y*u)%3);}return a*b%q;}
int main(int c,char**v){q=atoi(v[1]);int n=atoi(v[2]),con=atoi(v[3]);double sec=atof(v[4]);mt19937_64 r(atoi(v[5]));
 vector<array<int,3>>P;P.push_back({0,0,1});for(int a=0;a<q;a++)P.push_back({0,1,a});for(int a=0;a<q;a++)for(int b=0;b<q;b++)P.push_back({1,a,b});
 int N=P.size();vector<vector<int>>L(N);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(ad(ad(mu(P[i][0],P[j][0]),mu(P[i][1],P[j][1])),mu(P[i][2],P[j][2]))==0)L[i].push_back(j);

 auto inv=[&](int a){for(int b=1;b<q;b++)if(a*b%q==1)return b;return 0;};
 auto idx=[&](int x,int y,int z){if(x){int i=inv(x);y=y*i%q;z=z*i%q;return 1+q+y*q+z;}if(y){return 1+z*inv(y)%q;}return 0;};
 vector<char>con_(N);for(int i=0;i<N;i++)con_[i]=0;
 auto T0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-T0).count();};
 vector<int>bestO(200,999);uniform_real_distribution<double>U(0,1);
 while(el()<sec){int A=0,B=0,C=0,D=0;int M9[9];int want=c>6?atoi(v[6]):0;for(int&x:M9)x=r()%q;
  long det=(long)M9[0]*(M9[4]*M9[8]-M9[5]*M9[7])-(long)M9[1]*(M9[3]*M9[8]-M9[5]*M9[6])+(long)M9[2]*(M9[3]*M9[7]-M9[4]*M9[6]);if(det%q==0)continue;
  auto g1=[&](int i){int w[3];for(int e=0;e<3;e++)w[e]=(M9[3*e]*P[i][0]+M9[3*e+1]*P[i][1]+M9[3*e+2]*P[i][2])%q;return idx(w[0],w[1],w[2]);};
  vector<int>G(N),H(N);for(int i=0;i<N;i++)H[i]=G[i]=g1(i);long o1=1;{bool idn=false;while(!idn&&o1<2000){idn=true;for(int i=0;i<N;i++)if(H[i]!=i)idn=false;if(!idn){for(int i=0;i<N;i++)H[i]=G[H[i]];o1++;}}}
  if(o1%want)continue;{vector<int>K(N);for(int i=0;i<N;i++){int j=i;for(int e=0;e<o1/want;e++)j=G[j];K[i]=j;}G=K;}
  auto g=[&](int i){return G[i];};
  vector<int>id(N,-1);vector<vector<int>>O;int ord=1;for(int i=0;i<N;i++)if(!con_[i]&&id[i]<0){vector<int>o;int j=i;do{id[j]=O.size();o.push_back(j);j=g(j);}while(j!=i);ord=max(ord,(int)o.size());O.push_back(o);}
  if(ord<2)continue;int M=O.size();vector<char>in(M,0);vector<int>m(N,0);for(int i=0;i<N;i++)if(con_[i])for(int l:L[i])m[l]++;
  int sz=0,t=0;for(int x:m)t+=x==1;auto fl=[&](int k){int s=in[k]?-1:1;in[k]^=1;sz+=s*(int)O[k].size();for(int i:O[k])for(int l:L[i]){t-=m[l]==1;m[l]+=s;t+=m[l]==1;}};
  double w=3.0;while(sz<n)fl(r()%M);auto cost=[&]{return t+w*abs(sz-n);};double cur=cost();double t1=el(),lim=min(2.0,sec/20);
  long it=0;double T=1;while(1){if(!(it++&255)){double f=(el()-t1)/lim;if(f>1)break;T=ord*pow(0.05,f);}
   int k=r()%M,k2=(r()&1)?(int)(r()%M):-1;if(k2==k)k2=-1;fl(k);if(k2>=0)fl(k2);double c2=cost();
   if(sz==n&&t<bestO[ord])bestO[ord]=t;
   if(sz==n&&t==0){printf("q=%d n=%d FOUND, symmetry of order %d, matrix %d %d %d %d :",q,n,ord,A,B,C,D);for(int i=0;i<N;i++)if(!con_[i]&&in[id[i]])printf(" %d,%d,%d",P[i][0],P[i][1],P[i][2]);puts("");return 0;}
   if(c2<=cur||U(r)<exp((cur-c2)/T))cur=c2;else{fl(k);if(k2>=0)fl(k2);}}}
 printf("q=%d n=%d none; best tangents by order:",q,n);for(int o=2;o<200;o++)if(bestO[o]<999)printf(" %d:%d",o,bestO[o]);puts("");}
