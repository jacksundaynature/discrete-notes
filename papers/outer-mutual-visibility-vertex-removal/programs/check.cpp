// Exact outer mutual-visibility numbers for the graphs of the report, by branch and bound.
// A set S is tested from the definition: for every s in S, a breadth-first search from s that does not continue through other vertices of S
// must give the true distance to every vertex. Pruning uses only that subsets of valid sets are valid. Exit status 0 only if all assertions hold.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;extern int bad;typedef vector<vector<int>> G;typedef vector<int> V;
V bfs(const G&g,int s,const vector<char>*S){V d(g.size(),-1),q{s};d[s]=0;for(size_t i=0;i<q.size();i++){int u=q[i];if(S&&u!=s&&(*S)[u])continue;for(int w:g[u])if(d[w]<0){d[w]=d[u]+1;q.push_back(w);}}return d;}
struct M{const G&g;int n;vector<V>D;vector<vector<char>>ok;V best,cur;vector<char>S;long nodes=0;
 bool valid(){for(int s:cur){V d=bfs(g,s,&S);if(d!=D[s])return false;}return true;}
 M(const G&g):g(g),n(g.size()),S(n,0){for(int i=0;i<n;i++)D.push_back(bfs(g,i,0));ok.assign(n,vector<char>(n,0));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){S[i]=S[j]=1;cur={i,j};ok[i][j]=ok[j][i]=valid();S[i]=S[j]=0;}cur.clear();}
 void go(V c){nodes++;if(cur.size()>best.size())best=cur;V col(c.size());vector<V>cl;for(int v:c){size_t k=0;for(;k<cl.size();k++){bool f=true;for(int w:cl[k])if(ok[v][w]){f=false;break;}if(f)break;}if(k==cl.size())cl.push_back({});cl[k].push_back(v);}
  V o,b;for(size_t k=0;k<cl.size();k++)for(int v:cl[k])o.push_back(v),b.push_back(k+1);
  for(int i=o.size()-1;i>=0;i--){if(cur.size()+b[i]<=best.size())return;int v=o[i];cur.push_back(v);S[v]=1;if(valid()){V e;for(int j=0;j<i;j++)if(ok[v][o[j]])e.push_back(o[j]);go(e);}cur.pop_back();S[v]=0;}}
 int run(){V a(n);for(int i=0;i<n;i++)a[i]=i;go(a);return best.size();}};
static void add(G&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
G lcf(int n,V s){G g(n);for(int i=0;i<n;i++){add(g,i,(i+1)%n);int j=((i+s[i%s.size()])%n+n)%n;if(i<j)add(g,i,j);}return g;}
int cl(const vector<vector<char>>&a){int n=a.size(),b=0;auto r=[&](auto&&f,V c,int k)->void{b=max(b,k);while(c.size()&&k+(int)c.size()>b){int v=c.back();c.pop_back();V e;for(int w:c)if(a[v][w])e.push_back(w);f(f,e,k+1);}};V c(n);for(int i=0;i<n;i++)c[i]=i;r(r,c,0);return b;}
bool test(string nm,const G&f,bool pr){int n=f.size();vector<V>d;int gi=99,mx=0,mn=99;for(int i=0;i<n;i++){d.push_back(bfs(f,i,0));mx=max(mx,(int)f[i].size());mn=min(mn,(int)f[i].size());for(int x:d[i])if(x<0)return false;
  V p(n,-1),e(n,-1),q{i};e[i]=0;for(size_t k=0;k<q.size();k++)for(int w:f[q[k]])if(e[w]<0){e[w]=e[q[k]]+1;p[w]=q[k];q.push_back(w);}else if(p[q[k]]!=w)gi=min(gi,e[w]+e[q[k]]+1);}
 vector<vector<char>>far(n,vector<char>(n)),nr=far;bool P=true;for(int u=0;u<n;u++)for(int v=0;v<n;v++)if(u!=v){far[u][v]=d[u][v]>=3;nr[u][v]=d[u][v]<=2;if(d[u][v]==2){vector<char>S(n,0);S[v]=1;V a=bfs(f,u,&S);bool h=false;for(int w:f[v])h|=a[w]<0||a[w]>3;P&=h;}}
 int a=cl(far),b=cl(nr);G h(2*n);for(int i=0;i<n;i++){for(int j:f[i])if(i<j)add(h,i,j);add(h,i,n+i);}G g=h;g.push_back({});for(int i=0;i<n;i++)add(g,n+i,2*n);M m1(h),m2(g);int x=m1.run(),y=m2.run();
 bool good=x==n&&y>=max(a,b)&&(!P||y<=a+b+1);if(gi>=7&&mn>=2)good=good&&P&&b==mx+1&&a<=n/(mn+1);
 bad+=!good;if(pr||!good)printf("%s: n %d degrees %d..%d girth %d; mu_o(H) %d mu_o(G) %d; packing a %d, diameter-2 set b %d, condition (P) %d, %s nodes %ld\n",nm.c_str(),n,mn,mx,gi,x,y,a,b,P,good?"ok":"WRONG",m2.nodes),fflush(stdout);return P;}
int bad=0;
void comb(int L,int k,bool in){int n=k*L;G h(n);auto id=[&](int i,int p){return i*L+p;};
 for(int i=0;i<k;i++){if(i+1<k)add(h,id(i,0),id(i+1,0));for(int p=0;p+1<L;p++)add(h,id(i,p),id(i,p+1));}G g=h;g.push_back({});for(int i=0;i<k;i++)add(g,id(i,L-1),n);
 M a(h),b(g);int p=a.run(),q=b.run();bool ok=!in||(p==k&&q==5);bad+=!ok;printf("comb L %d k %d vertices %d: mu_o(G-x) %d, mu_o(G) %d%s\n",L,k,n+1,p,q,!in?" (outside the range of Theorem 1)":ok?" ok":" WRONG");fflush(stdout);}
G sub(const G&f,int t){int n=f.size();G g(n);for(int i=0;i<n;i++)for(int j:f[i])if(i<j){int l=i;for(int s=0;s<t;s++){g.push_back({});add(g,l,g.size()-1);l=g.size()-1;}add(g,l,j);}return g;}
G complete(int n){G g(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)add(g,i,j);return g;}
int main(){for(int L=2;L<=8;L+=2)for(int k=6;k<=2*L+3;k++)if(L>2)comb(L,k,true);comb(4,12,false);
 for(int n=3;n<=14;n++){G g(n);for(int i=0;i<n;i++)add(g,i,(i+1)%n);test("C"+to_string(n),g,true);}
 G p(10);for(int i=0;i<5;i++)add(p,i,(i+1)%5),add(p,i,i+5),add(p,i+5,(i+2)%5+5);
 test("Petersen",p,true);test("Heawood",lcf(14,{5,-5}),true);test("McGee",lcf(24,{12,7,-7}),true);test("Tutte 8-cage",lcf(30,{-13,-9,7,-7,9,13}),true);
 test("K4 subdivided once",sub(complete(4),1),true);test("K4 subdivided twice",sub(complete(4),2),true);test("K5 subdivided twice",sub(complete(5),2),true);test("Petersen subdivided once",sub(p,1),true);
 int c=0,P=0;for(int t=1;t<=500;t++){mt19937 r(t);int n=5+t%7;G g(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(r()%1000<300)add(g,i,j);int s=0;for(int x:bfs(g,0,0))s+=x>=0;if(s==n){c++;P+=test("random "+to_string(t),g,false);}}
 printf("random graphs with 5 to 11 vertices: %d connected ones tested, condition (P) in %d\n",c,P);puts(bad?"FAILED":"C++ checks passed");return bad>0;}
