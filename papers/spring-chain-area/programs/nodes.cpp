#include "fixed.h"
using M=Z[6][6];
void nodes(int n,int i,int j,int A,int B){
 Z h=pi*5/S,h2=mul(h,h),f=-h2/25,K=U+cs(i,A);
 M H{},G{},E{},F{};
 int m=2*n;
 for(int k=0;k<m;k++)H[k][k]=U;
 for(int s=0;s<S;s++){
  Z a[L+1][3][6],d[3][L],link=h2*3/5;
  for(int p=0;p<n;p++){
   int b=2*S*B,r=2*s*B-(2*p-n+1)*j*S;
   d[p][0]=-mul(h2,mul(K,cs(r,b)));d[p][1]=mul(h, mul(h2,mul(K,cs(r-b/2,b))))/5;
   for(int l=2;l<L;l++)d[p][l]=mul(f,d[p][l-2])/(l*(l-1));
   d[p][0]-=h2*(p==0||p==n-1?8:11)/5;

   for(int c=0;c<m;c++){
    a[0][p][c]=H[p][c];a[1][p][c]=mul(h,H[n+p][c]);
    G[p][c]=a[0][p][c]+a[1][p][c];G[n+p][c]=a[1][p][c];
   }
  }
  for(int k=0;k<L-1;k++){
   for(int p=0;p<n;p++){
    for(int c=0;c<m;c++){
     Z v=0;
     if(p>0)v+=link*a[k][p-1][c];
     if(p+1<n)v+=link*a[k][p+1][c];
     for(int l=0;l<=k;l++)mpz_addmul(v.get_mpz_t(),d[p][l].get_mpz_t(),a[k-l][p][c].get_mpz_t());
     a[k+2][p][c]=(v>>P)/((k+1)*(k+2));
     G[p][c]+=a[k+2][p][c];G[n+p][c]+=a[k+2][p][c]*(k+2);
    }
   }
  }
  for(int p=0;p<n;p++)for(int c=0;c<m;c++)G[n+p][c]=(G[n+p][c]<<P)/h;
  for(int p=0;p<m;p++)for(int c=0;c<m;c++)H[p][c]=G[p][c];
 }
 for(int p=0;p<m;p++)for(int c=0;c<m;c++){
  assert(abs(H[p][c])<1000000*U);
  int a=n-1-p%n;
  for(int k=0;k<m;k++)E[p][c]+=mul(H[n-1-k%n+n*(k<n)][a+n*(p<n)],H[k][c]);
 }
 Z tr=0,t2=0,t3=0;
 for(int a=0;a<m;a++)for(int b=0;b<m;b++){
  if(a==b)tr+=E[a][b];
  for(int c=0;c<m;c++)F[a][b]+=mul(E[a][c],E[c][b]);
  if(a==b)t2+=F[a][b];
 }
 for(int a=0;a<m;a++)for(int b=0;b<m;b++)t3+=mul(F[a][b],E[b][a]);
 Z e2=(mul(tr,tr)-t2)/2,e3=(2*t3-3*mul(tr,t2)+mul(mul(tr,tr),tr))/6;
 cout<<i<<' '<<j<<' '<<-tr<<' '<<e2-n*U<<' '<<(n==3?Z(2*tr-e3):Z(0))<<'\n';
}
int main(int argc,char**argv){
 assert(argc==4);
 pi=16*ataninv(5)-4*ataninv(239);
 int n=atoi(argv[1]),A=n==3?160:128,B=n==3?224:160;
 assert(n==2||n==3);
 assert(atoi(argv[2])>=0 && atoi(argv[3])<=A);
 for(int i=atoi(argv[2]);i<=atoi(argv[3]);i++){
  for(int j=0;j<=B;j++)nodes(n,i,j,A,B);
  cout.flush();
 }
}

