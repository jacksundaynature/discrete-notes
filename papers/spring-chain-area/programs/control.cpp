// Independent uncentered full period, floating point, velocity first.
// Recover coefficients from principal minors.
#include <cmath>
#include <cstdlib>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <vector>
using namespace std;

constexpr double pi=3.141592653589793;
template<int n>
vector<double> integrate(double K,double phase,int fault){
    constexpr int m=2*n, steps=56, order=22;
    const double h=10*pi/steps;
    double H[m][m]={};
    for(int i=0;i<m;i++)H[i][i]=1;
    for(int s=0;s<steps;s++){
        double f[n][order],a[order+1][m][m]={};
        for(int p=0;p<n;p++){
            double arg=2*pi*s/steps-p*(fault==1?0:phase);
            f[p][0]=-K*cos(arg);f[p][1]=K*sin(arg)*h/5;
            for(int r=2;r<order;r++)f[p][r]=-h*h*f[p][r-2]/(25*r*(r-1));
        }
        for(int i=0;i<m;i++)copy_n(H[i],m,a[0][i]);
        for(int r=0;r<order;r++)for(int p=0;p<n;p++)for(int j=0;j<m;j++){
            double z=-a[r][n+p][j];
            for(int q:{p-1,p+1}){
                if(q>=0 && q<n)z+=.6*(a[r][n+q][j]-a[r][n+p][j]);
                else if(fault==2)z-=.6*a[r][n+p][j];
            }
            for(int l=0;l<=r;l++)z+=f[p][l]*a[r-l][n+p][j];
            a[r+1][p][j]=z*h/(r+1);
            a[r+1][n+p][j]=a[r][p][j]*h/(r+1);
        }
        for(int i=0;i<m;i++)for(int j=0;j<m;j++){
            H[i][j]=0;
            for(int r=order;r>=0;r--)H[i][j]+=a[r][i][j];
        }
    }
    vector<double> c(n);
    for(int i=0;i<m;i++){
        c[0]-=H[i][i];
        for(int j=0;j<i;j++){
            double minor=H[i][i]*H[j][j]-H[i][j]*H[j][i];
            c[1]+=minor;
            if(n==3)for(int k=0;k<j;k++){
                c[2]-=H[k][k]*minor+H[k][i]*(H[i][j]*H[j][k]-H[i][k]*H[j][j])
                    +H[k][j]*(H[j][i]*H[i][k]-H[j][k]*H[i][i]);
            }
        }
    }
    c[1]-=n;
    if(n==3)c[2]-=2*c[0];
    return c;
}
int main(int argc,char**argv){
    assert(argc==2);
    int n=atoi(argv[1]),A=n==2?128:160,B=n==2?160:224;
    double worst=0;
    for(int i=0;i<=A;i++)for(int j=0;j<=B;j++){
        int a,b;double c[3];
        assert(scanf("%d%d%lf%lf%lf",&a,&b,c,c+1,c+2)==5&&a==i&&b==j);
        for(double& v:c)v=ldexp(v,-288);
        auto error=[&](int fault){
            double K=1+cos(pi*i/A),phi=pi*j/B;
            auto got=n==2?integrate<2>(K,phi,fault):integrate<3>(K,phi,fault);
            double err=0;
            for(int k=0;k<n;k++)err=max(err,abs(c[k]-got[k])/(1+abs(c[k])));
            return err;
        };
        worst=max(worst,error(0));
        if(2*i==A&&2*j==B)for(int f:{1,2})assert(error(f)>.01);
    }
    printf("n=%d compared %d nodes, 2 controls rejected\n",n,(A+1)*(B+1));
    fprintf(stderr,"worst %.8g\n",worst);
    assert(worst<1e-4);
}
