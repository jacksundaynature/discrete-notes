// Second check of the lower bounds f(4,4) >= 7, f(5,5) >= 8 and f(q,q) >= q+4 for q=6,...,10. No isomorphism test, no shared code with families.cpp.
// For given M, N, r: is there a list of M partitions of {0..N-1}, each with excess exactly r, without a partial transversal of excess >= r ?
// The first partition is fixed up to a permutation of the points; the others are searched completely, as a list with repetition.
#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <thread>
#include <vector>
using namespace std;
struct Q{int n; unsigned c[4];};
int N,r,M; vector<Q> all; vector<Q> firsts;
inline int pc(unsigned x){return __builtin_popcount(x);}
// all partitions: recursively put the smallest unused point into a class (possibly a singleton)
void gen(unsigned used,int ex,Q q){ if(ex==0){all.push_back(q);return;} int p=0; while(p<N&&(used>>p&1))p++; if(p==N)return;
  gen(used|1u<<p,ex,q); unsigned fr=((1u<<N)-1)&~used&~(1u<<p); for(unsigned s=fr;s;s=(s-1)&fr)if(pc(s)<=ex){Q t=q;t.c[t.n++]=s|1u<<p;gen(used|s|1u<<p,ex-pc(s),t);} }
bool one(const Q&a){for(int i=0;i<a.n;i++)if(pc(a.c[i])-1>=r)return false;return true;}
bool two(const Q&a,const Q&b){for(int i=0;i<a.n;i++)for(int j=0;j<b.n;j++)if(pc(a.c[i]|b.c[j])-2>=r)return false;return true;}
bool three(const Q&a,const Q&b,const Q&d){for(int i=0;i<a.n;i++)for(int j=0;j<b.n;j++){unsigned u=a.c[i]|b.c[j];for(int k=0;k<d.n;k++)if(pc(u|d.c[k])-3>=r)return false;}return true;}
// r<=3, and a smallest J with excess >= r has at most r elements (Lemma 5 (b)), so one, two, three are all conditions
int best(vector<const Q*>&F,const vector<const Q*>&cand){ int b=F.size(); if(b>=M)return b; for(size_t z=0;z<cand.size();z++){ vector<const Q*> nc; for(size_t y=z;y<cand.size();y++){ if(!two(*cand[z],*cand[y]))continue; bool ok=true; for(auto p:F)if(!three(*p,*cand[z],*cand[y])){ok=false;break;} if(ok)nc.push_back(cand[y]); }
    F.push_back(cand[z]); int t=best(F,nc); F.pop_back(); if(t>b)b=t; if(b>=M)return b; } return b; }
int main(int a,char**v){ r=atoi(v[1]); for(int i=2;i+1<a;i+=2){ M=atoi(v[i]); N=atoi(v[i+1]); all.clear(); firsts.clear(); gen(0,r,Q{0,{0,0,0,0}}); vector<Q> A; for(auto&q:all)if(one(q))A.push_back(q);
    // representatives for the first partition: the first one found for every list of class sizes
    vector<vector<int>> seen; for(auto&q:A){vector<int> s(N+1,0); for(int j=0;j<q.n;j++)s[pc(q.c[j])]++; bool nw=true; for(auto&t:seen)if(t==s)nw=false; if(nw)seen.push_back(s),firsts.push_back(q);}
    atomic<int> mx{1}; for(auto&f:firsts){ vector<const Q*> cand; for(auto&q:A)if(two(f,q))cand.push_back(&q); atomic<size_t> nx{0};
      auto w=[&]{ while(mx<M){ size_t z=nx++; if(z>=cand.size())return; vector<const Q*> F{&f,cand[z]},nc; for(size_t y=z;y<cand.size();y++)if(two(*cand[z],*cand[y])&&three(f,*cand[z],*cand[y]))nc.push_back(cand[y]); int t=best(F,nc); int o=mx; while(t>o&&!mx.compare_exchange_weak(o,t)); } };
      vector<thread> T; for(int j=0;j<4;j++)T.emplace_back(w); for(auto&t:T)t.join(); }
    printf("r=%d, %d points, %zu partitions, %zu first partitions: %s %d partitions\n",r,N,A.size(),firsts.size(),mx>=M?"there is a family of":"there is no family of",M); fflush(stdout); } return 0; }
