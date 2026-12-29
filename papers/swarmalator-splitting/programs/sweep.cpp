#include <cmath>
#include <cstdint>
#include <cstdio>
#include <array>
#include <algorithm>
using namespace std;
constexpr int n=1000;
constexpr double circle=2*M_PI;
using Vector=array<double,2*n>;
uint64_t state=1;
double random01(){
    state=6364136223846793005ULL*state+1442695040888963407ULL;
    return (state>>11)*0x1p-53;
}
Vector flow(const Vector &z,double f){
    Vector r;
    double c[n],s[n],u[n],v[n];
    double C=0,S=0,U=0,V=0;
    for(int j=0;j<n;j++){
        double x=z[j],a=z[n+j];
        c[j]=cos(x);s[j]=sin(x);u[j]=cos(a);v[j]=sin(a);
        C+=c[j]*u[j];S+=s[j]*u[j];U+=c[j]*v[j];V+=s[j]*v[j];
    }
    for(int j=0;j<n;j++){
        double A=C*c[j]+S*s[j],B=U*c[j]+V*s[j];
        r[j]=((S*c[j]-C*s[j])*u[j]+(V*c[j]-U*s[j])*v[j])/n;
        r[n+j]=2*(A*v[j]-B*u[j])/n-f*v[j];
    }
    return r;
}
Vector shift(Vector a,const Vector &b,double h){
    for(int j=0;j<2*n;j++)a[j]+=h*b[j];
    return a;
}
void advanceOne(Vector &z,double f){
    auto a=flow(z,f);
    auto b=flow(shift(z,a,.05),f);
    auto c=flow(shift(z,b,.05),f);
    auto d=flow(shift(z,c,.1),f);
    for(int j=0;j<2*n;j++)z[j]+=(a[j]+2*(b[j]+c[j])+d[j])*(.1/6);
}
double dist(const Vector &z,int i,int j){
    double x=abs(z[i]-z[j]),a=abs(z[i+n]-z[j+n]);
    x=min(x,circle-x);a=min(a,circle-a);
    return x*x+a*a;
}
int main(){
    Vector z;
    for(int i=0;i<n;i++){z[i]=circle*random01();z[i+n]=circle*random01();}
    for(int k=28;k>=20;k--){
        if(k<28)for(int i=0;i<n;i++){
            z[i]+=1e-6*(2*random01()-1); z[i+n]+=1e-6*(2*random01()-1);
        }
        double f=k/40.,u=0,v=0;
        for(int t=1;t<=1500;t++){
            for(int s=0;s<10;s++)advanceOne(z,f);
            for(double &a:z)a=remainder(a,circle);
            if(t<=1200)continue;
            auto w=flow(z,f);
            for(int i=0;i<n;i++)v+=hypot(w[i],w[i+n]);
            if(t%5!=1)continue;
            array<int,n> count{};
            for(int i=0;i<n;i++)for(int j=0;j<i;j++)
                if(dist(z,i,j)<.0025){count[i]++;count[j]++;}
            int best=max_element(count.begin(),count.end())-count.begin(),b=0;
            for(int i=0;i<n;i++)if(dist(z,i,best)>1)b=max(b,count[i]+1);
            u+=b;
            if(t==1201){
                printf("%.3f sizes",f);
                for(int j=0;j<4;j++){
                    int m=max_element(count.begin(),count.end())-count.begin();
                    printf(" %d",count[m]+1);
                    for(int i=0;i<n;i++)if(dist(z,m,i)<.0025)count[i]=-1;
                }
            }
        }
        printf(" U %.5f V %.7f\n",u/(n*60),v/(300*n));fflush(stdout);
    }
}
