// Least size of a standard comparator network that sorts D(n,d) or T(n,d), by breadth-first search over sets of 0-1 words.
// usage: search D|T n maxstates d   (D: one element moved by at most d places; T: one transposition (i j), |i-j| <= d)
#include <vector>
#include <set>
#include <unordered_set>
#include <algorithm>
#include <numeric>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <string>
using namespace std; typedef vector<uint16_t> St;
struct H{size_t operator()(const St&s)const{size_t h=1469598103934665603ull;for(auto x:s){h^=x;h*=1099511628211ull;h^=h>>29;}return h;}};
int main(int c,char**v){char C=v[1][0];int n=atoi(v[2]);size_t M=atoll(v[3]);int D=c>4?atoi(v[4]):99;if(C!='D'&&C!='T')return 2;
 set<vector<int>> P;vector<int> id(n);iota(id.begin(),id.end(),0);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){auto p=id;
  if(C=='T'){if(abs(i-j)>D)continue;swap(p[i],p[j]);}
  else {if(abs(i-j)>D)continue;int x=p[i];p.erase(p.begin()+i);p.insert(p.begin()+j,x);}
  P.insert(p);}
 // bit i = wire i ; sorted = ones on high wires
 auto sorted=[&](int x){int w=__builtin_popcount(x);return x==(((1<<w)-1)<<(n-w));};
 set<uint16_t> s0;for(auto&p:P)for(int t=0;t<=n;t++){int x=0;for(int i=0;i<n;i++)if(p[i]>=t)x|=1<<i;if(!sorted(x))s0.insert(x);}
 vector<St> cur{St(s0.begin(),s0.end())};fprintf(stderr,"perms %zu words %zu\n",P.size(),s0.size());
 for(int d=0;;d++){for(auto&s:cur)if(s.empty()){printf("%c n=%d D=%d min=%d\n",C,n,D,d);return 0;}
  unordered_set<St,H> nx;
  for(auto&s:cur)for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){St t;bool ch=false;for(int x:s){int y=x;if((x>>i&1)&&!(x>>j&1)){y=x^(1<<i)^(1<<j);ch=true;}if(!sorted(y))t.push_back(y);}
   if(!ch)continue;sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());nx.insert(t);}
  // subsumption against a sample of smallest states
  vector<St> a(nx.begin(),nx.end());sort(a.begin(),a.end(),[](const St&x,const St&y){return x.size()!=y.size()?x.size()<y.size():x<y;});
  vector<St> k;size_t lim=3000;for(auto&s:a){bool dom=false;size_t L=min(lim,k.size());for(size_t q=0;q<L&&k[q].size()<=s.size();q++)if(includes(s.begin(),s.end(),k[q].begin(),k[q].end())){dom=true;break;}if(!dom)k.push_back(s);}
  fprintf(stderr,"d=%d raw %zu kept %zu\n",d+1,a.size(),k.size());cur.swap(k);if(cur.size()>M){printf("%c n=%d D=%d min>%d (stopped)\n",C,n,D,d+1);return 0;}}
}
