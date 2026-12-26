// Independent check of a certificate for a strip of h rows, bars of k cells in the directions (1,0),(0,1),(1,1).
// usage: strip_check k h mu S FILE < weights (h weights of direction 1, then h+k-1 weights of directions 2 and 3 for the first rows -(k-1)..h-1)
// FILE: n, n keys (increasing), n, n potentials. 5 bits per row, row 0 highest. Digit: r1+k*r3 for a free cell (numbers of uncovered cells just before it in directions 1, 3),
// k*k+j: covered, j<=k-2 more cells of a horizontal bar follow; k*k+k-2+j: covered, j=1..k-2 more cells of a (1,1) bar follow inside the strip.
// r3 is written 0 when no window of direction 3 that contains the cell before and this cell and starts in the run lies in the strip.
// k may be given as "k,e": in the e lowest and e highest rows r1 is always written 0, i.e. windows of direction 1 there are not required to be hit.
// Test: state 0 is in FILE; for every state s and every way to fill the column (weight c, next state t): t is in FILE and p(s)+mu <= c+p(t). Exit 0 yes, 1 fails, 3 bad input or missing state.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cerrno>
#include <cstdint>
#include <climits>
#include <vector>
#include <thread>
#include <atomic>
using namespace std;
static int k,h,edge=0;static long long mu,S,wa[16],wb[24];static vector<uint64_t>key;static vector<int32_t>pot;static vector<uint32_t>tab;static uint64_t mask;static atomic<int>err(0);
static uint64_t hs(uint64_t x){x^=x>>29;x*=0xbf58476d1ce4e5b9ull;x^=x>>32;return x&mask;}
static long long find(uint64_t x){for(uint64_t i=hs(x);;i=(i+1)&mask){if(!tab[i])return -1;if(key[tab[i]-1]==x)return tab[i]-1;}}
struct W{int kind[16],a[16],b[16];int cov[16],right[16],diag[16];long long ps;unsigned long long cnt=0;long long slack=LLONG_MAX;char pad[64];
 // kind 0: free with runs a (direction 1), b (direction 3); kind 1/2: covered by a bar of direction 1/3 with a cells after this one. right, diag: cells after this column.
 bool load(uint64_t x){for(int y=h-1;y>=0;y--){int d=x&31;x>>=5;if(d<k*k){kind[y]=0;a[y]=d%k;b[y]=d/k;}else if(d<=k*k+k-2){kind[y]=1;a[y]=d-k*k;}else if(d<=k*k+2*k-4){kind[y]=2;a[y]=d-(k*k+k-2);}else return false;}return x==0;}
 void leaf(long long c){uint64_t t=0;for(int y=0;y<h;y++){int from=y>0?diag[y-1]:0,d;if(right[y]&&from)return;if(right[y])d=k*k+right[y]-1;
   else if(from){int j=from-1;while(y+j>h-1)j--;d=j==0?k*k:k*k+k-2+j;}
   else{int r1=(cov[y]||y<edge||y+edge>=h)?0:a[y]+1,r3=(y>0&&!cov[y-1])?b[y-1]+1:0;if(r1>k-1||r3>k-1){err=3;return;}bool use=false;for(int s=y-r3;s<y;s++)if(s+k<=h)use=true;d=r1+k*(use?r3:0);}
   t=t<<5|(uint64_t)d;}
  cnt++;long long j=find(t);if(j<0){err=3;return;}long long z=c+pot[j]-ps-mu;if(z<slack)slack=z;if(z<0&&!err)err=1;}
 // up: cells still to be covered by a vertical bar from below; run: uncovered cells just below in this column
 void rec(int y,int up,int run,long long c){if(y==h){leaf(c);return;}right[y]=diag[y]=0;
  if(kind[y]){if(up)return;cov[y]=1;(kind[y]==1?right:diag)[y]=a[y];rec(y+1,0,0,c);right[y]=diag[y]=0;return;}
  cov[y]=1;if(up){rec(y+1,up-1,0,c);return;}
  right[y]=k-1;rec(y+1,0,0,c+wa[y]);right[y]=0;diag[y]=k-1;rec(y+1,0,0,c+wb[y+k-1]);diag[y]=0;rec(y+1,k-1,0,c+wb[y+k-1]);
  if(y==0)for(int m=1;m<k;m++){rec(1,k-1-m,0,c+wb[k-1-m]);diag[0]=k-1-m;rec(1,0,0,c+wb[k-1-m]);diag[0]=0;}
  if(a[y]<k-1&&b[y]<k-1&&run<k-1){cov[y]=0;rec(y+1,0,run+1,c);cov[y]=1;}}
};
// Numbers are read strictly: a whole decimal token within the given range, otherwise exit 3. In particular mu<=h*S: a column starts at most h charged bars, each of weight at most S,
// so a larger mu is never valid, and c+p(t)-p(s)-mu stays far inside 64 bits (0<=c<=h*S<=14*10^8, potentials of 32 bits).
static bool num(const char*s,long long lo,long long hi,long long&x){if(!((*s>='0'&&*s<='9')||(*s=='-'&&s[1]>='0'&&s[1]<='9')))return false;errno=0;char*e;x=strtoll(s,&e,10);return errno==0&&*e==0&&x>=lo&&x<=hi;}
static int bad(const char*m){printf("bad input: %s\n",m);return 3;}
static bool weights(long long*w,int n,long long S,long long&sum){sum=0;for(int i=0;i<n;i++){char t[64];if(scanf("%63s",t)!=1||strlen(t)>20||!num(t,0,S,w[i]))return false;sum+=w[i];}return true;}
int main(int n,char**v){if(n!=6)return bad("usage: strip_check k[,e] h mu S FILE < weights");long long x,a,b;char kt[8];if(strlen(v[1])>7)return bad("k");strcpy(kt,v[1]);char*q=strchr(kt,',');if(q)*q++=0;if(!num(kt,3,5,x))return bad("k");k=x;if(!num(v[2],k,12,x))return bad("h");h=x;if(q){if(!num(q,0,h,x))return bad("e");edge=x;}
 if(!num(v[4],1,100000000,S))return bad("S");if(!num(v[3],1,h*S,mu))return bad("mu");if(!weights(wa,h,S,a)||!weights(wb,h+k-1,S,b))return bad("weights");char z;if(scanf(" %c",&z)==1)return bad("extra input");if(a!=S||b!=S){puts("the sums are not S");return 3;}
 FILE*f=fopen(v[5],"rb");uint64_t m,m2;if(!f||fread(&m,8,1,f)!=1||m<1||m>60000000)return 3;key.resize(m);pot.resize(m);if(fread(key.data(),8,m,f)!=m||fread(&m2,8,1,f)!=1||m2!=m||fread(pot.data(),4,m,f)!=m||fgetc(f)!=EOF)return bad("certificate file");fclose(f);
 uint64_t sz=1;while(sz<2*m)sz*=2;mask=sz-1;tab.assign(sz,0);static W w[2];for(uint64_t i=0;i<m;i++){if(i&&key[i]<=key[i-1])return bad("keys not increasing");if(!w[0].load(key[i]))return bad("key");uint64_t j=hs(key[i]);while(tab[j])j=(j+1)&mask;tab[j]=i+1;}
 if(find(0)<0){puts("state 0 is missing");return 3;}atomic<uint64_t>nx(0);auto go=[&](int id){W&x=w[id];for(;;){uint64_t i=nx.fetch_add(4096);if(i>=m||err==3)return;for(uint64_t e=i+4096<m?i+4096:m;i<e;i++){x.load(key[i]);x.ps=pot[i];x.rec(0,0,0,0);}}};thread t(go,1);go(0);t.join();
 int e=err;printf("k %d h %d states %llu transitions %llu least slack %lld mu %lld S %lld : %s\n",k,h,(unsigned long long)m,w[0].cnt+w[1].cnt,min(w[0].slack,w[1].slack),mu,S,e==0?"OK, t(k) >= k*mu/S":e==1?"FAILS":"STATE MISSING");return e;}
