// Proposition 11: checks a certificate for one b and all integers a from amin to amax. Integers only; all clock values are enumerated. Usage: check_fixed_b CERTIFICATE b amin amax
// row side (horizontal bars of length a, for every a=amin..amax): D*cost + a*xi0(p) + L*xi1(p) + telescoping terms >= 0
// column side (strips with horizontal bars of length b): for alpha=1/amax and 1/amin, D*cost - b*xi0(TR p) - b*alpha*L*xi1(TR p) + telescoping terms >= 0
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>
#include <map>
#include <unordered_map>
#include <array>
#include <algorithm>
#include <fstream>
#include <sstream>
using namespace std;typedef long long ll;typedef __int128 LL;typedef array<ll,5> V5;typedef array<ll,4> V4;
const string T=".<=>^|v";const int K=2,NO=-99;
string mp(const string&s,const char*t){string o;for(char c:s)o+=t[T.find(c)];return o;}
string lr(const string&p){string q=p;for(int r=0;r<3;r++)for(int c=0;c<3;c++)q[3*r+c]=p[3*r+2-c];return mp(q,".>=<^|v");}
string ud(const string&p){string q=p;for(int r=0;r<3;r++)for(int c=0;c<3;c++)q[3*r+c]=p[3*(2-r)+c];return mp(q,".<=>v|^");}
string tr(const string&p){string q=p;for(int r=0;r<3;r++)for(int c=0;c<3;c++)q[3*r+c]=p[3*c+r];return mp(q,".^|v<=>");}
map<string,ll> P,Q;map<string,V5> F;map<string,V4> S;
ll get(map<string,ll>&m,const string&p){auto i=m.find(p);if(i==m.end()){printf("no value for the pattern %s\n",p.c_str());exit(1);}return i->second;}
void put(map<string,ll>&m,const string&p,ll v){for(string x:{p,lr(p),ud(p),lr(ud(p))}){auto r=m.insert({x,v});if(!r.second&&r.first->second!=v){puts("contradictory values");exit(1);}}}
bool fre(char p,char c){return (p=='.'&&c=='.')||(p=='='&&c=='=');}
int cl(int d){return max(-K,min(K,d));}
string gk(const int*x){string g;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(x[i]!=NO&&x[j]!=NO)g+=(g.empty()?"":",")+to_string(i)+to_string(j)+":"+to_string(cl(x[i]-x[j]));return g.empty()?"-":g;}
vector<int> clocks(char p,char c,int M){int m=M+1;vector<int>o;bool e=(p=='.'||p=='>'||p=='^'||p=='|'||p=='v');
 if(c=='.'&&p=='.')for(int k=2;k<=M;k++)o.push_back(M-k);else if(c=='.'&&e)o.push_back(M-1);else if(c=='<'&&e)o.push_back(m-1);
 else if(c=='='&&p=='<')o.push_back(m-2);else if(c=='='&&p=='=')for(int j=3;j<m;j++)o.push_back(m-j);else if(c=='>'&&p=='=')o.push_back(0);
 else if((c=='^'||c=='|'||c=='v')&&e)o.push_back(NO);return o;}
bool nxt(char c,int x,char n,int M,int&y,int&cost){cost=0;if(c=='<'||c=='='){if(n!=(x>=2?'=':'>'))return 0;y=x-1;return 1;}
 int pay;if(c=='.'){if(n=='.'){y=x-1;return x>=1;}pay=2*x;}else{if(n=='.'){y=M-1;return 1;}pay=2*M;}
 if(n=='<'){y=M;cost=pay-2*M;return 1;}if(n=='^'||n=='|'||n=='v'){y=NO;cost=pay-(n=='|'?0:M);return 1;}return 0;}
struct Tab{V5 v[6][6][6];bool h[6][6][6];};// F for each class of differences; the indices 0..4 are classes, 5 means no clock
int main(int n_,char**v_){ifstream f(v_[1]);int b=atoi(v_[2]),a0=atoi(v_[3]),a1=atoi(v_[4]);string l;ll D=0,L=0;
 while(getline(f,l)){stringstream s(l);string t;s>>t;if(t=="#"){while(s>>t){if(t.substr(0,2)=="D=")D=stoll(t.substr(2));if(t.substr(0,2)=="r=")L=stoll(t.substr(2));}}
  else if(t=="P"||t=="Q"){string p;ll v;s>>p>>v;put(t=="P"?P:Q,p,v);}
  else if(t=="F"){string i,p,c,g;V5 v;s>>i>>p>>c>>g;for(auto&z:v)s>>z;if(!F.insert({i+p+c+g,v}).second){puts("duplicate entry of F");return 1;}}
  else if(t=="S"){string i,p,c,n,g;V4 v;s>>i>>p>>c>>n>>g;for(auto&z:v)s>>z;if(!S.insert({i+p+c+n+g,v}).second){puts("duplicate entry of S");return 1;}}else return 1;}
 if(D<=0||L<=0||(b*L)%a0||(b*L)%a1){puts("bad header");return 1;}
 vector<string>C;for(char x:T)for(char y:T)for(char z:T){auto ok=[](char a,char b){return (a=='^'||a=='|')==(b=='|'||b=='v');};if(ok(x,y)&&ok(y,z)&&!(x=='^'&&y=='|'&&z=='v'))C.push_back({x,y,z});}
 bool good=1;
 auto run=[&](int bank,int M,ll k0,ll k1,bool tp){ // coefficients k0*xi0 + k1*xi1
  ll cnt=0,eq=0,neg=0;LL mn=0;bool first=1;string B=to_string(bank);unordered_map<string,V5>fc;
  auto FF=[&](const string&p,const string&c,const int*x)->V5{auto i=F.find(B+p+c+gk(x));if(i==F.end()){printf("no entry of F for %s %s %s\n",p.c_str(),c.c_str(),gk(x).c_str());exit(1);}return i->second;};
  for(auto&p:C)for(auto&c:C){vector<int>X[3];bool ok=1;for(int r=0;r<3;r++){X[r]=clocks(p[r],c[r],M);ok&=!X[r].empty();}if(!ok)continue;
   bool fr[3];for(int r=0;r<3;r++)fr[r]=fre(p[r],c[r]);
   for(auto&n:C){string q;for(int r=0;r<3;r++){q+=p[r];q+=c[r];q+=n[r];}
    bool any=1;for(int r=0;r<3;r++){bool a=0;int y,z;for(int x:X[r])a|=nxt(c[r],x,n[r],M,y,z);any&=a;}if(!any)continue;
    string w=tp?tr(q):q;LL base=(LL)k0*get(P,w)+(LL)k1*get(Q,w);
    map<int,V5>f1,f2;map<int,V4>s1,s2; // one look-up for each class of differences
    auto code=[&](const int*x){int k=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)k=k*6+(x[i]!=NO&&x[j]!=NO?cl(x[i]-x[j])+2:5);return k;};
    for(int x0:X[0])for(int x1:X[1])for(int x2:X[2]){int x[3]={x0,x1,x2},y[3],cs,cost=0;bool g=1;for(int r=0;r<3&&g;r++){g=nxt(c[r],x[r],n[r],M,y[r],cs);cost+=cs;}if(!g)continue;
     int k=code(x),k2=code(y);auto i=f1.find(k);if(i==f1.end())i=f1.insert({k,FF(p,c,x)}).first;auto j=f2.find(k2);if(j==f2.end())j=f2.insert({k2,FF(c,n,y)}).first;
     auto ss=[&](map<int,V4>&m,int o){int kk=(x[o]==NO||x[o+1]==NO)?99:cl(x[o]-x[o+1]);auto z=m.find(kk);if(z==m.end()){V4 v={0,0,0,0};auto t=S.find(B+p.substr(o,2)+c.substr(o,2)+n.substr(o,2)+(kk==99?"-":to_string(kk)));if(t!=S.end())v=t->second;z=m.insert({kk,v}).first;}
      LL e=z->second[0]+(LL)z->second[1]*M;for(int r=0;r<2;r++)if(fr[o+r])e+=(LL)z->second[2+r]*x[o+r];return e;};
     LL e=(LL)D*cost+base+ss(s1,0)-ss(s2,1)+i->second[0]+(LL)i->second[1]*M-j->second[0]-(LL)j->second[1]*M;
     for(int r=0;r<3;r++){if(fr[r])e+=(LL)i->second[2+r]*x[r];if(fre(c[r],n[r]))e-=(LL)j->second[2+r]*y[r];}
     cnt++;eq+=e==0;neg+=e<0;if(first||e<mn){mn=e;first=0;}}}}
  printf("%s length %d: conditions %lld minimum %lld zeros %lld negative %lld\n",bank?(bank==1?"columns alpha=1/amax":"columns alpha=1/amin"):"rows",M+1,cnt,(ll)mn,eq,neg);fflush(stdout);good&=neg==0&&cnt>0;};
 run(1,b-1,-b,-(b*L)/a1,1);run(2,b-1,-b,-(b*L)/a0,1);for(int a=a0;a<=a1;a++)run(0,a-1,a,L,0);
 printf(good?"passed: b=%d, %d<=a<=%d\n":"FAILED: b=%d, %d<=a<=%d\n",b,a0,a1);return good?0:2;}
