// One large m: g(m-1) and the rescaled profile C/m at a few points. Integers only (ratios printed as decimals).
// usage: front m
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
using namespace std; typedef long long ll;
int main(int c,char**v){
  if(c<2) return 2;
  ll m=atoll(v[1]); double s=sqrt((double)m); int Y=(int)sqrt(2.0*m)+6; Y+=Y&1; int J=Y+1;
  vector<int>E(J+2),O(J+2); int*e=E.data(),*o=O.data();
  for(int j=0;j<J;j++) e[j]=(-Y+2*j<=0)?(int)m:0;
  ll step=m/500, last=0; int front=-Y; const double T[]={0.02,0.05,0.1,0.2,0.5,1.0,1.5};
  printf("m=%lld\n",m);
  for(ll n=2;;n+=2){                                            // two steps at a time; b-a=-Y+2j for even n
    #pragma GCC ivdep
    for(int j=0;j<J-1;j++) o[j]=(e[j]+e[j+1])>>1;
    { ll y=2*(m-1)-(n-1); if(y>=-Y+1&&y<=Y-1&&o[(y+Y-1)/2]>0){ ll a=n-1-(m-1); printf("  g(m-1)=%lld, m-1-g=%lld, ratio to sqrt(g) %.5f; C>0 up to b-a=%.4f sqrt(m), first seen at a+b=%.3f m\n",a,m-1-a,(m-1-a)/sqrt((double)a),front/s,(double)last/m); return 0; } }
    #pragma GCC ivdep
    for(int j=1;j<J-1;j++) e[j]=(o[j-1]+o[j])>>1;
    { ll b=(n-Y)/2; e[0]=(int)(b<=0?m:m-b); e[J-1]=0; }
    if(n%(2*(step/2+1))==0||n<1000){ int j=J-1; while(j>0&&e[j]==0) j--; if(-Y+2*j>front){ front=-Y+2*j; last=n; } }
    for(double t:T) if(n/2==(ll)(t*m/2)){ printf("  t=%.2f:",t);
      for(int i=0;i<=8;i+=2){ double x=i/10.0; int j=(int)((x*s+Y)/2); printf("  V(%.1f)=%.4f",x,(double)e[j]/m); }
      { double x=0.4; int j=(int)((x*s+Y)/2),j2=(int)((-x*s+Y)/2); printf("  V(0.4)+V(-0.4)-(1-t/2)=%.4f\n",(double)(e[j]+e[j2])/m-(1-t/2)); } }
    ll y=2*(m-1)-n; if(y>=-Y&&y<=Y&&e[(y+Y)/2]>0){ ll a=n-(m-1); printf("  g(m-1)=%lld, m-1-g=%lld, ratio to sqrt(g) %.5f; C>0 up to b-a=%.4f sqrt(m), first seen at a+b=%.3f m\n",a,m-1-a,(m-1-a)/sqrt((double)a),front/s,(double)last/m); return 0; }
  }
}
