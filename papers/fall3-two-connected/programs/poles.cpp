// Lemma (poles): Heawood graph F, vertex 0 deleted, any subset S of the other 13 vertices replaced by poles: every boundary state in R is realised.
// R: own colours (p1,p2,p3) not all equal, seen (e1,e2,e3), e_i != p_i, and not (both p and e have three different values).
#include <bits/stdc++.h>
using namespace std;int O[6],S_[6],ID[3][3],RP[6];bool VR[6][6][6],PR[6][6][6];int inc[14][3],E[21][2],st[21][2];int P;bool dn[14];
bool rec(int left){if(!left)return true;int bv=-1,bc=999;
 auto en=[&](int v,vector<array<int,3>>&o){o.clear();int f[3];for(int j=0;j<3;j++){int h=inc[v][j];f[j]=st[h>>1][h&1]>=0?st[h>>1][h&1]:st[h>>1][1-(h&1)]>=0?RP[st[h>>1][1-(h&1)]]:-1;}
  for(int a=0;a<6;a++)if(f[0]<0||f[0]==a)for(int b=0;b<6;b++)if(f[1]<0||f[1]==b)for(int c=0;c<6;c++)if((f[2]<0||f[2]==c)&&(P>>v&1?PR[a][b][c]:VR[a][b][c]))o.push_back({a,b,c});};
 vector<array<int,3>>o,best;for(int v=1;v<14;v++)if(!dn[v]){bool any=false;for(int j=0;j<3;j++){int h=inc[v][j];if(st[h>>1][0]>=0||st[h>>1][1]>=0)any=true;}if(!any)continue;en(v,o);if(o.empty())return false;if((int)o.size()<bc){bc=o.size();bv=v;best=o;}}
 int v=bv,sv[3];for(int j=0;j<3;j++)sv[j]=st[inc[v][j]>>1][inc[v][j]&1];dn[v]=true;for(auto&t:best){for(int j=0;j<3;j++)st[inc[v][j]>>1][inc[v][j]&1]=t[j];if(rec(left-1))return true;}
 for(int j=0;j<3;j++)st[inc[v][j]>>1][inc[v][j]&1]=sv[j];dn[v]=false;return false;}
int main(){int k=0;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b){O[k]=a;S_[k]=b;ID[a][b]=k++;}for(int i=0;i<6;i++)RP[i]=ID[S_[i]][O[i]];
 int cls=0;for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++){int p=1<<O[a]|1<<O[b]|1<<O[c],e=1<<S_[a]|1<<S_[b]|1<<S_[c];int qp=__builtin_popcount(p),qe=__builtin_popcount(e);VR[a][b][c]=qp==1&&qe==2;PR[a][b][c]=qp>=2&&!(qp==3&&qe==3);cls+=PR[a][b][c];}
 int c[14]={0};for(int i=0;i<7;i++){int d[3]={0,1,3};for(int j=0;j<3;j++){int e=3*i+j,y=7+(i+d[j])%7;E[e][0]=i;E[e][1]=y;inc[i][c[i]++]=2*e;inc[y][c[y]++]=2*e+1;}}
 long t=0,f=0;for(int s=0;s<1<<13;s++){P=s<<1;for(int a=0;a<2;a++)for(int b=0;b<6;b++)for(int z=0;z<6;z++){if(a!=ID[0][1]||!PR[a][b][z])continue;memset(st,-1,sizeof st);memset(dn,0,sizeof dn);int q[3]={a,b,z};for(int j=0;j<3;j++){int h=inc[0][j];st[h>>1][1-(h&1)]=q[j];}t++;if(!rec(13))f++;}}
 printf("states in R: %d (%d up to colours); subsets 8192, cases %ld, failures %ld\n",cls,cls/6,t,f);}
