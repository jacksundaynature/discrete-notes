// Exact q_0(h,4). Shapes {0<b<c<D}; a shape of diameter D occurs q-D times in [1,q].
// For each h: the last q <= max(4h^2,60) (2h^2 for h>=12) at which some listed size is not more frequent than some other size.
// Each failure is a finite exact count, so last+1 is a lower bound for q_0(h,4); beyond the tested range nothing is claimed.
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <algorithm>
typedef long long ll;
static ll M3(ll j){ return j<0?0:(j+1)*(j+2)*(j+3)/6; }   // M_{j,4}
int main(int argc,char**argv){
  int hmin=atoi(argv[1]), hmax=atoi(argv[2]);
  for(int h=hmin;h<=hmax;h++){
    ll Mh=M3(h);
    std::vector<int> listed(Mh+1,0); std::vector<ll> P;
    for(int l=0;l<h;l++){ ll v=Mh-M3(l-1); P.push_back(v); listed[v]=1; }
    std::vector<int> mark;
    int stamp=0; mark.assign(1,0);
    auto level=[&](int D){ // histogram of |hB| over shapes of diameter D
      mark.resize((size_t)h*D+1,0); std::vector<ll> c(Mh+1,0);
      for(int b=1;b<D;b++) for(int c2=b+1;c2<D;c2++){
        int rb=D-c2, rc=D-b; if(b>rb || (b==rb && c2>rc)) continue;  // reflection x -> D-x
        int w=(b==rb && c2==rc)?1:2; ++stamp; ll n=0;
        for(int i=0;i<=h;i++) for(int j=0;i+j<=h;j++){ int base=i*D+j*c2;
          for(int k=0;i+j+k<=h;k++){ int v=base+k*b; if(mark[v]!=stamp){mark[v]=stamp;n++;} } }
        c[n]+=w; }
      return c; };
    std::vector<ll> C(Mh+1,0), F(Mh+1,0); int Q=std::max(h<=11?4*h*h:2*h*h,60), last=0; ll wl=0, wd=0;
    for(int q=1;q<=Q;q++){
      int D=q-1;
      if(D>=3){ std::vector<ll> lv=level(D); for(ll n=0;n<=Mh;n++) C[n]+=lv[n]; }
      for(ll n=0;n<=Mh;n++) F[n]+=C[n];
      ll lo=F[P[0]], li=0, hi=0, hn=-1; for(int l=0;l<h;l++) if(F[P[l]]<lo){lo=F[P[l]];li=l;}
      for(ll n=0;n<=Mh;n++) if(!listed[n] && F[n]>hi){hi=F[n];hn=n;}
      if(!(lo>hi)){ last=q; wl=li; wd=Mh-hn; }
    }
    printf("h %d fails_at %d holds_from %d tested_to %d  q/h^2 %.2f  weakest_listed_l %lld  strongest_unlisted_deficit %lld\n",
           h,last,last+1,Q,(double)(last+1)/(h*h),wl,wd); fflush(stdout);
  }
}
