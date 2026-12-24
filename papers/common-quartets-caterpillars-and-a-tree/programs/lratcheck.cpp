// Independent checker for LRAT proofs in text form (reverse unit propagation with hints only; RAT steps are refused).
// usage: lratcheck FILE.cnf PROOF   -- PROOF may be a named pipe.  Reads the clauses from the CNF itself (ids 1,2,... in file order).
// Prints VERIFIED only if the empty clause was derived and every added clause up to then passed the check.
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std; typedef long long ll;
static vector<int*> C(1,nullptr); static vector<ll> val; static ll stamp=0; // val[2v+s]==stamp : literal is true
static inline size_t ix(int l){ return l>0?2*(size_t)l:2*(size_t)(-l)+1; }
static void fail(const char*m,ll id){ printf("NOT VERIFIED: %s at step %lld\n",m,id); exit(1); }
static int* mk(const vector<int>&v){ int*p=(int*)malloc((v.size()+1)*sizeof(int)); for(size_t i=0;i<v.size();i++)p[i]=v[i]; p[v.size()]=0; return p; }
static FILE*f; static char buf[1<<20]; static size_t bp=0,be=0; static int gc(){ if(bp==be){be=fread(buf,1,sizeof buf,f);bp=0;if(!be)return -1;} return (unsigned char)buf[bp++]; }
static bool num(ll&x,bool&isd){ isd=false; int c=gc(); while(c==' '||c=='\n'||c=='\r')c=gc(); if(c<0)return false; if(c=='d'){isd=true;return true;} bool n=false; if(c=='-'){n=true;c=gc();} if(c<'0'||c>'9')fail("syntax",-1); x=0; while(c>='0'&&c<='9'){x=x*10+c-'0';c=gc();} if(n)x=-x; return true; }
int main(int a,char**v){ FILE*g=fopen(v[1],"r"); if(!g)return 2; int n;long m; if(fscanf(g,"p cnf %d %ld",&n,&m)!=2)return 2; val.assign(2*(size_t)n+2,0);
  vector<int>cl; int l; while(fscanf(g,"%d",&l)==1){ if(l){ if(abs(l)>n)return 2; cl.push_back(l);} else {C.push_back(mk(cl));cl.clear();} } if((long)C.size()-1!=m||!cl.empty()){puts("bad CNF");return 2;}
  f=fopen(v[2],"r"); if(!f)return 2; ll id,x,adds=0,dels=0,hints=0; bool d; vector<ll> H;
  while(num(id,d)){ if(d)fail("syntax",-1); if(!num(x,d))fail("end of file",id);
    if(d){ for(;;){ if(!num(x,d)||d)fail("syntax",id); if(!x)break; if(x<0||x>=(ll)C.size()||!C[x])fail("deleting a missing clause",x); free(C[x]);C[x]=nullptr;dels++; } continue; }
    cl.clear(); while(x){ if(x>n||x<-n)fail("unknown variable",id); cl.push_back((int)x); if(!num(x,d)||d)fail("syntax",id); }
    H.clear(); for(;;){ if(!num(x,d)||d)fail("syntax",id); if(!x)break; if(x<0)fail("RAT step",id); H.push_back(x); }
    stamp++; bool ok=false; for(int q:cl){ if(val[ix(q)]==stamp)ok=true; val[ix(-q)]=stamp; } // ok here: tautology
    for(ll h:H){ if(ok)break; hints++; if(h>=(ll)C.size()||!C[h])fail("missing hint",id); int u=0,cnt=0; for(int*p=C[h];*p;p++){ if(val[ix(-*p)]==stamp)continue; if(*p!=u||!cnt){u=*p;cnt++;} }
      if(cnt==0)ok=true; else if(cnt==1)val[ix(u)]=stamp; else fail("hint is not unit",id); }
    if(!ok)fail("no conflict",id);
    adds++; if(cl.empty()){ printf("VERIFIED clauses %ld added %lld deleted %lld hints %lld\n",m,adds,dels,hints); fflush(stdout); while(gc()>=0); return 0; }
    if(id<(ll)C.size()&&id>0&&C[id])fail("id in use",id); if(id<=0)fail("bad id",id); if(id>=(ll)C.size())C.resize(id+id/2+1,nullptr); C[id]=mk(cl); }
  puts("NOT VERIFIED: no empty clause"); return 1; }
