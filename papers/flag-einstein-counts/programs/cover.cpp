// Positive-cone cover. Binary64, nearest, no reassociation.
#include <algorithm>
#include <array>
#include <cmath>
#include <cfenv>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <vector>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
constexpr double tiny=0x1p-64, fuzz=0x1p-38, pad=0x1p-27;
struct Triangle { int a,b,c; double weight; };
template<int N> struct Cover {
    using Row=array<double,N>;
    using Matrix=array<Row,N>;
    struct Box { Row lo,hi; double low=0,high=2; };
    vector<Triangle> graph;
    vector<pair<int,int>> ge;
    int anchor;
    long long nodes=0, leaves=0;
    // Bounds for F(x,u,v) = xu/v + xv/u - uv/x.
    static double top(double x,double u,double U,double v,double V) {
        auto corner=[x](double a,double b) {
            return x*(a/b+b/a)*(1+fuzz)-(a*b/x)*(1-fuzz);
        };
        return max({-256.,corner(u,v),corner(U,v),corner(u,V),corner(U,V)});
    }
    static double bottom(double x,double u,double U,double v,double V) {
        double f=2*x-U*V/x*(1+fuzz);
        if (x>V && u>=V) f=max(f,((x-V)*(x+V)/x*(u/V)+x*v/U)*(1-fuzz));
        if (x>U && v>=U) f=max(f,((x-U)*(x+U)/x*(v/U)+x*u/V)*(1-fuzz));
        return min(256.,f);
    }
    bool prune(Box &box) {
        auto &a=box.lo, &b=box.hi;
        for(auto [i,j]:ge){
            a[i]=max(a[i],a[j]);
            b[j]=min(b[i],b[j]);
            if(a[i]>b[i] || a[j]>b[j]) return false;
        }
        Row left,right,lower,upper,slow,fast,extra{};
        for(int i=0;i<N;++i){
            left[i]=2*a[i]; right[i]=2*b[i];
            lower[i]=right[i]; upper[i]=left[i];
            slow[i]=fast[i]=2;
        }
        for(auto [i,j,k,l]:graph){
            for(int h=0;h<3;++h){
                double u=a[j],U=b[j],v=a[k],V=b[k];
                double ratio=max(U/v+v/U,V/u+u/V);
                double small=u*v/(b[i]*b[i]);
                slow[i]-=l*(ratio+U*V/(a[i]*a[i]));
                fast[i]-=l*(2+small);
                double cap=112*max(U,V);
                double high=top(b[i],u,U,v,V);
                if(high>cap+2*b[i]){
                    high=cap+2*b[i];
                    extra[i]+=l*small;
                }
                lower[i]-=l*high;
                left[i]-=l*min(top(a[i],u,U,v,V),cap+2*a[i]);
                right[i]-=l*bottom(b[i],u,U,v,V);
                upper[i]-=l*bottom(a[i],u,U,v,V);
                int old=i; i=j; j=k; k=old;
            }
        }
        for(int i=0;i<N;++i){
            slow[i]-=fuzz*(4-slow[i]);
            fast[i]+=fuzz*(4-fast[i]);
            double width=b[i]-a[i];
            double slope=max(0.,fast[i]+extra[i]*(1+fuzz));
            left[i]-=pad;
            right[i]+=pad*(1+abs(right[i]));
            lower[i]=max(left[i]+min(0.,slow[i])*width,
                         lower[i]+-slope*width-pad)-pad;
            upper[i]=max(right[i],upper[i]+pad*(1+abs(upper[i])))+pad;
            box.low=max(box.low,lower[i]);
            box.high=min(box.high,upper[i]);
            if(box.low>box.high) return false;
        }
        int mask=0;
        for(int i=0;i<N;++i) if(b[i]>=box.low/2) mask|=1<<i;
        while(mask!=(1<<N)-1){
            int before=mask;
            for(auto t:graph){
                int bits=(1<<t.a)|(1<<t.b)|(1<<t.c);
                if(__builtin_popcount(mask&bits)==2) mask|=bits;
            }
            if(before==mask) return false;
        }
        for(int i=0;i<N;++i){
            double x=a[i], y=b[i];
            if(slow[i]<0){
                if(left[i]>box.high) a[i]=max(a[i],x-(left[i]-box.high)/(-slow[i])-pad);
                if(right[i]<box.low) b[i]=min(b[i],y-(box.low-right[i])/(-slow[i])+pad);
            }
            if(a[i]>b[i]) return false;
        }
        return true;
    }
    static bool approximate(Matrix A,Matrix &B){
        for(int i=0;i<N;i++) B[i][i]=1;
        for(int i=0;i<N;i++){
            int p=i;
            for(int j=i+1;j<N;j++) if(abs(A[j][i])>abs(A[p][i])) p=j;
            if(abs(A[p][i])<1e-10) return false;
            swap(A[p],A[i]); swap(B[p],B[i]);
            double z=1/A[i][i];
            for(int j=0;j<N;j++){A[i][j]*=z; B[i][j]*=z;}
            for(int j=0;j<N;j++) if(i!=j){
                double c=A[j][i];
                for(int k=0;k<N;k++){A[j][k]-=c*A[i][k]; B[j][k]-=c*B[i][k];}
            }
        }
        for(auto &r:B) for(double v:r) if(!(abs(v)<1e7)) return false;
        return true;
    }
    bool refine(Box &box){
        Matrix J{},B{};
        Row m,w,f,e{};
        for(int i=0;i<N;i++){
            m[i]=(box.lo[i]+box.hi[i])/2;
            w[i]=(box.hi[i]-box.lo[i])/(2*m[i]);
            f[i]=2*m[i]-1;
            J[i][i]=2*m[i]; J[i][anchor]=-1;
        }
        for(auto [i,j,k,l]:graph){
            for(int h=0;h<3;h++){
                double p=l*m[j]*m[k]/m[i];
                if(p>8) return true;
                double error=p*(w[i]+w[j])*(w[i]+w[k])/(1-w[i]);
                for(int r:{i,j,k}){
                    double z=r==i?p:-p;
                    f[r]+=z; e[r]+=error;
                    if(i!=anchor) J[r][i]-=z;
                    if(j!=anchor) J[r][j]+=z;
                    if(k!=anchor) J[r][k]+=z;
                }
                int old=i; i=j; j=k; k=old;
            }
        }
        if(!approximate(J,B)) return true;
        w[anchor]=1;
        for(int i=0;i<N;i++){
            double shift=0,radius=0,norm=1;
            for(int j=0;j<N;j++){
                shift-=B[i][j]*f[j];
                double v=double(i==j);
                for(int k=0;k<N;k++) v-=B[i][k]*J[k][j];
                radius+=abs(B[i][j])*e[j]+abs(v)*w[j];
                norm+=abs(B[i][j]);
            }
            radius+=0x1p-29*norm;
            double &l=i==anchor?box.low:box.lo[i];
            double &u=i==anchor?box.high:box.hi[i];
            double center=i==anchor?1:m[i];
            l=max(l,center*(1+(shift-radius)));
            u=min(u,center*(1+(shift+radius)));
            if(l>u) return false;
        }
        return true;
    }
    void visit(Box box,int depth){
        if(depth>190) abort();
        nodes++;
        if(!prune(box)) return;
        bool narrow=true;
        for(int i=0;i<N;i++) if(box.lo[i]<.78*box.hi[i] ||
             box.hi[i]-box.lo[i]>.15*(box.hi[i]+.21)) narrow=false;
        if(narrow && !refine(box)) return;
        int k=-1;
        double best=.00008;
        for(int i=0;i<N;i++){
            double width=(box.hi[i]-box.lo[i])/(box.hi[i]+.21);
            if(width>best){best=width;k=i;}
        }
        if(k<0){
            if(++leaves>2000) abort();
            for(int i=0;i<N;i++) printf("%a %a ",box.lo[i],box.hi[i]);
            printf("%a %a\n",box.low,box.high);
            return;
        }
        Box other=box;
        other.lo[k]=box.hi[k]=(box.lo[k]+box.hi[k])/2;
        visit(box,depth+1);
        visit(other,depth+1);
    }
    void run(char type,int p){
        anchor=p;
        Box box;
        box.lo.fill(tiny); box.hi.fill(1); box.lo[p]=1;
        if(type=='A'){
            int id[5][5]={},next=0;
            for(int i=0;i<5;i++) for(int j=i+1;j<5;j++) id[i][j]=next++;
            for(int i=0;i<5;i++) for(int j=i+1;j<5;j++) for(int k=j+1;k<5;k++)
                graph.push_back({id[i][j],id[i][k],id[j][k],.2});
            ge={{1,2},{2,3},{1,4}};
        }else{
            int v=0;
            for(int i=0;i<3;i++) for(int j=i+1;j<3;j++){
                if(type=='B'){
                    for(int e:{v,v+3}) graph.push_back({e,6+i,6+j,.2});
                }else{
                    for(int h:{i,j}) graph.push_back({v,v+3,6+h,.25});
                }
                v++;
            }
            for(int i:{0,3}) for(int j:{1,4}) graph.push_back({i,j,i==j-1?2:5,type=='B'?.2:.125});
            ge={{6,7},{1,4}};
            if(p==6){ge.push_back({7,8}); ge.push_back({0,3});}
        }
        printf("case %c %d\n",type,p);
        visit(box,0);
        printf("end %lld %lld\n",nodes,leaves);
        fflush(stdout);
    }
};
int main(int argc,char **argv){
    if(fegetround()!=FE_TONEAREST || argc!=2) return 1;
    char t=argv[1][0];
    if(t=='A') Cover<10>().run(t,0);
    else if(t=='B'||t=='C') for(int p:{0,6}) Cover<9>().run(t,p);
    else return 1;
}
