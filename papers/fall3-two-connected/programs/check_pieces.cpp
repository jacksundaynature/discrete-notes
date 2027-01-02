// Claim A. usage: check_pieces file part parts
// states: (own,seen), own!=seen. plus edge: own/seen exchanged. minus edge (weak): seen values differ.
#include <bits/stdc++.h>
using namespace std;typedef unsigned long long u64;
int O[6],S[6],ID[3][3];unsigned char REL[2][6];
int n,m,inc[24][3],E[36][2];u64 N;
int st[36][2],ord[24],no;
bool done_[24];
inline void dom(int v,unsigned char*c){for(int j=0;j<3;j++){int h=inc[v][j],e=h>>1,s=h&1;if(st[e][s]>=0)c[j]=1<<st[e][s];else if(st[e][1-s]>=0)c[j]=REL[N>>e&1][st[e][1-s]];else c[j]=63;}}
int cntv(const unsigned char*c,int lim){int r=0;for(int x=0;x<3;x++)for(int q=1;q<7;q++)if((c[0]>>(2*x+(q&1))&1)&&(c[1]>>(2*x+(q>>1&1))&1)&&(c[2]>>(2*x+(q>>2&1))&1))if(++r>=lim)return r;return r;}
bool rec(int left){if(!left)return true;int bv=-1,bc=99;unsigned char c[3];
 for(int v=0;v<2*n;v++)if(!done_[v]){bool any=false;for(int j=0;j<3&&!any;j++){int h=inc[v][j];if(st[h>>1][0]>=0||st[h>>1][1]>=0)any=true;}if(!any)continue;dom(v,c);int r=cntv(c,bc);if(!r)return false;if(r<bc){bc=r;bv=v;if(r==1)break;}}
 int v=bv;dom(v,c);int sv[3];for(int j=0;j<3;j++)sv[j]=st[inc[v][j]>>1][inc[v][j]&1];done_[v]=true;
 for(int x=0;x<3;x++)for(int q=1;q<7;q++){if(!((c[0]>>(2*x+(q&1))&1)&&(c[1]>>(2*x+(q>>1&1))&1)&&(c[2]>>(2*x+(q>>2&1))&1)))continue;
  for(int j=0;j<3;j++)st[inc[v][j]>>1][inc[v][j]&1]=2*x+(q>>j&1);if(rec(left-1))return true;}
 for(int j=0;j<3;j++)st[inc[v][j]>>1][inc[v][j]&1]=sv[j];done_[v]=false;return false;}
int main(int ac,char**av){int k=0;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b){O[k]=a;S[k]=b;ID[a][b]=k++;}
 for(int i=0;i<6;i++){REL[0][i]=1<<ID[S[i]][O[i]];REL[1][i]=0;for(int j=0;j<6;j++)if(S[i]!=S[j])REL[1][i]|=1<<j;}
 ifstream f(av[1]);int part=atoi(av[2]),parts=atoi(av[3]);string line;int no_=0;
 while(getline(f,line)){stringstream ss(line);ss>>n;m=3*n;vector<int>c(2*n,0);for(int i=0;i<n;i++)for(int j=0;j<3;j++){int y;ss>>y;int e=3*i+j;E[e][0]=i;E[e][1]=n+y;inc[i][c[i]++]=2*e;inc[n+y][c[n+y]++]=2*e+1;}u64 w0;ss>>w0;
  vector<u64>star(2*n);for(int v=0;v<2*n;v++){star[v]=0;for(int j=0;j<3;j++)star[v]|=1ULL<<(inc[v][j]>>1);}
  long mn=0,sg=0,sp=0,sq=0,fp=0,fq=0;u64 tot=1ULL<<(2*n-1);
  for(u64 g=part;g<tot;g+=parts){u64 x=g;N=w0;for(int v=0;v<2*n-1;v++)if(x>>v&1)N^=star[v];sg++;
   // if R-N is disconnected, N contains a nonempty edge cut C, and N minus C is extremal too and harder: skip
   bool red;{unsigned vis=1,fr=1;while(fr){int v=__builtin_ctz(fr);fr&=fr-1;for(int j=0;j<3;j++){int h=inc[v][j];if(N>>(h>>1)&1)continue;int w=E[h>>1][1-(h&1)];if(!(vis>>w&1)){vis|=1u<<w;fr|=1u<<w;}}}red=vis!=(1u<<(2*n))-1;}
   if(!red){ // open every edge e
    mn++;u64 keep=N;for(int e=0;e<m;e++){for(int a=0;a<6;a++){if(a!=ID[0][1])continue;for(int b=0;b<6;b++){memset(st,-1,sizeof st);st[e][0]=a;st[e][1]=b;memset(done_,0,sizeof done_);sp++;if(!rec(2*n)){fp++;if(fp<3)printf("FAIL P %s e=%d N=%llu\n",line.c_str(),e,N);}}}}
    N=keep;}
  }
  printf("graph %d: %d vertices, signings %ld, tested %ld, cases %ld, failures %ld\n",++no_,2*n,sg,mn,sp,fp);fflush(stdout);}
}
