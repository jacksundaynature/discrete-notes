// Second program for the lists of minimal multisets (written apart from cover.cpp).  usage: second n r h
// Generation: breadth first by number of chores, up to renaming agents. From a multiset in which some agent has degree <h, take each agent of
// LEAST degree and add one chore paid by that agent. Every minimal multiset M is reached: a submultiset S of M with least degree <h has an
// agent of least degree with a chore of M not in S. Invariant kept: every used type has an agent of degree <=h (true for all submultisets of M).
// Decision: first one costly chore for every agent without universal chore, then the pair (viewer, bundle) with the fewest candidates.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <numeric>
#include <array>
using namespace std;typedef unsigned __int128 W;int n,r,h,F;vector<vector<int>>pm;
static inline int get(W x,int t){return int(x>>(3*(t-1)))&7;}
W canon(W x){int ty[32],mu[32],k=0;for(int t=1;t<F;t++)if(int c=get(x,t)){ty[k]=t;mu[k++]=c;}W b=~(W)0;for(auto&p:pm){W y=0;for(int i=0;i<k;i++)y|=(W)mu[i]<<(3*(p[ty[i]]-1));if(y<b)b=y;}return b;}
void deg(W x,int*d){for(int i=0;i<n;i++)d[i]=0;for(int t=1;t<F;t++)if(int c=get(x,t))for(int i=0;i<n;i++)if(t>>i&1)d[i]+=c;}
bool inv(W x,int*d){for(int t=1;t<F;t++)if(get(x,t)){bool ok=false;for(int i=0;i<n;i++)if(t>>i&1&&d[i]<=h)ok=true;if(!ok)return false;}return true;}
bool pairs(int*c,int*need){ // need[j] = viewers not yet served by the bundle of j
  int bj=-1,bi=-1,bc=99;for(int j=0;j<n;j++)for(int i=0;i<n;i++)if(need[j]>>i&1){int q=0;for(int t=1;t<F;t++)if(c[t]&&(t>>i&1)&&!(t>>j&1))q++;if(q<bc){bc=q;bj=j;bi=i;}}
  if(bj<0)return true;if(!bc)return false;
  for(int t=F-1;t>0;t--)if(c[t]&&(t>>bi&1)&&!(t>>bj&1)){int o=need[bj];c[t]--;need[bj]&=~t;bool ok=pairs(c,need);need[bj]=o;c[t]++;if(ok)return true;}return false;}
bool costly(int j,int U,int*c,int*need){if(j==n)return pairs(c,need);if(U>>j&1){need[j]=0;return costly(j+1,U,c,need);}
  for(int t=F-1;t>0;t--)if(c[t]&&(t>>j&1)){c[t]--;need[j]=F&~t;bool ok=costly(j+1,U,c,need);c[t]++;if(ok)return true;}return false;}
bool flat(W x){int c[33],need[8];for(int t=1;t<F;t++)c[t]=get(x,t);for(int U=0;U<=F;U++)if(__builtin_popcount(U)==r&&costly(0,U,c,need))return true;return false;}
int main(int a,char**v){n=atoi(v[1]);r=atoi(v[2]);h=atoi(v[3]);F=(1<<n)-1;vector<int>p(n);iota(p.begin(),p.end(),0);
  do{vector<int>m(F+1,0);for(int t=0;t<=F;t++)for(int i=0;i<n;i++)if(t>>i&1)m[t]|=1<<p[i];pm.push_back(m);}while(next_permutation(p.begin(),p.end()));
  vector<W>L{0};long tot=0,bad=0,nodes=0;for(int s=0;!L.empty();s++){vector<W>N;nodes+=L.size();fprintf(stderr,"%d %zu\n",s,L.size());
    for(W x:L){int d[8];deg(x,d);int lo=*min_element(d,d+n);
      if(lo>=h){bool mi=true;for(int t=1;t<F&&mi;t++)if(get(x,t)){bool cr=false;for(int i=0;i<n;i++)if(t>>i&1&&d[i]==h)cr=true;mi=cr;}
        if(mi){tot++;if(!flat(x)){bad++;printf("X");for(int t=1;t<F;t++)for(int q=0;q<get(x,t);q++)printf(" %d",t);puts("");}}continue;}
      int done=0;for(int i=0;i<n;i++)if(d[i]==lo)for(int t=1;t<F;t++)if(t>>i&1&&!(done>>t&1)){done|=1<<t;if(get(x,t)==h)continue;W y=x+((W)1<<(3*(t-1)));int e[8];for(int q=0;q<n;q++)e[q]=d[q]+(t>>q&1);if(inv(y,e))N.push_back(canon(y));
        if(N.size()>60000000){sort(N.begin(),N.end());N.erase(unique(N.begin(),N.end()),N.end());if(N.size()>45000000){puts("too large");return 1;}}}}
    sort(N.begin(),N.end());N.erase(unique(N.begin(),N.end()),N.end());L.swap(N);}
  printf("n %d r %d min %d total %ld without %ld nodes %ld\n",n,r,h,tot,bad,nodes);}
