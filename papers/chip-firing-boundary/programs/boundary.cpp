// h(a) from the recurrence for C_m(a,b), and a test of Lemmas 3 and 4 for every m <= 300. Integers only.
// usage: boundary A      (h(a) for all a <= A)
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <thread>
#include <algorithm>
using namespace std; typedef long long ll;

// g = least a with C_m(a,m-1) > 0, for m >= 2. Only the band |b-a| <= Y with Y > k(m) is stored:
// to the right of it C = 0 and to the left C = m-b (Lemma 3).
static ll first_a(ll m){
  int Y=(int)sqrt(2.0*m)+6; Y+=Y&1; int J=Y+1; vector<int>e(J+1),o(J+1);
  for(int j=0;j<J;j++) e[j]=(-Y+2*j<=0)?(int)m:0;               // a+b=0, entry j is b-a=-Y+2j
  for(ll n=1;;n++){
    if(n&1){ for(int j=0;j<J-1;j++) o[j]=(e[j]+e[j+1])>>1; }      // n odd, entry j is b-a=-Y+1+2j
    else { for(int j=1;j<J-1;j++) e[j]=(o[j-1]+o[j])>>1;
           ll b=(n-Y)/2; e[0]=(int)(b<=0?m:m-b); e[J-1]=0; }
    ll lo=(n&1)?-Y+1:-Y, y=2*(m-1)-n, j=(y-lo)/2;                 // the point (n-m+1,m-1)
    if(y>=lo&&y<=-lo&&((n&1)?o[j]:e[j])>0) return n-(m-1);
  }
}
// Lemmas 3 and 4 at all points with a+b <= 2m+2, b <= m+1, without the band
static bool lemmas(ll m){
  ll k=1; while(k*(k+1)/2<m) k++;
  int A=2*m+2; vector<vector<ll>>C(A+2,vector<ll>(A+2,0));        // C[a+1][b]
  for(int a=0;a<=A;a++) C[a+1][0]=m;
  for(int s=1;s<=A;s++) for(int b=1;b<=s;b++) C[s-b+1][b]=(C[s-b+1][b-1]+C[s-b][b])/2;
  for(int a=0;a<=A;a++) for(int b=1;a+b<=A&&b<=m+1;b++){
    ll v=C[a+1][b], y=b-a;
    if(y>=k&&v!=0) return false;
    if(b>m) continue;
    if(v<0||v>m-b||(y<=2-k&&v!=m-b)) return false;
    ll s=v+C[b][a+1]-(m-b);                                       // C(a,b)+C(b-1,a+1)-(m-b)
    if(s<0||(y<=k&&s>k-1)) return false;
  }
  return true;
}
int main(int c,char**v){
  if(c<2) return 2;
  ll A=atoll(v[1]), M=A+2*(ll)sqrt((double)A)+10; vector<ll>g(M+2,0);   // g[b]=min{a: mu(a,b)=b+1}
  int T=max(1u,thread::hardware_concurrency()); vector<thread>t;
  for(int i=0;i<T;i++) t.emplace_back([&,i]{ for(ll m=2+i;m<=M;m+=T) g[m-1]=first_a(m); });
  for(auto&x:t) x.join();
  for(ll b=1;b<M;b++) if(g[b]<g[b-1]||g[b]>g[b-1]+1){ puts("g: wrong increment"); return 1; }
  vector<ll>h(A+1); for(ll a=0,b=0;a<=A;a++){ while(b+1<M&&g[b+1]<=a) b++; h[a]=b; }
  printf("h(0)=%lld; jumps of 2 at a =",h[0]); int shown=0;
  for(ll a=1;a<=A;a++){ ll d=h[a]-h[a-1]; if(d!=1&&d!=2){ puts("h: wrong increment"); return 1; }
    if(d==2&&shown++<16) printf(" %lld",a); }
  puts(" ..."); bool up=true, lo=true, src=true; double mx=0,mn=9; ll amx=0,amn=0;
  for(ll a=1;a<=A;a++){ ll d=h[a]-a; if(d>=3&&(d-3)*(d-3)>=a) up=false; if(1000000*d*d<949*949*a) lo=false;
    if(d<2||h[a]>2*a+1) src=false; double r=d/sqrt((double)a);
    if(a>=100){ if(r>mx) mx=r,amx=a; if(r<mn) mn=r,amn=a; } }
  printf("1 <= a <= %lld:\n  a+2 <= h(a) <= 2a+1: %s\n  h(a) < a+sqrt(a)+3: %s\n  h(a) >= a+0.949 sqrt(a): %s\n",A,src?"yes":"NO",up?"yes":"NO",lo?"yes":"NO");
  printf("100 <= a <= %lld: (h(a)-a)/sqrt(a) is smallest, %.4f, at a=%lld and largest, %.4f, at a=%lld\n",A,mn,amn,mx,amx);
  for(ll a:{1,10,100,1000,2000,5000,10000,20000,50000}) if(a<=A) printf("a=%lld h(a)-a=%lld ratio %.4f\n",a,h[a]-a,(h[a]-a)/sqrt((double)a));
  for(ll m=1;m<=300;m++) if(!lemmas(m)){ printf("Lemma 3 or 4 fails at m=%lld\n",m); return 1; }
  puts("Lemmas 3 and 4 hold for all m <= 300 at all points with a+b <= 2m+2");
  return (up&&src)?0:1;
}
