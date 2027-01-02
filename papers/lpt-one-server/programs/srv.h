// Two machines, one server, loading and unloading time s. LPT makespan and exact optimum (integer data).
#include <bits/stdc++.h>
using namespace std; typedef vector<int> V;
static inline bool ov(int a,int b,int s){return a<b+s&&b<a+s;}           // server operations [a,a+s), [b,b+s) overlap
// LPT by its definition; p nonincreasing, ties to machine 0; out: (machine, start, p)
static int lpt(const V&p,int s,vector<array<int,3>>*out=0){
  int C[2]={0,0}; V ops;
  for(int x:p){int i=C[1]<C[0],S=C[i],e=x+2*s;
    for(;;S++){bool ok=true;for(int o:ops)if(ov(S,o,s)||ov(S+e-s,o,s)){ok=false;break;} if(ok)break;}
    ops.push_back(S);ops.push_back(S+e-s);C[i]=S+e;if(out)out->push_back({i,S,x});}
  return max(C[0],C[1]);}
struct Q{int n,E,Ps,nl,Pl;};                                             // number of jobs, total length, sums of short p, number of long jobs
static Q sums(const V&p,int s){Q q{(int)p.size(),0,0,0,0};for(int x:p){q.E+=x+2*s;if(x<s)q.Ps+=x;else{q.nl++;q.Pl+=x;}}return q;}
// Optimum: is there a schedule of length T? The next job always goes to the machine that is free first (every schedule arises so),
// with every possible start; visited states (jobs left, free times, last start on the other machine) are not repeated.
struct Opt{int s,T,n;V p;unordered_set<unsigned long long> vis;vector<array<int,3>> st;
 bool rec(int mask,int E,int C1,int S2,int C2,int m1){                    // machine m1 is free from C1<=C2; the last job of the other one is [S2,C2)
  if(!mask)return true; if(E>2*T-C1-C2)return false;
  if(C2+E<=T){int t=C2;for(int i=0;i<n;i++)if(mask>>i&1){st.push_back({1-m1,t,p[i]});t+=p[i]+2*s;}return true;}
  int r=max(S2-C1,-s)+s; if(!vis.insert(((((unsigned long long)mask<<12|C1)<<12)|C2)<<12|r).second)return false;
  int last=-1;
  for(int i=0;i<n;i++)if(mask>>i&1){if(p[i]==last)continue;last=p[i];int e=p[i]+2*s;
   for(int S=C1;S+e<=T&&E<=2*T-S-C2;S++){int U=S+e-s;
     if(C2>0&&(ov(S,S2,s)||ov(S,C2-s,s)||ov(U,S2,s)||ov(U,C2-s,s)))continue;
     st.push_back({m1,S,p[i]});
     if(S+e<=C2?rec(mask&~(1<<i),E-e,S+e,S2,C2,m1):rec(mask&~(1<<i),E-e,C2,S,S+e,1-m1))return true;
     st.pop_back();}}
  return false;}
 bool feas(const V&q,int s_,int T_){p=q;s=s_;T=T_;n=p.size();vis.clear();st.clear();return T>=p[0]+2*s&&rec((1<<n)-1,sums(q,s).E,0,-10*s-10,0,0);}
 int opt(const V&q,int s_){Q w=sums(q,s_);int t=(w.E+1)/2;while(!feas(q,s_,t))t++;return t;}         // starts from E/2 only, no lemma of the paper used
};
