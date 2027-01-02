// own check of Claim B: propagate+branch on 6-bit state sets of the half-edges; Heawood from quadratic residues {1,2,4} mod 7
#include <bits/stdc++.h>
using namespace std; typedef array<int,3> T; int ST[6][2]={{0,1},{1,0},{0,2},{2,0},{1,2},{2,1}};
int nb[14][3],bk[14][3]; vector<T> rel[2]; int inS; int RT;
struct S{unsigned char d[14][3];}; unsigned char PL[64];
bool prop(S&s,unsigned q){ while(q){int v=__builtin_ctz(q);q&=q-1; unsigned char r[3]={0,0,0}; for(auto&t:rel[inS>>v&1])if((s.d[v][0]>>t[0]&1)&&(s.d[v][1]>>t[1]&1)&&(s.d[v][2]>>t[2]&1))for(int j=0;j<3;j++)r[j]|=1<<t[j]; if(!r[0])return false;
 for(int j=0;j<3;j++){s.d[v][j]=r[j];int u=nb[v][j];if(u==RT)continue;int k=bk[v][j];unsigned char w=s.d[u][k]&PL[r[j]];if(!w)return false;if(w!=s.d[u][k]){s.d[u][k]=w;q|=1u<<u;}}}return true;}
bool solve(S s,unsigned q){ if(!prop(s,q))return false; int bv=-1,bj=0,bc=99;for(int v=0;v<14;v++)if(v!=RT)for(int j=0;j<3;j++){int c=__builtin_popcount(s.d[v][j]);if(c>1&&c<bc){bc=c;bv=v;bj=j;}} if(bv<0){return true;} for(int t=0;t<6;t++)if(s.d[bv][bj]>>t&1){S z=s;z.d[bv][bj]=1<<t;if(solve(z,1u<<bv))return true;}return false;}
int main(){ for(int m=0;m<64;m++)for(int t=0;t<6;t++)if(m>>t&1)PL[m]|=1<<(t^1); int D[3]={1,2,4}; for(int i=0;i<7;i++)for(int j=0;j<3;j++){int w=7+(i+D[j])%7;nb[i][j]=w;bk[i][j]=j;nb[w][j]=i;bk[w][j]=j;}
 for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++){ set<int>p={ST[a][0],ST[b][0],ST[c][0]},e={ST[a][1],ST[b][1],ST[c][1]}; if(p.size()==1&&e.size()>1)rel[0].push_back({a,b,c}); if(p.size()>1&&!(p.size()==3&&e.size()==3))rel[1].push_back({a,b,c});}
 printf("V %zu R %zu\n",rel[0].size(),rel[1].size()); for(RT=0;RT<14;RT+=9){ long c=0,f=0,all=0,allf=0; for(int s=0;s<1<<14;s++){ if(s>>RT&1)continue; inS=s; for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int d=0;d<6;d++){T t={a,b,d}; bool in=find(rel[1].begin(),rel[1].end(),t)!=rel[1].end(); if(!in&&s!=0)continue; S z;memset(&z,63,sizeof z); for(int j=0;j<3;j++)z.d[nb[RT][j]][bk[RT][j]]=1<<t[j]; bool ok=solve(z,0x3fff&~(1<<RT)); if(in){c++;f+=!ok;} else {all++;allf+=!ok;}}}
 printf("root %d cases %ld failures %ld ; S empty, 36 triples outside R: %ld not realised %ld\n",RT,c,f,all,allf);} }
