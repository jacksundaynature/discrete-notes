// Rooted binary trees whose leaves carry two linear orders. A chain of type (s1,s2) with a stages: leaves y_1,...,y_{a+1},
// each y_i branching off above all later ones, every step in the direction s1 in order 1 and s2 in order 2.
// The largest number of leaves when the longest chains of types ++, --, +-, -+ have at most A,B,C,D stages.
// Leaves are added in order 1, at every edge (or above the root) and every position of order 2.
// usage: rooted2 A B C D NMAX
#include <cstdio>
#include <cstdlib>
#include <algorithm>
static int L[4],NM,best; static unsigned long long cnt[32];
struct St{int n,m,root;int l[64],r[64],leaf[64],pos[32];}; // node i: leaf label or -1
struct H{int k;int id[32];int h[32][4];};
static int typ(const St&s,int x,int z){return z>x?(s.pos[z]>s.pos[x]?0:2):(s.pos[z]<s.pos[x]?1:3);} // step x -> z
static bool calc(const St&s,int v,H&o){ if(s.leaf[v]>=0){o.k=1;o.id[0]=s.leaf[v];for(int e=0;e<4;e++)o.h[0][e]=0;return true;}
  H a,b; if(!calc(s,s.l[v],a)||!calc(s,s.r[v],b))return false; o.k=0;
  for(int w=0;w<2;w++){H&p=w?b:a;H&q=w?a:b; for(int i=0;i<p.k;i++){int*t=o.h[o.k];for(int e=0;e<4;e++)t[e]=p.h[i][e];
    for(int j=0;j<q.k;j++){int e=typ(s,p.id[i],q.id[j]);t[e]=std::max(t[e],1+q.h[j][e]);} for(int e=0;e<4;e++)if(t[e]>L[e])return false; o.id[o.k++]=p.id[i];}}
  return true;}
static void show(const St&s,int v){if(s.leaf[v]>=0){printf("%d",s.leaf[v]);return;}printf("(");show(s,s.l[v]);printf(",");show(s,s.r[v]);printf(")");}
static void rec(const St&s){cnt[s.n]++; if(s.n>best){best=s.n;printf("n %d ranks",s.n);for(int i=0;i<s.n;i++)printf(" %d",s.pos[i]);printf(" ");show(s,s.root);puts("");fflush(stdout);}
  if(s.n>=NM)return; for(int v=0;v<s.m;v++){ St t=s; int lf=t.m++,in=t.m++; t.leaf[lf]=s.n; t.leaf[in]=-1; t.l[in]=v;t.r[in]=lf;
    if(v==s.root)t.root=in; else for(int u=0;u<s.m;u++)if(s.leaf[u]<0){if(s.l[u]==v)t.l[u]=in;if(s.r[u]==v)t.r[u]=in;}
    t.n=s.n+1; for(int p=0;p<=s.n;p++){for(int i=0;i<s.n;i++)t.pos[i]=s.pos[i]+(s.pos[i]>=p);t.pos[s.n]=p;H o;if(calc(t,t.root,o))rec(t);}}}
int main(int c,char**v){for(int e=0;e<4;e++)L[e]=atoi(v[1+e]);NM=atoi(v[5]);St s;s.n=1;s.m=1;s.root=0;s.leaf[0]=0;s.pos[0]=0;rec(s);
  printf("(%d,%d,%d,%d) largest %d%s; structures:",L[0],L[1],L[2],L[3],best,best==NM?" (cap reached)":", next size tried");for(int i=1;i<32;i++)if(cnt[i])printf(" %d:%llu",i,cnt[i]);puts("");}
