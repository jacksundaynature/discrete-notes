// Checks for the paper.   words H0 H1: all coprime a<b with H0<=a+b<=H1 and all residues r; tested are those not in the case (H) and with kappa>0.
// The rows come from the rule z(n)=1 iff z(n-a)=z(n-b)=z(n-C)=0 with a large C = r mod a+b.  The point k*a mod h is written k; R*a = r mod h.
// The names of the tests are the numbers in the paper.  A failed statement of the paper gives exit code 1.  A control (a statement made wrong on purpose) must fail somewhere if H1>=80.
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
typedef vector<int> VI;
static map<string,long long> st, ctl, bad;
static int A_,B_,Rr;
static void chk(bool ok,const char*nm,int t=-1){ if(ok)return; if(!bad[nm]++)printf("FAIL %s at (%d,%d,%d) lap %d\n",nm,A_,B_,Rr,t); }
static void control(const char*nm,bool ok){ ctl[nm]+=!ok; }
struct Mark{int v,id,e;};                      // v=0: p mark, v=1: v mark
struct Seg{Mark l,r;int len,loss;};            // an In segment
struct El{char c;int id,f,loss,len;};              // F, B (id = kink) or P; loss, len = loss and length of the segment after a kink that leads to the next kink
struct Lap{VI alive,pos,s;int L;vector<Seg> G;vector<VI> par;VI cyc;vector<int> In,Lo;vector<vector<El>> W;};
static int h,R,nk;
static int md(int x){x%=h;return x<0?x+h:x;}

static void geometry(Lap&D,const vector<char>&Y,int t){          // Lemma 2.2, the segments, the cycles
  vector<char>F(h);for(int x=0;x<h;x++)F[md(x+R)]=Y[x];
  VI pa(h,-1),va(h,-1);for(int i:D.alive){pa[D.pos[i]]=i;va[md(D.pos[i]+R)]=i;}
  vector<Mark>M;
  for(int e=0;e<h;e++){
    if(pa[e]>=0&&va[e]>=0){Mark p{0,pa[e],e},v{1,va[e],e};chk(D.s[va[e]]>0,"2.1(c) common edge",t);M.push_back(p);M.push_back(v);}
    else if(pa[e]>=0)M.push_back({0,pa[e],e});else if(va[e]>=0)M.push_back({1,va[e],e});
  }
  int n=M.size(),out=0;VI in(n),len(n);
  for(int k=0;k<n;k++){
    len[k]=k+1<n?M[k+1].e-M[k].e:M[0].e+h-M[k].e;int ag=0;
    for(int j=1;j<=len[k];j++){int x=md(M[k].e+j);ag+=Y[x]==F[x];}
    chk(ag==0||ag==len[k],"2.2 agree or disagree",t);in[k]=len[k]>0&&ag==len[k];if(!in[k])out+=len[k];
    chk((len[k]&1)==(in[k]||M[k].v==M[(k+1)%n].v),"2.2(b) parity",t);
  }
  int c=0;for(int x=0;x<h;x++)c+=F[x]&&!Y[x];D.L=c;chk(out==2*c,"2.2 Out=2L",t);
  D.par.assign(2,VI(nk,-1));D.G.clear();
  for(int k=0;k<n;k++){
    chk(in[k]!=in[(k+1)%n],"2.2 alternate",t);
    if(M[k].v)chk(in[k]==(D.s[M[k].id]>0),"2.2(a) side",t);
    if(!in[k])continue;
    Seg g{M[k],M[(k+1)%n],len[k],0};int sl=D.s[g.l.id],sr=D.s[g.r.id];
    if(g.l.v!=g.r.v)g.loss=sl!=sr&&g.len>=3;else if(!g.l.v)g.loss=(sl>0)+(sr<0);
    D.par[g.l.v][g.l.id]=D.par[g.r.v][g.r.id]=D.G.size();D.G.push_back(g);
  }
}
static void cycles(Lap&D,const vector<char>&surv,int sg,int t){
  D.cyc.assign(nk,-1);D.In.clear();D.Lo.clear();D.W.clear();
  for(int pass=0;pass<2;pass++)for(int i0:D.alive)if(D.cyc[i0]<0&&(pass||surv[i0])){
    int c=D.W.size(),i=i0,out=1;vector<El>w;int In=0,Lo=0;
    do{
      D.cyc[i]=c;int f=(D.s[i]!=sg)==(out==1);Seg&g=D.G[D.par[out][i]];bool ltr=g.l.v==out&&g.l.id==i;Mark m=ltr?g.r:g.l;
      In+=g.len;Lo+=g.loss;w.push_back({out?'F':'B',i,f,g.loss,g.len});
      if(!pass){
        int dir=ltr==(sg>0);                                       // direct: from left to right for sigma=+1
        if(!out&&!m.v)w.push_back({'P',-1,!dir,0,0});
        if(out)chk(dir==!f,"3.1",t);
        if(m.v){int fm=(D.s[m.id]!=sg)==false;chk(dir==!fm,"3.1",t);}
        if(surv[i])chk(out==1,"orientation of survivors",t);
      }
      out=1-m.v;i=m.id;
    }while(i!=i0);
    if(!pass){
      int n=w.size();
      for(int k=0;k<n;k++)if(w[k].c=='P'){El&b=w[(k+n-1)%n],&f=w[(k+1)%n];chk(b.c=='B'&&f.c=='F',"word",t);chk(b.loss==abs(b.f-w[k].f)+abs(w[k].f-f.f),"loss of P",t);}
      else{El&y=w[(k+1)%n];if(y.c!='P'){if(w[k].c!=y.c)chk(w[k].f==y.f&&!w[k].loss,"3.1, [v,v]",t);}}
    }
    D.W.push_back(w);D.In.push_back(In);D.Lo.push_back(Lo);
  }
}
static void state(int a,int b,int r){
  A_=a;B_=b;Rr=r;h=a+b;st["all triples"]++;
  int qq=b/(2*a),be=b%(2*a);bool c1=be>=a&&r>0&&h-r<be-a,c2=be<a&&r>0&&r<a-be,t5=c1||(c2&&(qq+1)*r<qq*a+be);   // Theorem 5
  bool open=(be>=a&&r>0&&r<be-a)||(be<a&&r>0&&h-r<a-be);
  VI inv(h);for(int k=0;k<h;k++)inv[(long long)k*a%h]=k;R=inv[r];
  int C=(h+10)*h+r,Tm=h+4;static vector<char>z;z.clear();vector<vector<char>>Y;
  auto more=[&](){int t=Y.size();long long n0=(long long)t*C;z.resize(n0+C);for(long long n=n0;n<n0+C;n++)z[n]=!((n>=a&&z[n-a])||(n>=b&&z[n-b])||(n>=C&&z[n-C]));
    vector<char>y(h);for(long long n=n0+C-h;n<n0+C;n++)y[inv[n%h]]=z[n];Y.push_back(y);};
  more();VI id0;for(int k=0;k<h;k++)if(!Y[0][k]&&!Y[0][(k+1)%h])id0.push_back(k);
  nk=id0.size();VI cur(nk),pos=id0;iota(cur.begin(),cur.end(),0);vector<Lap>H;bool K=true;int ov0=0,sg=0;chk(nk==abs(b%(2*a)-a),"number of kinks in lap 0");
  vector<vector<char>>Yh;
  for(int t=0;;t++){                                               // the history, with the removal rule (c2)
    if(t>Tm){chk(false,"not final",t);return;}
    more();if(Y[t+1]==Y[t]){st["case (H)"]++;chk(!t5,"Theorem 5, case (H)");if(c2){st["case (H), beta<a, 0<r<a-beta"]++;control("Theorem 5 with r larger by 1/(q+1)",!((qq+1)*r<=qq*a+be));}return;}
    if(cur.empty()){st["kappa=0"]++;chk(!t5,"Theorem 5, kappa=0");return;}
    VI at(h,-1);for(int i:cur)at[pos[i]]=i;
    VI s(nk,0);int ov=0,sum=0;bool adj=false;
    for(int i:cur){int v=md(pos[i]+R);chk(Y[t+1][v]+Y[t+1][md(v+1)]==1,"sign",t);s[i]=Y[t+1][v]?1:-1;sum+=s[i];ov+=at[v]>=0;adj|=at[md(pos[i]+1)]>=0;}
    if(!t)ov0=ov;K=K&&!adj&&ov==ov0;
    vector<char>yh=Y[t];vector<char>rem(nk,0);
    auto iso=[&](int i){return at[md(pos[i]+1)]<0&&at[md(pos[i]-1)]<0;};
    for(int i:cur){
      int j=at[md(pos[i]+1)];if(j<0)continue;
      chk(s[i]==1&&s[j]==-1,"signs of a pair",t);
      int x=at[md(pos[i]-R)],y=at[md(pos[j]-R)];if(x>=0)chk(iso(x),"2.1(b)",t);chk(y<0,"2.1(a)",t);
      if(x>=0&&s[x]<0){rem[i]=rem[j]=1;yh[pos[j]]=1;st["pairs removed by (c2)"]++;}
    }
    Lap D;D.pos=pos;D.s=s;for(int i:cur)if(!rem[i])D.alive.push_back(i);H.push_back(D);Yh.push_back(yh);
    VI nx;VI np=pos;for(int i:cur)if(iso(i)){nx.push_back(i);np[i]=md(pos[i]+R+s[i]);}
    {set<int>q;for(int i:nx)q.insert(np[i]);set<int>q2;for(int k=0;k<h;k++)if(!Y[t+1][k]&&!Y[t+1][(k+1)%h])q2.insert(k);chk(q==q2,"images",t);}
    if(!adj&&abs(sum)==(int)cur.size()){sg=sum>0?1:-1;break;}      // all signs equal, no kink vanishes: the row is translated by R+sg from here on
    cur=nx;pos=np;
  }
  int T=H.size()-1;vector<char>surv(nk,0);for(int i:H[T].alive)surv[i]=1;
  int kap=H[T].alive.size();st["histories"]++;st["laps"]+=T+1;st[sg>0?"final +":"final -"]++;
  for(int t=0;t<=T;t++){geometry(H[t],Yh[t],t);cycles(H[t],surv,sg,t);}
  int L0=H[0].L,La=H[T].L;chk(L0>=nk-ov0,"2.2(c)");control("2.2(c) without overlaps",L0>=nk);
  VI U(nk,0),V(nk,0);
  int nc=0;for(auto&w:H[0].W){bool q=false;for(auto&e:w)q|=e.c!='P'&&surv[e.id];nc+=q;}
  vector<int>slack(nc,0);                                          // sum over t of q_t
  vector<VI>q(T+1,VI(nc,0));
  for(int t=0;t<=T;t++){
    Lap&D=H[t];vector<char>in1(nk,0);if(t<T)for(int i:H[t+1].alive)in1[i]=1;else for(int i:D.alive)in1[i]=1;
    for(int c=0;c<nc;c++)for(auto&e:D.W[c])if(e.c!='P'&&surv[e.id]){U[e.id]+=e.f;V[e.id]+=D.s[e.id];}
    if(t==T)break;
    Lap&N=H[t+1];int lossS=0;
    for(int i:D.alive)for(int j:D.alive)if(in1[i]&&in1[j])chk((D.cyc[i]==D.cyc[j])==(N.cyc[i]==N.cyc[j]),"2.5(a) cycles",t);
    for(auto&g:D.G)if(in1[g.l.id]&&in1[g.r.id]){                   // Lemma 2.3
      int i=g.l.id,j=g.r.id,k=N.par[g.l.v][i];Seg&m=N.G[k];bool same=m.l.v==g.l.v&&m.l.id==i&&m.r.v==g.r.v&&m.r.id==j,sw=m.r.v==g.l.v&&m.r.id==i&&m.l.v==g.r.v&&m.l.id==j;int si=D.s[i],sj=D.s[j];
      chk(same||sw,"2.3 ends",t);st["segments, 2.3"]++;
      if(g.l.v==g.r.v)chk(same&&m.len==g.len+(g.l.v?-2:sj-si),"2.3 equal kinds",t);
      else{int x=g.l.v?i:j,y=g.l.v?j:i;if(si==sj||g.len>=3)chk(same&&m.len==g.len-(si==sj?0:2)&&N.s[x]==D.s[x],"2.3 mixed",t);else chk(sw&&m.len==1&&N.s[x]==D.s[y],"2.3 exchange",t);}
    }
    for(int c=0;c<(int)D.W.size();c++){                            // Lemma 2.5(b)
      int rep=-1,gone=0,e2=0;
      for(auto&e:D.W[c])if(e.c!='P'){if(in1[e.id])rep=e.id;else{gone++;int p1=md(D.pos[e.id]+1);bool a1=false;for(int j:D.alive)a1|=D.pos[j]==p1;e2+=D.s[e.id]>0&&!a1;}}
      int d=D.In[c]-(rep<0?0:N.In[N.cyc[rep]]);
      if(rep<0){chk(d==gone+4*e2,"2.5(b) vanishing cycle",t);st["vanishing cycles"]++;continue;}
      chk(d==2*(D.Lo[c]+e2),"2.5(b)",t);control("2.5(b) without the extra 1",d==2*D.Lo[c]);
      if(c<nc){chk(N.cyc[rep]>=0,"cycle",t);lossS+=D.Lo[c]+e2;}
    }
    chk(lossS<=N.L-D.L,"2.5(b) sum",t);
  }
  // one cycle at a time; the cycles with survivors are followed by a survivor
  int Mmax=0,Irev=0,HF=0,nrev=0;                                   // max M(x), I, max F_1(C), number of cycles with a reversed P
  for(int c=0;c<nc;c++){                                           // one cycle at a time; it is followed by a survivor
    st["cycles with survivors"]++;int s0=-1;for(auto&e:H[0].W[c])if(e.c!='P'&&surv[e.id])s0=e.id;
    vector<vector<El>>W;vector<VI>idx;int sq=0;
    for(int t=0;t<=T;t++){int k=H[t].cyc[s0];W.push_back(H[t].W[k]);VI ix(nk,-1);for(int j=0;j<(int)W[t].size();j++)if(W[t][j].c!='P')ix[W[t][j].id]=j;idx.push_back(ix);}
    for(int t=0;t<T;t++)sq+=(H[t].In[H[t].cyc[s0]]-H[t+1].In[H[t+1].cyc[s0]])/2;
    for(auto&e:W[T])chk(e.c=='F'&&!e.f,"3, lap T",T);
    auto&w0=W[0];int n0=w0.size(),f1=0,im=0;bool rv=false;
    for(int j=0;j<n0;j++){auto&e=w0[j];f1+=e.c=='F'&&e.f;rv|=e.c=='P'&&e.f;if(e.c!='P')im+=(e.c=='F'?e.f:w0[(j+1)%n0].f)?e.len:0;}
    nrev+=rv;chk(sq==im,"I(C)=sum q_t");Irev+=im;HF=max(HF,f1);
    struct Wk{VI D,g,id;int M,turn;};                              // the height, read from x on; turn = -d_t
    auto walk=[&](int t,int x){auto&w=W[t];int n=w.size(),k=idx[t][x];Wk r;int D=0;r.M=0;
      for(int j=0;j<n;j++){auto&e=w[(k+j)%n];if(e.c=='P')continue;
        r.D.push_back(D);r.g.push_back(e.c=='F'?e.f:1-e.f);r.id.push_back(e.id);r.M=max(r.M,D);
        auto&y=w[(k+j+1)%n];int v=e.c=='F'?e.f:y.f;D+=(v?e.len:-e.len)+(e.c=='F'?1:-1);}
      r.turn=D;return r;};
    for(auto&e0:w0)if(e0.c!='P'&&surv[e0.id]){
      int x=e0.id;Wk p=walk(0,x);Mmax=max(Mmax,p.M);st["survivors"]++;st["survivors with 2U(x)=M(x)"]+=2*U[x]==p.M;
      chk(2*U[x]<=p.M,"Theorem 2, 2U<=M");chk(p.M<=im+f1,"Theorem 2, M<=I+F1");chk(2*U[x]<=La-L0+f1,"Theorem 2");
      if(U[x])control("Theorem 2 with 2 less, U>0",2*U[x]+2<=La-L0+f1);
      for(int t=0;t<T;t++){
        Wk q=walk(t+1,x);int fx=W[t][idx[t][x]].f;const int none=1<<29;VI nd(nk,none);for(size_t i=0;i<q.id.size();i++)nd[q.id[i]]=q.D[i];
        bool c0=true;for(size_t i=0;i<p.id.size();i++)if(nd[p.id[i]]!=none){st["heights compared, 3.2"]++;chk(nd[p.id[i]]==p.D[i]-2*fx+2*p.g[i],"3.2",t);c0&=nd[p.id[i]]==p.D[i]-2*fx;}
        control("3.2 without g",c0);st["pairs (survivor, lap)"]++;chk(p.turn==q.turn&&p.turn<=0,"3.3",t);
        chk(q.M+2*fx<=p.M,"3.4",t);control("3.4 with 4f",q.M+4*fx<=p.M);p=q;}
    }
  }
  st["cycles with a reversed P"]+=nrev;
  int um=0,ul=1<<30,vm=-(1<<30),vl=1<<30;for(int i=0;i<nk;i++)if(surv[i]){um=max(um,U[i]);ul=min(ul,U[i]);vm=max(vm,V[i]);vl=min(vl,V[i]);}
  int De=vm-vl;chk(De==2*(um-ul),"(3)");
  chk((ov0==0)==(r>=nk&&r<=h-nk),"no overlap iff delta<=r<=h-delta");chk(Irev<=La-L0,"I<=Lambda-L0");
  bool c4=kap==1||Mmax<=L0+Irev;                                   // the condition of Corollary 4
  if(!ov0)chk(HF<=L0&&De<=La,"Theorem 1");
  if(sg>0){chk(HF<=L0,"Corollary 3, F1<=L0");chk(De<=La,"Corollary 3");}else control("F1<=L0 for sigma=-1",HF<=L0);
  if(c4)chk(De<=La,"Corollary 4");
  if(t5){st["Theorem 5"]++;bool all=true;for(auto&D:H)all&=(int)D.alive.size()==nk;chk(all&&sg>0&&kap==nk&&De<=La,"Theorem 5");if(c1||r<=be)chk(De==0,"Theorem 5, Delta=0");}
  if(r==0)chk(De==0,"r=0");
  {int P=0;for(int x:H[0].s)P+=x>0;int s=h-r,m=min(s,be);                                        // Theorem 7, Corollaries 8 and 9
    bool all=2*qq+4>=nk;                                           // q>=ceil(delta/2)-2
    if(ov0&&open){st["families (iii), (iv)"]++;chk(L0==(be>=a?(qq+1)*r:qq*s+m),"Lemma 4.1, L0");chk(P==(be>=a?nk-r:nk-m),"Lemma 4.1, P");chk(L0>=qq+1,"L0>=q+1");control("Lemma 4.1, P without the last non-overlaps",P==(be>=a?nk-r:nk-s));}
    if(sg<0){int B2=min(2*P,nk+kap);chk(HF<=P&&2*HF<=nk+kap,"Theorem 7, F1");chk(2*De<=2*(La-L0)+B2,"Theorem 7");if(HF)control("F1<=P-1 for F1>0",HF<=P-1);}
    if(ov0&&open&&sg<0&&kap>1){bool i8=be>=a?(qq+2)*r>=nk:qq*s+2*m>=nk,ii8=2*L0>=nk-2;string f=be>=a?" (iii)":" (iv)";
      if(i8)chk(P<=L0&&De<=La,"Corollary 8(i)");if(ii8)chk(2*min(2*P,nk+kap)<=4*L0+2*kap+4&&2*De<=2*La+kap+2,"Corollary 8(ii)");if(all)chk(ii8,"Corollary 9");
      if(b>=a*(a-4))chk(all,"Corollary 9, b>=a(a-4)");
      st["open after Corollary 6"+f]++;st["   of them Corollary 8(i)"+f]+=i8;st["   of them Corollary 8(ii)"+f]+=ii8;st["   of them Corollary 8(i) or (ii)"+f]+=i8||ii8;st["   of them Corollary 9"+f]+=all;st["   of them b>=a(a-4)"+f]+=b>=a*(a-4);}
  }
  bool c6=ov0&&open&&sg<0&&kap>1;if(!c6)chk(De<=La,"Corollary 6");
  chk(De<=La,"(not proved in general) Delta<=Lambda");
  st["no overlap in the first row"]+=!ov0;st["Delta>0"]+=De>0;st["Delta>0, not (K)"]+=De>0&&!K;
  st["cases left open by Corollary 6"]+=c6;st["cases left open by Corollary 6, Delta>0"]+=c6&&De>0;st["cases left open by Corollary 6, condition of Corollary 4 fails"]+=c6&&!c4;
  if(sg<0&&ov0){st[kap==1?"sigma=-1, overlap, kappa=1":"sigma=-1, overlap, kappa>=2"]++;if(Mmax>L0+Irev)st[kap==1?"sigma=-1, overlap, kappa=1, M>L0+I":"sigma=-1, overlap, kappa>=2, M>L0+I"]++;}
  if(De>0&&!K)st[!ov0?"table 1: Theorem 1":sg>0?"table 2: Corollary 3, not Theorem 1":c4?"table 3: Corollary 4, not the ones before":"table 4: none"]++;      // disjoint
}
int main(int c,char**v){
  if(c<3)return 2;int H0=atoi(v[1]),H1=atoi(v[2]);printf("a+b = %d..%d\n",H0,H1);
  for(int hh=H0;hh<=H1;hh++)for(int a=1;2*a<hh;a++)if(gcd(a,hh)==1){int b=hh-a,q=b/(2*a),de=abs(b%(2*a)-a);
    st["pairs (a,b)"]++;st["pairs, delta=1"]+=de==1;st["pairs of Corollary 9"]+=2*q+4>=de;st["pairs, b>=a(a-4)"]+=b>=a*(a-4);if(b>=a*(a-4)||(a%2&&b>=a*(a-5)))chk(2*q+4>=de,"Corollary 9, pairs");
    for(int r=0;r<hh;r++)state(a,b,r);}
  for(auto&x:st)printf("  %-52s %lld\n",x.first.c_str(),x.second);
  bool f=!bad.empty();
  for(auto&x:ctl){bool np=x.first[0]=='(' && x.first[1]=='n';printf("  %s: %-44s fails %lld times\n",np?"observation":"control",x.first.c_str(),x.second);if(!np&&!x.second&&H1>=80){f=true;printf("control without effect\n");}if(np&&x.second)printf("OBSERVATION FAILS\n");}
  for(auto&x:bad)printf("  FAILED %-45s %lld\n",x.first.c_str(),x.second);
  puts(f?"RESULT FAIL":"RESULT ok");return f;
}
