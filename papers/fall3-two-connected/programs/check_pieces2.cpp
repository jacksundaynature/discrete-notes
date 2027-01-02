// Second check of Claim A, sharing no code with check_pieces.cpp. It works with ordinary vertex colourings:
// a minus edge uv becomes a path u-p-q-v whose inner vertices need only be coloured properly; the opened edge e=uv becomes
// two pendant vertices with prescribed colours. That a signing is extremal is tested by |det| = per.
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <sstream>
#include <string>
#include <vector>
#include <numeric>
#include <algorithm>
using std::vector;
typedef long long ll;
static bool extremal(const vector<vector<int>>&B){ // expansion over subsets of columns, det and per together
  int n=B.size(); std::map<int,std::pair<ll,ll>> cur; cur[0]={1,1};
  for(int r=0;r<n;r++){ std::map<int,std::pair<ll,ll>> nx;
    for(auto&it:cur) for(int c=0;c<n;c++) if(B[r][c]&&!(it.first>>c&1)){ int inv=0; for(int d=c+1;d<n;d++) inv^=it.first>>d&1;
      auto&t=nx[it.first|1<<c]; t.first+=it.second.first*B[r][c]*(inv?-1:1); t.second+=it.second.second*std::abs(B[r][c]); }
    cur.swap(nx); }
  auto r=cur[(1<<n)-1]; return std::llabs(r.first)==r.second&&r.second>0; }
struct Graph{ vector<vector<int>> nb; vector<char> see; vector<int> col, seq; // see[v]: v must see both other colours
  int add(bool s){nb.push_back({});see.push_back(s);return nb.size()-1;}
  void join(int a,int b){nb[a].push_back(b);nb[b].push_back(a);}
  void plan(){ int n=nb.size(); vector<char> in(n,0); seq.clear(); for(int i=0;i<n;i++) if(col[i]>=0) in[i]=1;
    for(;;){ int b=-1,bs=-1; for(int v=0;v<n;v++) if(!in[v]){ int s=0; for(int w:nb[v]) if(in[w]) s+=see[v]?4:3; for(int w:nb[v]) if(see[w]) for(int x:nb[w]) if(x!=v&&in[x]) s++; if(s>bs){bs=s;b=v;} }
      if(b<0) break; in[b]=1; seq.push_back(b);} }
  bool sat(int v)const{ if(!see[v]) return true; int m=0; for(int w:nb[v]){ if(col[w]<0) return true; m|=1<<col[w]; } return m!=1&&m!=2&&m!=4; }
  bool go(size_t i){ if(i==seq.size()) return true; int v=seq[i]; for(int c=0;c<3;c++){ bool ok=true; for(int w:nb[v]) if(col[w]==c){ok=false;break;} if(!ok) continue;
      col[v]=c; ok=sat(v); for(int w:nb[v]) ok=ok&&sat(w); if(ok&&go(i+1)) return true; col[v]=-1; } return false; } };
int main(int ac,char**av){ std::ifstream f(av[1]); int part=atoi(av[2]),parts=atoi(av[3]); std::string line; int no=0;
  while(std::getline(f,line)){ std::istringstream ss(line); int n; ss>>n; vector<std::pair<int,int>> E; for(int i=0;i<n;i++) for(int j=0;j<3;j++){int y;ss>>y;E.push_back({i,n+y});} ll w; ss>>w;
    ll signings=0,cases=0,fail=0,notext=0;
    for(ll g=part;g<(1LL<<(2*n-1));g+=parts){ vector<int> s(3*n); for(int i=0;i<3*n;i++){ int b=w>>i&1; int u=E[i].first,v=E[i].second; if(g>>u&1) b^=1; if(v<2*n-1&&(g>>v&1)) b^=1; s[i]=b?-1:1; }
      vector<int> cmp(2*n); std::iota(cmp.begin(),cmp.end(),0); for(int k=0;k<2*n;k++) for(int i=0;i<3*n;i++) if(s[i]>0){ int m=std::min(cmp[E[i].first],cmp[E[i].second]); cmp[E[i].first]=cmp[E[i].second]=m; }
      if(*std::max_element(cmp.begin(),cmp.end())>0) continue; signings++;
      vector<vector<int>> B(n,vector<int>(n,0)); for(int i=0;i<3*n;i++) B[E[i].first][E[i].second-n]=s[i]; if(!extremal(B)) notext++;
      for(int e=0;e<3*n;e++){ Graph G; for(int v=0;v<2*n;v++) G.add(true); for(int i=0;i<3*n;i++) if(i!=e&&s[i]>0) G.join(E[i].first,E[i].second);
        int u=E[e].first,v=E[e].second,a=G.add(false),b=G.add(false); G.join(u,a); G.join(v,b);
        for(int i=0;i<3*n;i++) if(i!=e&&s[i]<0){ int p=G.add(false),q=G.add(false); G.join(E[i].first,p); G.join(p,q); G.join(q,E[i].second); }
        vector<int> blank(G.nb.size(),-1); G.col=blank; G.col[u]=G.col[v]=G.col[a]=G.col[b]=0; G.plan();
        for(int cv=0;cv<3;cv++) for(int cb=0;cb<3;cb++) if(cb!=cv){ G.col=blank; G.col[u]=0; G.col[a]=1; G.col[v]=cv; G.col[b]=cb; cases++; if(!G.sat(u)||!G.sat(v)||!G.go(0)) fail++; } } }
    printf("graph %d: %d vertices, signings without a cut %lld (not extremal %lld), cases %lld, failures %lld\n",++no,2*n,signings,notext,cases,fail); fflush(stdout); } }
