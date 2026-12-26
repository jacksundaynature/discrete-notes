// cub K [first] : reads graph6 (cubic graphs, n<=32) from stdin; K=1 DET:LD, K=2 ERR:LD.
// For every graph decides whether some set S with |S|=F(3,n) satisfies the conditions of Jean and Seo (cond.h, from AMR-2026-072).
// Prints per graph nothing; at the end: n, graphs, graphs with a set of size F, and one witness (graph6 and S as a bit mask).
// Search: U = V\S, |U| = n-F, built vertex by vertex; pruning only by necessary conditions (|T_v| >= c), then the full check ok().
#include <cstdio>
#include <cstring>
#include <cstdlib>
#include "cond.h"
int n,K,c,k;u64 A[64];long graphs=0,hits=0;char wit[256];u64 witS=0;bool found;
int F(int n){int a=3,q=(K==1?5:4);int s=(a*n+q-1)/q,e=q*s-a*n;if(K==1&&s%2==1&&e<=1)s++;return s;}
bool ok(u64 S){for(int u=0;u<n;u++){bool iu=S>>u&1;if(PC(A[u]&S)+iu<c)return false;for(int v=0;v<u;v++)if(need(K,iu,S>>v&1,A[u]&S,A[v]&S,1ull<<u,1ull<<v))return false;}return true;}
u64 ALL,firstS=0;
// U so far over vertices < i; cnt[v] = number of U-neighbours
int cnt[64];
bool feasible(int v,bool inU){int lim=inU?3-c:4-c;return cnt[v]<=lim;}
void rec(int i,int left,u64 U){
  if(found)return;
  if(left==0){u64 S=ALL&~U; if(ok(S)){found=true;witS=S;}return;}
  if(n-i<left)return;
  // option: put i into U
  bool can=true;
  if(cnt[i]>3-c)can=false;
  if(can){for(int w=0;w<n;w++)if(A[i]>>w&1){int lim=(U>>w&1)?3-c:4-c;if(cnt[w]+1>lim){can=false;break;}}}
  if(can){for(int w=0;w<n;w++)if(A[i]>>w&1)cnt[w]++;rec(i+1,left-1,U|1ull<<i);for(int w=0;w<n;w++)if(A[i]>>w&1)cnt[w]--;}
  if(found)return;
  // option: i in S: needs cnt[i] <= 4-c eventually; cnt only grows, so check now
  if(cnt[i]<=4-c)rec(i+1,left,U);
}
int main(int argc,char**argv){K=atoi(argv[1]);bool first=argc>2;c=(K==2?3:2);char line[256];int lastn=-1;
  while(fgets(line,sizeof line,stdin)){int L=strlen(line);while(L&&(line[L-1]=='\n'||line[L-1]=='\r'))line[--L]=0;if(!L)continue;
    n=line[0]-63;memset(A,0,sizeof A);int bit=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){int byte=1+bit/6,off=5-bit%6;if((line[byte]-63)>>off&1){A[i]|=1ull<<j;A[j]|=1ull<<i;}bit++;}
    ALL=(n==64)?~0ull:((1ull<<n)-1);k=n-F(n);graphs++;found=false;memset(cnt,0,sizeof cnt);rec(0,k,0);
    if(found){if(!hits){strcpy(wit,line);firstS=witS;}hits++;}
    lastn=n;if(first&&hits)break;}
  printf("%s n %d F %d graphs %ld with_F %ld witness %s %llx\n",K==1?"DET:LD":"ERR:LD",lastn,lastn>0?F(lastn):-1,graphs,hits,hits?wit:"-",(unsigned long long)(hits?firstS:0));}
