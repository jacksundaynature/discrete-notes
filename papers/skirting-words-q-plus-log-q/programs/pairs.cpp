// Second check for larger excess: is there a list of M partitions of {0..N-1}, each with excess exactly r, without a partial transversal
// of excess >= r ? Usage: pairs r M N. No isomorphism test for families and no code shared with families.cpp.
// A pair of partitions is determined up to a permutation of the points by the matrix of the sizes |C n C'| (rows, columns in any order).
// The types of pairs are treated one after another: for each type one representative is taken as the first two partitions, and all
// other partitions are searched completely; afterwards this type of pair is forbidden. Types with few candidates come first.
#include <algorithm>
#include <array>
#include <atomic>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <thread>
#include <vector>
using namespace std; typedef uint32_t Set; typedef uint64_t u64;
struct Part{int n; Set c[4];}; int N,r,M; vector<Part> A; map<u64,int> typeId; vector<char> forbidden;
int pc(Set x){return __builtin_popcount(x);}
void gen(Set used,int ex,Part q){ if(!ex){A.push_back(q);return;} int p=0; while(p<N&&(used>>p&1))p++; if(p==N)return; gen(used|1u<<p,ex,q);
  Set fr=((1u<<N)-1)&~used&~(1u<<p); vector<Set> sub={0}; for(size_t i=0;i<sub.size();i++){Set a=sub[i]; if(pc(a)<ex)for(Set e=fr&(a?~((2u<<(31-__builtin_clz(a)))-1):~0u);e;e&=e-1)sub.push_back(a|(e&-e));}
  for(Set s:sub)if(s&&pc(s)<r){Part t=q;t.c[t.n++]=s|1u<<p;gen(used|s|1u<<p,ex-pc(s),t);} }
// smallest matrix code over all orders of the rows and columns (at most 4 x 4), symmetric in the two partitions
u64 code1(const Part&a,const Part&b){ int R[4]={0,1,2,3}; u64 best=~0ULL; do{ bool skip=false; for(int i=0;i+1<a.n;i++)if(pc(a.c[R[i]])<pc(a.c[R[i+1]]))skip=true; for(int i=a.n;i<4;i++)if(R[i]!=i)skip=true; if(skip)continue;
    array<unsigned,4> col{0,0,0,0}; for(int j=0;j<b.n;j++){unsigned v=pc(b.c[j]); for(int i=0;i<a.n;i++)v=v*8+pc(a.c[R[i]]&b.c[j]); for(int i=a.n;i<4;i++)v=v*8; col[j]=v;} sort(col.begin(),col.end()); u64 h=0; for(unsigned v:col)h=h*32768+v; h=h*4+(a.n==4?0:a.n==3?1:pc(a.c[R[0]])==4?2:3); best=min(best,h); /* class sizes of b, intersections, kind of a */}while(next_permutation(R,R+4)); return best; }
u64 code(const Part&a,const Part&b){return min(code1(a,b),code1(b,a));}
// unions of j classes of j different partitions, j=0..r-1
typedef vector<vector<Set>> Uni;
Uni add(const Uni&L,const Part&p){Uni K=L; for(int j=0;j+1<r;j++){for(Set u:L[j])for(int i=0;i<p.n;i++)K[j+1].push_back(u|p.c[i]); auto&T=K[j+1]; sort(T.begin(),T.end()); T.erase(unique(T.begin(),T.end()),T.end());} return K;}
bool fits(const Uni&L,const Part&p){for(int j=r-1;j>=0;j--)for(Set u:L[j])for(int i=0;i<p.n;i++)if(pc(u|p.c[i])-(j+1)>=r)return false;return true;}
bool pairOK(const Part&a,const Part&b){auto it=typeId.find(code(a,b)); return it!=typeId.end()&&!forbidden[it->second];}
// largest number of further partitions (stops at need). The list cand is used in its order, with repetition.
int rest(const Uni&L,const vector<const Part*>&cand,int need){ if(need<=0)return 0; int b=0; for(size_t z=0;z<cand.size();z++){ if(3*(int)(cand.size()-z)<=b)break; // the same partition occurs at most r-1=3 times
    Uni K=add(L,*cand[z]); vector<const Part*> nc; for(size_t y=z;y<cand.size();y++)if(fits(K,*cand[y])&&pairOK(*cand[z],*cand[y]))nc.push_back(cand[y]); int t=1+rest(K,nc,need-1); if(t>b)b=t; if(b>=need)return b; } return b; }
template<class F> void par(size_t n,F f){atomic<size_t> nx{0}; vector<thread> T; for(int i=0;i<4;i++)T.emplace_back([&]{while(1){size_t z=nx++; if(z>=n)return; f(z);}}); for(auto&t:T)t.join();}
int main(int,char**v){ r=atoi(v[1]);M=atoi(v[2]);N=atoi(v[3]); if(r>4)return 1; gen(0,r,Part{0,{0,0,0,0}});
  Uni E(r); E[0]={0}; vector<Part> firsts; vector<vector<int>> seen; for(auto&q:A){vector<int> s; for(int j=0;j<q.n;j++)s.push_back(pc(q.c[j])); sort(s.begin(),s.end()); if(find(seen.begin(),seen.end(),s)==seen.end()){seen.push_back(s);firsts.push_back(q);}}
  struct T{Part a,b; size_t cnt; int id;}; vector<T> ty; for(auto&f:firsts){Uni L=add(E,f); vector<u64> cd(A.size()); par(A.size(),[&](size_t z){cd[z]=fits(L,A[z])?code(f,A[z]):~0ULL;}); for(size_t z=0;z<A.size();z++)if(cd[z]!=~0ULL&&!typeId.count(cd[z])){int id=typeId.size(); typeId[cd[z]]=id; ty.push_back({f,A[z],0,id});}}
  forbidden.assign(ty.size(),0);
  par(ty.size(),[&](size_t i){Uni L=add(add(E,ty[i].a),ty[i].b); for(auto&q:A)if(fits(L,q))ty[i].cnt++;});
  sort(ty.begin(),ty.end(),[](const T&x,const T&y){return x.cnt!=y.cnt?x.cnt<y.cnt:x.id<y.id;});
  printf("r=%d, %d points: %zu partitions, %zu types of pairs\n",r,N,A.size(),ty.size()); fflush(stdout); int best=2; size_t done=0;
  for(auto&t:ty){ Uni L=add(add(E,t.a),t.b); vector<char> ok(A.size()); par((A.size()+4095)/4096,[&](size_t k){for(size_t z=k*4096;z<min(A.size(),(k+1)*4096);z++)ok[z]=fits(L,A[z])&&pairOK(t.a,A[z])&&pairOK(t.b,A[z]);}); vector<const Part*> cand; for(size_t z=0;z<A.size();z++)if(ok[z])cand.push_back(&A[z]);
    atomic<int> b{0}; par(cand.size(),[&](size_t z){ if(b>=M-2)return; Uni K=add(L,*cand[z]); vector<const Part*> nc; for(size_t y=z;y<cand.size();y++)if(fits(K,*cand[y])&&pairOK(*cand[z],*cand[y]))nc.push_back(cand[y]); int u=1+rest(K,nc,M-3); int o=b; while(u>o&&!b.compare_exchange_weak(o,u)); });
    best=max(best,2+b.load()); forbidden[t.id]=1; if(++done%20==0)fprintf(stderr,"%zu/%zu cand %zu of %zu best %d\n",done,ty.size(),cand.size(),t.cnt,best); if(best>=M)break; }
  printf("largest family (search stopped at %d): %d partitions\n",M,best); }
