// Strip of h rows, bars of k cells in the directions (1,0),(0,1),(1,1). Layered graph of the columns, cell by cell.
// Digit of a row (5 bits): r1+k*r3 free cell with r1, r3 uncovered cells just before it (directions 1, 3); k*k+j covered, j=0..k-2 cells of a horizontal bar after it;
// k*k+k-2+j covered, j=1..k-2 cells of a (1,1) bar after it. Runs of direction 2/3 are 0 when every window they control leaves the strip; cells beyond the top row are not counted.
// Key in layer y: V, D (4 bits each, highest), rows y,..,h-1,0,..,y-1. For fixed V, D, row y and a fixed choice the next index increases with the key: steps of one byte.
// usage: strip k h cap(millions) count | build FILE | run FILE | dump FILE. The certificate is tested by strip_check.cpp, which does not use this program or its FILE.
//  run: stdin "maxsweeps period tol w..." (w: h weights of direction 1, h+k-1 weights for the first rows -(k-1)..h-1 of directions 2, 3)
//  dump: stdin "sweeps period mu w...", writes FILE.pot (keys of layer 0, potentials)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <climits>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <thread>
#include <atomic>
#include <string>
using namespace std;typedef uint64_t u;struct O{int P,V,D,w;};static int k,h,e_=0; // k may be given as "k,e": in the e lowest and e highest rows the runs of direction 1 are always 0 (conditions dropped, so the bound stays valid)
static int run_(int y,int r){return r>0&&y-r<=h-k?r:0;} // a run of r cells ending just before row y
static int opts(int y,int I,int V,O*o){int n=0,no=2*h+k-1,K=k*k;bool fi=I>=K,fv=V>=k;auto B=[&](int s){return h+s+k-1;};auto F=[&](int left){left=min(left,h-1-y);return left>0?k+left-1:0;};
 if(fi&&fv)return 0;if(fi){int j=I-K;if(j<=k-2)o[n++]={j>0?K+j-1:0,0,0,no};else o[n++]={0,0,F(j-(k-2)),no};return n;}if(fv){o[n++]={0,F(V-k),0,no};return n;}
 int r1=I%k,r3=I/k;if(r1<k-1&&r3<k-1&&V<k-1)o[n++]={r1+1,run_(y+1,V+1),run_(y+1,r3+1),no};
 o[n++]={K+k-2,0,0,y};if(F(k-1)){o[n++]={0,F(k-1),0,B(y)};o[n++]={0,0,F(k-1),B(y)};}else o[n++]={0,0,0,B(y)};
 if(y==0)for(int m=1;m<k;m++){int f=F(k-1-m);o[n++]={0,f,0,B(-m)};if(f)o[n++]={0,0,f,B(-m)};}return n;}
static int join(int y,int P,int D){int K=k*k;if(P<K&&(y<e_||y>=h-e_))P=0;if(P>=K)return D>=k?-1:P;if(D>=k)return D==k?K:K+k-2+(D-k);return P+k*D;}
static int sh;static u rm;struct G{int I,V,D;};static G dec(u q){return{(int)(q>>(5*(h-1))&31),(int)(q>>(sh+4)),(int)(q>>sh&15)};}
static int targets(int y,G g,pair<u,int>*t){O o[20];int n=opts(y,g.I,g.V,o),m=0;for(int i=0;i<n;i++){int J=join(y,o[i].P,g.D);if(J<0)continue;t[m++]={(u)o[i].V<<(sh+4)|(u)o[i].D<<sh|(u)J,o[i].w};}return m;}
static size_t CAP; // the reserve is virtual only; the merge is done backwards inside nx, without a buffer
static vector<u> layer(const vector<u>&c,int y){vector<u>nx,z;nx.reserve(CAP);pair<u,int>t[20];for(size_t a=0;a<c.size();){size_t b=min(c.size(),a+3000000);z.clear();u gk=~0ull;int n=0;for(size_t i=a;i<b;i++){u top=c[i]&~rm;if(top!=gk){gk=top;n=targets(y,dec(c[i]),t);}for(int j=0;j<n;j++)z.push_back(t[j].first|(c[i]&rm)<<5);}
  sort(z.begin(),z.end());z.erase(unique(z.begin(),z.end()),z.end());size_t m=0,p=0;for(u q:z){while(p<nx.size()&&nx[p]<q)p++;if(p==nx.size()||nx[p]!=q)z[m++]=q;}z.resize(m);size_t i=nx.size(),j=m;if(i+m>CAP){puts("CAP");exit(2);}nx.resize(i+m);for(size_t e=i+m;j>0;)nx[--e]=(i>0&&nx[i-1]>z[j-1])?nx[--i]:z[--j];a=b;}return nx;}
struct Bl{u a,b;uint32_t o,n;};struct Op{u off;uint32_t t0;int32_t w;};
template<class A>static void wr(FILE*f,const vector<A>&x){u n=x.size();if(fwrite(&n,8,1,f)!=1||fwrite(x.data(),sizeof(A),n,f)!=n){puts("WRITE");exit(3);}}
template<class A>static void rd(FILE*f,vector<A>&x){u n;if(fread(&n,8,1,f)!=1){puts("READ");exit(3);}x.resize(n);if(fread(x.data(),sizeof(A),n,f)!=n){puts("READ");exit(3);}}
int main(int c,char**v){if(c<5)return 3;if(sscanf(v[1],"%d,%d",&k,&e_)<1||e_<0)return 3;h=atoi(v[2]);size_t cap=atof(v[3])*1e6;CAP=cap;string md=v[4];if(k<3||k>5||h<2||h>11||(md!="count"&&c!=6))return 3;sh=5*h;rm=((u)1<<(5*(h-1)))-1;int nw=2*h+k-1;
 if(md=="count"||md=="build"){vector<u>all={0},fr={0};size_t big=0;while(!fr.empty()){vector<u>cur=fr;for(int y=0;y<h;y++){cur=layer(cur,y);big=max(big,cur.size());if(cur.size()>cap){printf("CAP k %d h %d layer %d column states so far %zu\n",k,h,y,all.size());return 2;}}vector<u>nn,m;set_difference(cur.begin(),cur.end(),all.begin(),all.end(),back_inserter(nn));m.reserve(all.size()+nn.size());merge(all.begin(),all.end(),nn.begin(),nn.end(),back_inserter(m));all.swap(m);fr.swap(nn);if(all.size()>cap){puts("CAP");return 2;}}
  if(md=="count"){printf("k %d h %d states %zu largest layer of new states %zu\n",k,h,all.size(),big);return 0;}
  FILE*fo=fopen(v[5],"wb");if(!fo)return 3;vector<u>K=all;double ed=0,bytes=0,tot=0;for(int y=0;y<h;y++){vector<u>nx=y<h-1?layer(K,y):all;if(nx.size()>cap||nx.size()>4000000000u){puts("CAP");return 2;}big=max(big,nx.size());vector<Bl>bl;vector<Op>op;vector<uint8_t>st;st.reserve(K.size()*3);pair<u,int>t[20];
    for(size_t a=0;a<K.size();){u top=K[a]&~rm;size_t b=a;while(b<K.size()&&b<a+65536&&(K[b]&~rm)==top)b++;int n=targets(y,dec(K[a]),t);bl.push_back({a,b,(uint32_t)op.size(),(uint32_t)n});for(int j=0;j<n;j++){size_t p=lower_bound(nx.begin(),nx.end(),t[j].first|(K[a]&rm)<<5)-nx.begin();op.push_back({st.size(),(uint32_t)p,t[j].second});for(size_t i=a;i<b;i++){u q=t[j].first|(K[i]&rm)<<5;size_t p0=p;while(p<nx.size()&&nx[p]<q)p++;if(p==nx.size()||nx[p]!=q){puts("BUG");return 3;}if(i>a){size_t d=p-p0-1;if(d<255)st.push_back(d);else{st.push_back(255);uint32_t e=d;for(int z=0;z<4;z++)st.push_back(e>>(8*z)&255);}}}ed+=b-a;}a=b;}
    u n=K.size();tot+=n;if(fwrite(&n,8,1,fo)!=1)return 3;wr(fo,bl);wr(fo,op);wr(fo,st);bytes+=st.size();K.swap(nx);}
  wr(fo,all);if(fclose(fo))return 3;printf("built k %d h %d states %zu edges %.0f bytes %.0f states in all layers %.0f largest %zu\n",k,h,all.size(),ed,bytes,tot,big);return 0;}
 FILE*fi=fopen(v[5],"rb");if(!fi)return 3;vector<vector<Bl>>bl(h);vector<vector<Op>>op(h);vector<vector<uint8_t>>st(h),ch(h);vector<size_t>sz(h+1);size_t mx=0;for(int y=0;y<h;y++){u n;if(fread(&n,8,1,fi)!=1)return 3;sz[y]=n;mx=max(mx,sz[y]);rd(fi,bl[y]);rd(fi,op[y]);rd(fi,st[y]);if(md=="run")ch[y].assign(n,0);}
 vector<u>keys;if(md=="dump")rd(fi,keys);fclose(fi);size_t N=sz[h]=sz[0];printf("k %d h %d states %zu largest %zu\n",k,h,N,mx);fflush(stdout);
 int w[40]={0};vector<int32_t>f(N,0),f0(N),A(mx),B(mx);const int32_t INF=1<<30;int sw,pe;long long tol;
 auto lay=[&](int y,const int32_t*q,int32_t*r){atomic<size_t>nx(0);auto go=[&]{for(;;){size_t i=nx.fetch_add(8);if(i>=bl[y].size())return;for(size_t e=min(i+8,bl[y].size());i<e;i++){const Bl&x=bl[y][i];uint8_t*cc=md=="run"?ch[y].data():0;for(u s=x.a;s<x.b;s++)r[s]=INF;for(uint32_t j=0;j<x.n;j++){const Op&o=op[y][x.o+j];const uint8_t*p=st[y].data()+o.off;u t=o.t0;int32_t ww=w[o.w];for(u s=x.a;;){int32_t z=q[t]+ww;if(z<r[s]){r[s]=z;if(cc)cc[s]=j;}if(++s>=x.b)break;uint32_t d=*p++;if(d==255){d=p[0]|p[1]<<8|p[2]<<16|(uint32_t)p[3]<<24;p+=4;}t+=d+1;}}}}};thread t(go);go();t.join();};
 auto col=[&](long long&of){int32_t*q=A.data(),*r=B.data();copy(f.begin(),f.end(),q);for(int y=h-1;y>=0;y--){lay(y,q,r);swap(q,r);}int32_t mn=*min_element(q,q+N);of+=mn;for(size_t s=0;s<N;s++)f[s]=q[s]>=INF/2?INF/2:q[s]-mn;};
 auto rw=[&]{for(int i=0;i<nw;i++)if(scanf("%d",w+i)!=1||w[i]<0||w[i]>20000000)return false;return true;};
 if(md=="dump"){long long mu;if(scanf("%d %d %lld",&sw,&pe,&mu)!=3||sw<0||pe<1||pe>10000||mu<1||mu>1000000||pe*mu>1000000000||!rw())return 3;vector<uint8_t>dk(N,0);vector<int32_t>p(N,INT32_MAX);long long of=0;for(int i=0;i<=sw+pe;i++){if(i==sw){f0=f;of=0;}if(i>=sw&&i<sw+pe)for(size_t s=0;s<N;s++)if(f[s]<INF/2)p[s]=min<long long>(p[s],f[s]+of-(i-sw)*mu);if(i==sw+pe)break;col(of);for(size_t s=0;s<N;s++)if(f[s]>=INF/2&&!dk[s]){if(i>250){puts("DEPTH");return 3;}dk[s]=i+1;}}
  long long a=LLONG_MAX;int32_t mn=INT32_MAX,mp=INT32_MIN;int dm=0;size_t nd=0;for(size_t s=0;s<N;s++)if(!dk[s]){a=min(a,(long long)f[s]-f0[s]+of);mn=min(mn,p[s]);mp=max(mp,p[s]);}else{nd++;dm=max(dm,(int)dk[s]);}for(size_t s=0;s<N;s++)p[s]=dk[s]?INF/2-dk[s]*mu:p[s]-mn;
  printf("gain over %d columns %lld needed %lld ; live potentials 0..%d ; states without infinite path %zu depth %d\n",pe,a,mu*pe,mp-mn,nd,dm);FILE*o=fopen((string(v[5])+".pot").c_str(),"wb");if(!o)return 3;wr(o,keys);wr(o,p);return fclose(o)?3:a>=mu*pe?0:1;}
 while(scanf("%d %d %lld",&sw,&pe,&tol)==3){if(pe<1||sw<pe||!rw())return 3;long long of=0;double lo=0,hi=0;int i=0;size_t dead=0;
  while(i<sw){f0=f;of=0;for(int j=0;j<pe;j++,i++)col(of);long long a=LLONG_MAX,b=LLONG_MIN;dead=0;for(size_t s=0;s<N;s++){if(f[s]>=INF/2){dead++;continue;}long long d=(long long)f[s]-f0[s]+of;a=min(a,d);b=max(b,d);}lo=double(a)/pe;hi=double(b)/pe;if(b-a<=tol*pe)break;}
  printf("%.6f %.6f %d %zu |",lo,hi,i,dead);unordered_map<size_t,int>seen;vector<vector<int>>cn;size_t s=min_element(f.begin(),f.end())-f.begin();
  while(!seen.count(s)){seen[s]=cn.size();vector<int>q(nw+1,0);u z=s;for(int y=0;y<h;y++){size_t l=upper_bound(bl[y].begin(),bl[y].end(),z,[](u x,const Bl&q){return x<q.a;})-bl[y].begin()-1;const Bl&x=bl[y][l];const Op&o=op[y][x.o+ch[y][z]];const uint8_t*p=st[y].data()+o.off;u t=o.t0;for(u e=x.a;e<z;e++){uint32_t d=*p++;if(d==255){d=p[0]|p[1]<<8|p[2]<<16|(uint32_t)p[3]<<24;p+=4;}t+=d+1;}q[o.w]++;z=t;}cn.push_back(q);s=z;}
  printf(" %d",(int)cn.size()-seen[s]);for(int j=0;j<nw;j++){int q=0;for(size_t e=seen[s];e<cn.size();e++)q+=cn[e][j];printf(" %d",q);}puts("");fflush(stdout);}
}
