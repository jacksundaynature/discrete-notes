// own check: pieces, signings, Claim A, Lemma 10. generic arc-consistency solver on half-edge state sets
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long u64;
static const int ST[6][2]={{0,1},{1,0},{0,2},{2,0},{1,2},{2,1}}; // a,s ; bar(i)=i^1
int n,V,E; int nb[24][3],ed[24][3]; int ea[40],eb[40],ha[40],hb[40]; // edge e: black ea slot ha; white eb slot hb
unsigned char PL[64],MI[64]; // image of a state set across plus / minus edge
vector<array<int,3>> tripV;
struct S{unsigned char d[24][3];};
unsigned minus_lo; u64 N; int openE;
bool prop(S&s, unsigned q){ while(q){ int v=__builtin_ctz(q); q&=q-1; unsigned char r[3]={0,0,0}; for(auto&t:tripV) if((s.d[v][0]>>t[0]&1)&&(s.d[v][1]>>t[1]&1)&&(s.d[v][2]>>t[2]&1)) for(int j=0;j<3;j++)r[j]|=1<<t[j];
  if(!r[0])return false; for(int j=0;j<3;j++){ s.d[v][j]=r[j]; int e=ed[v][j]; if(e==openE)continue; int u=nb[v][j]; int k= v==ea[e]?hb[e]:ha[e]; unsigned char im=(N>>e&1)?MI[r[j]]:PL[r[j]]; unsigned char nw=s.d[u][k]&im; if(!nw)return false; if(nw!=s.d[u][k]){s.d[u][k]=nw;q|=1u<<u;} } } return true;}
bool solve(S s,unsigned q){ if(!prop(s,q))return false; int bv=-1,bj=0,bc=99; for(int v=0;v<V;v++)for(int j=0;j<3;j++){int c=__builtin_popcount(s.d[v][j]); if(c>1&&c<bc){bc=c;bv=v;bj=j;}} if(bv<0)return true;
 for(int t=0;t<6;t++)if(s.d[bv][bj]>>t&1){S z=s;z.d[bv][bj]=1<<t; if(solve(z,1u<<bv))return true;} return false;}
bool full(int e){ openE=e; for(int p=0;p<6;p++)for(int q=0;q<6;q++){ if(p!=0)continue; /* colour symmetry: 6 perms act regularly on states */ S s; memset(s.d,63,sizeof s.d); s.d[ea[e]][ha[e]]=1<<p; s.d[eb[e]][hb[e]]=1<<q; if(!solve(s,(1u<<V)-1))return false;} return true;}
bool connMinus(u64 N){ unsigned q=1,done=0; while(q&~done){int v=__builtin_ctz(q&~done);done|=1u<<v;for(int j=0;j<3;j++)if(!(N>>ed[v][j]&1))q|=1u<<nb[v][j];} return q==(1u<<V)-1;}
bool conn3(){ for(int e=-1;e<E;e++)for(int f=e+1;f<E;f++){u64 m=1ull<<f; if(e>=0)m|=1ull<<e; if(!connMinus(m))return false;} return true;}
vector<u64> basis; void pms(int i,unsigned used,u64 m,int inv,vector<pair<u64,int>>&o){ if(i==n){o.push_back({m,inv&1});return;} for(int j=0;j<3;j++){int w=nb[i][j]-n; if(used>>w&1)continue; pms(i+1,used|1u<<w,m|1ull<<(3*i+j),inv+__builtin_popcount(used>>w),o);} }
int main(int ac,char**av){ int sample=ac>1?atoi(av[1]):0; mt19937_64 rng(5); for(int m=0;m<64;m++)for(int t=0;t<6;t++)if(m>>t&1){PL[m]|=1<<(t^1);for(int u=0;u<6;u++)if(ST[t][1]!=ST[u][1])MI[m]|=1<<u;}
 for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(ST[a][0]==ST[b][0]&&ST[b][0]==ST[c][0]&&!(ST[a][1]==ST[b][1]&&ST[b][1]==ST[c][1]))tripV.push_back({a,b,c});
 string line; int gi=0,pcs=0; while(getline(cin,line)){ gi++; stringstream ss(line); ss>>n;V=2*n;E=3*n; vector<int>dg(V,0); for(int i=0;i<n;i++)for(int j=0;j<3;j++){int w;ss>>w;w+=n;int e=3*i+j;nb[i][j]=w;ed[i][j]=e;ea[e]=i;ha[e]=j;eb[e]=w;hb[e]=dg[w];nb[w][dg[w]]=i;ed[w][dg[w]++]=e;}
  if(!conn3())continue; vector<pair<u64,int>>o; pms(0,0,0,0,o); // solve sum_{e in M}x_e + sgn + c =0
  vector<u64> rows; for(auto&p:o)rows.push_back(p.first|1ull<<E|(u64)p.second<<(E+1)); int rk=0; bool bad=false; vector<int>pc; for(int c=0;c<=E;c++){size_t r=rk;while(r<rows.size()&&!(rows[r]>>c&1))r++; if(r==rows.size())continue; swap(rows[r],rows[rk]); for(size_t k=0;k<rows.size();k++)if((int)k!=rk&&(rows[k]>>c&1))rows[k]^=rows[rk]; pc.push_back(c);rk++;} for(size_t k=rk;k<rows.size();k++)if(rows[k])bad=true; if(bad)continue;
  u64 N0=0; for(int k=0;k<rk;k++)if(pc[k]<E&&(rows[k]>>(E+1)&1))N0|=1ull<<pc[k]; for(auto&p:o){ int s=(__builtin_popcountll(p.first&N0)+p.second)&1, s0=(__builtin_popcountll(o[0].first&N0)+o[0].second)&1; assert(s==s0);}
  pcs++; vector<u64> dl(V); for(int v=0;v<V;v++)for(int j=0;j<3;j++)dl[v]|=1ull<<ed[v][j];
  vector<u64> red; int mn=99; long tot=0; u64 cur=N0; for(u64 g=0;g<(1ull<<(V-1));g++){ if(g){cur^=dl[__builtin_ctzll(g)];} tot++; mn=min(mn,__builtin_popcountll(cur)); if(connMinus(cur))red.push_back(cur);} 
  {auto r=red;sort(r.begin(),r.end());assert(unique(r.begin(),r.end())==r.end());}
  size_t all=red.size(); if(ac>3){int p=atoi(av[2]),P=atoi(av[3]);vector<u64>z;for(size_t i=p;i<red.size();i+=P)z.push_back(red[i]);red=z;} long f=0; for(u64 x:red){N=x; for(int e=0;e<E;e++)if(!full(e)){f++;printf("FAIL graph %d N=%llx e=%d\n",gi,x,e);}}
  printf("2n=%d graph#%d PMs=%zu rank=%d(n+2=%d) signings=%ld R-N conn=%zu checked=%zu min|N|=%d fails=%ld\n",V,gi,o.size(),rk,n+2,tot,all,red.size(),mn,f); fflush(stdout);} printf("pieces=%d\n",pcs);}
