// decide: is there X in [0,n), |X|=K, no x+y-2z=d (d=2h)?  given proved bounds f[m] (file: lines "m f ...").  If f[n-1]<K, X contains 0 and n-1.
// bounds: |X in [m,n)|<=f[n-m]; and |X in [i,m)|<= greedy choice of free cells per class mod h with no differences h,2h (exact maximum for these constraints)
// usage: first h n K table threads depth   exit 0: no such set, 1: found, 3: input
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <algorithm>
#include <vector>
#include <thread>
#include <atomic>
#include <mutex>
#include <chrono>
typedef uint64_t u;const int W=8;struct B{u w[W];};
static inline bool tst(const B&b,int i){return b.w[i>>6]>>(i&63)&1;}
static inline void st(B&b,int i){b.w[i>>6]|=1ull<<(i&63);}
int h,d,n,K,f[600];u hm;
static inline u get(const B&b,int i){int q=i>>6,r=i&63;u v=b.w[q]>>r;if(r&&q+1<W)v|=b.w[q+1]<<(64-r);return v&hm;}
struct Node{int i,sz;B fo;int a[200];};
struct S{u nodes=0,cut=0;int a[200];int depth=-1;std::vector<Node>*out=0;bool found=false;
 bool go(int i,int sz,const B&fo){nodes++;
  for(;;i++){if(sz>=K){found=true;return true;}if(i>=n||sz+f[n-i]<K)return false;if(tst(fo,i))continue;
   {int s=sz;u c1=0,c2=0;for(int t=i;t<n;t+=h){u c=~get(fo,t)&hm;if(n-t<h)c&=(1ull<<(n-t))-1;c&=~c1&~c2;s+=__builtin_popcountll(c);c2=c1;c1=c;int r=n-t-h;if(s+(r>0?f[r]:0)<K){cut++;return false;}}}
   B F=fo;bool ok=true;auto set=[&](int t){if(t>i&&t<n)st(F,t);};set(i+h);set(i+d);
   for(int j=0;j<sz;j++){int w=a[j];int t=w+i-d;if(!(t&1))set(t/2);set(d+2*w-i);set(d+2*i-w);}
   if(!tst(F,n-1)||i==n-1){a[sz]=i;
    if(out&&sz+1==depth){Node N;N.i=i+1;N.sz=sz+1;N.fo=F;memcpy(N.a,a,sizeof a);out->push_back(N);}
    else if(go(i+1,sz+1,F))return true;}
   if(i==0)return false;}}
};
int main(int c,char**v){if(c!=7||atoi(v[5])<1||atoi(v[1])<1||atoi(v[1])>63||atoi(v[2])<1){puts("usage");return 3;}h=atoi(v[1]);d=2*h;n=atoi(v[2]);K=atoi(v[3]);int th=atoi(v[5]),dep=atoi(v[6]);hm=(1ull<<h)-1;f[0]=0;for(int i=1;i<600;i++)f[i]=-1;
 FILE*o=fopen(v[4],"r");if(!o){puts("no table");return 3;}char L[200];int m,x;while(fgets(L,200,o))if(sscanf(L,"%d %d",&m,&x)==2&&m<600)f[m]=x;fclose(o);
 for(int i=1;i<n;i++)if(f[i]<0){printf("table misses %d\n",i);return 3;}if(n>=500||K>199||f[n-1]>=K){puts("range");return 3;}f[n]=K;
 auto T=std::chrono::steady_clock::now();std::vector<Node>q;S r;r.depth=dep;r.out=&q;B z;memset(&z,0,sizeof z);bool F=r.go(0,0,z);u N=r.nodes,cut=r.cut;std::atomic<size_t>nx(0);std::mutex mu;std::vector<std::thread>t;
 for(int j=0;j<th;j++)t.emplace_back([&]{S s;for(;;){size_t i=nx++;if(i>=q.size()||s.found)break;memcpy(s.a,q[i].a,sizeof s.a);if(s.go(q[i].i,q[i].sz,q[i].fo)){std::lock_guard<std::mutex>g(mu);F=true;printf("SET");for(int j=0;j<K;j++)printf(" %d",s.a[j]);puts("");}}std::lock_guard<std::mutex>g(mu);N+=s.nodes;cut+=s.cut;});for(auto&y:t)y.join();
 printf("h %d n %d K %d: %s  parts %zu nodes %llu cut %llu sec %.1f\n",h,n,K,F?"FOUND":"none",q.size(),(unsigned long long)N,(unsigned long long)cut,std::chrono::duration<double>(std::chrono::steady_clock::now()-T).count());return F;}
