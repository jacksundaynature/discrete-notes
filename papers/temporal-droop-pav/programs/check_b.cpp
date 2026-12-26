// Program B: written separately from program A; explicit ballots of all 79 voters, general checks from the definitions.
#include <cstdio>
#include <vector>
#include <algorithm>
#include <functional>
#include <cstdint>
using namespace std;
const int N=79,LL=15; bool A[N][LL][2];   // A[i][r][c], c=0: *, c=1: the other candidate
int main(){
  for(int r=0;r<14;r++){A[r][r][0]=true;for(int x=1;x<=10;x++)A[(r+x)%15][r][1]=true;}
  A[14][14][0]=true;for(int i=0;i<15;i++)A[i][14][1]=true;
  for(int i=15;i<71;i++)for(int r=0;r<14;r++)A[i][r][0]=true;
  for(int i=71;i<78;i++)A[i][14][0]=true;
  for(int r=0;r<15;r++)A[78][r][0]=true;
  const int64_t Q=360360;int64_t h[16]={0};for(int j=1;j<=15;j++)h[j]=h[j-1]+Q/j;
  int64_t best=-1,second=-1;int arg=-1;long good=0,hare=0;bool okO=true;int fk=0,fs=0,ft=0;
  for(int M=0;M<1<<15;M++){int u[N];int64_t v=0;
    for(int i=0;i<N;i++){u[i]=0;for(int r=0;r<LL;r++)u[i]+=A[i][r][M>>r&1];v+=h[u[i]];}
    if(v>best){second=best;best=v;arg=M;}else second=max(second,v);
    // EJR+: for level k, round r, unchosen c: S = supporters of c in r with u<k; a_q(S) = largest agreeing subgroup in round q
    auto test=[&](bool dr){for(int k=1;k<=LL;k++)for(int r=0;r<LL;r++){int c=1-(M>>r&1);int a[LL];bool out=false;for(int i=0;i<N;i++)if(A[i][r][c]&&u[i]<k&&!A[i][r][1-c])out=true;if(!out)continue; // all of S approve the choice
        
        for(int q=0;q<LL;q++){int z[2]={0,0};for(int i=0;i<N;i++)if(A[i][r][c]&&u[i]<k){z[0]+=A[i][q][0];z[1]+=A[i][q][1];}a[q]=max(z[0],z[1]);}
        sort(a,a+LL,greater<int>());
        for(int t=1;t<=LL;t++)if(dr?a[t-1]*(t+1)>k*N:a[t-1]*t>=k*N){if(M==0){fk=k;fs=a[t-1];ft=t;}return false;}}return true;};
    bool d=test(true);good+=d;if(M==0)okO=d;hare+=test(false);}
  printf("Example 2: maximiser %d, unique %s, gap to the second %.6f\n",arg,second<best?"yes":"no",double(best-second)/Q);
  printf("  outcome * provides Droop EJR+: %s (level %d, sigma %d, tau %d)\n",okO?"yes":"no",fk,fs,ft);
  printf("  outcomes providing Droop EJR+: %ld, Hare EJR+: %ld, of 32768\n",good,hare);
  // Example 1: search for the deviation on each R: complements P_j (5 elements, r_j in P_j) must be such that every voter misses at most one
  vector<int> five;for(int m=0;m<1<<15;m++)if(__builtin_popcount(m)==5)five.push_back(m);
  int okR=0;for(int x=0;x<15;x++)for(int y=x+1;y<15;y++)for(int z=y+1;z<15;z++){bool f=false;
    for(int p:five){if(f)break;if(!(p>>x&1))continue;for(int q:five){if(!(q>>y&1)||(p&q))continue;int w=32767&~(p|q);if((w>>z&1)&&__builtin_popcount(w)==5){f=true;break;}}}okR+=f;}
  printf("Example 1: %d of 455 sets R allow a deviation\n",okR);
  return !(arg==0&&second<best&&!okO&&okR==455);}
