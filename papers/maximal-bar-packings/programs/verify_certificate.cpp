// Checks certificate_24_41.txt; the notation is that of Section 3 of paper.md. The certificate is the only input.
// Patterns are compared exactly (3 bits per cell); no two patterns are identified by a hash value.
// Stage 1: S >= 0 for every legal 4x5 window.
// Stage 2: R >= 0 for every legal 6x6 window. Pruning uses only S >= 0 and |E| <= Emax.
// Usage: verify_certificate <certificate> [threads] [control] [file]
//   control 0: none; with a file name, the windows with R = 0 are written there, sorted, one per line (used in Section 6)
//   control 1: the constant 1795740 raised by 1;  control 2: one record of E raised by 1;
//   control 3: the constant 4155 raised by 1;     control 4: the sign of one record of A changed.
#include <iostream>
#include <fstream>
#include <map>
#include <string>
#include <vector>
#include <atomic>
#include <thread>
#include <mutex>
#include <algorithm>
#include <cstdlib>
using i64=long long; using K=unsigned __int128; using std::vector; using std::string;
static const string AL=".<=>^|v"; // 0..6
struct Pat{int h,w; vector<int> a; int&at(int r,int c){return a[r*w+c];} int at(int r,int c)const{return a[r*w+c];}};
static int mLR(int v){return v==1?3:v==3?1:v;} static int mUD(int v){return v==4?6:v==6?4:v;} static int mTR(int v){return v==0?0:v<4?v+3:v-3;}
Pat LR(const Pat&p){Pat q=p;for(int r=0;r<p.h;r++)for(int c=0;c<p.w;c++)q.at(r,p.w-1-c)=mLR(p.at(r,c));return q;}
Pat UD(const Pat&p){Pat q=p;for(int r=0;r<p.h;r++)for(int c=0;c<p.w;c++)q.at(p.h-1-r,c)=mUD(p.at(r,c));return q;}
Pat TR(const Pat&p){Pat q{p.w,p.h,p.a};for(int r=0;r<p.h;r++)for(int c=0;c<p.w;c++)q.at(c,r)=mTR(p.at(r,c));return q;}
K key(const Pat&p){K k=1;for(int v:p.a)k=(k<<3)|v;return k;} Pat sub(const Pat&p,int r0,int c0,int h,int w){Pat q{h,w,{}};for(int r=0;r<h;r++)for(int c=0;c<w;c++)q.a.push_back(p.at(r0+r,c0+c));return q;}
struct Map{ vector<K> k;vector<i64> v;size_t m=0,n=0; void init(size_t N){m=1;while(m<2*N+16)m*=2;k.assign(m,0);v.assign(m,0);m--;} size_t slot(K x)const{unsigned long long y=(unsigned long long)x^((unsigned long long)(x>>64)*0x9FB21C651E98DF25ULL);y*=0xC2B2AE3D27D4EB4FULL;y^=y>>31;size_t p=y&m;while(k[p]&&k[p]!=x)p=(p+1)&m;return p;} void put(K x,i64 z){size_t p=slot(x);if(k[p]){if(v[p]!=z){std::cerr<<"inconsistent table\n";exit(3);}return;}k[p]=x;v[p]=z;n++;} i64 get(K x)const{size_t p=slot(x);return k[p]?v[p]:0;} bool has(K x)const{return k[slot(x)]!=0;} };
Map F,A,B,C,E,ST; i64 K0=1795740,C0=4155; i64 Emax=0;
bool legalNext(int l,int left,int left2,int up,int up2){ // -1 = outside the window
 if(left>=0){ if((left==1)!=(l==2)) return false; if((left==2)!=(l==3)) return false; if(left2==0&&left==0&&l==0) return false; }
 if(up>=0){ if((up==4)!=(l==5)) return false; if((up==5)!=(l==6)) return false; if(up2==0&&up==0&&l==0) return false; } return true; }
i64 N4(const Pat&v){int cov=0;for(int x:v.a)cov+=x!=0;i64 t=0;Pat u=v;for(int i=0;i<2;i++){t+=2*(F.get(key(sub(u,0,0,3,4)))-F.get(key(sub(u,1,0,3,4))));u=TR(v);}return 100*(12*cov-112)-t;}
i64 Sval(const Pat&w){Pat L=sub(w,0,0,4,4),R=sub(w,0,1,4,4);return 100*(N4(L)+N4(R))-A.get(key(sub(w,0,0,3,5)))+A.get(key(sub(w,1,0,3,5)))-B.get(key(L))+B.get(key(R))-C.get(key(L))-C.get(key(R))-C0;}
template<class Fn> void enumerate(int h,int w,Pat&p,int i,Fn fn){ if(i==h*w){fn(p);return;} int r=i/w,c=i%w; for(int l=0;l<7;l++) if(legalNext(l,c?p.at(r,c-1):-1,c>1?p.at(r,c-2):-1,r?p.at(r-1,c):-1,r>1?p.at(r-2,c):-1)){p.at(r,c)=l;enumerate(h,w,p,i+1,fn);} }
int main(int ac,char**av){ int nt=ac>2?atoi(av[2]):4; int tamper=ac>3?atoi(av[3]):0; std::ifstream f(av[1]); string t,s;i64 v; vector<std::tuple<char,string,i64>> L; while(f>>t>>s>>v)L.push_back({t[0],s,v});
 if(tamper==1)K0+=1; if(tamper==2)for(auto&x:L)if(std::get<0>(x)=='E'&&std::get<1>(x)==".|<=>..v..<==>..^..<=>|.=>..v^")std::get<2>(x)+=1; if(tamper==3)C0+=1; if(tamper==4){int c=0;for(auto&x:L)if(std::get<0>(x)=='A'&&++c==40000)std::get<2>(x)*=-1;} 
 std::map<char,i64> cnt;for(auto&x:L)cnt[std::get<0>(x)]++; F.init(cnt['F']*4);A.init(cnt['A']*4);B.init(cnt['B']*4);C.init(cnt['C']*8);E.init(cnt['E']*4);
 for(auto&x:L){char k=std::get<0>(x);const string&q=std::get<1>(x);i64 z=std::get<2>(x);int w=k=='A'?5:k=='E'?6:4;Pat p{(int)q.size()/w,w,{}};for(char ch:q)p.a.push_back((int)AL.find(ch)); int sl=k=='B'?-1:1,su=(k=='B'||k=='C')?1:-1; Map&M=k=='F'?F:k=='A'?A:k=='B'?B:k=='C'?C:E; Pat im[4]={p,LR(p),UD(p),LR(UD(p))};int sg[4]={1,sl,su,sl*su};for(int i=0;i<4;i++){M.put(key(im[i]),sg[i]*z);if(k=='C')M.put(key(TR(im[i])),-sg[i]*z);} if(k=='E')Emax=std::max(Emax,std::llabs(z));}
 // stage 1
 vector<Pat> w45;{Pat p{4,5,vector<int>(20)};enumerate(4,5,p,0,[&](const Pat&q){w45.push_back(q);});} vector<i64> sv(w45.size()); std::atomic<size_t> pos{0};{vector<std::thread> th;for(int i=0;i<nt;i++)th.emplace_back([&]{size_t a;while((a=pos.fetch_add(4096))<w45.size())for(size_t j=a;j<std::min(w45.size(),a+4096);j++)sv[j]=Sval(w45[j]);});for(auto&x:th)x.join();}
 i64 mn=*std::min_element(sv.begin(),sv.end()),z0=std::count(sv.begin(),sv.end(),0),neg=0;for(i64 x:sv)neg+=x<0; std::cout<<"stage 1: 4x5 windows "<<w45.size()<<" minimum S "<<mn<<" (S=0: "<<z0<<", negative: "<<neg<<")\n"<<std::flush; if(neg){std::cout<<"REJECTED (stage 1)\n";return 1;}
 // stage 2: a violation needs 41*sum(S) < K0+4*Emax
 i64 lim=(K0+4*Emax)/41+1; size_t kp=0;for(i64 x:sv)kp+=x<=lim; ST.init(kp);for(size_t j=0;j<sv.size();j++)if(sv[j]<=lim)ST.put(key(w45[j]),sv[j]+1); // +1 distinguishes the value 0 from an absent key
 vector<Pat> tops;for(size_t j=0;j<sv.size();j++)if(sv[j]<=lim)tops.push_back(w45[j]); // start with the upper right 4x5 window, then add the left column and two rows
 vector<vector<int>> rows;{Pat p{1,6,vector<int>(6)};enumerate(1,6,p,0,[&](const Pat&q){rows.push_back(q.a);});}
 vector<vector<int>> cols;{Pat p{4,1,vector<int>(4)};enumerate(4,1,p,0,[&](const Pat&q){cols.push_back(q.a);});}
 // rows that may follow a given row
 std::map<vector<int>,vector<const vector<int>*>> nxt;for(auto&u:rows)for(auto&l:rows){bool g=true;for(int c=0;c<6;c++)if((u[c]==4)!=(l[c]==5)||(u[c]==5)!=(l[c]==6))g=false;if(g)nxt[u].push_back(&l);}
 std::atomic<i64> leaves{0},viol{0},eq{0};std::atomic<i64> gm{(i64)4e18};pos=0; vector<string> zero;std::mutex mx; vector<std::thread> th; for(int ti=0;ti<nt;ti++)th.emplace_back([&]{ i64 lv=0,vi=0,e0=0,lm=4e18; Pat W{6,6,vector<int>(36)};
   auto sq=[&](const Pat&P,int r,int c,i64&sum){K k=1;for(int i=0;i<4;i++)for(int j=0;j<5;j++)k=(k<<3)|P.at(r+i,c+j);i64 x=ST.get(k);if(!x)return false;sum+=x-1;return sum<=lim;}; auto sqT=[&](const Pat&P,int r,int c,i64&sum){K k=1;for(int j=0;j<4;j++)for(int i=0;i<5;i++)k=(k<<3)|mTR(P.at(r+i,c+j));i64 x=ST.get(k);if(!x)return false;sum+=x-1;return sum<=lim;};
   size_t a;while((a=pos.fetch_add(64))<tops.size())for(size_t j=a;j<std::min(tops.size(),a+64);j++){ i64 s0=0; for(int r=0;r<4;r++)for(int c=0;c<5;c++)W.at(r,c+1)=tops[j].at(r,c); if(!sq(W,0,1,s0))continue;
     for(auto&cl:cols){ bool ok=true;for(int r=0;r<4&&ok;r++){ int l=cl[r],n1=W.at(r,1),n2=W.at(r,2); if((l==1)!=(n1==2)||(l==2)!=(n1==3)||(!l&&!n1&&!n2))ok=false; W.at(r,0)=l;} if(!ok)continue; i64 s1=s0;if(!sq(W,0,0,s1))continue;
      for(auto*p4:nxt.at({W.at(3,0),W.at(3,1),W.at(3,2),W.at(3,3),W.at(3,4),W.at(3,5)})){ auto&R4=*p4; bool g=true;for(int c=0;c<6&&g;c++)g=legalNext(R4[c],-1,-1,W.at(3,c),W.at(2,c));if(!g)continue;for(int c=0;c<6;c++)W.at(4,c)=R4[c]; i64 s2=s1;if(!sq(W,1,0,s2)||!sq(W,1,1,s2)||!sqT(W,0,0,s2)||!sqT(W,0,1,s2)||!sqT(W,0,2,s2))continue;
       for(auto*p5:nxt.at(R4)){ auto&R5=*p5; bool g2=true;for(int c=0;c<6&&g2;c++)g2=legalNext(R5[c],-1,-1,W.at(4,c),W.at(3,c));if(!g2)continue;for(int c=0;c<6;c++)W.at(5,c)=R5[c]; i64 s3=s2;if(!sq(W,2,0,s3)||!sq(W,2,1,s3)||!sqT(W,1,0,s3)||!sqT(W,1,1,s3)||!sqT(W,1,2,s3))continue;
        lv++; K k1=1,k2=1,k3=1,k4=1;for(int r=0;r<5;r++)for(int c=0;c<6;c++){k1=(k1<<3)|W.at(r,c);k2=(k2<<3)|W.at(r+1,c);k3=(k3<<3)|mTR(W.at(c,r));k4=(k4<<3)|mTR(W.at(c,r+1));} i64 rc=41*s3-K0-E.get(k1)+E.get(k2)-E.get(k3)+E.get(k4); lm=std::min(lm,rc);vi+=rc<0;e0+=rc==0; if(rc==0){string z;for(int x:W.a)z+=AL[x];std::lock_guard<std::mutex> g3(mx);zero.push_back(z);} } } } }
   leaves+=lv;viol+=vi;eq+=e0;i64 o=gm;while(lm<o&&!gm.compare_exchange_weak(o,lm)); }); for(auto&x:th)x.join();
 std::cout<<"stage 2: 6x6 windows left after pruning "<<leaves<<" minimum R "<<gm<<" (R=0: "<<eq<<", negative: "<<viol<<")\n"<<(viol?"REJECTED (stage 2)":"ACCEPTED: density at least 24/41")<<"\n"; if(ac>4){std::sort(zero.begin(),zero.end());std::ofstream o(av[4]);for(auto&z:zero)o<<z<<"\n";} return viol?1:0; }
