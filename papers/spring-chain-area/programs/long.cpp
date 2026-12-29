#include "fixed.h"
using M=Z[100][100];
void nodes(int n,int i,int j,int A,int B){
 Z h=pi*5/S,h2=mul(h,h),f=-h2/25,K=U*i/200;
 M H{},G{},E{},F{};
 int m=2*n;
 for(int k=0;k<m;k++)H[k][k]=U;
 for(int s=0;s<S;s++){
  Z a[L+1][50][100],d[50][L],link=h2*3/5;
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

 for(int a=0;a<n;a++){
   int p=a<(n+1)/2?a:n+a-(n+1)/2;
   for(int b=0;b<n;b++){
    int c=b<(n+1)/2?b:n+b-(n+1)/2;
    int r=n-1-p%n+n*(p>=n),k=n-1-c%n+n*(c>=n);
    Z t=E[p][c]+(p<n?E[r][c]:-E[r][c]);
    if(k!=c)t+=(c<n?E[p][k]:-E[p][k])+((p<n)==(c<n)?E[r][k]:-E[r][k]);
    cout<<t<<' ';
   }
   cout<<'\n';
 }
}
int main(int argc,char**argv){
 pi=16*ataninv(5)-4*ataninv(239);
 for(int ii:{207,217})for(int n:{12,25,50}){
  if(ii==217&&n==50)continue;
  cout<<n<<' '<<ii<<endl;
  nodes(n,ii,9,1,60);
  cout.flush();
 }
}

