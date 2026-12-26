// all trees (stdin: n parents) + one edge, floating point; visited sets by memo on bitmask
#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include <string.h>
static double C[1<<14][14]; static int st[1<<14]; static int stamp; static int n; static unsigned a[14];
static void val(int A){ if(st[A]==stamp)return; st[A]=stamp; if(A==(1<<n)-1){memset(C[A],0,sizeof C[A]);return;}
 int v[14],k=0; double M[14][15]; for(int x=0;x<n;x++)if(A>>x&1)v[k++]=x;
 for(int i=0;i<k;i++){int x=v[i];double d=__builtin_popcount(a[x]),r=d;for(unsigned o=a[x]&~A;o;o&=o-1){int y=__builtin_ctz(o);val(A|1<<y);r+=C[A|1<<y][y];}
  for(int j=0;j<k;j++)M[i][j]=i==j?d:-(double)(a[x]>>v[j]&1);M[i][k]=r;}
 for(int i=0;i<k;i++)for(int r=i+1;r<k;r++)if(M[r][i]!=0){double f=M[r][i]/M[i][i];for(int c=i;c<=k;c++)M[r][c]-=f*M[i][c];}
 for(int i=k-1;i>=0;i--){double s=M[i][k];for(int j=i+1;j<k;j++)s-=M[i][j]*C[A][v[j]];C[A][v[i]]=s/M[i][i];}}
static void cover(double*o){stamp++;for(int x=0;x<n;x++){val(1<<x);o[x]=C[1<<x][x];}}
int main(int ac,char**av){double tol=ac>1?atof(av[1]):1e-10;int last=0;long pr=0,es=0,ew=0;double ms=1,mw=1;int m;
 while(1){int ok=scanf("%d",&m)==1; if(!ok||m!=last){if(last){printf("n=%d tree-nonedge pairs %ld fixed eq %ld worst eq %ld min %.3g %.3g\n",last,pr,es,ew,ms,mw);fflush(stdout);}pr=es=ew=0;ms=mw=1;} if(!ok)break; last=m;
  n=m;memset(a,0,sizeof a);int p[14];for(int i=1;i<n;i++){scanf("%d",p+i);a[i]|=1u<<p[i];a[p[i]]|=1u<<i;}
  double c[14],e[14],wc=0;cover(c);for(int x=0;x<n;x++)if(c[x]>wc)wc=c[x];
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(a[u]>>v&1)){a[u]|=1u<<v;a[v]|=1u<<u;cover(e);a[u]^=1u<<v;a[v]^=1u<<u;pr++;double we=0;
   for(int x=0;x<n;x++){if(e[x]>we)we=e[x];double r=fabs(e[x]-c[x])/c[x];if(r<ms)ms=r;if(r<tol){es++;printf("EQ n=%d s=%d uv=%d,%d par",n,x,u,v);for(int i=1;i<n;i++)printf(" %d",p[i]);printf(" : %.10f %.3g\n",c[x],r);}}
   double r=fabs(we-wc)/wc;if(r<mw)mw=r;if(r<tol){ew++;printf("EQW n=%d uv=%d,%d par",n,u,v);for(int i=1;i<n;i++)printf(" %d",p[i]);printf(" : %.10f\n",wc);}}}
}
