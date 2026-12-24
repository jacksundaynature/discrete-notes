// usage: part r a d FILE   (FILE: rooted trees like ((1,3),2), one per line)
// f[Y], g[Y]: leaves of the longest increasing, decreasing chain inside Y; h[Y]: largest agreement set inside Y (unrooted).
// P1: partition of the leaves into classes X_i, r-d<=i<=a, with at most i increasing and r-i decreasing steps.
// P2: partition into three sets with the bounds (r-1;a,d-1), (r-1;a-1,d) and (r-2;a-1,d-1).  Control: P1 without the class i=a.
// output: the number of trees, and how many of them have no such partition, each with the first example
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <string>
#include <fstream>
#include <algorithm>
using namespace std; typedef unsigned U;
static vector<pair<U,U>> nd; static size_t p; static string s;
static U rd(){ if(s[p]=='('){p++;U a=rd();p++;U b=rd();p++;nd.push_back({a,b});return a|b;} int x=0;while(p<s.size()&&isdigit(s[p]))x=10*x+s[p++]-'0';return 1u<<(x-1);}
int main(int c,char**v){int r=atoi(v[1]),A=atoi(v[2]),D=atoi(v[3]);long tot=0,b1=0,b2=0,bc=0,skip=0;string e1,e2;
 ifstream in(v[4]);while(getline(in,s)){ if(s.empty()||(s[0]!='('&&!isdigit(s[0])))continue; nd.clear();p=0;U all=rd();int n=__builtin_popcount(all);U N=1u<<n;
  vector<unsigned char>f(N),g(N),h(N); 
  vector<vector<U>> sib(n); for(auto&q:nd)for(int x=0;x<n;x++){if(q.first>>x&1)sib[x].push_back(q.second);if(q.second>>x&1)sib[x].push_back(q.first);}
  for(U Y=1;Y<N;Y++){int x=__builtin_ctz(Y),t=1;for(U q:sib[x])t=max(t,1+f[Y&q]);f[Y]=max(t,(int)f[Y&(Y-1)]);
    int z=31-__builtin_clz(Y);t=1;for(U q:sib[z])t=max(t,1+g[Y&q&((1u<<z)-1)]);g[Y]=max(t,(int)g[Y^(1u<<z)]);}
  for(U Y=1;Y<N;Y++){int t=min(3,__builtin_popcount(Y));for(auto&q:nd)for(int o=0;o<2;o++){U P=(o?q.second:q.first)&Y,Q=(o?q.first:q.second)&Y,O=Y&~(P|Q);if(!P||!Q)continue;
     for(int x=0;x<n;x++){U lo=(1u<<x)-1,hi=~lo;int i=g[P&lo],j=f[Q&hi];if(i&&j)t=max(t,i+j);if(O>>x&1){j=f[Q&hi&~(1u<<x)];if(i&&j)t=max(t,i+j+1);}}}h[Y]=t;}
  U F=N-1; if(f[F]>A+1||g[F]>D+1||h[F]>max(r+1,1)){skip++;continue;} tot++;
  auto run=[&](int hiA){vector<char>can(N,0),nx(N);can[0]=1;for(int i=r-D;i<=hiA;i++){for(U Y=0;Y<N;Y++){char k=can[Y];for(U Z=Y;Z&&!k;Z=(Z-1)&Y)if(f[Z]<=i+1&&g[Z]<=r-i+1&&can[Y^Z])k=1;nx[Y]=k;}can=nx;}return (bool)can[F];};
  if(!run(A)){b1++;if(e1.empty())e1=s;} if(!run(A-1))bc++;
  auto ok=[&](U Z,int r1,int a1,int d1){if(!Z)return true;if(a1<0||d1<0||r1<0)return false;return f[Z]<=a1+1&&g[Z]<=d1+1&&h[Z]<=r1+1;};
  bool k=false;for(U Z=F;!k;Z=(Z-1)&F){if(ok(Z,r-1,A,D-1)){U W=F^Z;for(U X=W;;X=(X-1)&W){if(ok(X,r-1,A-1,D)&&ok(W^X,r-2,A-1,D-1)){k=true;break;}if(!X)break;}}if(!Z)break;}
  if(!k){b2++;if(e2.empty())e2=s;} }
 printf("(r;a,d)=(%d;%d,%d) trees %ld skipped %ld  without P1 %ld %s  without P2 %ld %s  control %ld\n",r,A,D,tot,skip,b1,e1.c_str(),b2,e2.c_str(),bc);}
