// All binary matrices of order n <= 7 up to order of rows (and some column permutations): a row of least weight is {0..w-1},
// the other rows follow it strictly in the order (weight, value); equal rows give determinant 0.  Output: n, t, the maximum of |det|
// over the matrices with exactly t ones and all row sums >= wmin.  Usage: exhaustive n tmax wmin.  Cofactors of order <= 6 are
// computed by floating-point elimination and rounded to integers.
#include <stdio.h>
#include <stdlib.h>
int n,T,m;int R[256],W[256];int A[8];long long mx[64],cnt;
static void cof(long long*c){ // cofactors of the last row, from rows A[0..n-2]
  for(int j=0;j<n;j++){double M[7][7];int k=n-1;
    for(int i=0;i<k;i++){int q=0;for(int l=0;l<n;l++)if(l!=j)M[i][q++]=(A[i]>>l)&1;}
    double d=1;for(int i=0;i<k&&d!=0;i++){int p=i;double b=0;for(int r=i;r<k;r++){double v=M[r][i]<0?-M[r][i]:M[r][i];if(v>b+1e-9){b=v;p=r;}}
      if(b<1e-7){d=0;break;} if(p!=i){d=-d;for(int l=i;l<k;l++){double x=M[p][l];M[p][l]=M[i][l];M[i][l]=x;}}
      d*=M[i][i];for(int r=i+1;r<k;r++){double f=M[r][i]/M[i][i];if(f!=0)for(int l=i;l<k;l++)M[r][l]-=f*M[i][l];}}
    c[j]=(long long)(d<0?d-.5:d+.5);if(j&1)c[j]=-c[j];}}
void rec(int d,int st,int t){
  if(d==n-1){long long c[8];cof(c);for(int i=st;i<m&&t+W[i]<=T;i++){long long s=0;for(int j=0;j<n;j++)if(R[i]>>j&1)s+=c[j];if(s<0)s=-s;cnt++;if(s>mx[t+W[i]])mx[t+W[i]]=s;}return;}
  for(int i=st;i<m&&t+W[i]*(n-d)<=T;i++){A[d]=R[i];rec(d+1,i+1,t+W[i]);}}
int main(int c,char**v){if(c!=4){puts("usage: exhaustive n tmax wmin");return 2;}n=atoi(v[1]);T=atoi(v[2]);int w0=atoi(v[3]);
  for(int w=w0;w<=n;w++)for(int x=1;x<1<<n;x++)if(__builtin_popcount(x)==w){R[m]=x;W[m++]=w;}
  for(int i=0;i<m;i++)if(R[i]==(1<<W[i])-1&&W[i]*n<=T){A[0]=R[i];rec(1,i+1,W[i]);}
  printf("n %d tested %lld\n",n,cnt);for(int t=n;t<=T;t++)printf("%d %d %lld\n",n,t,mx[t]);}
