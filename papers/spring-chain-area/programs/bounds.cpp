// Sign certificates for the two path lengths. Local variables run from -1 to 1.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int deg=14, full=17, depth=10, scale=1<<depth;
constexpr long long unit=100000000000LL;
constexpr double up=1.000000000002;
constexpr int offset(int d){return d*(d+1)/2;}
constexpr int sizeP=offset(deg+1);
struct Polynomial {
    double a[sizeP]{}, error=0;
    double mass() const {
        double s=0;
        for(double c:a)s+=abs(c);
        return s*up;
    }
};
Polynomial operator+(Polynomial x,const Polynomial& y){
    for(int k=0;k<sizeP;k++)x.a[k]+=y.a[k];
    x.error=up*(x.error+y.error+1e-15*x.mass());
    return x;
}
Polynomial operator+(Polynomial x,double c){
    x.a[0]+=c;
    x.error=up*(x.error+1e-15*abs(x.a[0]));
    return x;
}
Polynomial operator*(Polynomial x,double c){
    for(double& t:x.a)t*=c;
    x.error=up*(abs(c)*x.error+1e-15*x.mass());
    return x;
}
Polynomial operator*(const Polynomial& x,const Polynomial& y){
    Polynomial z;
    double discarded=0, mx=x.mass(), my=y.mass();
    for(int d=0;d<=deg;d++){
        double a=0,b=0;
        for(int i=0;i<=d;i++)a+=abs(x.a[offset(d)+i]);
        for(int e=0;e<=deg-d;e++)
            for(int i=0;i<=d;i++)
                for(int j=0;j<=e;j++)
                    z.a[offset(d+e)+i+j]+=x.a[offset(d)+i]*y.a[offset(e)+j];
        for(int k=offset(deg-d+1);k<sizeP;k++)b+=abs(y.a[k]);
        discarded+=a*b;
    }
    z.error=up*(discarded+mx*y.error+my*x.error+x.error*y.error+5e-14*mx*my);
    return z;
}
// Bound each homogeneous part separately, using both partial derivatives.
struct Check {
    Polynomial p;
    double dx[deg+1]{},dy[deg+1]{},tail[deg+1]{},mass;
    explicit Check(const Polynomial& q):p(q),mass(q.mass()){
        double s=p.error;
        for(int d=deg;d>=0;d--){
            tail[d]=s*up;
            for(int j=0;j<=d;j++){
                double v=abs(p.a[offset(d)+j]);
                dx[d]+=(d-j)*v;
                dy[d]+=j*v;
                s+=v;
            }
        }
    }
    int sign(double x,double y,double h)const{
        double X[deg+1],Y[deg+1],m=p.a[0],rad=0,z=max(abs(x),abs(y))+h;
        X[0]=Y[0]=1;
        double power=1;
        for(int d=0;;d++){
            double err=up*(tail[d]+rad+1e-13*mass+1e-270);
            if(abs(m)>err)return m>0?1:-1;
            if(d==deg || (d>=1 && abs(m)+tail[d]<0.999*rad))return 0;
            X[d+1]=x*X[d];Y[d+1]=y*Y[d];
            rad+=h*power*(dx[d+1]+dy[d+1]);
            power*=z;
            for(int j=0;j<=d+1;j++)m+=p.a[offset(d+1)+j]*X[d+1-j]*Y[j];
        }
    }
};
vector<Check> tests;
void cell(int n){
    Polynomial c[3];
    for(int j=0;j<=full;j++)for(int i=0;i+j<=full;i++)for(int k=0;k<n;k++){
        double v;
        assert(fread(&v,sizeof(v),1,stdin)==1 && isfinite(v));
        if(i+j<=deg)c[k].a[offset(i+j)+j]=v;
        else c[k].error+=abs(v);
    }
    for(auto& p:c)p.error=up*(p.error+1e-16+1e-15*p.mass());
    auto u=c[0],v=c[1],w=c[2];
    tests.clear();
    if(n==2){
        tests.emplace_back(v+u*2+4);
        tests.emplace_back(v+u*(-2)+4);
        tests.emplace_back(u*u+v*(-4));
        tests.emplace_back(u+4);
        tests.emplace_back(u*(-1)+4);
    }else{
        tests.emplace_back(w+v*2+u*4+8);
        tests.emplace_back(w*(-1)+v*2+u*(-4)+8);
        auto P=u*u+v*(-3), Q=u*(u*u*2+v*(-9))+w*27;
        tests.emplace_back(P*P*P*4+Q*Q*(-1));
        tests.emplace_back(v+u*4+12);
        tests.emplace_back(v+u*(-4)+12);
        tests.emplace_back(u+6);
        tests.emplace_back(u*(-1)+6);
    }
}
vector<double> K;
long long counts[4][2]{}, leaves=0;
const double cut[]={0,.6,1.5,2};
void visit(int start,int width,double x,double y,double h){
    int verdict=1;
    for(const auto& f:tests){
        int s=f.sign(x,y,h);
        if(s<0){verdict=-1;break;}
        if(!s)verdict=0;
    }
    double top=K[start],bottom=K[start+width];
    if(!verdict && width>1 && top>0.0002){
        for(int a:{0,1})for(int b:{-1,1})
            visit(start+a*width/2,width/2,x+(2*a-1)*h/2,y+b*h/2,h/2);
        return;
    }
    ++leaves;
    if(!verdict)return;
    for(int j=0;j<4;j++){
        double delta=min(top,j==3?1.71:cut[j+1])-max(bottom,j==3?.7:cut[j]);
        if(delta>0)counts[j][verdict<0]+=width*max(0LL,(long long)(unit*delta)-3);
    }
}
int main(int argc,char** argv){
    assert(argc==2);
    int n=atoi(argv[1]),A=n==2?128:160,B=n==2?160:224;
    assert(n==2||n==3);
    for(int i=0;i<=A*scale;i++){
        double t=3.141592653589793*i/(A*scale),s=2,a=1;
        for(int j=1;j<=22;j++){
            a=-a*t*t/(2*j*(2*j-1));
            s+=a;
        }
        K.push_back(s);
    }
    for(int j=0;j<B;j++)for(int i=0;i<A;i++){
        cell(n);
        visit(i*scale,scale,0,0,1);
    }
    assert(getchar()==EOF);
    printf("n %d leaves %lld denominator %lld\n",n,leaves,unit*B*scale);
    for(auto& c:counts)printf("%lld %lld\n",c[0],c[1]);
}

