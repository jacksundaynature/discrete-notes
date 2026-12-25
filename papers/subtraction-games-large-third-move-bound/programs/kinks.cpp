/* Checks of Section 5: coprime a<b, HMIN<=a+b<=HMAX, all residues r.   usage: kinks HMIN HMAX [d]
   Rows and switching times are computed lap by lap up to the lap T=h+8 (Lemma 2.1; the row from the free components, as in Section 3 of
   AMR-2026-061).  With the third argument they are compared, for all these laps, with a game computed from the rule (R) alone.
   The final state is read at the lap T-2, after a check that rows and times move as in (F5). */
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <numeric>
#include <algorithm>
using namespace std;typedef long long ll;typedef vector<ll> VL;typedef vector<char> VC;
enum{TRIP,HH,PLUS,MINUS,ZERO,LAPS,L51,E4,L52,OVER,C52,DROP,NQ,F4,C4,CI,CII,FI,FII,FS,FD,F0,C5A,C5B,GB,GT,FN,DPOS,DLAM,RR,RD,XD,ROT,UPD,REP,ORB,PCK,PL,DP,CP1,CPK,DIR,BAD,NC};
static const char*name[NC]={"triples","case (H)","case (+)","case (-)","case (0)","laps","Lemma 5.1 fails","(5) fails",
 "Lemma 5.2 fails","final states with overlaps","control: 5.2 with the kink v itself as end, fails","step inside an interval drops by more than w","inequalities (6) tested",
 "(6) fails","control: (6) with bounds one step better, fails","case (i)","case (ii)","(i) fails","(ii), (7) fails","(ii), bound for S fails","(ii), bound for the drops fails",
 "case (0), bound fails","control: (7) less w+1 fails","control: (7) without w*Delta fails","G>max(b,drop)","final states with G>b","S+G>=N1","Delta>0","Delta>Lambda",
 "final states with (K)","... of them with Delta>0","final states without (K) and with Delta>0","(K): not the same rotation in all laps","(K): rule for d and s fails","(K): orbit without a kink of constant sign",
 "(K): states with two or more orbits and Delta>0","(K): Lemma 5.6 fails","(K): P>Lambda","(K): Delta>P","control, (K): Delta<=P-1 fails for P>0","control, (K): Lemma 5.6 with 2mu+2 fails",
 "triples compared with the rule","problems of the recursion, or differences from the rule"};
static ll n[NC];
int main(int ac,char**av){int h0=atoi(av[1]),h1=atoi(av[2]);bool dir=ac>3;
 for(int h=h0;h<=h1;h++)for(int a=1;2*a<h;a++){int b=h-a,w=b-a;if(gcd(a,b)>1)continue;int T=h+8;
  for(int r=0;r<h;r++){n[TRIP]++;auto m=[&](ll x){x%=h;return (int)(x<0?x+h:x);};
   vector<VC>Y(T+1,VC(h,0));vector<VL>A(T+1,VL(h,-1));                          /* A[t][x]=alpha_t(x), -1 if x is not switched on */
   for(int x=0;x<b;x++)if(x%(2*a)<a){Y[0][x]=1;A[0][x]=x;}
   for(int t=0;t<T;t++){VC&y=Y[t],&z=Y[t+1],f(h);for(int x=0;x<h;x++)f[x]=!y[m(x-r)];
    for(int x=0;x<h;x++)if(f[x]&&!f[m(x-a)]){int p=m(x+a),q=m(p+a);              /* x is the first point of a free component */
      if(!f[p])z[x]=1;
      else if(f[q]){z[x]=z[q]=1;if(f[m(q+a)])n[BAD]++;}
      else if(y[p])z[p]=1;else if(y[x])z[x]=1;
      else{int k=m(x-a);ll cv=y[k]?A[t][m(k-r)]+a:t?A[t-1][m(x-2*r)]:-1,cp=y[q]?A[t][m(q-r)]+b:t?A[t-1][m(p-2*r)]:-1;
        if(cv<0||cp<0||cv==cp)n[BAD]++;z[cv<cp?x:p]=1;}}
    for(int x=0;x<h;x++)if(z[x]&&!y[x]){int p=m(x+a),q=m(x-a);ll v=-1;if(y[p])v=A[t][m(p-r)]+b;if(y[q])v=max(v,A[t][m(q-r)]+a);
      if(v<0)v=t?A[t-1][m(x-2*r)]:-1;if(v<0)n[BAD]++;A[t+1][x]=v;}}
   if(dir){n[DIR]++;ll c=(ll)(T+5)*h+r,N=c*(T+1);vector<unsigned char>g(N);for(ll i=0;i<N;i++)g[i]=!((i>=a&&g[i-a])||(i>=b&&g[i-b])||(i>=c&&g[i-c]));
     for(int t=0;t<=T;t++){for(int j=1;j<=h;j++)if(g[(t+1)*c-j]!=Y[t][m((t+1)*c-j)]){n[BAD]++;break;}
       for(ll i=t*c;i<(t+1)*c;i++)if(g[i]&&!(i>=h&&g[i-h])&&A[t][i%h]!=i-t*c){n[BAD]++;break;}}}
   /* the kinks as individuals: position id, displacement V at the lap T-2, signs s */
   vector<int>id;for(int x=0;x<h;x++)if(!Y[0][x]&&!Y[0][m(x+a)])id.push_back(x);
   int K=id.size(),F=T-2;vector<VC>s(F,VC(K,0));VC al(K,1);VL V(K,0);
   for(int t=0;t<F;t++){VC is(h,0);for(int i=0;i<K;i++)if(al[i])is[id[i]]=1;
     for(int i=0;i<K;i++)if(al[i]){int x=id[i],v=m(x+r);s[t][i]=Y[t+1][v]?1:-1;if(is[m(x+a)]||is[m(x-a)])al[i]=0;else{id[i]=m(v+s[t][i]*a);V[i]+=s[t][i];}}}
   int kap=0;for(int i=0;i<K;i++)kap+=al[i];
   ll lam=0;
   for(int t=0;t<=F;t++){int on=0;for(int x=0;x<h;x++){if(A[t][x]>=0&&!Y[t][m(x+r)])lam++;if(Y[t][m(x-r)]&&!Y[t][x])on++;}n[LAPS]++;n[L51]+=on!=lam;}
   if(Y[T]==Y[T-1]){n[HH]++;continue;}
   bool P=kap>0,Q=true;for(int x=0;x<h;x++){if(Y[F+1][m(x+r+a)]!=Y[F][x])P=false;if(Y[F+1][m(x+r-a)]!=Y[F][x])Q=false;}
   if(!P&&!Q){n[BAD]++;continue;}int sg=P?1:-1;ll P0=P?a:b;for(int x=0;x<h;x++)if(A[F][x]>=0&&A[F+1][m(x+r+sg*a)]!=A[F][x]+P0){n[BAD]++;break;}
   n[P?PLUS:kap?MINUS:ZERO]++;const VL&al_=A[F];const VC&y=Y[F];
   auto kink=[&](int x){return !y[x]&&!y[m(x+a)];};
   /* circle coordinate: the point number k is k*a; o = switched-on points in the order of the circle */
   vector<int>o;for(int k=0;k<h;k++)if(al_[m((ll)k*a)]>=0)o.push_back(m((ll)k*a));int N=o.size();
   ll mx=-1,mn=1LL<<60,D=0;for(int i=0;i<N;i++){mx=max(mx,al_[o[i]]);mn=min(mn,al_[o[i]]);D=max(D,al_[o[i]]-al_[o[(i+1)%N]]);}
   ll S=mx-mn;VL e;for(int x:o){e.push_back(al_[x]);e.push_back(al_[x]-P0);}sort(e.begin(),e.end());ll G=0;for(size_t i=1;i<e.size();i++)G=max(G,e[i]-e[i-1]);
   ll G1=max((ll)b,D);n[GB]+=G>G1;n[GT]+=G>b;n[FN]+=2*(S+G)>=(ll)w*(h+1)+2*h;n[E4]+=2*(N+lam)!=h-kap;
   if(!kap){n[F0]+=2*(S+G1)>(ll)w*(h-1)+2*b;continue;}
   ll vx=-(1LL<<40),vn=1LL<<40;for(int i=0;i<K;i++)if(al[i]){vx=max(vx,V[i]);vn=min(vn,V[i]);}ll De=vx-vn;n[DPOS]+=De>0;n[DLAM]+=De>lam;
   /* intervals: for the kink x the end z is the first kink strictly after (+), before (-) the point v=x+r */
   vector<int>who(h,-1),R(h),Sg(h),Z(h,-1);VC w1(h,0);bool ok=true,ov=false;vector<ll>Vat(h,0);for(int i=0;i<K;i++)if(al[i])Vat[id[i]]=V[i];
   for(int i=0;i<K;i++)if(al[i]){int x=id[i],v=m(x+r),d=1;if(kink(v))ov=true;while(!kink(m(v+(ll)sg*d*a)))d++;int z=m(v+(ll)sg*d*a);if(d%2==0)ok=false;
     for(int j=2;j<d;j+=2){int q=P?m(x+(ll)j*a):m(z+(ll)j*a-r);if(who[q]>=0)ok=false;who[q]=i;R[q]=j;Sg[q]=d-j;Z[q]=z;if(!kink(v))w1[q]=1;}}
   bool ok1=true;for(int x=0;x<h;x++){if((who[x]>=0)!=(al_[x]>=0))ok=false;if((w1[x]!=0)!=(al_[x]>=0))ok1=false;}n[L52]+=!ok;n[C52]+=!ok1;n[OVER]+=ov;if(!ok)continue;
   /* lineages: E at the lap F */
   vector<ll>E(h,0),E2(h);for(int t=0;t<F;t++){for(int x=0;x<h;x++)if(A[t+1][x]>=0){int p=m(x+a),q=m(x-a);
       if(Y[t][p]&&A[t][m(p-r)]+b==A[t+1][x])E2[x]=E[m(p-r)]+1;else if(Y[t][q])E2[x]=E[m(q-r)]-1;else E2[x]=0;}E=E2;}
   for(int q:o){int x=id[who[q]],z=Z[q];ll vr=P?Vat[x]:Vat[z],vs=P?Vat[z]:Vat[x];n[NQ]+=2;n[F4]+=(E[q]<2-R[q]-vr)+(E[q]>Sg[q]-1-vs);n[C4]+=(E[q]<4-R[q]-vr)+(E[q]>Sg[q]-3-vs);}
   for(int i=0;i<N;i++){int q=o[i],q1=o[(i+1)%N];if(who[q]==who[q1]&&R[q1]==R[q]+2&&al_[q]-al_[q1]>w)n[DROP]++;}
   int u=o[0],v=o[0];for(int x:o){if(al_[x]>al_[u])u=x;if(al_[x]<al_[v])v=x;}
   if(who[u]==who[v]&&R[u]<=R[v]){n[CI]++;n[FI]+=S+G1>(ll)w*(N-1)+b;}
   else{n[CII]++;ll B7=2LL*b-1+(ll)w*(N-2+De);n[FS]+=2*S>2*(b-1)+w*(2LL*(N-2)+De);n[FD]+=2*D>max(2LL*w,2LL*(b-1)+w*De);n[FII]+=S+G1>B7;n[C5A]+=S+G1>B7-1-w;n[C5B]+=S+G1>B7-w*De;}
   /* condition (K): all kinks survive and the number of overlaps is the same in all laps.  Lemmas 5.5 and 5.6, Theorem 6 */
   vector<int>inv(h);for(int k=0;k<h;k++)inv[m((ll)k*a)]=k;auto isk=[&](int t,int x){return !Y[t][x]&&!Y[t][m(x+a)];};
   auto ovl=[&](int t){int c=0;for(int x=0;x<h;x++)c+=isk(t,x)&&isk(t,m(x+r));return c;};bool R0=kap==K;for(int t=1;t<=F&&R0;t++)R0=ovl(t)==ovl(0);
   if(!R0){n[XD]+=De>0;continue;}
   n[RR]++;n[RD]+=De>0;vector<int>p0;for(int x=0;x<h;x++)if(isk(0,x))p0.push_back(x);              /* p0[i]: start of the kink i, as above */
   vector<int>od(K);iota(od.begin(),od.end(),0);sort(od.begin(),od.end(),[&](int i,int j){return inv[p0[i]]<inv[p0[j]];});
   vector<int>pos(K);for(int i=0;i<K;i++)pos[i]=p0[od[i]];vector<int>d0(K),dp(K),sp(K);VC con(K,1);int j0=-1,no=0;bool rot=true,upd=true;ll sd0=0;
   for(int t=0;t<=F;t++){vector<int>lab(h,-1),dn(K),sn(K),tg(K);for(int i=0;i<K;i++)lab[pos[i]]=i;
     for(int i=0;i<K;i++){int v=m(pos[i]+r);bool o1=isk(t,v);int sgn=o1||Y[t][v]?1:-1,d=1;while(lab[m(v+(ll)sgn*d*a)]<0)d++;tg[i]=lab[m(v+(ll)sgn*d*a)];dn[i]=d;sn[i]=sgn;if(d%2==0)rot=false;
       int j=((tg[i]-i)%K+K)%K;if(j0<0)j0=j;if(j!=j0)rot=false;if(!t){d0[i]=d;sd0+=d;no+=!o1;}if(sgn!=sg)con[i]=0;}
     if(t)for(int i=0;i<K;i++){int g=(i+j0)%K;bool same=sp[i]==sp[g];int ed=same||dp[i]==1?dp[i]:dp[i]-2,es=!same&&dp[i]==1?-sp[i]:sp[i];if(dn[i]!=ed||sn[i]!=es)upd=false;}
     dp=dn;sp=sn;if(t<F)for(int i=0;i<K;i++)pos[i]=m(pos[i]+r+(ll)sn[i]*a);}
   n[ROT]+=!rot;n[UPD]+=!upd;int g0=gcd(j0,K);bool all=true;for(int k=0;k<g0;k++){bool one=false;for(int i=k;i<K;i+=g0)one|=con[i];all&=one;}n[REP]+=!all;n[ORB]+=g0>1&&De>0;
   ll Pp=0;for(int i=0;i<K;i++)if((isk(0,m(p0[od[i]]+r))||Y[0][m(p0[od[i]]+r)]?1:-1)!=sg)Pp+=d0[i]+1;
   n[PL]+=Pp>lam;n[DP]+=De>Pp;n[CP1]+=Pp>0&&De>Pp-1;if(j0){n[PCK]+=h-sd0<2*no;n[CPK]+=h-sd0<2*no+2;}
  }}
 printf("a+b=%d..%d\n",h0,h1);for(int i=0;i<NC;i++)printf("  %s: %lld\n",name[i],n[i]);return n[BAD]||n[L51]||n[E4]||n[L52]||n[DROP]||n[F4]||n[FI]||n[FII]||n[FS]||n[FD]||n[F0]||n[GB]||n[ROT]||n[UPD]||n[REP]||n[PCK]||n[PL]||n[DP]||n[DLAM]||n[FN]?1:0;}
