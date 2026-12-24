// Core-by-core orders of K_{a,b} with leaves: certified test of (II), all orders, all j.
// For one order: (II) for all j  <=>  prod over stages of max(1, x/rate) <= j^j/j! for all j (x=j/N).
// DP over sets of full cores gives the maximum of the product over the orders.  Only + - * / in double; every upper (lower) bound is
// pushed outwards by a factor 1 +- 2^-50 per operation, so "OK" is certified; undecided cases are printed.
// Compile with -ffp-contract=off.  Exit status 1 if a case fails or is undecided.
// usage: unequal_margin a b Lmax [ctl]    ctl=1: control, core degrees larger by one (N unchanged)
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <algorithm>
#include <functional>
using namespace std;const double U=1+0x1p-50,D=1-0x1p-50;
int main(int c,char**v){int a=atoi(v[1]),b=atoi(v[2]),M=atoi(v[3]),ctl=c>4?atoi(v[4]):0,m=a+b;long gr=0,pairs=0,und=0;
 vector<int>l(m);double Pl[200];{for(int j=1;j<200;j++){double p=1;for(int i=1;i<=j;i++)p=p*((double)j/i*D)*D;Pl[j]=p;}}
 struct Rec{double g;int j;vector<int>l;};vector<Rec> best;vector<double> mj(200,1e9);vector<vector<int>> mg(200);
 vector<double> W(1<<m),I(1<<m),J(1<<m);
 auto run=[&](){gr++;int N=m-1;for(int x:l)N+=x;vector<int>d(m);for(int i=0;i<m;i++)d[i]=(i<a?b:a)+l[i]+ctl;
  for(int S=0;S<1<<m;S++){double p=0,q=0;for(int i=0;i<m;i++)if(S>>i&1)(i<a?p:q)+=1.0/d[i];I[S]=p*(1-0x1p-48);J[S]=q*(1-0x1p-48);}   // lower bounds
  double gb=1e9;int gj=0;for(int j=2;j<=N;j++){double x=(double)j/N*U;W[(1<<m)-1]=1;
   for(int S=(1<<m)-1;S>0;S--){int na=__builtin_popcount(S&((1<<a)-1)),nb=__builtin_popcount(S)-na;double rho=((b-nb)*I[S]*D+(a-na)*J[S]*D)*D,w=S==(1<<m)-1?1:0;
    if(S!=(1<<m)-1){for(int i=0;i<m;i++)if(!(S>>i&1)&&(i<a?nb:na)>0){int T=S|1<<i,ta=na+(i<a),tb=nb+(i>=a);double r2=((b-tb)*I[T]*D+(a-ta)*J[T]*D)*D,t=W[T];
       for(int r=1;r<=l[i];r++){double R=(r2+(double)r/d[i]*D)*D;if(R<x)t=t*(x/R*U)*U;else break;}
       w=max(w,t);}
     if(rho<x)w=w*(x/rho*U)*U;}
    W[S]=w;}
   double C=0;for(int i=0;i<m;i++){double t=W[1<<i];int o=i<a?b:a;for(int r=1;r<=l[i];r++){double R=(o*(1.0/d[i])*D+(double)r/d[i]*D)*D;if(R<x)t=t*(x/R*U)*U;}C=max(C,t);}
   pairs++;if(!(C<=Pl[j])){und++;if(und<=5){printf("UNDECIDED/VIOLATION %d %d l",a,b);for(int z:l)printf(" %d",z);printf(" N %d j %d prod %.12g bound %.12g\n",N,j,C,Pl[j]);}}
   double g=log(Pl[j]/C);if(g<gb){gb=g;gj=j;}if(g<mj[j]){mj[j]=g;mg[j]=l;}}
  best.push_back({gb,gj,l});if(best.size()>20000){nth_element(best.begin(),best.begin()+10,best.end(),[](const Rec&x,const Rec&y){return x.g<y.g;});best.resize(10);}};
 function<void(int,int)> rec=[&](int i,int left){if(i==m){run();return;}int hi=(i==0||i==a)?left:min(left,l[i-1]);for(int t=0;t<=hi;t++){l[i]=t;rec(i+1,left-t);}};rec(0,M);
 sort(best.begin(),best.end(),[](const Rec&x,const Rec&y){return x.g<y.g;});
 printf("K_{%d,%d} leaves<=%d ctl %d: graphs %ld pairs %ld undecided %ld | smallest margins ln(j^j/j!)-C:",a,b,M,ctl,gr,pairs,und);
 for(int i=0;i<3&&i<(int)best.size();i++){printf(" %.5f (j %d; ",best[i].g,best[i].j);for(int t=0;t<m;t++)printf("%s%d",t==a?" | ":t?",":"",best[i].l[t]);printf(")");}puts("");
 printf("  by j:");for(int j=2;j<M+m;j+=(j<6?1:5)){printf(" %d:%.4f(",j,mj[j]);for(int t=0;t<m;t++)printf("%s%d",t==a?"|":t?",":"",mg[j][t]);printf(")");}puts("");return und>0;}
