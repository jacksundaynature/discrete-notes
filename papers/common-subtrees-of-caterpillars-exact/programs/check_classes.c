/* k = 3: s points with three orders, the first one the identity; types e = 0..3.
   For every assignment of L (at most one point below each point in type e), H (at most one above), M (no pair of type e)
   to the four types: the largest s for which it is possible, by exhaustion.  By Lemma 2 it is 1 + (number of types that are not M). */
#include <stdio.h>
static int s,per[720][6],np,best[81];
static void gen(int*a,int u,int i){ if(i==s){for(int j=0;j<s;j++)per[np][j]=a[j];np++;return;} for(int v=0;v<s;v++)if(!(u>>v&1)){a[i]=v;gen(a,u|1<<v,i+1);} }
int main(void){ long tot=0; int a[6]; for(s=1;s<=6;s++){ np=0;gen(a,0,0);
  for(int P=0;P<np;P++)for(int Q=0;Q<np;Q++){ int*p=per[P],*q=per[Q],dn[6][4]={{0}},up[6][4]={{0}},L=15,H=15,A=15; tot++;
    for(int y=0;y<s;y++)for(int x=0;x<y;x++){int e=(p[x]>p[y])*2+(q[x]>q[y]);A&=~(1<<e);if(++dn[y][e]>1)L&=~(1<<e);if(++up[x][e]>1)H&=~(1<<e);}
    if((L|H)!=15)continue;
    for(int v=0;v<81;v++){int w=v,ok=1;for(int e=0;e<4&&ok;e++,w/=3)ok=(w%3==0?L:w%3==1?H:A)>>e&1; if(ok&&best[v]<s)best[v]=s;} } }
  int bad=0,c[5][8]={{0}}; for(int v=0;v<81;v++){int w=v,j=0;for(int e=0;e<4;e++,w/=3)j+=w%3!=2; c[j][best[v]]++; bad+=best[v]!=1+j;}
  printf("pairs of orders tried: %ld (s <= 6)\n",tot); for(int j=0;j<5;j++){printf("types that are not M: %d, largest s: count",j);for(int i=0;i<8;i++)if(c[j][i])printf("  %d: %d",i,c[j][i]);printf("\n");}
  printf("assignments with another value than 1+j: %d\n",bad); return bad!=0; }
