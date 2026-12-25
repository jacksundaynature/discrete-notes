// Least weight of a family of positions that covers all windows; pruning by additive tables over blocks of windows (integers only).
// Input: N P M T cap ; blocks: B then sizes ; per window: block, bit, rank, y ; per position: weight c, number, windows.
// Block A gets the share c^A_p >= 0 of M*c_p, with sum_A c^A_p <= M*c_p. f_A(U) = least sum of shares that covers U in A. Then the remaining weight is >= sum_A f_A(U&A)/M.
// Shares: y(p&A) + slack * weight; improved by a subgradient method on sampled states ("rounds").
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <random>
#include <cmath>
using namespace std;typedef unsigned long long u;typedef long long L;
struct S{u a,b,c;int w;};   // three words, up to three blocks (21 bits) in each
static bool lt(const S&x,const S&y){return x.a!=y.a?x.a<y.a:x.b!=y.b?x.b<y.b:x.c!=y.c?x.c<y.c:x.w<y.w;}
static bool eq(const S&x,const S&y){return x.a==y.a&&x.b==y.b&&x.c==y.c;}
int main(int ac,char**av){int rounds=ac>1?atoi(av[1]):0;int N,P,B;L M,T;double cap;if(scanf("%d %d %lld %lld %lf %d",&N,&P,&M,&T,&cap,&B)!=6||M<1||M>1000000||T<1||T>1000000000||N<1||N>189||P<1||B<1||B>9)return 3;vector<int>sz(B);int all=0;for(auto&x:sz){if(scanf("%d",&x)!=1||x<1||x>21)return 3;all+=x;}if(all!=N)return 3;
 vector<int>bl(N),bi(N),rk(N);vector<L>y(N);vector<int>at(N,-1);vector<unsigned>used(B,0);for(int i=0;i<N;i++){if(scanf("%d %d %d %lld",&bl[i],&bi[i],&rk[i],&y[i])!=4||y[i]<0||y[i]>1000000000)return 3;if(bl[i]<0||bl[i]>=B||bi[i]<0||bi[i]>=sz[bl[i]]||(used[bl[i]]>>bi[i]&1)||rk[i]<0||rk[i]>=N||at[rk[i]]>=0)return 3;used[bl[i]]|=1u<<bi[i];at[rk[i]]=i;}
 vector<L>c(P);vector<vector<int>>h(P);vector<vector<unsigned>>m(P,vector<unsigned>(B,0));vector<vector<int>>has(N);vector<S>pm(P);for(int p=0;p<P;p++){int k,x;if(scanf("%lld %d",&c[p],&k)!=2||c[p]<0||k<1||c[p]>90000000/M)return 3; // at most 22 terms M*c are added in a table: below 2^31
  pm[p]={0,0,0,0};while(k--){if(scanf("%d",&x)!=1||x<0||x>=N)return 3;h[p].push_back(x);m[p][bl[x]]|=1u<<bi[x];has[x].push_back(p);u*w=bl[x]/3==0?&pm[p].a:bl[x]/3==1?&pm[p].b:&pm[p].c;*w|=1ull<<(21*(bl[x]%3)+bi[x]);}}
 vector<vector<double>>sh(P,vector<double>(B,0));for(int p=0;p<P;p++){L s=0;for(int x:h[p]){sh[p][bl[x]]+=y[x];s+=y[x];}if(s>M*c[p])return 3;for(int A=0;A<B;A++)sh[p][A]+=double(M*c[p]-s)*__builtin_popcount(m[p][A])/h[p].size();}
 vector<vector<int>>f(B),ar(B);vector<vector<uint8_t>>mr(B);vector<vector<L>>is(P,vector<L>(B));
 auto build=[&](bool arg){for(int p=0;p<P;p++){L s=0;for(int A=0;A<B;A++){is[p][A]=m[p][A]?max(0LL,(L)floor(sh[p][A]-1e-3)):0;s+=is[p][A];}if(s>M*c[p]){fprintf(stderr,"share\n");exit(3);}}
  for(int A=0;A<B;A++){size_t n=(size_t)1<<sz[A];f[A].assign(n,0);if(arg)ar[A].assign(n,-1);vector<vector<pair<unsigned,pair<int,int>>>>by(sz[A]);for(int p=0;p<P;p++)for(int b=0;b<sz[A];b++)if(m[p][A]>>b&1)by[b].push_back({m[p][A],{(int)min<L>(is[p][A],1<<30),p}});
   for(auto&v:by){sort(v.begin(),v.end(),[](auto&x,auto&y){return x.first!=y.first?x.first<y.first:x.second.first<y.second.first;});v.erase(unique(v.begin(),v.end(),[](auto&x,auto&y){return x.first==y.first;}),v.end());}
   for(size_t U=1;U<n;U++){int b=31-__builtin_clz((unsigned)U),z=INT32_MAX,q=-1;for(auto&t:by[b]){int v=t.second.first+f[A][U&~t.first];if(v<z){z=v;q=t.second.second;}}f[A][U]=z;if(arg)ar[A][U]=q;}}};
 for(int A=0;A<B;A++){size_t n=(size_t)1<<sz[A];mr[A].assign(n,255);vector<int>r(sz[A]);for(int i=0;i<N;i++)if(bl[i]==A)r[bi[i]]=rk[i];for(size_t U=1;U<n;U++){int b=__builtin_ctz((unsigned)U);mr[A][U]=min<int>(r[b],mr[A][U&(U-1)]);}}
 const u K=(1u<<21)-1;auto get=[&](const S&s,int A){u w=A<3?s.a:A<6?s.b:s.c;return (unsigned)(w>>(21*(A%3))&K);};auto bound=[&](const S&s){L r=0;for(int A=0;A<B;A++)r+=f[A][get(s,A)];return r;};auto next=[&](const S&s){int r=255;for(int A=0;A<B;A++)r=min<int>(r,mr[A][get(s,A)]);return r;};
 S full={0,0,0,0};for(int p=0;p<P;p++){full.a|=pm[p].a;full.b|=pm[p].b;full.c|=pm[p].c;}
 build(rounds>0);printf("root bound %.1f of %lld\n",double(bound(full))/M,T);
 if(rounds){ // sampled states: cheap partial covers in the order of the search
  mt19937 g(7);vector<S>sm;auto sample=[&](){sm.clear();for(int t=0;t<300;t++){S s=full;int steps=1+g()%6;while(steps--){int r=next(s);if(r==255)break;auto&H=has[at[r]];int bp=-1;L bv=0;for(int tr=0;tr<6;tr++){int p=H[g()%H.size()];S q={s.a&~pm[p].a,s.b&~pm[p].b,s.c&~pm[p].c,s.w+(int)c[p]};L v=q.w*M+bound(q);if(bp<0||v<bv){bv=v;bp=p;}}int p=bp;s={s.a&~pm[p].a,s.b&~pm[p].b,s.c&~pm[p].c,s.w+(int)c[p]};}if(s.w<T)sm.push_back(s);}};
  sample();vector<vector<double>>avg=sh;double best=-1;vector<vector<double>>bs=sh;for(int it=0;it<rounds;it++){if(it%10==9)sample();double val=0;vector<vector<double>>gr(P,vector<double>(B,0));for(auto&s:sm){val+=double(bound(s))/M+s.w;for(int A=0;A<B;A++){unsigned U=get(s,A);while(U){int p=ar[A][U];gr[p][A]+=1;U&=~m[p][A];}}}val/=sm.size();if(it%10==0||it==rounds-1)printf("round %d mean bound %.1f root %.1f\n",it,val,double(bound(full))/M);
   double st=0.02*M*T/110000*20/(1+it*.15)/sm.size();for(int p=0;p<P;p++){double me=0;int n=0;for(int A=0;A<B;A++)if(m[p][A]){me+=gr[p][A];n++;}if(n<2)continue;me/=n;vector<double>v;for(int A=0;A<B;A++)if(m[p][A]){sh[p][A]+=st*(gr[p][A]-me)*50;v.push_back(sh[p][A]);}
     sort(v.rbegin(),v.rend());double cs=0,th=0;double C=double(M)*c[p];for(size_t i=0;i<v.size();i++){cs+=v[i];double t=(cs-C)/(i+1);if(v[i]-t>0)th=t;}for(int A=0;A<B;A++)if(m[p][A])sh[p][A]=max(0.,sh[p][A]-th);}
   build(true);}
  for(auto&v:ar)vector<int>().swap(v);printf("root bound %.1f\n",double(bound(full))/M);}
 fflush(stdout);
 vector<vector<S>>l(N);vector<size_t>lim(N,1<<16);auto sq=[&](vector<S>&v){sort(v.begin(),v.end(),lt);v.erase(unique(v.begin(),v.end(),eq),v.end());};l[0].push_back(full);double tot=0;size_t cur=0,peak=0;L best=-1;
 for(int k=0;k<N;k++){sq(l[k]);tot+=l[k].size();for(auto&s:l[k])for(int p:has[at[k]]){L w=s.w+c[p];if(w>=T)continue;S t={s.a&~pm[p].a,s.b&~pm[p].b,s.c&~pm[p].c,(int)w};if(!(t.a|t.b|t.c)){if(best<0||w<best)best=w;continue;}if(w*M+bound(t)>=T*M)continue;int r=next(t);l[r].push_back(t);if(l[r].size()>lim[r]){sq(l[r]);lim[r]=max<size_t>(1<<16,l[r].size()*3/2);cur=0;for(auto&v:l)cur+=v.size();peak=max(peak,cur);if(cur>cap){printf("too many states at %d, total %.0f\n",k,tot);return 2;}}}
  vector<S>().swap(l[k]);}
 if(best<0)printf("no family of weight < %lld, states %.0f, most at one time %zu\n",T,tot,peak);else printf("least weight %lld (< %lld), states %.0f\n",best,T,tot);return best>=0;}
