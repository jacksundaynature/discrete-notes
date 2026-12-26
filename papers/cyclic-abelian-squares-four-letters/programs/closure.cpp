// second program for the lifting step; written separately from track6.cpp.  reads phi0.txt, t85h.txt, dump.txt
#include <iostream>
#include <fstream>
#include <vector>
#include <array>
#include <map>
#include <set>
#include <string>
#include <algorithm>
#include <cstdlib>
using namespace std;using P4=array<long,4>;
P4 add(P4 a,P4 b,long k=1){for(int i=0;i<4;i++)a[i]+=k*b[i];return a;}
long M[4][4],Ad[4][4],De;
long det3(int r,int c){long m[3][3];int a=0;for(int i=0;i<4;i++)if(i!=r){int b=0;for(int j=0;j<4;j++)if(j!=c)m[a][b++]=M[i][j];a++;}return m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1])-m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0])+m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0]);}
long h(const P4&v){long s=0;for(int j=0;j<4;j++)s+=Ad[2][j]*v[j];s%=De;return s<0?s+De:s;}
bool inv(const P4&v,P4&o){for(int i=0;i<4;i++){long s=0;for(int j=0;j<4;j++)s+=Ad[i][j]*v[j];if(s%De)return false;o[i]=s/De;}return true;}
vector<unsigned char> in8(64*64*64*64,0);long ix(const P4&d){long z=0;for(long x:d){if(x<-32||x>31)return -1;z=z*64+x+32;}return z;}
bool member(int s,const P4&d){if(s==8)return d==P4{0,0,0,0};long z=ix(d);return z>=0&&(in8[z]>>s&1);}
// state of three cuts from their positions relative to '#': before (-1), exactly before '#' (0), after (1). -1: nothing to check
int state(int a,int b,int c){if(a==0&&b==0)return 6;if(b==0&&c==0)return 5;if(a==0)return 2;if(b==0)return 3;if(c==0)return 4;if(a<0&&b>0)return 0;if(b<0&&c>0)return 1;return 8;}
int sg(long x){return x<0?-1:x>0;}
int main(int argc,char**argv){string dir=argv[1],s,W0,X2,l;ifstream(dir+"/phi0.txt")>>s;vector<string>X1;{ifstream f(dir+"/t85h.txt");f>>W0>>X2;while(f>>l)X1.push_back(l);}
 auto im=[&](int a){string z=s;for(char&c:z)c='0'+(c-'0'+a)%4;return z;};
 vector<vector<P4>>pre(4);for(int a=0;a<4;a++){P4 p{0,0,0,0};for(char c:im(a)){pre[a].push_back(p);p[c-'0']++;}for(int i=0;i<4;i++)M[i][a]=p[i];}
 De=0;for(int j=0;j<4;j++)De+=(j%2?-1:1)*M[0][j]*det3(0,j);for(int i=0;i<4;i++)for(int j=0;j<4;j++)Ad[i][j]=((i+j)%2?-1:1)*det3(j,i);if(De<0){De=-De;for(auto&r:Ad)for(long&x:r)x=-x;}
 cout<<"|det M| "<<De<<", words X1: "<<X1.size()<<", |X2| "<<X2.size()<<endl;
 vector<P4>D[9];set<array<long,8>>R;vector<array<long,8>>Rl;{ifstream f(dir+"/dump.txt");string t;while(f>>t){P4 d;int st;if(t=="D"){f>>st;for(long&x:d)f>>x;D[st].push_back(d);}else if(t=="F"){for(long&x:d)f>>x;st=7;D[7].push_back(d);}else{array<long,8>q;for(long&x:q)f>>x;R.insert(q);Rl.push_back(q);continue;}if(ix(d)<0){cout<<"FAIL box\n";return 1;}in8[ix(d)]|=1<<st;}}
 D[8].push_back({0,0,0,0});if(argc>2){int k=atoi(argv[2]);in8[ix(D[k].back())]&=~(1<<k);P4 e=D[k].back();cout<<"control: the element ("<<e[0]<<","<<e[1]<<","<<e[2]<<","<<e[3]<<") of set "<<k<<" removed from the test table"<<endl;}
 for(int i=0;i<9;i++)cout<<"set "<<i<<": "<<D[i].size()<<endl;bool ok=true;
 for(int st:{0,1,4})if(!member(st,{0,0,0,0})){ok=false;cout<<"FAIL zero missing\n";}
 for(auto&q:Rl){P4 d{q[4],q[5],q[6],q[7]};if(!member(q[0],d)||state(sg(q[1]),sg(q[2]),sg(q[3]))!=q[0]||(d==P4{0,0,0,0}&&q!=array<long,8>{2,0,1,1,0,0,0,0})){ok=false;cout<<"FAIL list entry\n";}}
 // (0,1,1) is the only entry with defect 0; both blocks are empty after '#' is removed, so it is not a square
 {long m=0;for(auto&S:D)for(auto&d:S)m=max(m,labs(d[0]+d[1]+d[2]+d[3]));cout<<"largest coordinate sum (absolute value): "<<m<<endl;if(m>28)ok=false;}
 // step 1, closure:  M d = d' - q,  q = image contribution of the three offsets (and of X_r)
 set<P4>ps;for(auto&v:pre)for(auto&p:v)ps.insert(p);vector<P4>p1(ps.begin(),ps.end());
 auto combos=[&](vector<long>co){set<P4>z{{0,0,0,0}};for(long k:co){set<P4>n;for(auto&a:z)for(auto&p:p1)n.insert(add(a,p,k));z.swap(n);}vector<vector<P4>>t(De);for(auto&a:z)t[h(a)].push_back(a);return t;};
 map<int,vector<vector<P4>>>tab;tab[2]=combos({2,-1});tab[3]=combos({-1,-1});tab[4]=combos({-1,2});tab[7]=combos({2});
 cout<<"tables ready"<<endl;vector<P4>xt;vector<vector<P4>>xp;vector<long>al;
 for(auto&x:X1){vector<P4>v;P4 p{0,0,0,0};for(char c:x){v.push_back(p);p[c-'0']++;}v.push_back(p);for(char c:X2){v.push_back(p);p[c-'0']++;}xp.push_back(v);xt.push_back(p);al.push_back(x.size());}
 long lifts=0,fail=0;auto test=[&](int S,const P4&b){for(auto&g:tab[S][h(b)]){P4 o;if(inv(add(b,g,-1),o)){lifts++;if(!member(S,o))fail++;}}};
 // states 0,1: all three cuts in ordinary blocks: q = +-x + 2p1-p0-p2 ; use the table {2,-1} and run over the third prefix
 for(int S:{0,1}){set<P4>b;for(auto&d:D[S])for(auto&x:xt)for(auto&p:p1)b.insert(add(add(d,x,S==0?-1:1),p,1));for(auto&v:b)for(auto&g:tab[2][h(v)]){P4 o;if(inv(add(v,g,-1),o)){lifts++;if(!member(S,o))fail++;}}cout<<"closure, lifted state "<<S<<": lifts "<<lifts<<", outside "<<fail<<endl;}
 // states 2,3,4: one cut in X_r
 for(int S:{2,3,4}){set<pair<int,P4>>u;for(size_t r=0;r<xt.size();r++)for(size_t t=0;t<xp[r].size();t++){int e=sg((long)t-al[r]);int si=S==2?state(e,1,1):S==3?state(-1,e,1):state(-1,-1,e);P4 q=S==2?add(xt[r],xp[r][t],-1):S==3?add(add({0,0,0,0},xt[r],-1),xp[r][t],2):add({0,0,0,0},xp[r][t],-1);u.insert({si,q});}
  for(auto&z:u)for(auto&d:D[z.first])test(S,add(d,z.second,-1));cout<<"closure, lifted state "<<S<<": contributions "<<u.size()<<", lifts "<<lifts<<", outside "<<fail<<endl;}
 // state 7: c0 and c2 in two consecutive copies of X_r, offsets t2<=t0
 {vector<char>hit(De,0);for(long i=0;i<De;i++)hit[i]=!tab[7][i].empty();vector<vector<long>>hd(9);for(int i=0;i<9;i++)for(auto&d:D[i])hd[i].push_back(h(d));
  for(size_t r=0;r<xt.size();r++){size_t L=xp[r].size();vector<long>hp(L);for(size_t t=0;t<L;t++)hp[t]=h(xp[r][t]);long hx=h(xt[r]);for(size_t t0=0;t0<L;t0++)for(size_t t2=0;t2<=t0;t2++){int a=sg((long)t0-al[r]),b=sg((long)t2-al[r]);int si=(a==0&&b==0)?7:a<=0?state(a,1,1):state(-1,-1,b);long base=(hp[t0]+hp[t2]-hx+De)%De;
    auto&H=hd[si];for(size_t i=0;i<H.size();i++){long k=base+H[i];if(k>=De)k-=De;if(!hit[k])continue;test(7,add(add(add(D[si][i],xt[r],-1),xp[r][t0]),xp[r][t2]));}}}
  cout<<"closure, full circle: lifts "<<lifts<<", outside "<<fail<<endl;}
 if(fail)ok=false;
 // step 2, propagation of the list: positions in the image are counted from '#'
 long inst=0,bad=0,sq=0;set<array<long,8>>seen;string first=W0.substr(0,200),last=W0.substr(W0.size()-200);
 for(size_t r=0;r<X1.size();r++){if(X1[r].substr(X1[r].size()-76)!=W0.substr(W0.size()-76)||X2.substr(0,76)!=W0.substr(0,76)){ok=false;cout<<"FAIL ends\n";}
  string Z;for(char c:last)Z+=im(c-'0');long xs=Z.size();Z+=X1[r];long o=Z.size();Z+='#';Z+=X2;long xe=Z.size();for(char c:first)Z+=im(c-'0');vector<P4>Q(1,P4{0,0,0,0});for(char c:Z){P4 p=Q.back();if(c!='#')p[c-'0']++;Q.push_back(p);}
  auto look=[&](long A,long B,long C,const P4&extra){if(A>B||B>C)return;int si=state(sg(A-o),sg(B-o),sg(C-o));if(si==5||si==6)return;P4 d=extra;for(int i=0;i<4;i++)d[i]+=2*Q[B][i]-Q[A][i]-Q[C][i];if(!member(si,d))return;if(si==8){if(A<B&&B<C)sq++;return;}inst++;array<long,8>e{si,A-o,B-o,C-o,d[0],d[1],d[2],d[3]};seen.insert(e);if(!R.count(e))bad++;};
  P4 z{0,0,0,0};
  // two cuts in X_r; the third from the length difference (weights, '#' counts 0 but occupies one position: range widened by 1)
  for(long a=xs;a<xe;a++)for(long b=a;b<xe;b++)for(long k=-30;k<=30;k++){long c=2*b-a+k;if(c>=b&&c<(long)Z.size())look(a,b,c,z);else if(c>=(long)Z.size()){cout<<"FAIL window\n";return 1;}long c0=2*a-b+k;if(c0<=a){if(c0<0){cout<<"FAIL window\n";return 1;}if(c0<xs)look(c0,a,b,z);}}
  // entries of the list
  auto blk=[&](long c,long&st,long&len){if(c==0){st=xs;len=xe-xs;}else if(c>0){st=xe+(c-1)*85;len=85;}else{st=xs+c*85;len=85;}};
  auto cnt=[&](long a,long b){P4 p{0,0,0,0};long n=W0.size();for(long i=a;i<b;i++){if(i==0)continue;p[W0[i>0?i-1:n+i]-'0']++;}return p;};
  for(auto&q:Rl){long st[3],ln[3];for(int i=0;i<3;i++)blk(q[1+i],st[i],ln[i]);P4 dw=add(cnt(q[1],q[2]),cnt(q[2],q[3]),-1);if(dw!=P4{q[4],q[5],q[6],q[7]}){cout<<"FAIL reference word\n";return 1;}
   int xi=q[0]==2?0:2;int oi=2-xi;for(long t1=0;t1<85;t1++)for(long t=0;t<85;t++)for(long k=-30;k<=30;k++){long b=st[1]+t1,u=st[oi]+t,v=2*b-u+k;if(v<st[xi]||v>=st[xi]+ln[xi])continue;if(xi==0)look(v,b,u,z);else look(u,b,v,z);}}
 }
 cout<<"propagation: instances found "<<inst<<", different "<<seen.size()<<", not in the list "<<bad<<", linear squares "<<sq<<endl;if(bad||sq)ok=false;
 cout<<(ok?"closure: ALL CHECKS PASSED":"closure: FAILED")<<endl;return !ok;}
