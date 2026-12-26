#include <stdio.h>
#include <string.h>
#include <math.h>
#include <stdlib.h>
int n; 
static void cover(const unsigned*a,double*out){ static double C[512][9]; int F=(1<<n)-1;
 for(int A=F;A>0;A--){ if(A==F){for(int x=0;x<n;x++)C[A][x]=0;continue;}
  int v[9],k=0; for(int x=0;x<n;x++)if(A>>x&1)v[k++]=x; double M[9][10];
  for(int i=0;i<k;i++){int x=v[i];double d=__builtin_popcount(a[x]);double r=d;for(int y=0;y<n;y++)if((a[x]>>y&1)&&!(A>>y&1))r+=C[A|1<<y][y];
   for(int j=0;j<k;j++)M[i][j]=(i==j)?d:-(double)(a[x]>>v[j]&1); M[i][k]=r;}
  int bad=0; for(int i=0;i<k&&!bad;i++){ if(fabs(M[i][i])<1e-9){bad=1;break;} for(int r=i+1;r<k;r++){double f=M[r][i]/M[i][i]; if(f!=0)for(int c=i;c<=k;c++)M[r][c]-=f*M[i][c];}}
  if(bad)continue; for(int i=k-1;i>=0;i--){double s=M[i][k];for(int j=i+1;j<k;j++)s-=M[i][j]*C[A][v[j]];C[A][v[i]]=s/M[i][i];}}
 for(int x=0;x<n;x++)out[x]=C[1<<x][x]; }
static int conn(const unsigned*a){unsigned s=1,o=0;while(s!=o){o=s;for(int x=0;x<n;x++)if(s>>x&1)s|=a[x];}return s==(1u<<n)-1;}
static int perm[40320][8],np;
static void gp(int k,int m,int*p,int u){if(k==m){memcpy(perm[np++],p,sizeof(int)*m);return;}for(int i=0;i<m;i++)if(!(u>>i&1)){p[k]=i;gp(k+1,m,p,u|1<<i);}}
static unsigned canon(const unsigned*a,int m){unsigned b=~0u;int dg[8],s[8];for(int i=0;i<m;i++)dg[i]=__builtin_popcount(a[i]);
 for(int i=0;i<m;i++)s[i]=dg[i];for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(s[j]<s[i]){int t=s[i];s[i]=s[j];s[j]=t;}
 for(int q=0;q<np;q++){int*p=perm[q],ok=1;for(int i=0;i<m;i++)if(dg[p[i]]!=s[i]){ok=0;break;}if(!ok)continue;unsigned c=0;for(int i=1;i<m;i++)for(int j=0;j<i;j++)c=c*2+(a[p[i]]>>p[j]&1);if(c<b)b=c;}return b;}
static int cmp(const void*x,const void*y){unsigned a=*(unsigned*)x,b=*(unsigned*)y;return a<b?-1:a>b;}
static void dec(unsigned c,int m,unsigned*a){memset(a,0,32);int N=m*(m-1)/2,k=N;for(int i=1;i<m;i++)for(int j=0;j<i;j++){k--;if(c>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}}}
int main(int ac,char**av){ int part=atoi(av[1]),of=atoi(av[2]); double tol=ac>3?atof(av[3]):1e-10; static unsigned L[13000],Q[200000];int l=1;L[0]=0; unsigned a[9];
 for(int m=2;m<=8;m++){np=0;int p[8];gp(0,m,p,0);int q=0;for(int i=0;i<l;i++)for(int s=0;s<1<<(m-1);s++){dec(L[i],m-1,a);a[m-1]=s;for(int x=0;x<m-1;x++)if(s>>x&1)a[x]|=1u<<(m-1);
    int dl=__builtin_popcount(s),bad=0;for(int x=0;x<m-1;x++)if(__builtin_popcount(a[x])>dl)bad=1;if(bad)continue;Q[q++]=canon(a,m);}
  qsort(Q,q,4,cmp);l=0;for(int i=0;i<q;i++)if(!i||Q[i]!=Q[i-1])L[l++]=Q[i];printf("graphs on %d: %d\n",m,l);fflush(stdout);}
 n=9; long gr=0,pairs=0,eqs=0,eqw=0;double ms=1,mw=1;
 for(int g=0;g<l;g++){ if(g%of!=part)continue; unsigned h[9];dec(L[g],8,h);
  for(int s=1;s<256;s++){memcpy(a,h,sizeof(int)*8);a[8]=s;for(int x=0;x<8;x++)if(s>>x&1)a[x]|=256;
   int d=__builtin_popcount(s),bad=0;for(int x=0;x<8;x++)if(__builtin_popcount(a[x])>d)bad=1;if(bad||!conn(a))continue;
   gr++; double c[9],e[9];cover(a,c);double wc=0;for(int x=0;x<n;x++)if(c[x]>wc)wc=c[x];
   for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(a[u]>>v&1)){a[u]|=1u<<v;a[v]|=1u<<u;cover(a,e);a[u]^=1u<<v;a[v]^=1u<<u;pairs++;double we=0;
    for(int x=0;x<n;x++){if(e[x]>we)we=e[x];double r=fabs(e[x]-c[x])/c[x];if(r<ms)ms=r;if(r<tol){eqs++;printf("EQ start %d nonedge %d %d adj",x,u,v);for(int i=0;i<n;i++)printf(" %x",a[i]);printf(" %.12f %.12f\n",c[x],e[x]);}}
    double r=fabs(we-wc)/wc;if(r<mw)mw=r;if(r<tol){eqw++;printf("EQW nonedge %d %d adj",u,v);for(int i=0;i<n;i++)printf(" %x",a[i]);printf(" %.12f %.12f\n",wc,we);}}}
  if(g/of%500==0){printf("at %d/%d pairs %ld\n",g,l,pairs);fflush(stdout);} }
 printf("DONE part %d/%d graphs %ld pairs %ld fixed equalities %ld worst %ld ; min rel diff %.3e %.3e\n",part,of,gr,pairs,eqs,eqw,ms,mw);}
