// Two caterpillars and one binary tree without a common quartet: the largest number of leaves, by exhaustion.
// Leaves are added in the order pi_1 = 0,1,2,...; the new leaf goes to any edge of T and any position of pi_2.
// a<b<c<x (x new): pi_1 has ab|cx; bad if pi_2 and T have ab|cx as well.  Up to reversal of pi_2.
// usage: quartet3 NMAX [cat]    NMAX<=15; cat: T must be a caterpillar (control: 9 leaves, since kappa_3(4)=10)
// The count for the size after the largest one is printed as 0 if NMAX is large enough.
#include <cstdio>
#include <cstdlib>
#include <cstring>
typedef unsigned U; static int NM,cat; static unsigned long long cnt[20]; static int best=0;
struct St{int n,ne;U side[40];int pos[16];};   // side[e]: leaves on one side of the edge e
static void rec(const St&s){ cnt[s.n]++; if(s.n>best){best=s.n;printf("n %d pi2 ranks",s.n);for(int i=0;i<s.n;i++)printf(" %d",s.pos[i]);printf(" splits");for(int e=0;e<s.ne;e++)if(__builtin_popcount(s.side[e])>1&&s.n-__builtin_popcount(s.side[e])>1)printf(" %x",s.side[e]);puts("");fflush(stdout);}
  if(s.n>=NM)return; int x=s.n; U all=(1u<<x)-1;
  for(int e=0;e<s.ne;e++){ // new edge structure: e is divided, leaf x hangs there
    St t; t.n=x+1; t.ne=0; U A=s.side[e],B=all&~A;
    // splits of the new tree: for old f on the A side of e (f's side contained in A or complement contained in A) etc.
    for(int f=0;f<s.ne;f++){ if(f==e)continue; U F=s.side[f],G=all&~F; U far; // the side of f that does not contain e
      if((F&A)==F||(F&B)==F)far=F; else far=G; t.side[t.ne++]=far; }
    t.side[t.ne++]=A; t.side[t.ne++]=B; t.side[t.ne++]=1u<<x;
    if(cat&&x+1>=5){ int ch=0; for(int f=0;f<t.ne;f++){int c=__builtin_popcount(t.side[f]); ch+=(c==2)+(x+1-c==2);} if(ch>2)continue; } // a caterpillar has two cherries
    // quartets ab|cx of T: a,b on one side of f, c,x on the other
    U pr[16][16]; memset(pr,0,sizeof pr); // pr[a][b]: set of c>b with ab|cx in T
    for(int f=0;f<t.ne;f++){U F=t.side[f]; for(int a=0;a<x;a++)if(F>>a&1)for(int b=a+1;b<x;b++)if(F>>b&1)pr[a][b]|=all&~F&~((2u<<b)-1);}
    for(int p=0;p<=x;p++){ // all positions; the reversal is fixed by 0 before 1
      bool ok=true; for(int i=0;i<x;i++)t.pos[i]=s.pos[i]+(s.pos[i]>=p); t.pos[x]=p;
      for(int a=0;a<x&&ok;a++)for(int b=a+1;b<x&&ok;b++)for(U c=pr[a][b];c;c&=c-1){int k=__builtin_ctz(c); int lo=t.pos[a]<t.pos[b]?t.pos[a]:t.pos[b],hi=t.pos[a]+t.pos[b]-lo,l2=t.pos[k]<p?t.pos[k]:p,h2=t.pos[k]+p-l2; if(hi<l2||h2<lo){ok=false;break;}}
      if(ok)rec(t); } } }
int main(int c,char**v){NM=atoi(v[1]);cat=c>2; St s; s.n=2;s.ne=1;s.side[0]=1;s.pos[0]=0;s.pos[1]=1; // pi_2 up to reversal: 0 before 1
  rec(s); printf("quartet3 %d%s: all sizes up to %d were tried; largest %d; structures by n:",NM,cat?" cat":"",NM,best);for(int i=2;i<=NM;i++)printf(" %d:%llu",i,cnt[i]);puts("");}
