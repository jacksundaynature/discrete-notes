// Second program for Condition 2, called by windows_second.py, up to 192 windows: forward lists, linear pruning only.
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;typedef unsigned long long u;struct St{u a[3];int c;};
static bool lt(const St&x,const St&y){for(int i=0;i<3;i++)if(x.a[i]!=y.a[i])return x.a[i]<y.a[i];return x.c<y.c;}
static bool same(const St&x,const St&y){return x.a[0]==y.a[0]&&x.a[1]==y.a[1]&&x.a[2]==y.a[2];}
int main(){long long N,P,M,T;cin>>N>>P>>M>>T;if(!cin||N<1||N>192||P<1||M<1||M>1000000||T<1||T>1000000000)return 3;vector<long long>y(N);for(auto&a:y){cin>>a;if(!cin||a<0||a>1000000000)return 3;}vector<St>b(P);vector<vector<int>>has(N);
 for(int p=0;p<P;p++){int s,x;b[p]={{0,0,0},0};cin>>b[p].c>>s;if(!cin||b[p].c<0||b[p].c>1000000000)return 3;long long q=0;while(s--){cin>>x;if(!cin||x<0||x>=N)return 3;b[p].a[x>>6]|=1ull<<(x&63);has[x].push_back(p);q+=y[x];}if(q>M*b[p].c)return 3;}
 vector<vector<long long>>tab(24,vector<long long>(256,0));for(int B=0;B<24;B++)for(int v=0;v<256;v++)for(int i=0;i<8;i++)if(v>>i&1&&8*B+i<N)tab[B][v]+=y[8*B+i];
 vector<vector<St>>l(N);St f={{0,0,0},0};for(int i=0;i<N;i++)f.a[i>>6]|=1ull<<(i&63);l[0].push_back(f);long long best=-1,total=0;size_t live=0;vector<size_t>lim(N,1<<16);
 auto sq=[&](vector<St>&v){sort(v.begin(),v.end(),lt);v.erase(unique(v.begin(),v.end(),same),v.end());};
 for(int k=0;k<N;k++){sq(l[k]);total+=l[k].size();for(const St&s:l[k])for(int p:has[k]){St t;for(int i=0;i<3;i++)t.a[i]=s.a[i]&~b[p].a[i];t.c=s.c+b[p].c;if(t.c>=T)continue;if(!(t.a[0]|t.a[1]|t.a[2])){if(best<0||t.c<best)best=t.c;continue;}
   long long r=0;for(int B=0;B<24;B++)r+=tab[B][t.a[B>>3]>>(8*(B&7))&255];if(M*t.c+r>=M*T)continue;int g=t.a[0]?__builtin_ctzll(t.a[0]):t.a[1]?64+__builtin_ctzll(t.a[1]):128+__builtin_ctzll(t.a[2]);l[g].push_back(t);
   if(l[g].size()>lim[g]){sq(l[g]);lim[g]=max<size_t>(1<<16,l[g].size()*3/2);live=0;for(auto&v:l)live+=v.capacity();if(live>70000000){cout<<"too many states at "<<k<<" total "<<total<<endl;return 2;}}}
  vector<St>().swap(l[k]);}
 if(best<0)cout<<"second program: no family of weight < "<<T;else cout<<"second program: least weight "<<best<<" (< "<<T<<")";cout<<", states "<<total<<endl;}
