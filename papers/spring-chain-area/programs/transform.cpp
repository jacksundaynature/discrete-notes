#include "fixed.h"
#include <vector>
using V=vector<Z>;
const int D=17;
V cosine(int n){
 V v(4*n);
 for(int i=0;i<4*n;i++)v[i]=cs(i,2*n);
 return v;
}
void dot(Z &r, const Z&a,const Z&b){
 mpz_addmul(r.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());
}
V dct(const V &a,int n,int m){
 V C=cosine(n),b((n+1)*m);
 for(int k=0;k<=n;k++)for(int i=0;i<=n;i++){
  Z w=C[2*i*k%(4*n)]*((i==0||i==n)?1:2);
  for(int j=0;j<m;j++)dot(b[k*m+j],w,a[i*m+j]);
 }
 for(int k=0;k<=n;k++)for(int j=0;j<m;j++) b[k*m+j]=(b[k*m+j]>>P)/(n*((k==0||k==n)?2:1));
 return b;
}
V deriv(int n,int center){
 V C=cosine(n),r((n+1)*(D+1));
 for(int k=0;k<=n;k++){
  Z t=U,x=pi*k/(2*n);
  for(int i=0;i<=D;i++){
   r[k*(D+1)+i]=mul(t,C[((2*center+1)*k+i*n)%(4*n)]);
   t=mul(t,x)/(i+1);
  }
 }
 return r;
}
int main(int argc,char**argv){
 assert(argc==4);
 pi=16*ataninv(5)-4*ataninv(239);
 int n=atoi(argv[1]),A=n==3?160:128,B=n==3?224:160;
 assert((n==2||n==3)&&atoi(argv[2])>=0&&atoi(argv[3])<B);
 V T((A+1)*(B+1)*n);
 for(int i=0;i<=A;i++)for(int j=0;j<=B;j++){
  int u,v;Z a,b,c;cin>>u>>v>>a>>b>>c;assert(cin&&u==i&&v==j);
  assert(abs(a)<1000000000*U&&abs(b)<1000000000*U&&abs(c)<1000000000*U);
  int k=(i*(B+1)+j)*n;T[k]=a;T[k+1]=b;if(n==3)T[k+2]=c;
 }
 V X=dct(T,A,(B+1)*n),Y(T.size());
 for(int i=0;i<=A;i++)for(int j=0;j<=B;j++)for(int r=0;r<n;r++)Y[(j*(A+1)+i)*n+r]=X[(i*(B+1)+j)*n+r];
 V Zc=dct(Y,B,(A+1)*n);
 Z total=0;
 for(auto &v:Zc)total+=abs(v);
 cerr<<"l1 "<<total.get_d()/U.get_d()<<endl;
 assert(total<(Z(1)<<50)*U);
 Z tail=0;
 for(int k=0;k<=A;k++)for(int l=0;l<=B;l++){
  Z t=U,x=pi*k/(2*A)+pi*l/(2*B)+10000;
  for(int h=1;h<=D+1;h++)t=mul(t,x)/h+1;
  for(int r=0;r<n;r++)tail+=abs(Zc[(l*(A+1)+k)*n+r])*t;
 }
 assert(tail*Z("10000000000000000000")<U*U);
 cerr<<"tail "<<tail.get_d()/U.get_d()/U.get_d()<<endl;
 vector<V> W;
 for(int i=0;i<A;i++)W.push_back(deriv(A,i));
 for(int j=atoi(argv[2]);j<=atoi(argv[3]);j++){
  V v=deriv(B,j),R((D+1)*(A+1)*n);
  for(int b=0;b<=D;b++)for(int k=0;k<=B;k++)for(int l=0;l<(A+1)*n;l++)
   dot(R[b*(A+1)*n+l],v[k*(D+1)+b],Zc[k*(A+1)*n+l]);
  for(auto&x:R)x>>=P;
  for(int i=0;i<A;i++)for(int b=0;b<=D;b++)for(int a=0;a<=D-b;a++)for(int r=0;r<n;r++){
   Z z=0;
   for(int k=0;k<=A;k++)dot(z,W[i][k*(D+1)+a],R[(b*(A+1)+k)*n+r]);
   z>>=P;
   double x=z.get_d()/U.get_d();
   assert(fwrite(&x,8,1,stdout)==1);
  }
 }
}



