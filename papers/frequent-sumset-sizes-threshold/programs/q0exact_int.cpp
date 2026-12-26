// Exact q_0(h,4).  A four-element set has gaps (x,y,z); a relation of weight <= h is a plane a x+b y+c z=0 with
// |a|+|a-b|+|b-c|+|c| <= 2h (primitive, up to sign, both signs present).  A set on exactly one plane, of weight s,
// has |hA| = M_h - M_{h-s}.  A set on two or more planes lies on one primitive line; its size is computed directly.
// So every frequency f_q(n) is obtained exactly from point counts on planes and lines, for every q up to the
// cutoff Q beyond which the tail lemma applies.
// usage: q0exact hmin hmax [dump q]    (dump: print the histogram at q, for comparison with brute force)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
#include <vector>
#include <algorithm>
#include <numeric>
typedef long long ll; typedef __int128 big;
static ll M3(ll j){ return j<0?0:(j+1)*(j+2)*(j+3)/6; }
static ll egcd(ll a,ll b,ll&x,ll&y){ if(!b){x=a<0?-1:1;y=0;return a<0?-a:a;} ll x1,y1; ll g=egcd(b,a%b,x1,y1); x=y1; y=x1-(a/b)*y1; return g; }
static ll fdiv(ll a,ll b){ ll q=a/b; if((a%b) && ((a<0)!=(b<0))) q--; return q; }
static ll cdiv(ll a,ll b){ return -fdiv(-a,b); }
struct Plane{ int a,b,c,s; ll al,be,g,u,v; };
// number of (x,y,z) >= 1 with x+y+z = t on the plane
static ll count(const Plane&p, ll t){
  ll al=p.al, be=p.be, rhs=-(ll)p.c*t;
  if(!p.g) return 0;                       // a=b=c is excluded by the sign condition
  if(rhs % p.g) return 0;
  ll m=rhs/p.g, x0=p.u*m, y0=p.v*m, dx=be/p.g, dy=-al/p.g;   // x=x0+k dx, y=y0+k dy
  ll lo=-(1LL<<60), hi=(1LL<<60);
  auto need=[&](ll base,ll step,ll bound){ // base + k step >= bound
    if(step>0) lo=std::max(lo,cdiv(bound-base,step));
    else if(step<0) hi=std::min(hi,fdiv(bound-base,step));
    else if(base<bound) hi=lo-1; };
  need(x0,dx,1); need(y0,dy,1); need(t-x0-y0,-dx-dy,1);
  return hi>=lo? hi-lo+1 : 0;
}
struct Ent{ uint64_t line; int plane; bool operator<(const Ent&o)const{ return line!=o.line?line<o.line:plane<o.plane; } bool operator==(const Ent&o)const{ return line==o.line&&plane==o.plane; } };
int main(int argc,char**argv){
  int hmin=atoi(argv[1]), hmax=atoi(argv[2]); ll dumpq=argc>4?atoll(argv[4]):0;
  for(int h=hmin;h<=hmax;h++){
    std::vector<Plane> P;
    for(int a=-h;a<=h;a++) for(int b=-h;b<=h;b++) for(int c=-h;c<=h;c++){
      int w2=abs(a)+abs(a-b)+abs(b-c)+abs(c); if(!w2||w2>2*h) continue;
      if(std::gcd(std::gcd(abs(a),abs(b)),abs(c))!=1) continue;
      int first=a?a:(b?b:c); if(first<0) continue;
      if(!((a>0||b>0||c>0)&&(a<0||b<0||c<0))) continue;
      Plane p{a,b,c,w2/2,a-c,b-c,0,0,0}; p.g=egcd(p.al,p.be,p.u,p.v); P.push_back(p); }
    ll R=P.size();
    std::vector<Ent> E;
    for(int i=0;i<R;i++) for(int j=i+1;j<R;j++){
      ll x=(ll)P[i].b*P[j].c-(ll)P[i].c*P[j].b, y=(ll)P[i].c*P[j].a-(ll)P[i].a*P[j].c, z=(ll)P[i].a*P[j].b-(ll)P[i].b*P[j].a;
      if(x<0&&y<0&&z<0){x=-x;y=-y;z=-z;}
      if(!(x>0&&y>0&&z>0)) continue;
      ll g=std::gcd(std::gcd(x,y),z); x/=g;y/=g;z/=g;
      uint64_t key=((uint64_t)x<<40)|((uint64_t)y<<20)|(uint64_t)z;
      E.push_back({key,i}); E.push_back({key,j});
      if(E.size()>60000000){ std::sort(E.begin(),E.end()); E.erase(std::unique(E.begin(),E.end()),E.end()); }
    }
    std::sort(E.begin(),E.end()); E.erase(std::unique(E.begin(),E.end()),E.end());
    ll Mh=M3(h);
    std::vector<int> listed(Mh+1,-1); for(int l=0;l<h;l++) listed[Mh-M3(l-1)]=l;
    struct Line{ ll t; ll n; size_t from,to; };
    std::vector<Line> L; std::vector<int> mark((size_t)h*2*h*h+2*h+10,0); int stamp=0;
    typedef unsigned __int128 U; const U ONE=(U)1<<64; std::vector<U> Eu(Mh+1,0), Ds(h+1,0);
    auto term=[&](ll t){ return (ONE+2*(U)t-1)/(2*(U)t); }; // ceil(2^64/(2t)): rounded up, so sums are upper bounds
    for(size_t k=0;k<E.size();){
      size_t e=k; while(e<E.size()&&E[e].line==E[k].line) e++;
      ll x=E[k].line>>40, y=(E[k].line>>20)&0xfffff, z=E[k].line&0xfffff, t=x+y+z, n=0;
      if((size_t)h*t>=mark.size()) mark.resize((size_t)h*t+1,0);
      ++stamp; ll p1=x,p2=x+y,p3=t;
      for(int i=0;i<=h;i++) for(int j=0;i+j<=h;j++){ ll base=i*p3+j*p2; for(int m=0;i+j+m<=h;m++){ ll v=base+m*p1; if(mark[v]!=stamp){mark[v]=stamp;n++;} } }
      L.push_back({t,n,k,e});
      if(listed[n]<0) Eu[n]+=term(t);
      for(int s=2;s<=h;s++) if(y==(s-1)*x) Ds[s]+=term(t);
      k=e; }
    U Emax=*std::max_element(Eu.begin(),Eu.end()), Dmax=*std::max_element(Ds.begin(),Ds.end());
    // sufficient conditions of Lemma 3 in exact integer arithmetic with E,D replaced by upper bounds Emax/2^64, Dmax/2^64
    ll Q=std::max<ll>(2*h,4*R+5);
    for(;;Q++){ U lhs1=(U)((big)(Q-h)*(Q-2*h))*ONE, rhs1=(U)6*h*Q*(Dmax+Emax);
      U lhs2=(U)((big)(Q-1)*(Q-2))*ONE, rhs2=(U)12*Q*Emax;
      if(lhs1>rhs1 && lhs2>rhs2) break; }
    ll top=std::max(Q,dumpq);
    std::vector<ll> addC(Mh+1,0); std::vector<big> C(Mh+1,0), F(Mh+1,0);
    // C(n): number of gap triples with x+y+z <= q-1 and size n;  F(n)=f_q(n)=sum of C over q
    // bucket queue: line i is met at every multiple of its t below top
    std::vector<int> head(top+1,-1), next(L.size(),-1);
    for(size_t i=0;i<L.size();i++) if(L[i].t<top){ next[i]=head[L[i].t]; head[L[i].t]=i; }
    std::vector<int> now; ll last=0; int wl=-1; big on=0;
    for(ll q=1;q<=top;q++){
      ll t=q-1;
      if(t>=3){
        ll used=0; for(const Plane&p:P){ ll c=count(p,t); if(c){ C[Mh-M3(h-p.s)]+=c; used+=c; } }
        now.clear(); for(int i=head[t];i>=0;i=next[i]) now.push_back(i);
        for(int i:now){ const Line&l=L[i];
          for(size_t k=l.from;k<l.to;k++){ int s=P[E[k].plane].s; C[Mh-M3(h-s)]-=1; }
          C[l.n]+=1; used-=(ll)(l.to-l.from)-1;
          ll nt=t+l.t; if(nt<top){ next[i]=head[nt]; head[nt]=i; } }
        // gap triples of sum t on no plane: all of them minus the union of the planes
        C[Mh]+=(t-1)*(t-2)/2-used; }
      for(ll n=0;n<=Mh;n++) F[n]+=C[n];
      if(q==dumpq){ for(ll n=0;n<=Mh;n++) if(F[n]) printf("hist %lld %lld\n",n,(ll)F[n]); }
      if(q<4||q>Q) continue;
      big lo=F[Mh]; int li=0; for(int l=1;l<h;l++){ ll v=Mh-M3(l-1); if(F[v]<lo){lo=F[v];li=l;} }
      big hi=0; for(ll n=0;n<=Mh;n++) if(listed[n]<0 && F[n]>hi) hi=F[n];
      if(!(lo>hi)){ last=q; wl=li; }
    }
    printf("h %d q0 %lld last_failure %lld weakest_listed_l %d planes %lld lines %zu D %.6f E %.6f cutoff %lld\n",h,last+1,last,wl,R,L.size(),(double)(Dmax>>32)/4294967296.0,(double)(Emax>>32)/4294967296.0,Q);
    fflush(stdout);
  }
}
