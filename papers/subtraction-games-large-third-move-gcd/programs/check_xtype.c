/* X-type kinks: x, v=x+r, v+a in K_t, 1<=t<T, for all a<b with hmin<=a+b<=hmax and all r with |r|<delta (also if gcd(a,b,r)>1).
   Rows are read from the rule for wins and losses. Counts: condition (*) for x and x+1; Lemma 5.2(b);
   the rule "sign + if and only if kappa+3a-b<b", kappa=x-t(r+a)+r in [0,h). usage: check_xtype hmin hmax T */
#include <stdio.h>
#include <stdlib.h>
#define MX 260
static unsigned char Y[64][MX],K[64][MX];
int main(int n,char**v){
  if(n<4) return 1;
  int h0=atoi(v[1]),h1=atoi(v[2]),T=atoi(v[3]);
  if(h1>=MX||T>60) return 1;
  long sgn[2]={0},star[2]={0},lem[2]={0},rule[2]={0},triples=0; unsigned char*z=malloc((size_t)(T+1)*(T+5)*(h1+1));
  if(!z) return 1;
  for(int h=h0;h<=h1;h++) for(int a=1;2*a<h;a++){
    int b=h-a,d=abs(b%(2*a)-a);
    for(int s=1-d;s<d;s++){
      int r=(s+h)%h; long c=(long)(T+4)*h+r,L=(T+1)*c; triples++;
      for(long i=0;i<L;i++) z[i]=!((i>=a&&z[i-a])||(i>=b&&z[i-b])||(i>=c&&z[i-c]));
      for(int t=0;t<=T;t++){ for(long i=(t+1)*c-h;i<(t+1)*c;i++) Y[t][i%h]=z[i]; for(int x=0;x<h;x++) K[t][x]=!Y[t][x]&&!Y[t][(x+a)%h]; }
      for(int t=1;t<T;t++){
        int X[MX],S[MX];
        for(int x=0;x<h;x++){ int w=(x+r)%h; X[x]=K[t][x]&&K[t][w]&&K[t][(w+a)%h]; S[x]=Y[t+1][w]; }
        for(int x=0;x<h;x++) if(X[x]){
          long k=(x-(long)t*(r+a)+r)%h; if(k<0) k+=h;
          int plus=k+3*a-b<b; sgn[S[x]]++; rule[plus==S[x]]++; if(plus) lem[S[x]]++;
          if(X[(x+1)%h]) star[S[x]==S[(x+1)%h]]++;
        }
      }
    }
  }
  printf("triples %ld\nX-type kinks: sign + %ld, sign - %ld\ncondition (*): pairs %ld, exceptions %ld\n",triples,sgn[1],sgn[0],star[0]+star[1],star[0]);
  printf("Lemma 5.2(b): sign + %ld, exceptions %ld\nrule (not proved): holds %ld, exceptions %ld\ncontrol, every sign is -: exceptions %ld\n",lem[1],lem[0],rule[1],rule[0],sgn[1]);
  free(z); return 0;
}
