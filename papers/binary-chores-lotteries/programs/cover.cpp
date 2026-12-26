// n agents, r universal chores; other chores given by cost sets d (nonempty proper masks of those who pay 1), multiplicities c_d.
// det: an allocation with every own cost exactly 1 and every bundle costing >=1 to everybody. It survives adding chores.
// mode min h: all minimal multisets with every degree >= h.  mode reg k: all multisets with every degree == k; prints those without det.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstring>
#include <algorithm>
using namespace std;int n,r,h,full;long tot=0,bad=0;vector<int>T;vector<int>c;bool reg;
bool cov(int j,int need,vector<int>&a,int from,int nextU);
// bundles r..n-1 (after choosing which agents hold universal chores) are filled one after another
int agents[8],na;
bool fill(int x,vector<int>&a);
bool freeadd(int x,int j,int need,int from,vector<int>&a){ // add free chores (d not containing j) until all viewers covered
  if(!need)return fill(x+1,a);
  int v=__builtin_ctz(need);
  for(size_t t=0;t<T.size();t++)if(a[t]&&!(T[t]>>j&1)&&(T[t]>>v&1)){a[t]--;bool ok=freeadd(x,j,need&~T[t],0,a);a[t]++;if(ok)return true;}
  return false;}
bool fill(int x,vector<int>&a){if(x==na)return true;int j=agents[x];
  for(size_t t=0;t<T.size();t++)if(a[t]&&(T[t]>>j&1)){a[t]--;bool ok=freeadd(x,j,full&~T[t],0,a);a[t]++;if(ok)return true;}return false;}
bool det(vector<int>a){for(int U=0;U<=full;U++)if(__builtin_popcount(U)==r){na=0;for(int j=0;j<n;j++)if(!(U>>j&1))agents[na++]=j;if(fill(0,a))return true;}return false;}
bool canon(){vector<int>p(n);for(int i=0;i<n;i++)p[i]=i;vector<int>m(full+1,0);for(size_t t=0;t<T.size();t++)m[T[t]]=c[t];
  do{int s=0;for(size_t t=0;t<T.size()&&!s;t++){int u=0;for(int i=0;i<n;i++)if(T[t]>>i&1)u|=1<<p[i];s=c[t]-m[u];}if(s<0)return false;}while(next_permutation(p.begin(),p.end()));return true;}
void go(size_t t,vector<int>&deg){
  if(t==T.size()){for(int x:deg)if(reg?x!=h:x<h)return;
    if(!reg)for(size_t s=0;s<T.size();s++)if(c[s]){bool crit=false;for(int i=0;i<n;i++)if(T[s]>>i&1&&deg[i]==h)crit=true;if(!crit)return;}
    if(!canon())return;tot++;if(!det(c)){bad++;printf("X");for(size_t s=0;s<T.size();s++)for(int q=0;q<c[s];q++)printf(" %d",T[s]);puts("");}return;}
  for(int k=0;k<=h;k++){bool ok=true;c[t]=k;
    if(k){for(int i=0;i<n;i++)if(T[t]>>i&1){deg[i]++;if(reg&&deg[i]>h)ok=false;}}
    // minimality bound: some vertex of a used type must still have degree <=h
    if(ok&&!reg)for(size_t s=0;s<=t&&ok;s++)if(c[s]){bool cr=false;for(int i=0;i<n;i++)if(T[s]>>i&1&&deg[i]<=h)cr=true;ok=cr;}
    if(ok)go(t+1,deg);else{for(int i=0;i<n;i++)if(T[t]>>i&1)deg[i]-=k;c[t]=0;return;}
    if(k==h){for(int i=0;i<n;i++)if(T[t]>>i&1)deg[i]-=k;}}
  c[t]=0;}
int main(int a,char**v){n=atoi(v[1]);r=atoi(v[2]);reg=!strcmp(v[3],"reg");h=atoi(v[4]);full=(1<<n)-1;
  for(int s=n-1;s>=1;s--)for(int d=1;d<full;d++)if(__builtin_popcount(d)==s)T.push_back(d);c.assign(T.size(),0);vector<int>deg(n,0);go(0,deg);
  printf("n %d r %d %s %d total %ld without %ld\n",n,r,v[3],h,tot,bad);}
