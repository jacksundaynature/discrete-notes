// Exact u(n), bounded memory.
// T'_h = vertices of height >= h of an n-universal binary tree T; T'_h is obtained from T'_{h+1} by adding the N_h vertices of
// height h; T'_h must contain S'_h for every n-leaf S, and for h=1 this is sufficient. leaves(T) = 1 + sum_{h>=1} N_h, N_h >= u(n/(h+1)).
// Candidates are first tested on a small, growing core of targets; survivors are tested on all targets.
// The added positions are chosen by branch and bound (function bb).
// This is exact_univ.cpp with two additions: with CUT=1 the last stage (h=1) only decides existence, by a search over cuts (function
// cutsearch), so the number of trees printed is then only a number of trees found; with LIST=N up to N trees are printed.
// environment: MINSLACK, MAXSLACK (range of the number sigma of extra vertices), SAMPLE=R (require only a sample of about R n-leaf trees; only
// negative answers are conclusive), CUT=1, LIST=N, V=1 (progress).
// usage: exact_univ2 n memGB u(1) u(2) ... ; exit code 3 = memory limit reached (no conclusion).
#include <cstdio>
#include <cstdlib>
#include <string>
#include <random>
#include <vector>
#include <map>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <cstdint>
#include <sys/resource.h>
using namespace std;typedef uint64_t u64;
struct Pool{vector<int>a,b;unordered_map<u64,int>m;void clear(){a.assign(1,-1);b.assign(1,-1);unordered_map<u64,int>().swap(m);}Pool(){clear();}
 int mk(int x,int y){if(y>=0&&x>y)swap(x,y);u64 k=((u64)(x+1)<<32)|(uint32_t)(y+1);auto it=m.find(k);if(it!=m.end())return it->second;int i=a.size();a.push_back(x);b.push_back(y);m[k]=i;return i;}};
Pool S,T;int n;double memGB;vector<vector<int>> lv;vector<int> hS;
void mem(){static int c=0;if(++c&1023)return;rusage r;getrusage(RUSAGE_SELF,&r);if(r.ru_maxrss>memGB*1e9){printf("memory limit reached, no conclusion\n");exit(3);}}
int prune(int s,int h,unordered_map<int,int>&mm){if(hS[s]<h)return -1;auto it=mm.find(s);if(it!=mm.end())return it->second;int r;if(hS[s]==h)r=0;else{int x=prune(S.a[s],h,mm),y=prune(S.b[s],h,mm);if(x<0)swap(x,y);r=S.mk(x,y);}mm[s]=r;return r;}
struct Types{ // growing list of types closed under children, with lazily extended bit vectors for the trees in T
 vector<int>ta,tb,tg;unordered_map<int,int> loc;vector<vector<u64>> bits;vector<int> done;
 void init(){ta={-1};tb={-1};tg.clear();loc.clear();loc[0]=0;reset();}
 void reset(){vector<vector<u64>>().swap(bits);vector<int>().swap(done);}
 int add(int s){auto it=loc.find(s);if(it!=loc.end())return it->second;int x=add(S.a[s]),y=S.b[s]<0?-1:add(S.b[s]);int i=ta.size();ta.push_back(x);tb.push_back(y);loc[s]=i;return i;}
 void target(int s){tg.push_back(add(s));}
 static bool H(const vector<u64>&d,int j){return d[j>>6]>>(j&63)&1;}
 void get(int t){if((int)done.size()<(int)T.a.size()){done.resize(T.a.size()*3/2+100,0);bits.resize(done.size());}
  int K=ta.size();if(done[t]==K)return;int x=T.a[t],y=T.b[t];if(x>=0)get(x);if(y>=0)get(y);auto&r=bits[t];r.resize((K+63)/64,0);
  for(int i=done[t];i<K;i++){bool ok=i==0;if(!ok&&x>=0){const auto&X=bits[x];int p=ta[i],q=tb[i];ok=H(X,i);
    if(y<0){if(!ok&&q<0)ok=H(X,p);}else if(!ok){const auto&Y=bits[y];ok=H(Y,i)||(q<0?(H(X,p)||H(Y,p)):((H(X,p)&&H(Y,q))||(H(X,q)&&H(Y,p))));}}
   if(ok)r[i>>6]|=1ull<<(i&63);}
  done[t]=K;}
 int miss(int t){get(t);for(int i=(int)tg.size()-1;i>=0;i--)if(!H(bits[t],tg[i]))return i;return -1;}};
Types core,full;long long tested=0,ft=0;int curh;vector<vector<int>> tgt,coreT;
// positions of a tree t (preorder): every leaf (one child or two children of height h) and every unary vertex (one more child of height h).
// containment is monotone in the set of positions that are used, so: a position p is forced if the tree with all allowed positions except p fails.
int npos(int t){return T.b[t]<0?(t==0?1:1+npos(T.a[t])):npos(T.a[t])+npos(T.b[t]);}
int build(int t,const vector<char>&on,int&p){if(t==0)return on[p++]?T.mk(0,0):T.mk(0,-1);
 if(T.b[t]<0){bool f=on[p++];int a=T.a[t];int x=build(a,on,p);return f?T.mk(x,0):T.mk(x,-1);}
 int a=T.a[t],b=T.b[t];int x=build(a,on,p);int y=build(b,on,p);return T.mk(x,y);}
int mkt(int t,const vector<char>&on){int p=0;return build(t,on,p);}
bool okcore(int q){tested++;mem();return core.miss(q)<0;}
bool okfull(int q){if(!okcore(q))return false;ft++;int m=full.miss(q);if(m>=0){int s=tgt[curh][m];coreT[curh].push_back(s);core.target(s);return false;}return true;}
void bb(int t,vector<char> st,int e,vector<int>&out){ // st: 0 off, 1 on, 2 undecided
 int P=st.size();vector<char> on(P);
 for(int i=0;i<P;i++)on[i]=st[i]!=0;
 int cnt=0,und=0;for(int i=0;i<P;i++){cnt+=st[i]==1;und+=st[i]==2;}if(cnt>e||cnt+und<e)return;
 if(!okcore(mkt(t,on)))return;
 for(int i=0;i<P;i++)if(st[i]==2){on[i]=0;bool g=okcore(mkt(t,on));on[i]=1;if(!g){st[i]=1;und--;if(++cnt>e)return;}}
 if(cnt==e||und==0){if(cnt!=e)return;for(int i=0;i<P;i++)on[i]=st[i]==1;int q=mkt(t,on);if(okfull(q))out.push_back(q);return;}
 int p=0;while(st[p]!=2)p++;st[p]=0;bb(t,st,e,out);st[p]=1;bb(t,st,e,out);}
// Last stage (h=1), existence only: is there a set of at most e positions such that all targets are contained?
// For a target that is not contained, a "cut" is a set C of undecided positions such that the target stays uncontained if all other undecided
// positions are used; so at least one position of C is used. Disjoint cuts give a lower bound; branching runs over one cut.
unordered_map<u64,int> cp;vector<int> cbud; // canonical states
int cid(u64 a,u64 b,int l){if(a>b)swap(a,b);u64 k=((a*0x1000003ull+b)<<2)|l;auto it=cp.find(k);if(it!=cp.end())return it->second;int i=cbud.size();cbud.push_back(-1);cp[k]=i;return i;}
int cstate(int t,const vector<char>&st,int&p){if(t==0)return 1+cid(0,0,st[p++]);if(T.b[t]<0){int l=st[p++];return 1+cid(cstate(T.a[t],st,p),0,l);}int x=cstate(T.a[t],st,p);int y=cstate(T.b[t],st,p);return 1+cid(x,y,3);}
bool has1(int q,int i){core.get(q);return Types::H(core.bits[q],core.tg[i]);}
long long nodes=0;string curps;int curt;int parse(const string&s,size_t&i);
// the table of trees is rebuilt when it is large; parsing the parent first gives the same numbers again
void fresh(){T.clear();core.reset();full.reset();size_t i=0;curt=parse(curps,i);}
bool cutsearch(int t,vector<char>&st,int e,vector<int>&out){nodes++;mem();if(T.a.size()>1500000)fresh();int P=st.size();
 int cnt=0;for(char c:st)cnt+=c==1;if(cnt>e)return false;
 {int p=0;int k=cstate(t,st,p)-1;if(cbud[k]>=e)return false;cbud[k]=e;}
 vector<char> on(P);for(int i=0;i<P;i++)on[i]=st[i]==1;
 while(core.miss(mkt(t,on))<0){int q=mkt(t,on);if(okfull(q)){out.push_back(q);return true;}}
 vector<int> best;int lb=0;vector<char> U=on;
 while(true){int q=mkt(t,U);core.get(q);vector<int> bc;int tried=0;
   for(int i=(int)core.tg.size()-1;i>=0&&tried<6;i--)if(!has1(q,i)){tried++;vector<char> A=U;vector<int> C;
     for(int p=0;p<P;p++)if(st[p]==2&&!A[p]){A[p]=1;tested++;if(has1(mkt(t,A),i)){A[p]=0;C.push_back(p);}}
     if(C.empty()){bool full_=true;for(int p=0;p<P;p++)if(st[p]==2&&U[p]!=1)full_=false;(void)full_;
        // the target is not contained even with all undecided positions
        return false;}
     if(bc.empty()||C.size()<bc.size())bc=C;if(bc.size()==1)break;}
   if(!tried)break;
   if(best.empty()||bc.size()<best.size())best=bc;lb++;if(cnt+lb>e)return false;for(int p:bc)U[p]=1;}
 vector<int> ch;for(int c:best){st[c]=1;bool f=cutsearch(t,st,e,out);st[c]=0;ch.push_back(c);if(f){for(int x:ch)st[x]=2;return true;}}
 for(int x:ch)st[x]=2;return false;}
int cl(int t){if(t==0)return 1;return cl(T.a[t])+(T.b[t]>=0?cl(T.b[t]):0);}
unordered_map<int,string> sm; // canonical strings: . leaf, (x) unary, (xy) binary
string str(int t){if(t==0)return ".";string x=str(T.a[t]);if(T.b[t]<0)return "("+x+")";string y=str(T.b[t]);if(y<x)swap(x,y);return "("+x+y+")";}
int parse(const string&s,size_t&i){if(s[i]=='.'){i++;return 0;}i++;int x=parse(s,i),y=-1;if(s[i]!=')')y=parse(s,i);i++;return T.mk(x,y);}
void pr(int t){if(t==0){printf("(..)");return;}printf("(");pr(T.a[t]);if(T.b[t]<0)printf(".");else pr(T.b[t]);printf(")");}
int main(int c,char**v){n=atoi(v[1]);memGB=atof(v[2]);vector<int>u={0};for(int i=3;i<c;i++)u.push_back(atoi(v[i]));
 if((int)u.size()<=n/2){printf("need u(1..%d)\n",n/2);return 2;}for(size_t i=1;i<u.size();i++)if(u[i]<=u[i-1]){printf("bad u\n");return 2;}
 lv.resize(n+1);lv[1]={0};hS={0};
 int R=getenv("SAMPLE")?atoi(getenv("SAMPLE")):0;
 if(!R){
 for(int m=2;m<=n;m++)for(int a=1;a<=m/2;a++)for(int x:lv[a])for(int y:lv[m-a]){if(2*a==m&&y<x)continue;int i=S.mk(x,y);if((int)hS.size()<=i)hS.resize(i+1);hS[i]=1+max(hS[x],hS[y]);lv[m].push_back(i);}
 }else{ // only a sample of the n-leaf trees is required: a negative answer is still a proof, a positive one is not
  mt19937_64 g(12345);auto H=[&](int i){if((int)hS.size()<=i)hS.resize(i+1);hS[i]=1+max(hS[S.a[i]],hS[S.b[i]]);return i;};
  struct G{static int go(int m,double w,mt19937_64&g,decltype(H)&H){if(m==1)return 0;uniform_real_distribution<double> U(0,1);int a;double r=U(g);
    if(r<w)a=1;else if(r<w+0.35*(1-w))a=m/2;else a=1+(int)(U(g)*(m/2));if(a>m/2)a=m/2;if(a<1)a=1;int x=go(a,w,g,H),y=go(m-a,w,g,H);return H(S.mk(x,y));}};
  unordered_set<int> se;for(int i=0;i<R;i++)se.insert(G::go(n,(i%10)*0.1,g,H));
  for(int k=2;k<=n;k++){int cat=0;for(int i=1;i<k;i++)cat=H(S.mk(0,cat));for(int j=0;j<R/20;j++){int m=n/k,t=G::go(m,(j%8)*0.1,g,H);
     struct Q{static int go(int t,int c,decltype(H)&H){if(t==0)return c;int x=go(S.a[t],c,H),y=go(S.b[t],c,H);return H(S.mk(x,y));}};
     int q=Q::go(t,cat,H);int left=n-m*k;while(left--)q=H(S.mk(0,q));se.insert(q);}}
  lv[n].assign(se.begin(),se.end());sort(lv[n].begin(),lv[n].end());}
 const int SL=getenv("MAXSLACK")?atoi(getenv("MAXSLACK")):8;int Hmax=n-1+SL;tgt.resize(Hmax+1);coreT.resize(Hmax+1);
 for(int h=1;h<=Hmax;h++){unordered_map<int,int>mm;auto&tg=tgt[h];for(int s:lv[n]){int p=prune(s,h,mm);if(p>=0)tg.push_back(p);}sort(tg.begin(),tg.end());tg.erase(unique(tg.begin(),tg.end()),tg.end());}
 vector<int> low(Hmax+2,0);for(int h=1;h<=n-1;h++)low[h]=u[n/(h+1)];
 int L=1;for(int h=1;h<=n-1;h++)L+=low[h];printf("n %d lower bound %d, required trees %zu%s\n",n,L,lv[n].size(),R?" (sample)":" (all)");bool V=getenv("V"),CUT=getenv("CUT");
 for(int sl=getenv("MINSLACK")?atoi(getenv("MINSLACK")):0;sl<=SL;sl++){tested=ft=0;map<int,unordered_set<string>> cur;
  for(int h=n-1+sl;h>=1;h--){map<int,unordered_set<string>> nx;curh=h;T.clear();core.init();full.init();for(int s:coreT[h])core.target(s);for(int s:tgt[h])full.target(s);
   if(1-low[h]<=sl)nx[1-low[h]].insert(".");
   for(auto&kv:cur){int us=kv.first;for(auto&ps:kv.second){
     if(T.a.size()>300000){T.clear();core.reset();full.reset();}
     if(full.bits.size()*(full.ta.size()/8.0)>8e8)full.reset();
     size_t pi=0;int t=parse(ps,pi);int k=cl(t),P=npos(t);bool top=false;
     for(int e=max(0,low[h]-k);us+k+e-low[h]<=sl&&e<=P;e++){if(h==1&&us+k+e-low[h]<sl)continue; // smaller totals were excluded before
       int us2=us+k+e-low[h];if(!top){if(!okfull(mkt(t,vector<char>(P,1))))break;top=true;}vector<int> o;if(h==1&&CUT){cp.clear();cbud.clear();vector<char> st(P,2);curps=ps;fresh();t=curt;cutsearch(t,st,e,o);static long long c1=0;if(V&&++c1%50==0)fprintf(stderr,"   h=1 parent %lld nodes %lld core %zu\n",c1,nodes,core.tg.size());}else bb(t,vector<char>(P,2),e,o);
       for(int q:o)nx[us2].insert(str(q));}}}
   cur.swap(nx);size_t z=0;for(auto&kv:cur)z+=kv.second.size();if(V)fprintf(stderr,"  slack %d h %d states %zu core %zu tested %lld full %lld\n",sl,h,z,core.tg.size(),tested,ft);}
  auto&sol=cur[sl];printf("leaves %d: %zu trees (tested %lld)\n",L+sl,sol.size(),tested);fflush(stdout);
  if(sol.size()){int LIST=getenv("LIST")?atoi(getenv("LIST")):20;T.clear();vector<string> w(sol.begin(),sol.end());sort(w.begin(),w.end());int i=0;for(auto&s:w){if(++i>LIST)break;size_t p=0;pr(parse(s,p));printf("\n");}return 0;}}}
