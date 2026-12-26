// Checker of a robber certificate for H(3,n), visibility 2, k cops (written from the rules).
// The certificate is a family of (cop positions, nonempty set D of unseen robber positions). It is checked that
// every initial position and every cop move from a member leads to a set containing a symmetric copy of a member.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
#include <set>
#include <algorithm>
using std::vector; typedef std::array<int,3> P3; typedef vector<P3> Cops;
int n,k;
#define FAIL(m) do{puts("REJECTED: " m);exit(1);}while(0)
static int rd(){int x;if(scanf("%d",&x)!=1)FAIL("short input");return x;}
static bool sees(const Cops&c,int x,int y,int z){for(auto&p:c)if(p[0]==x||p[1]==y||p[2]==z)return true;return false;}
struct S{Cops c;vector<P3>cells;};
int main(){
  static char tag[8];if(scanf("%7s",tag)!=1||strcmp(tag,"CERT"))FAIL("no certificate");
  n=rd();k=rd();int M=rd();vector<S>F(M);static char buf[1100];
  for(auto&s:F){for(int j=0;j<k;j++){P3 p;for(int i=0;i<3;i++){p[i]=rd();if(p[i]<0||p[i]>=n)FAIL("symbol");}s.c.push_back(p);}
    if(scanf("%1099s",buf)!=1)FAIL("set");int L=strlen(buf);
    for(int q=0;q<n*n*n;q++)if(buf[L-1-q]=='1'){P3 c={q/(n*n),q/n%n,q%n};if(sees(s.c,c[0],c[1],c[2]))FAIL("member contains a seen position");s.cells.push_back(c);}
    if(s.cells.empty())FAIL("empty member");}
  long moves=0;
  // reads one witness and checks that the member, mapped by the symmetry, has the cops t and lies inside D
  auto verify=[&](const Cops&t,const vector<char>&D){
    Cops got;for(int j=0;j<k;j++){P3 p;for(int i=0;i<3;i++)p[i]=rd();got.push_back(p);} if(got!=t)FAIL("move list differs");
    int id=rd(),pi=rd();if(id<0||id>=M||pi<0||pi>5)FAIL("index");
    static const int Q[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
    int perm[3][10];for(int i=0;i<3;i++){unsigned used=0;for(int m=0;m<n;m++){perm[i][m]=rd();if(perm[i][m]<0||perm[i][m]>=n||(used>>perm[i][m]&1))FAIL("not a permutation");used|=1u<<perm[i][m];}}
    auto image=[&](const P3&c){P3 q;for(int i=0;i<3;i++)q[Q[pi][i]]=perm[i][c[i]];return q;};
    Cops a,b=t;for(auto&p:F[id].c)a.push_back(image(p));std::sort(a.begin(),a.end());std::sort(b.begin(),b.end());if(a!=b)FAIL("cops do not match");
    for(auto&c:F[id].cells){P3 q=image(c);if(!D[(q[0]*n+q[1])*n+q[2]])FAIL("member not contained");}
    moves++;};
  auto visible=[&](const Cops&c){vector<char>v(n*n*n);for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)v[(x*n+y)*n+z]=sees(c,x,y,z);return v;};
  // initial placements: up to renaming the symbols, coordinate j of cop number c is a restricted growth string
  {vector<Cops>init{Cops()};for(int j=0;j<k;j++){vector<Cops>nx;for(auto&c:init){int mx[3]={-1,-1,-1};for(auto&p:c)for(int i=0;i<3;i++)mx[i]=std::max(mx[i],p[i]);
      for(int a=0;a<=mx[0]+1;a++)for(int b=0;b<=mx[1]+1;b++)for(int d=0;d<=mx[2]+1;d++){Cops e=c;e.push_back({a,b,d});nx.push_back(e);}}init=nx;}
    for(auto&c:init){vector<char>D=visible(c);for(auto&x:D)x=!x;verify(c,D);}}
  for(auto&s:F){
    vector<char>D(n*n*n,0),sn=visible(s.c);
    for(auto&c:s.cells)for(int i=0;i<3;i++)for(int v=0;v<n;v++){P3 q=c;q[i]=v;int id=(q[0]*n+q[1])*n+q[2];if(!sn[id])D[id]=1;} // robber moves
    vector<vector<P3>>mv(k);for(int j=0;j<k;j++){mv[j].push_back(s.c[j]);for(int i=0;i<3;i++)for(int v=0;v<n;v++)if(v!=s.c[j][i]){P3 p=s.c[j];p[i]=v;mv[j].push_back(p);}}
    std::set<Cops>next;vector<int>ix(k,0);
    while(true){Cops c(k);for(int j=0;j<k;j++)c[j]=mv[j][ix[j]];std::sort(c.begin(),c.end());next.insert(c);int j=0;while(j<k&&++ix[j]==(int)mv[j].size())ix[j++]=0;if(j==k)break;}
    for(auto&c:next){vector<char>E=D,sc=visible(c);for(int q=0;q<n*n*n;q++)if(sc[q])E[q]=0;verify(c,E);}
  }
  int extra;if(scanf("%d",&extra)==1)FAIL("trailing data");
  printf("CERTIFICATE ACCEPTED: n=%d, k=%d cops cannot guarantee to see the robber; %d members, %ld witnesses checked\n",n,k,M,moves);
}
