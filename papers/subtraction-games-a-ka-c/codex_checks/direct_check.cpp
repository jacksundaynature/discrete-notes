#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using I = long long;
struct Stats { I cases=0, digits=0, maxheap=0, maxc=0, maxonset=0; };

vector<uint8_t> grundy(int a,int k,int c,I length) {
    vector<uint8_t> g(length);
    for(I n=0;n<length;++n) {
        unsigned mask=0;
        if(n>=a) mask |= 1u<<g[n-a];
        if(n>=k*a) mask |= 1u<<g[n-k*a];
        if(n>=c) mask |= 1u<<g[n-c];
        g[n]=__builtin_ctz(~mask);
    }
    return g;
}
I primitive(const vector<uint8_t>&g,I L,I P) {
    vector<int> pi(P);
    for(I n=1;n<P;++n) {
        int z=pi[n-1];
        while(z && g[L+n]!=g[L+z]) z=pi[z-1];
        if(g[L+n]==g[L+z]) ++z;
        pi[n]=z;
    }
    I d=P-pi.back();
    return P%d==0 ? d:P;
}
int predicted(int a,int k,int j,int s) {
    int m=k/2;
    if(j==k) return s ? 1:0;
    if(j%2==0) {
        int i=j/2;
        if((m+1)*s<(m-i)*a) return 1;
        if((m+1)*s>(m+1-i)*a) return 2;
    } else {
        int i=j/2;
        if(m*s>(i+1)*a) return 1;
        if(m*s<i*a) return 2;
    }
    return 0;
}
void one(int a,int k,int j,int s,bool threshold,Stats& st) {
    int m=k/2,K=k+1;
    I N=a/gcd(a,s),T=N*(N+m),H=K*a;
    I c;
    if(threshold) {
        I lower=2*a*((T+1)*(K+1)+(m+8)*K);
        c=lower+(j*a+s-lower%H+H)%H;
    } else c=H*(m+5)+j*a+s;
    I L=threshold ? (T+3)*c : (2*m+5)*c;
    I length=L+2*(c+k*a)+H;
    auto g=grundy(a,k,c,length);
    vector<I> ps;
    for(I Q:{H,c+a,c+k*a}) {
        // Equality for a full c-window propagates indefinitely by mex.
        bool ok=equal(g.begin()+L,g.begin()+L+c,g.begin()+L+Q);
        if(ok) ps.push_back(primitive(g,L,Q));
    }
    if(ps.empty() || !all_of(ps.begin(),ps.end(),[&](I p){return p==ps[0];}))
        throw runtime_error("no consistent certified period");
    I p=ps[0];
    int cls=predicted(a,k,j,s);
    bool ok=cls==1 ? p==c+a : cls==2 ? p==c+k*a : H%p==0;
    if(!ok) {
        cerr<<"classification failure "<<a<<' '<<k<<' '<<j<<' '<<s<<' '<<c<<' '<<p<<'\n';
        throw runtime_error("classification");
    }
    I ell=L;
    while(ell && g[ell-1]==g[ell-1+p]) --ell;
    if(threshold && ell>(T+3)*c) throw runtime_error("onset bound");
    ++st.cases; st.digits+=length;
    st.maxheap=max(st.maxheap,length-1); st.maxc=max(st.maxc,c); st.maxonset=max(st.maxonset,ell);
}
void report(const char* name,const Stats&s) {
    cout<<name<<" cases="<<s.cases<<" digits="<<s.digits<<" maxheap="<<s.maxheap
        <<" maxc="<<s.maxc<<" maxonset="<<s.maxonset<<" failures=0\n";
}
int main() {
    Stats bound,small;
    for(auto [k,am]:vector<pair<int,int>>{{4,8},{6,6},{8,5},{10,4},{12,3},{16,2},{24,2}})
        for(int a=1;a<=am;++a) for(int j=0;j<=k;++j) for(int s=0;s<a;++s)
            one(a,k,j,s,true,bound);
    report("threshold",bound);
    for(int k=2;k<=30;k+=2) for(int a=1;a<=12;++a)
        for(int j=0;j<=k;++j) for(int s=0;s<a;++s) one(a,k,j,s,false,small);
    report("small",small);
}
