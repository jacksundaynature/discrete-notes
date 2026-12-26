// Checks for the paper.   words H0 H1: all coprime a<b with H0<=a+b<=H1 and all residues r; tested are those not in the case (H) and with kappa>0.
// The rows come from the rule z(n)=1 iff z(n-a)=z(n-b)=z(n-C)=0 with a large C = r mod a+b.  The point k*a mod h is written k; R*a = r mod h.
// The names of the tests are the numbers in the paper.  A failed statement of the paper gives exit code 1.  A control (a statement made wrong on purpose) must fail somewhere if H1>=80.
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
struct El{char c;int id,f,loss;};              // F, B (id = kink) or P; loss = loss of the segment after a kink that leads to the next kink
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
      In+=g.len;Lo+=g.loss;w.push_back({out?'F':'B',i,f,g.loss});
      if(!pass){
        int dir=ltr==(sg>0);                                       // direct: from left to right for sigma=+1
        if(!out&&!m.v)w.push_back({'P',-1,!dir,0});
        if(out)chk(dir==!f,"3.1(a)",t);
        if(m.v){int fm=(D.s[m.id]!=sg)==false;chk(dir==!fm,"3.1(a)",t);}
        if(surv[i])chk(out==1,"orientation of survivors",t);
      }
      out=1-m.v;i=m.id;
    }while(i!=i0);
    if(!pass){
      int n=w.size();
      for(int k=0;k<n;k++)if(w[k].c=='P'){El&b=w[(k+n-1)%n],&f=w[(k+1)%n];chk(b.c=='B'&&f.c=='F',"word",t);chk(b.loss==abs(b.f-w[k].f)+abs(w[k].f-f.f),"3.1(b)",t);}
      else{El&y=w[(k+1)%n];if(y.c!='P'){if(w[k].c!=y.c)chk(w[k].f==y.f&&!w[k].loss,"3.1 vv",t);}}
    }
    D.W.push_back(w);D.In.push_back(In);D.Lo.push_back(Lo);
  }
}
static void state(int a,int b,int r){
  A_=a;B_=b;Rr=r;h=a+b;st["all triples"]++;
  VI inv(h);for(int k=0;k<h;k++)inv[(long long)k*a%h]=k;R=inv[r];
  int C=(h+10)*h+r,Tm=h+4;static vector<char>z;z.clear();vector<vector<char>>Y;
  auto more=[&](){int t=Y.size();long long n0=(long long)t*C;z.resize(n0+C);for(long long n=n0;n<n0+C;n++)z[n]=!((n>=a&&z[n-a])||(n>=b&&z[n-b])||(n>=C&&z[n-C]));
    vector<char>y(h);for(long long n=n0+C-h;n<n0+C;n++)y[inv[n%h]]=z[n];Y.push_back(y);};
  more();VI id0;for(int k=0;k<h;k++)if(!Y[0][k]&&!Y[0][(k+1)%h])id0.push_back(k);
  nk=id0.size();VI cur(nk),pos=id0;iota(cur.begin(),cur.end(),0);vector<Lap>H;bool K=true;int ov0=0,sg=0;chk(nk==abs(b%(2*a)-a),"number of kinks in lap 0");
  vector<vector<char>>Yh;
  for(int t=0;;t++){                                               // the history, with the removal rule (c2)
    if(t>Tm){chk(false,"not final",t);return;}
    more();if(Y[t+1]==Y[t]){st["case (H)"]++;return;}
    if(cur.empty()){st["kappa=0"]++;return;}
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
  int F1E=0,F1max=0,Q0=0;bool rev=false;
  for(int c=0;c<nc;c++){
    st["cycles with survivors"]++;int s0=-1;for(auto&e:H[0].W[c])if(e.c!='P'&&surv[e.id])s0=e.id;
    vector<vector<El>>W;vector<VI>idx;VI qt;
    for(int t=0;t<=T;t++){int k=H[t].cyc[s0];W.push_back(H[t].W[k]);VI ix(nk,-1);for(int j=0;j<(int)W[t].size();j++)if(W[t][j].c!='P')ix[W[t][j].id]=j;idx.push_back(ix);}
    for(int t=0;t<T;t++)qt.push_back((H[t].In[H[t].cyc[s0]]-H[t+1].In[H[t+1].cyc[s0]])/2);
    for(int t=0;t<T;t++){                                          // Lemma 3.1(c),(d)
      auto&w=W[t];int n=w.size();
      auto alive=[&](int k){return w[k%n].c!='P'&&idx[t+1][w[k%n].id]>=0;};
      int k0=0;while(!alive(k0))k0++;
      for(int k=k0;k<k0+n;){
        int k2=k+1;while(!alive(k2))k2++;
        int ng=0,np=0;set<int>vals;for(int j=k+1;j<k2;j++){ng+=w[j%n].c!='P';np+=w[j%n].c=='P';vals.insert(w[j%n].f);}
        auto&u=W[t+1];int m=u.size(),j=idx[t+1][w[k%n].id];bool P1=u[(j+1)%m].c=='P';chk(u[(j+1+P1)%m].id==w[k2%n].id,"order",t);
        if(P1){for(int j2=k+1;j2<k2;j2++)if(w[j2%n].c=='P')chk(w[j2%n].f==u[(j+1)%m].f,"3.1(c) value of P",t);chk(np>0,"P created",t);st["mergers of P"]+=np>1;}
        if(ng){chk(vals.size()==1,"3.1(c)",t);chk(ng%2==0,"pairs",t);int phi=*vals.begin();
          int inner=0;for(int j2=k+1;j2+1<k2;j2++)inner+=w[j2%n].c=='F'&&w[(j2+1)%n].c=='F';st["nested pairs"]+=inner;chk(ng-2*np<=4,"nesting",t);
          if(w[k%n].c=='F')chk(u[j].f==phi,"3.1(d) edge",t);if(w[k2%n].c=='B')chk(u[idx[t+1][w[k2%n].id]].f==phi,"3.1(d) edge",t);}
        if(w[k%n].c=='F'){El&y=w[(k+1)%n];int f1=u[j].f;chk(y.c!='P',"word",t);chk(f1==w[k%n].f||f1==y.f,"3.1(d)",t);if(y.f!=w[k%n].f&&f1==w[k%n].f)chk(w[k%n].loss==1,"3.1(d) loss",t);}
        if(w[k2%n].c=='B'){El&y=w[(k2-1+n)%n];int f0=w[k2%n].f,f1=u[idx[t+1][w[k2%n].id]].f;chk(y.c!='P',"word",t);chk(f1==f0||f1==y.f,"3.1(d)",t);if(y.f!=f0&&f1==f0)chk(y.loss==1,"3.1(d) loss",t);}
        k=k2;
      }
    }
    // Lemma 3.2: Z[t] = kinks from which a path of zeros starts; to[t][i] = next kink
    vector<VI>Z(T+1,VI(nk,0)),to(T+1,VI(nk,-1));
    for(int t=T;t>=0;t--){auto&w=W[t];int n=w.size();for(int k=0;k<n;k++)if(w[k].c!='P'){int i=w[k].id;if(w[k].f){chk(t<T,"final values",t);continue;}
      if(t==T){Z[t][i]=1;continue;}
      if(idx[t+1][i]>=0){to[t][i]=i;Z[t][i]=Z[t+1][i];continue;}
      for(int d=1;d>=-1;d-=2){int k2=k;do k2=(k2+d+n)%n;while(w[k2].c=='P'||idx[t+1][w[k2].id]<0);if(Z[t+1][w[k2].id]){Z[t][i]=1;to[t][i]=w[k2].id;break;}}}}
    vector<int>starts;for(auto&e:W[0])if(e.c!='P'&&Z[0][e.id])starts.push_back(e.id);
    chk(!starts.empty(),"3.2");if(starts.empty())continue;
    auto&w0=W[0];int n0=w0.size(),f1=0,q0=0,E=0;bool rv=false;
    for(auto&e:w0){f1+=e.c=='F'&&e.f;q0+=e.c!='P'&&e.f;rv|=e.c=='P'&&e.f;}
    VI quota(n0,0);                                                // min(b,w) of the reversed P's
    if(rv)for(int k=0;k<n0;k++)if(w0[k].c=='P'){
      int bb=0,cc=0;for(int j=1;w0[(k-j+n0)%n0].c=='B';j++)bb+=w0[(k-j+n0)%n0].f;
      if(!w0[k].f){E+=bb;continue;}
      while(w0[(k+1+cc)%n0].c=='F'&&!w0[(k+1+cc)%n0].f)cc++;
      bool I=w0[(k+1+cc)%n0].c=='F';int ww=I?min(2*cc,cc+4):cc+1;E+=max(0,bb-ww);quota[k]=min(bb,ww);
      int B=w0[(k-1+n0)%n0].id,F=w0[(k+1)%n0].id,laps=0;
      {bool z1=true,z2=true,died=false;for(int t=0;t<=T&&idx[t][F]>=0&&idx[t][B]>=0;t++){auto&w=W[t];int n=w.size(),j=idx[t][F];if(w[j].f){z1&=2*t>=ww;z2&=t>=cc;break;}while(w[j].c=='F'&&!w[j].f)j=(j+1)%n;died|=w[j].c!='F';}
       chk(z1,"4.2 waiting");if(I){st["reversed P, zeros end at F"]++;st["reversed P, zeros end at F, later reach [v,v]"]+=died;st["reversed P, zeros end at F, 5 or more zeros"]+=cc>4;control("(not proved) 4.2 waiting with 2c",z2);}}           // Lemma 4.2, only until B or F vanishes
      for(int t=0;t<=T;t++){if(idx[t][B]<0||idx[t][F]<0)break;laps+=W[t][idx[t][F]].f==0;}
      chk(2*laps>=quota[k],"4.2");st["reversed P in lap 0"]++;control("4.2 with b instead of min(b,w)",2*laps>=bb);
    }
    st["cycles with a reversed P"]+=rv;rev|=rv;
    int sumq=0;for(int x:qt)sumq+=x;chk(sumq<=La-L0,"sum of q_t");
    for(auto&e0:w0)if(e0.c!='P'&&surv[e0.id]){
      int x=e0.id;chk(2*U[x]<=La-L0+f1+E,"Theorem 4");if(!rv)chk(2*U[x]<=La-L0+f1,"Theorem 2");else control("(not proved) Theorem 2 with a reversed P",2*U[x]<=La-L0+f1);
      if(U[x])control("Theorem 4 with 2 less, U>0",2*U[x]+2<=La-L0+f1+E);
      if(!U[x])continue;
      int zt=starts[0];st["ledgers"]++;
      VI side(nk,0);{int k=idx[0][zt],pas=-1;for(int j=1;j<n0;j++){El&e=w0[(k+j)%n0];if(e.c=='P')continue;if(e.id==x)pas=1;side[e.id]=pas;}}   // -1 left, +1 right of x
      vector<int>P1(T+1),P2(T+1),P3(T+1),nt(T+1);int left4=0;
      for(int t=0;t<=T;t++){
        auto&w=W[t];int n=w.size(),k=idx[t][zt],pas=-1;if(zt==x&&n>1){pas=0;for(auto&e:w)if(e.c!='P'&&e.id!=x){if(!pas)pas=side[e.id];chk(pas==side[e.id],"one side empty",t);}}
        chk(!w[k].f,"path value",t);
        for(int j=1;j<=n;j++){El&e=w[(k+j)%n];El&pr=w[(k+j-1)%n];
          bool ends=pr.f&&!e.f&&(pr.c=='P'||e.c=='P');if(pas<0&&ends)nt[t]++;   // a run left of x that ends at a P
          if(j==n)break;
          if(e.c=='P'){if(!t&&pas<0)left4+=quota[(k+j)%n];continue;}
          if(e.id==x)pas=1;else if(e.id!=zt)chk(side[e.id]==pas,"sides",t);
          if(e.f){int F=e.c=='F';P1[t]+=pas>0?(F?1:-1):(F?-1:0);P2[t]+=pas>0?(F?1:-1):(F?-1:1);P3[t]+=pas>0?(F?1:-1):0;}}
        if(t<T)zt=to[t][zt];
      }
      int sn=0;
      for(int t=0;t<T;t++){int fx=W[t][idx[t][x]].f;sn+=nt[t];
        if(!rv)chk(qt[t]+P1[t]-P1[t+1]>=2*fx,"(1)",t);
        chk(qt[t]+P2[t]-P2[t+1]>=2*fx+2*nt[t],"(2)",t);
        control("(1) with weight 0 on the left",qt[t]+P3[t]-P3[t+1]>=2*fx);}
      chk(P1[T]==0&&P2[T]==0,"end of the ledger");chk(2*sn>=left4,"4.2 sum");
      chk(P2[0]<=q0,"potential");
    }
    F1E=max(F1E,f1+E);F1max=max(F1max,f1);Q0=max(Q0,q0);
  }
  int um=0,ul=1<<30,vm=-(1<<30),vl=1<<30;for(int i=0;i<nk;i++)if(surv[i]){um=max(um,U[i]);ul=min(ul,U[i]);vm=max(vm,V[i]);vl=min(vl,V[i]);}
  int De=vm-vl;chk(De==2*(um-ul),"Delta");chk(De<=La-L0+Q0,"Corollary 5");
  chk((ov0==0)==(r>=nk&&r<=h-nk),"no overlap iff delta<=r<=h-delta");
  if(!ov0)chk(De<=La,"Theorem 1");if(sg>0&&!rev)chk(De<=La,"Corollary 3");
  if(F1E<=L0)chk(De<=La,"Corollary 6(i)");if(2*F1E<=2*L0+kap+2)chk(2*De<=2*La+kap+2,"Corollary 6(ii)");
  control("(not proved) Delta<=Lambda",De<=La);
  st["no overlap in lap 0"]+=!ov0;st["Delta>0"]+=De>0;
  if(De>0&&!K){st["Delta>0, not (K)"]++;const char*g=!ov0?"Delta>0, not (K): Theorem 1":sg>0&&!rev?"Delta>0, not (K): Corollary 3, not Theorem 1":F1E<=L0?"Delta>0, not (K): only Corollary 6(i)":2*F1E<=2*L0+kap+2?"Delta>0, not (K): only Corollary 6(ii)":"Delta>0, not (K): not covered";st[g]++;}
  if(De>0&&ov0){st["Delta>0, overlap"]++;if(F1E>L0){st["Delta>0, overlap, F1+E>L0"]++;st[sg>0?"Delta>0, overlap, F1+E>L0, final +":"Delta>0, overlap, F1+E>L0, final -"]++;st["Delta>0, overlap, F1+E>L0+kappa/2+1"]+=2*F1E>2*L0+kap+2;
    if(st["Delta>0, overlap, F1+E>L0"]<=3)printf("example F1+E>L0: (%d,%d,%d) sigma %+d L0 %d F1+E %d kappa %d Delta %d Lambda %d\n",a,b,r,sg,L0,F1E,kap,De,La);}}
}
int main(int c,char**v){
  if(c<3)return 2;int H0=atoi(v[1]),H1=atoi(v[2]);printf("a+b = %d..%d\n",H0,H1);
  for(int hh=H0;hh<=H1;hh++)for(int a=1;2*a<hh;a++)if(gcd(a,hh)==1)for(int r=0;r<hh;r++)state(a,hh-a,r);
  for(auto&x:st)printf("  %-52s %lld\n",x.first.c_str(),x.second);
  bool f=!bad.empty();
  for(auto&x:ctl){bool np=x.first[0]=='(' && x.first[1]=='n';printf("  %s: %-44s fails %lld times\n",np?"observation":"control",x.first.c_str(),x.second);if(!np&&!x.second&&H1>=80){f=true;printf("control without effect\n");}if(np&&x.second)printf("OBSERVATION FAILS\n");}
  for(auto&x:bad)printf("  FAILED %-45s %lld\n",x.first.c_str(),x.second);
  puts(f?"RESULT FAIL":"RESULT ok");return f;
}
