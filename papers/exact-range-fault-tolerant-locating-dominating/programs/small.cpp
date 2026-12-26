// DET:LD, regular graphs, all sets of s detectors in d-regular graphs with n vertices: graph H on the detectors (sorted degrees), traces by backtracking, Erdos-Gallai for the rest
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;int d,n,s;vector<int> C;int B[12],need_[12];vector<int> A;long hs=0;
bool eg(vector<int> r){sort(r.rbegin(),r.rend());int S=0;for(int x:r)S+=x;if(S%2||(r.size()&&r.back()<0))return 0;int m=r.size(),p=0;for(int k=1;k<=m;k++){p+=r[k-1];int q=k*(k-1);for(int i=k;i<m;i++)q+=min(r[i],k);if(p>q)return 0;}return 1;}
#define pc __builtin_popcount
bool rec(size_t i,int left,int tot){if(!left){if(tot)return 0;vector<int> r;for(int a:A)r.push_back(d-pc(a));return eg(r);}
 if(i==C.size()||tot<2*left||tot>d*left)return 0;
 for(;i<C.size();i++){int a=C[i];bool ok=1;for(int v=0;v<s&&ok;v++)if(a>>v&1&&!need_[v])ok=0;for(int b:A)if(ok&&pc(a&~b)<2&&pc(b&~a)<2)ok=0;if(!ok)continue;
  for(int v=0;v<s;v++)need_[v]-=a>>v&1;A.push_back(a);if(rec(i+1,left-1,tot-pc(a)))return 1;A.pop_back();for(int v=0;v<s;v++)need_[v]+=a>>v&1;}return 0;}
bool leaf(){for(int u=0;u<s;u++)for(int v=0;v<u;v++)if(B[u]==B[v])return 0;hs++;C.clear();int tot=0;for(int v=0;v<s;v++)tot+=need_[v]=d-pc(B[v]);
 for(int a=1;a<1<<s;a++){int k=pc(a);if(k<2||k>d)continue;bool ok=1;for(int u=0;u<s&&ok;u++)if(pc(a&~B[u])<2&&!(B[u]&~a))ok=0;if(ok)C.push_back(a);}
 sort(C.begin(),C.end(),[](int x,int y){return pc(x)<pc(y)||(pc(x)==pc(y)&&x<y);});A.clear();return rec(0,n-s,tot);}
bool gen(int u,int v){if(u==s)return pc(B[s-1])>=1&&pc(B[s-1])<=pc(B[s-2])&&leaf();if(v==s){int k=pc(B[u]);if(k<1||k>d||(u&&k>pc(B[u-1])))return 0;return gen(u+1,u+2);}
 if(gen(u,v+1))return 1;B[u]|=1<<v;B[v]|=1<<u;if(gen(u,v+1))return 1;B[u]&=~(1<<v);B[v]&=~(1<<u);return 0;}
int main(int c,char**v){d=atoi(v[1]);n=atoi(v[2]);s=atoi(v[3]);bool r=gen(0,1);printf("DET:LD d %d n %d s %d: %s, graphs H tried %ld\n",d,n,s,r?"exists":"none",hs);
 if(r){for(int u=0;u<s;u++)for(int w=u+1;w<s;w++)if(B[u]>>w&1)printf("%d%d ",u,w);printf("|");for(int a:A){printf(" ");for(int w=0;w<s;w++)if(a>>w&1)printf("%d",w);}puts("");}}
