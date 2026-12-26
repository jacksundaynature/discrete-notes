// float scan: path 0..N plus edge {a,b}; same recursion as pathedge.py
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#define M 170
static double A[M][M][4],B[M][M][4],X[M][M][4],Y[M][M][4],EA[4],EB[4],lo[M][M],hi[M][M],t[M];
static double base(int N,int s){return (double)N*N+(double)s*(N-s);}
static void two(int a,int L,int r){ int N=a+L+r;
 for(int ln=0;ln<L;ln++) for(int fi=3;fi>=0;fi--){int fl=fi&1,fr=fi>>1; int P=ln?L-ln:1;
  for(int p=1;p<=P;p++){int q=p+ln-1; double x=0,y=0,c1=0,d1=0,c2=0,d2=0,g=1;
   if(!ln&&fi==3){EA[3]=EB[3]=0;continue;}
   if(ln==1) x=y=fi==3?0:((L-p)*EA[fi]+p*EB[fi])/L+(double)p*(L-p);
   else if(ln>1){x=(A[p+1][q][fi]+p*X[p+1][q][fi])/(p+1)+p; int m=L-q; y=(B[p][q-1][fi]+m*Y[p][q-1][fi])/(m+1)+m;}
   if(ln){X[p][q][fi]=x;Y[p][q][fi]=y;int m=L-q;c1=1./p;d1=x/p+p+1;c2=1./m;d2=y/m+m+1;} else {g=1+1./L;d1=d2=1+L;}
   if(fl)d1+=2*a; else {double v=ln?A[p][q][fi|1]+(double)a*a:(fr?0:EA[fi|1]+(double)a*a);c1+=1./a;d1+=v/a+a;}
   if(fr)d2+=2*r; else {double v=ln?B[p][q][fi|2]+(double)r*r:(fl?0:EB[fi|2]+(double)r*r);c2+=1./r;d2+=v/r+r;}
   double D=c1*c2+g*(c1+c2),aa=(d1*(c2+g)+g*d2)/D,bb=(d2*(c1+g)+g*d1)/D;
   if(ln){A[p][q][fi]=aa;B[p][q][fi]=bb;}else{EA[fi]=aa;EB[fi]=bb;}
  }}
 double T0=A[1][L-1][1]+(double)a*a,TN=B[1][L-1][2]+(double)r*r,A0=A[1][L-1][0],B0=B[1][L-1][0];
 for(int s=0;s<=a;s++)t[s]=((a-s)*T0+s*A0)/a+(double)s*(a-s);
 for(int s=0;s<=r;s++)t[N-s]=((r-s)*TN+s*B0)/r+(double)s*(r-s);
 for(int d=1;d<L;d++)lo[0][d]=d<L-1?A[d+1][L-1][0]:EA[0];
 for(int c=1;c<L;c++)hi[c][L]=c>1?B[1][c-1][0]:EB[0];
}
static void one(int a,int L){int C=L+1;
 for(int ln=0;ln<C;ln++)for(int fl=1;fl>=0;fl--){int P=ln?C-ln:1;for(int p=1;p<=P;p++){int q=p+ln-1;double x=0,y=0,c=0,d=0;
  if(!ln&&fl){EA[1]=0;continue;}
  if(ln==1)x=y=fl?0:EA[0]+(double)p*(C-p);
  else if(ln>1){x=(A[p+1][q][fl]+p*X[p+1][q][fl])/(p+1)+p;int m=C-q;y=(A[p][q-1][fl]+m*Y[p][q-1][fl])/(m+1)+m;}
  if(ln){X[p][q][fl]=x;Y[p][q][fl]=y;int m=C-q;c=1./p+1./m;d=x/p+p+y/m+m;}else d=2*C;
  if(fl)d+=2*a;else{double v=ln?A[p][q][1]+(double)a*a:0;c+=1./a;d+=v/a+a;}
  if(ln)A[p][q][fl]=d/c;else EA[fl]=d/c;}}
 double T0=A[1][C-1][1]+(double)a*a,A0=A[1][C-1][0];
 for(int s=0;s<=a;s++)t[s]=((a-s)*T0+s*A0)/a+(double)s*(a-s);
 for(int d=1;d<C;d++)lo[0][d]=d<C-1?A[d+1][C-1][0]:EA[0];
 for(int c=1;c<C;c++)hi[c][C]=c>1?A[1][c-1][0]:EA[0];
}
static void inner(int off,int L){for(int w=L-1;w>0;w--)for(int c=1;c+w<=L;c++){int d=c+w-1;double u=lo[c-1][d],v=hi[c][d+1],W=w+1;
  lo[c][d]=((W-1)*u+v)/W+W-1;hi[c][d]=((W-1)*v+u)/W+W-1;} for(int k=1;k<L;k++)t[off+k]=lo[k][k];}
int main(int c,char**v){int N0=atoi(v[1]),N1=atoi(v[2]);double tol=atof(v[3]);long cnt=0,pos=0;double bf=9,bw=9;
 for(int N=N0;N<=N1;N++){for(int a=1;a<N-1;a++)for(int b=a+2;b<=N;b++){ if(b<N&&a>N-b)continue; // symmetry
   if(b==N){one(a,b-a);inner(a,b-a+1);}else{two(a,b-a,N-b);inner(a,b-a);}
   double mx=0,mb=base(N,N/2);
   for(int s=0;s<=N;s++){double g=base(N,s),e=(t[s]-g)/g;cnt++;pos+=e>0;if(fabs(e)<bf)bf=fabs(e);if(fabs(e)<tol)printf("FIX N=%d a=%d b=%d s=%d rel=%.3g\n",N,a,b,s,e);if(t[s]>mx)mx=t[s];}
   double e=(mx-mb)/mb;if(fabs(e)<bw)bw=fabs(e);if(fabs(e)<tol)printf("WORST N=%d a=%d b=%d rel=%.3g\n",N,a,b,e);
  } if(N%10==0||N==N1){printf("N<=%d tuples %ld positive %ld min fix %.3g min worst %.3g\n",N,cnt,pos,bf,bw);fflush(stdout);}}
}
