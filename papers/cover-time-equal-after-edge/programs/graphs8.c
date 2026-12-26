#include <stdio.h>
#include <string.h>
#include <math.h>
#include <stdlib.h>
int n; 
static void cover(const unsigned*a,double*out){ static double C[256][8]; int F=(1<<n)-1;
 for(int A=F;A>0;A--){ if(A==F){for(int x=0;x<n;x++)C[A][x]=0;continue;}
  int v[8],k=0; for(int x=0;x<n;x++)if(A>>x&1)v[k++]=x; double M[8][9];
  for(int i=0;i<k;i++){int x=v[i];double d=__builtin_popcount(a[x]);double r=d;for(int y=0;y<n;y++)if((a[x]>>y&1)&&!(A>>y&1))r+=C[A|1<<y][y];
   for(int j=0;j<k;j++)M[i][j]=(i==j)?d:-(double)(a[x]>>v[j]&1); M[i][k]=r;}
  int bad=0; for(int i=0;i<k&&!bad;i++){ if(fabs(M[i][i])<1e-9){bad=1;break;} for(int r=i+1;r<k;r++){double f=M[r][i]/M[i][i]; if(f!=0)for(int c=i;c<=k;c++)M[r][c]-=f*M[i][c];}}
  if(bad)continue; for(int i=k-1;i>=0;i--){double s=M[i][k];for(int j=i+1;j<k;j++)s-=M[i][j]*C[A][v[j]];C[A][v[i]]=s/M[i][i];}}
 for(int x=0;x<n;x++)out[x]=C[1<<x][x]; }
static int conn(const unsigned*a){unsigned s=1,o=0;while(s!=o){o=s;for(int x=0;x<n;x++)if(s>>x&1)s|=a[x];}return s==(1u<<n)-1;}
static int perm[5040][7],np;
static void gp(int k,int m,int*p,int u){if(k==m){memcpy(perm[np++],p,sizeof(int)*m);return;}for(int i=0;i<m;i++)if(!(u>>i&1)){p[k]=i;gp(k+1,m,p,u|1<<i);}}
static unsigned canon(const unsigned*a,int m){unsigned b=~0u;int dg[7],s[7];for(int i=0;i<m;i++)dg[i]=__builtin_popcount(a[i]);
 for(int i=0;i<m;i++)s[i]=dg[i];for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(s[j]<s[i]){int t=s[i];s[i]=s[j];s[j]=t;}
 for(int q=0;q<np;q++){int*p=perm[q],ok=1;for(int i=0;i<m;i++)if(dg[p[i]]!=s[i]){ok=0;break;}if(!ok)continue;unsigned c=0;for(int i=1;i<m;i++)for(int j=0;j<i;j++)c=c*2+(a[p[i]]>>p[j]&1);if(c<b)b=c;}return b;}
static int cmp(const void*x,const void*y){unsigned a=*(unsigned*)x,b=*(unsigned*)y;return a<b?-1:a>b;}
static void dec(unsigned c,int m,unsigned*a){memset(a,0,32);int N=m*(m-1)/2,k=N;for(int i=1;i<m;i++)for(int j=0;j<i;j++){k--;if(c>>k&1){a[i]|=1u<<j;a[j]|=1u<<i;}}}
int main(){ static unsigned L[2000],Q[200000];int l=1;L[0]=0; unsigned a[8];
 for(int m=2;m<=7;m++){np=0;int p[7];gp(0,m,p,0);int q=0;for(int i=0;i<l;i++)for(int s=0;s<1<<(m-1);s++){dec(L[i],m-1,a);a[m-1]=s;for(int x=0;x<m-1;x++)if(s>>x&1)a[x]|=1u<<(m-1);Q[q++]=canon(a,m);}
  qsort(Q,q,4,cmp);l=0;for(int i=0;i<q;i++)if(!i||Q[i]!=Q[i-1])L[l++]=Q[i];printf("graphs on %d: %d\n",m,l);}
 for(n=5;n<=8;n++){ if(n<8&&n!=7)continue; long pairs=0,eqs=0,eqw=0;double ms=1,mw=1;
  int cnt=n==7?l:l*128; for(int g=0;g<cnt;g++){ if(n==7)dec(L[g],7,a);else{int s=g%128;dec(L[g/128],7,a);a[7]=s;for(int x=0;x<7;x++)if(s>>x&1)a[x]|=128;
     /* reduce duplicates: last vertex has max degree */ int d=__builtin_popcount(s),bad=0;for(int x=0;x<7;x++)if(__builtin_popcount(a[x])>d)bad=1;if(bad)continue;}
   if(!conn(a))continue; double c[8],e[8];cover(a,c);double wc=0;for(int x=0;x<n;x++)if(c[x]>wc)wc=c[x];
   for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(a[u]>>v&1)){a[u]|=1u<<v;a[v]|=1u<<u;cover(a,e);a[u]^=1u<<v;a[v]^=1u<<u;pairs++;double we=0;
    for(int x=0;x<n;x++){if(e[x]>we)we=e[x];double r=fabs(e[x]-c[x])/c[x];if(r<ms)ms=r;if(r<1e-10){eqs++;if(eqs<12){printf("EQ n%d start %d nonedge %d%d adj",n,x,u,v);for(int i=0;i<n;i++)printf(" %x",a[i]);printf(" %.12f %.12f\n",c[x],e[x]);}}}
    double r=fabs(we-wc)/wc;if(r<mw)mw=r;if(r<1e-10){eqw++;if(eqw<12){printf("EQW n%d nonedge %d%d adj",n,u,v);for(int i=0;i<n;i++)printf(" %x",a[i]);printf(" %.12f %.12f\n",wc,we);}}}}
  printf("n=%d pairs %ld fixed-start equalities %ld worst-start %ld ; min rel diff %.3e %.3e\n",n,pairs,eqs,eqw,ms,mw);fflush(stdout);} }
