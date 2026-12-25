/* Exact least periods of the sequence of wins and losses of {a,b,c}, from the rule alone.
   usage: types HMIN HMAX [A B]     (with A B: only this pair)
   For each pair a<b with HMIN<=a+b<=HMAX and each c with b<c<=2hw+a+2h the least eventual period p is computed and put into one of the
   types (A) p=a+c, (B) p=b+c, (H) p divides a+b, (?) none of them.  The type of the residue class is taken from c+m*h, the first
   member of the class above 2hw+a+2h, and from the member after it.  An exception is a c whose type (or p, in the case (H)) is different.
   A period P is certified by c consecutive agreements z(n+P)=z(n) at the end of the computed part; this is enough by the rule.
   sums(): searches the divisors of h, a+c and b+c.  If one is certified, the smallest one is the least period, because the least period divides
   it.  If none is found within the length 8h(b+c), nothing follows, and any() searches all periods: the least period P of the second
   half of the computed part, from the prefix function, is accepted if this half has at least P+c terms.  Then P is certified, and it is the
   least eventual period, because this one is also a period of the half.  If this fails, too, the game is counted as unresolved.
   The exit status is 1 if a game is unresolved, a class has two different reference types, or an exception contradicts Theorem 1 or 2. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static unsigned char *z;static long cap;
static int gcd(int a,int b){while(b){int t=a%b;a=b;b=t;}return a;}
static int sums(int a,int b,int c){             /* 0 if no period dividing h, a+c or b+c is found; this proves nothing */
  int h=a+b;for(long f=8;f<=8L*h;f*=2){long N=(f+4)*(long)(b+c);if(N>cap){cap=N;z=realloc(z,cap);}
    for(long n=0;n<N;n++)z[n]=!((n>=a&&z[n-a])||(n>=b&&z[n-b])||(n>=c&&z[n-c]));
    int P[3]={h,a+c,b+c},best=0;
    for(int i=0;i<3;i++)for(int q=1;q<=P[i];q++)if(P[i]%q==0&&(!best||q<best)&&!memcmp(z+N-c-q,z+N-c,c))best=q;
    if(best)return best;}
  return 0;}
static int any(int a,int b,int c){              /* the least period without a list of candidates; 0 if it is not certified */
  for(long N=16L*(b+c);N<=2000000000L/8;N*=2){if(N>cap){cap=N;z=realloc(z,cap);}
    for(long n=0;n<N;n++)z[n]=!((n>=a&&z[n-a])||(n>=b&&z[n-b])||(n>=c&&z[n-c]));
    long m=N/2;unsigned char*u=z+N-m;int*f=malloc(m*sizeof(int));f[0]=0;
    for(long i=1,k=0;i<m;i++){while(k&&u[i]!=u[k])k=f[k-1];if(u[i]==u[k])k++;f[i]=k;}
    long P=m-f[m-1];free(f);if(m-P>=c)return P;}
  return 0;}
static long nany=0,unres=0,maxany=0;
static int least(int a,int b,int c){int p=sums(a,b,c);if(p)return p;nany++;p=any(a,b,c);if(!p)unres++;if(p>maxany)maxany=p;return p;}
int main(int ac,char**av){int h0=atoi(av[1]),h1=atoi(av[2]),A=ac>4?atoi(av[3]):0,B=ac>4?atoi(av[4]):0;
  long games=0,exc=0,none=0,nh=0,pairs=0,eq=0,v1=0,v2=0,vh=0,ref=0;
  for(int h=h0;h<=h1;h++)for(int a=1;2*a<h;a++){int b=h-a,w=b-a,d=gcd(a,b);if(A&&(a!=A||b!=B))continue;
    long T1=2L*h*w+a,top=T1+2*h,last=0,lasth=0;int lp=0;pairs++;
    long N1x2=(long)w*(h+1)+2*h,T2x2=N1x2>2L*w*(h-1)?N1x2:2L*w*(h-1);          /* twice the bound of Theorem 2 */
    int *R=malloc(2*h*sizeof(int));
    for(int r=0;r<h;r++){long c=top+1;while(c%h!=r)c++;
      for(int i=0;i<2;i++){int p=least(a,b,c+i*h);games++;R[2*r+i]=!p?-9:h%p==0?p:p==a+c+i*h?-1:p==b+c+i*h?-2:-8;}
      if(R[2*r]!=R[2*r+1]||R[2*r]<-2)ref++;}
    for(int c=b+1;c<=top;c++){int p=least(a,b,c);games++;if(!p||(h%p&&(a+c)%p&&(b+c)%p)){none++;if(c==h)nh++;}int ty=!p?-9:h%p==0?p:p==a+c?-1:p==b+c?-2:-8;
      if(ty!=R[2*(c%h)]){exc++;if(c==h)lasth=c;else{last=c;lp=p;if(c>=T1)v1++;if(d==1&&2L*c>=T2x2)v2++;if(2L*c>(long)h*(w-1))vh++;}}}
    free(R);if(last&&2*last==(long)h*(w-1))eq++;
    if(A||h==h1)printf("a=%d b=%d: last exception c=%ld (p=%d)%s; h(w-1)/2=%.1f, Theorem 2 %.1f, Theorem 1 %ld\n",a,b,last,lp,lasth?", also c=a+b":"",h*(w-1)/2.0,d==1?T2x2/2.0:-1.0,T1);}
  printf("a+b=%d..%d: pairs %ld, games %ld, exceptions %ld, p divides none of a+b, a+c, b+c: %ld, of them with c=a+b: %ld, reference pairs that differ %ld\n",h0,h1,pairs,games,exc,none,nh,ref);
  printf("exceptions c!=a+b: with c>=2hw+a %ld; coprime with c>=max(N1,w(h-1)) %ld; with c>h(w-1)/2 %ld; pairs whose last exception is h(w-1)/2: %ld\n",v1,v2,vh,eq);
  printf("least period found without a list of candidates: %ld games, largest value %ld; unresolved games: %ld\n",nany,maxany,unres);return unres||ref||v1||v2;}
