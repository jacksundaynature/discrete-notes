// Numerical tests using the original pair sums, without mean fields or jets.
#include <array>
#include <string>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cassert>
using namespace std;
using State=array<double,16>;
const double mass[]={.231,.231,.2305,.2305,.025,.025,.0135,.0135};
const double T=22.804653270218928,F=.61796669496781875;
State start={.43982508364755324,-.85,-.60799105321263036,.85707961807155575,
             1.5037482346034259,1.7129246269282496,.070269450210434597,2.0759113572738901};
State field(const State &y,double f){
    State v{};
    for(int i=0;i<8;i++){
        v[2*i+1]=-f*sin(y[2*i+1]);
        for(int j=0;j<8;j++){
            double dx=y[2*j]-y[2*i],dt=y[2*j+1]-y[2*i+1];
            v[2*i]+=mass[j]*sin(dx)*cos(dt);
            v[2*i+1]-=2*mass[j]*cos(dx)*sin(dt);
        }
    }
    return v;
}
State add(State a,const State &b,double t){
    for(int i=0;i<16;i++)a[i]+=t*b[i];
    return a;
}
State orbit(State y,double f,int n){
    double h=T/n;
    for(int k=0;k<n;k++){
        auto a=field(y,f);
        auto b=field(add(y,a,h/2),f);
        auto c=field(add(y,b,h/2),f);
        auto d=field(add(y,c,h),f);
        for(int j=0;j<16;j++)y[j]+=h*(a[j]+2*b[j]+2*c[j]+d[j])/6;
    }
    return y;
}
double error(State y,State a){
    double e=0;
    for(int j=0;j<16;j++)e=max(e,abs(y[j]-a[j]));
    return e;
}
int main(int argc,char **argv){
    State a;
    for(int i=0;i<8;i++)for(int j=0;j<2;j++)a[2*i+j]=start[2*(i/2)+j];
    if(argc==2 && string(argv[1])=="shift"){
        return error(orbit(a,F+.001,8192),a)<5e-10 ? 0 : 1;
    }
    if(argc==2 && string(argv[1])=="omit"){
        // Predict the determinant after deleting the same-group interaction.
        return abs(exp(-T*2*mass[0])-1)<1e-7 ? 0 : 1;
    }
    assert(argc==1);
    for(int n:{2048,8192}){
        double r=error(orbit(a,F,n),a),wrong=error(orbit(a,F+.001,n),a);
        printf("%d return %.3g displaced %.5g\n",n,r,wrong);
        assert(r<5e-10 && wrong>.01);
        for(int i=0;i<4;i++){
            double m[2][2];
            for(int j=0;j<2;j++){
                State z=a;
                z[4*i+j]+=1e-6; z[4*i+j+2]-=1e-6;
                auto end=orbit(z,F,n);
                for(int b=0;b<2;b++)m[b][j]=(end[4*i+b]-end[4*i+b+2])/2e-6;
            }
            double g=log(m[0][0]*m[1][1]-m[0][1]*m[1][0])/T;
            printf("group %d trace %.6f mean %.9f\n",i+1,m[0][0]+m[1][1],g);
            double expected[]={0,-.000042945,-.06818096,-.06939795};
            assert(abs(g-expected[i])<1e-7);
        }
    }
    // Test a path with arbitrary remaining particles against the trace identity.
    for(int k=0;k<100;k++){
        State y=a;
        for(int i=8;i<16;i++)y[i]+=sin(k+3*i);
        auto v=field(y,F);
        double delta=y[0]-y[4],lambda=F/(sqrt(2.)*.923);
        double dU=(cos(delta)-lambda)/(2*sin(delta));
        double tr=0;
        for(int i:{0,4})for(int j=0;j<2;j++){
            State z=y;
            z[i+j]+=1e-6;z[i+j+2]-=1e-6;
            auto b=field(z,F);
            tr+=(b[i+j]-b[i+j+2])/4e-6;
        }
        double lower=.923/2-F/sqrt(2.)-.077*max((1+lambda)/(2*cos(delta/2)),(1-lambda)/(2*sin(delta/2)));
        assert(tr+dU*(v[0]-v[4])>=lower-1e-8);
    }
    puts("100 trace inequalities passed");
}
