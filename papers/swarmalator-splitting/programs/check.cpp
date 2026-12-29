// Interval multiple shooting. Compile without fast math or fused operations.
#include <algorithm>
#include <array>
#include <cassert>
#ifdef NDEBUG
#error Assertions required
#endif
#include <cmath>
#include <cstdio>
#include <limits>
#include <vector>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
double down(double x){ assert(isfinite(x)); return nextafter(x,-INFINITY); }
double up(double x){ assert(isfinite(x)); return nextafter(x,INFINITY); }
struct I{
    double lo,hi;
    I(double x=0):lo(x),hi(x){}
    I(double x,double y):lo(x),hi(y){assert(x<=y);}
    double mid() const {return (lo+hi)*0.5;}
    double mag() const {return max(abs(lo),abs(hi));}
    bool inside(double x,double y) const {return lo>x && hi<y;}
};
I sym(double r){return {-r,r};}
I operator+(I a,I b){return {down(a.lo+b.lo),up(a.hi+b.hi)};}
I operator-(I a){return {-a.hi,-a.lo};}
I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){
    double x=a.lo*b.lo,y=a.lo*b.hi,z=a.hi*b.lo,t=a.hi*b.hi;
    return {down(min({x,y,z,t})),up(max({x,y,z,t}))};
}
I operator/(I a,I b){
    assert(b.lo>0);
    return a*I(down(1/b.hi),up(1/b.lo));
}
void operator+=(I& a,I b){a=a+b;}
I sq(I a){
    double low=a.lo>0?a.lo:(a.hi<0?-a.hi:0);
    return {max(0.,down(low*low)),up(a.mag()*a.mag())};
}
I root(I a){
    assert(a.lo>0);
    I b(down(sqrt(a.lo)),up(sqrt(a.hi)));
    while(sq(b.lo).hi>a.lo)b.lo=down(b.lo);
    while(sq(b.hi).lo<a.hi)b.hi=up(b.hi);
    return b;
}
template<int R,int C=R> struct Mat{
    I a[R][C];
    I *operator[](int i){return a[i];}
    static Mat identity(){
        Mat m;
        for(int i=0;i<min(R,C);i++)m[i][i]=1;
        return m;
    }
};
template<int R,int D,int C> Mat<R,C> operator*(Mat<R,D> &a,Mat<D,C> &b){
    Mat<R,C> out;
    for(int i=0;i<R;i++)for(int j=0;j<C;j++)for(int k=0;k<D;k++)
        out[i][j]+=a[i][k]*b[k][j];
    return out;
}
template<int R,int C> double norm(Mat<R,C> a){
    double v=0;
    for(auto &row:a.a){
        I u;
        for(I x:row)u+=x.mag();
        v=max(v,u.hi);
    }
    return v;
}
template<class M> M compose(vector<M> &a,int l,int r){
    if(r-l==1)return a[l];
    int m=(l+r)/2;
    auto left=compose(a,l,m),right=compose(a,m,r);
    return right*left;
}
constexpr int N=512,D=39;
const double radius=0x1p-30;
const I weight[]={I(462)/1000,I(461)/1000,I(50)/1000,I(27)/1000};
const double period=22.804653270218928,drive=0.61796669496781875;
using Point=array<I,8>;
Point initial={0.43982508364755324,-0.60799105321263036,1.5037482346034259,
    0.070269450210434597,-0.85,0.85707961807155575,1.7129246269282496,2.0759113572738901};
struct Trig{
    I s[D+1],c[D+1],da[D+1];
    void add(int n,I a){
        if(n==0){
            assert(a.mag()<12);
            // Evaluate at a point, then use the real Lipschitz bound.
            I x=I(a.mid())/16,term=1,S,C=1;
            for(int j=1;j<=20;j++){
                term=term*x/j;
                if(j%2)S+=(j%4==1?term:-term);
                else C+=(j%4==0?term:-term);
            }
            S+=sym(1e-21); C+=sym(1e-21);
            for(int j=0;j<4;j++){
                I old=S;
                S=2*S*C;
                C=C*C-old*old;
            }
            I err=sym((a-a.mid()).mag());
            s[0]=S+err; c[0]=C+err;
            return;
        }
        da[n]=n*a;
        I u,v;
        for(int j=1;j<=n;j++){
            u+=da[j]*c[n-j]; v+=da[j]*s[n-j];
        }
        s[n]=u/n; c[n]=-v/n;
    }
};
// Local physical-time series. Column 8 is the parameter.
struct Jet{
    Point y[D+2];
    Mat<9> J[D+1],P[D+2];
    Mat<2> L[D+1][4],W[D+2][4];
    I H[D+1][4],grad[D+1][9],avgGrad[D+1][9];
    Trig phase[4],plus[4][4],minus[4][4];
    Jet(Point start,I F){
        y[0]=start;
        P[0]=Mat<9>::identity();
        for(auto &w:W[0])w=Mat<2>::identity();
        for(int n=0;n<=D;n++){
            for(int i=0;i<4;i++){
                phase[i].add(n,y[n][i+4]);
                I force=-F*phase[i].c[n];
                y[n+1][i+4]+=-F*phase[i].s[n];
                J[n][i+4][8]=-phase[i].s[n];
                J[n][i+4][i+4]+=force;
                if(i==0){
                    grad[n][4]+=F*phase[i].s[n];
                    grad[n][8]=-phase[i].c[n];
                }
                for(int j=i+1;j<4;j++){
                    I dx=y[n][j]-y[n][i],dt=y[n][j+4]-y[n][i+4];
                    Trig &a=plus[i][j],&b=minus[i][j];
                    a.add(n,dx+dt); b.add(n,dx-dt);
                    I u=(a.s[n]+b.s[n])/2,v=b.s[n]-a.s[n];
                    I c=(a.c[n]+b.c[n])/2,beta=(a.c[n]-b.c[n])/2;
                    y[n+1][i]+=weight[j]*u; y[n+1][j]+=-weight[i]*u;
                    y[n+1][i+4]+=weight[j]*v; y[n+1][j+4]+=-weight[i]*v;
                    if(i==0){
                        grad[n][j]+=-weight[j]*u; grad[n][0]+=weight[j]*u;
                        grad[n][j+4]+=weight[j]*v/2; grad[n][4]+=-weight[j]*v/2;
                    }
                    for(int k:{i,j}){
                        int l=i+j-k;
                        for(int r=0;r<2;r++)for(int t=0;t<2;t++){
                            I z=weight[l]*(r==t?c:beta)*(r==0?1:-2);
                            J[n][k+4*r][l+4*t]=z;
                            J[n][k+4*r][k+4*t]+=-z;
                        }
                    }
                }
                for(int r=0;r<2;r++)for(int t=0;t<2;t++){
                    L[n][i][r][t]=J[n][i+4*r][i+4*t];
                    if(n==0 && r==t)L[n][i][r][t]+=weight[i]*(r==0?-1:2);
                }
                H[n][i]=L[n][i][0][0]+L[n][i][1][1];
            }
            for(int i=0;i<8;i++)y[n+1][i]=y[n+1][i]/(n+1);
            for(int k=0;k<=n;k++){
                for(int i=0;i<8;i++)for(int j=0;j<9;j++){
                    avgGrad[n][j]+=grad[k][i]*P[n-k][i][j];
                    for(int t=0;t<9;t++)P[n+1][i][j]+=J[k][i][t]*P[n-k][t][j];
                }
                avgGrad[n][8]+=grad[k][8]*P[n-k][8][8];
                for(int i=0;i<4;i++)for(int r=0;r<2;r++)for(int t=0;t<2;t++)
                    for(int b=0;b<2;b++)W[n+1][i][r][t]+=L[k][i][r][b]*W[n-k][i][b][t];
            }
            for(int i=0;i<8;i++)for(int j=0;j<9;j++)P[n+1][i][j]=P[n+1][i][j]/(n+1);
            for(auto &m:W[n+1])for(auto &row:m.a)for(I &x:row)x=x/(n+1);
        }
    }
    template<class Func> I eval(I t,Func coeff){
        I result=coeff(D);
        for(int n=D-1;n>=0;n--)result=coeff(n)+result*t;
        return result+sym(1e-16);
    }
};

// Order in the transfer matrix: state, F, T, drift, integral, defect scale.
using Step=Mat<13>;
constexpr int pieces=32,stride=N/pieces,U=8*pieces+3;
using Border=Mat<U>;
using Column=Mat<U,1>;
vector<Step> steps;
vector<Mat<8>> collective;
vector<Mat<2>> splitBlock[4];
vector<Point> centers;
I averages[4];
I T=period+sym(radius),F=drive+sym(radius);
double defect=0;
void build(){
    Point y=initial;
    for(int k=0;k<N;k++){
        centers.push_back(y);
        Jet center(y,drive);
        Point box=y,next;
        for(auto &a:box)a+=sym(radius);
        Jet full(box,F);
        Step A=Step::identity();
        Mat<8> B;
        for(int i=0;i<8;i++){
            I end=center.eval(I(period)/N,[&](int n){return center.y[n][i];});
            next[i]=(k+1==N?initial[i]:I(end.mid()));
            A[i][12]=end-next[i];
            defect=max(defect,A[i][12].mag());
            for(int j=0;j<9;j++){
                A[i][j]=full.eval(T/N,[&](int n){return full.P[n][i][j];});
                if(j<8)B[i][j]=A[i][j];
            }
            A[i][9]=full.eval(T/N,[&](int n){return (n+1)*full.y[n+1][i];})/N;
            if(i<4)A[i][10]=I(1)/N;
        }
        collective.push_back(B);
        for(int i=0;i<4;i++){
            Mat<2> m;
            for(int r=0;r<2;r++)for(int s=0;s<2;s++)
                m[r][s]=full.eval(T/N,[&](int n){return full.W[n][i][r][s];});
            splitBlock[i].push_back(m);
            I b=full.eval(T/N,[&](int n){return full.H[n][i]/(n+1);});
            averages[i]+=b/N;
            if(i==0){
                A[11][12]=center.eval(I(period)/N,[&](int n){return center.H[n][0]/(n+1);})/N;
                for(int j=0;j<9;j++)
                    A[11][j]=full.eval(T/N,[&](int n){return full.avgGrad[n][j]/(n+1);})/N;
                I end=full.eval(T/N,[&](int n){return full.H[n][0];});
                A[11][9]=(end-b)/T/N;
            }
        }
        steps.push_back(A);
        y=next;
    }
}
// Gauss-Jordan on midpoints only proposes a preconditioner.
Border precondition(Border a){
    auto b=Border::identity();
    for(auto &row:a.a)for(auto &x:row)x=x.mid();
    for(int i=0;i<U;i++){
        int p=i;
        for(int j=i+1;j<U;j++)if(a[j][i].mag()>a[p][i].mag())p=j;
        for(int j=0;j<U;j++){
            swap(a[p][j],a[i][j]); swap(b[p][j],b[i][j]);
        }
        double d=a[i][i].mid();
        assert(abs(d)>1e-10);
        for(int j=0;j<U;j++){
            a[i][j]=a[i][j].mid()/d; b[i][j]=b[i][j].mid()/d;
        }
        for(int k=0;k<U;k++)if(k!=i){
            double v=a[k][i].mid();
            for(int j=0;j<U;j++){
                a[k][j]=a[k][j].mid()-v*a[i][j].mid();
                b[k][j]=b[k][j].mid()-v*b[i][j].mid();
            }
        }
    }
    return b;
}
Column solve(Border &B,Column rhs){
    Border Y=precondition(B);
    auto E=Y*B;
    for(int i=0;i<U;i++)for(int j=0;j<U;j++)E[i][j]=I(i==j)-E[i][j];
    double q=norm(E);
    printf("preconditioned error < %.9g\n",up(q));
    assert(q<0.00002);
    auto c=Y*rhs;
    double bound=(I(norm(c))/(1-I(q))).hi;
    Column a;
    for(auto &row:a.a)row[0]=sym(bound);
    for(int k=0;k<12;k++){
        auto v=E*a;
        for(int i=0;i<U;i++)a[i][0]=c[i][0]+v[i][0];
    }
    return a;
}
using Extended=Mat<13,1>;
vector<Extended> propagate(Column u,double residual){
    vector<Extended> v;
    for(int k=0;k<N;k++){
        int j=k/stride*stride;
        Extended init;
        for(int i=0;i<8;i++)init[i][0]=u[8*(j/stride)+i][0];
        for(int i=0;i<3;i++)init[8+i][0]=u[U-3+i][0];
        init[12][0]=residual;
        if(k==j)v.push_back(init);
        else {
            auto p=compose(steps,j,k);
            v.push_back(p*init);
        }
    }
    return v;
}
vector<Extended> validate(){
    Border B;
    Column err,unit;
    for(int k=0;k<pieces;k++){
        auto A=compose(steps,k*stride,(k+1)*stride);
        for(int i=0;i<8;i++){
            int row=8*k+i;
            for(int j=0;j<8;j++)B[row][8*k+j]=A[i][j];
            B[row][(row+8)%(8*pieces)]=-1;
            for(int j=0;j<3;j++)B[row][U-3+j]=A[i][8+j];
            err[row][0]=-A[i][12];
        }
        for(int j=0;j<8;j++)B[U-1][8*k+j]=A[11][j];
        for(int j=0;j<3;j++)B[U-1][U-3+j]+=A[11][j+8];
        err[U-1][0]+=-A[11][12];
    }
    for(int j=0;j<4;j++){
        B[U-3][j]=weight[j]; err[U-3][0]+=-weight[j]*initial[j];
    }
    B[U-2][4]=1; err[U-2][0]=-initial[4]-I(85)/100;
    unit[U-1][0]=1;
    assert(defect<3e-14 && err[U-1][0].mag()<2e-13);
    printf("max step defect %.9g, mean defect %.9g\n",defect,err[U-1][0].mag());
    auto correction=propagate(solve(B,err),1);
    double size=0;
    for(auto &v:correction)for(int j=0;j<11;j++)size=max(size,v[j][0].mag());
    printf("correction %.9g vs radius %.9g\n",size,radius);
    assert(size<5e-11 && size<radius);
    auto tangent=solve(B,unit);
    I slope=tangent[U-3][0];
    printf("dF/dg [%.10g, %.10g]\n",slope.lo,slope.hi);
    assert(slope.inside(-1.663,-1.662));
    return propagate(tangent,0);
}
void spectra(){
    for(int i=0;i<4;i++){
        auto W=compose(splitBlock[i],0,N);
        I tr=W[0][0]+W[1][1],det=W[0][0]*W[1][1]-W[1][0]*W[0][1];
        I g=averages[i];
        printf("group %d g [%.10g,%.10g] trace [%.10g,%.10g] det [%.10g,%.10g]\n",
               i+1,g.lo,g.hi,tr.lo,tr.hi,det.lo,det.hi);
        assert((4*det-sq(tr)).lo>0);
        double target[]={1.28726,1.15718,.56221,-.32269};
        assert((tr-target[i]).mag()<.00002);
        if(i==1)assert(g.inside(-.000043,-.0000429));
        if(i==2)assert(g.inside(-.06819,-.06817));
        if(i==3)assert(g.inside(-.06941,-.06938));
        if(i)assert(g.hi<0);else assert(g.lo<=0 && g.hi>=0);
    }
    Point a=initial;
    for(I &x:a)x+=sym(radius);
    Point v=Jet(a,F).y[1];
    assert(v[4].hi<-.02);
    Mat<8> Q=Mat<8>::identity();
    I mean;
    for(int i=0;i<4;i++)mean+=v[i]/4;
    I d;
    for(int i=0;i<8;i++){
        if(i<4)v[i]=v[i]-mean;
        d+=sq(v[i]);
    }
    for(int i=0;i<8;i++)for(int j=0;j<8;j++)
        Q[i][j]=Q[i][j]-I(i<4 && j<4)/4-v[i]*v[j]/d;
    auto P=compose(collective,0,N);
    auto A=Q*P;
    auto R=A*Q;
    for(int k=1;k<=4;k*=2){
        I total;
        for(auto &row:R.a)for(I x:row)total+=sq(x);
        printf("Frobenius squared power %d <= %.9g\n",k,total.hi);
        if(k==4)assert(total.hi<.06);
        R=R*R;
    }
}
// Integrate the derivative with respect to the prescribed mean trace.
// All time arguments are fractions of the period.
void observe(vector<Extended> &v){
    I speed,slope;
    int right[2]={},left[2]={};
    double minimum=10;
    constexpr int sub=32;
    for(int k=0;k<N;k++){
        Point a=centers[k];
        for(I &x:a)x+=sym(radius);
        assert(a[0].inside(.428,.621) && a[1].inside(-.623,-.429));
        assert(a[4].inside(-.927,-.673) && a[5].inside(.676,.928));
        for(int i=2;i<4;i++){
            I b=centers[(k+1)%N][i]+sym(radius);
            assert(a[i].mag()<2 && a[i+4].inside(.98,5.3));
            assert(a[i].lo>0 || a[i].hi<0);
            assert((sq(a[i])+sq(a[i+4]-I(3.14159,3.14160))).lo>.25);
            if(a[i].lo>0 && b.hi<0){
                assert(a[i+4].hi<2.4);
                right[i-2]++;
            }
            if(a[i].hi<0 && b.lo>0){
                assert(a[i+4].lo>3.9);
                left[i-2]++;
            }
        }
        Jet jet(a,F);
        Point deriv[D+1];
        for(int n=0;n<=D;n++)for(int i=0;i<8;i++)
            for(int j=0;j<9;j++)deriv[n][i]+=(n+1)*jet.P[n+1][i][j]*v[k][j][0];
        for(int s=0;s<sub;s++){
            I fraction=I(s,s+1)/sub/N,t=T*fraction;
            Point velocity,dv;
            I first=jet.eval(t,[&](int n){return jet.y[n][4];});
            I second=jet.eval(t,[&](int n){return jet.y[n][5];});
            assert(first.inside(-.95,-.65) && second.inside(.65,.95));
            for(int i=2;i<4;i++){
                I theta=jet.eval(t,[&](int n){return jet.y[n][i+4];});
                assert(theta.inside(1.,5.28));
            }
            for(int i=0;i<8;i++){
                velocity[i]=jet.eval(t,[&](int n){return (n+1)*jet.y[n+1][i];});
                I acceleration=jet.eval(t,[&](int n){return n==D?I(0):(n+1)*(n+2)*jet.y[n+2][i];});
                // The error for P' must be weighted by the input vector.
                I tail;
                for(int j=0;j<9;j++)tail+=I(1e-16)*v[k][j][0].mag();
                dv[i]=jet.eval(t,[&](int n){return deriv[n][i];})+sym(tail.hi)
                      +acceleration*fraction*v[k][9][0];
            }
            for(int i=0;i<4;i++){
                I u=root(sq(velocity[i])+sq(velocity[i+4]));
                minimum=min(minimum,u.lo);
                speed+=weight[i]*u/(sub*N);
                slope+=weight[i]*(velocity[i]*dv[i]+velocity[i+4]*dv[i+4])/u/(sub*N);
            }
        }
    }
    for(int i=0;i<2;i++)assert(right[i]==1 && left[i]==1);
    I forcingSlope=-slope/(-v[0][8][0]);
    assert(minimum>.0006 && speed.inside(.0687,.0689));
    assert(forcingSlope.inside(.313,.317));
    printf("winding checks passed, minimum speed > %.8g\n",minimum);
    printf("mean speed [%.9g,%.9g], dV/dg [%.9g,%.9g], dV/dF [%.9g,%.9g]\n",
           speed.lo,speed.hi,slope.lo,slope.hi,forcingSlope.lo,forcingSlope.hi);
}

int main(){
    assert(F.inside(.6179666939,.6179666960) && T.inside(22.8046532692,22.8046532713));
    assert((T/N).hi<.045 && F.hi<.64);
    build();
    auto v=validate();
    spectra();
    observe(v);
}
