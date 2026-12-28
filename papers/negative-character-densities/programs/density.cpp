// Certified probability lower bounds, using signed fixed-point arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I = int64_t;
using Wide = __int128;
constexpr I H = 1000000000000LL, B = 100000000000000LL;
constexpr I G = 1000000, D = 10000000000LL, U = 1000000, N = 2000;
constexpr int edge = G/2;
I down(Wide a, Wide b) {
    assert(b > 0);
    return (I)(a/b - (a%b < 0));
}
I up(Wide a, Wide b) { return -down(-a,b); }

// Enclose H log(a/b) between the return value and that value + 3.
I logarithm(I a,I b) {
    I x=a-b, y=a+b;
    assert(a>0 && b>0 && 5*abs(x)<=2*y);
    I term=down(Wide(H)*1000000*x,y), sum=0;
    for(int i=1;i<=43;i+=2) {
        sum+=down(2*term,i);
        term=down(Wide(term)*abs(x),y);
        term=down(Wide(term)*abs(x),y);
    }
    return down(sum,1000000)-1;
}
struct State { I sign, mark, weight, logval; };
vector<State> states(I p,int s) {
    vector<State> v={{0,0,2,0}};
    for(I a=0;a<s;++a) for(I x:{-1,1}) {
        I u=s==1?1:p;
        v.push_back({x,a,a?1:p-s+1,logarithm((p-a*x)*u,p*u-x)});
    }
    return v;
}

struct Small {
    vector<I> primes;
    vector<I> coef=vector<I>(N+1);
    vector<I> hist[2];
    I error, mass=0, count=0, low=H, high=0;
    int s;
    // Append the new prime powers to the current list of smooth numbers.
    vector<int> nums{1};
    Small(int family,I delta): error(delta),s(family) {
        for(auto &h:hist) h.resize(G+1);
        coef[1]=1;
    }
    void visit(int i,I c,I lambda,I weight) {
        if(i==(int)primes.size()) {
            low=min(low,c);
            high=max(high,c);
            ++count;
            mass+=weight;
            I a=logarithm(2*(c-error),H)-logarithm(2,1)-3-lambda-3*i;
            I b=lambda-logarithm(2*(c+error),H)-3+logarithm(2,1);
            // Keep the threshold in units of 1/G, rounded down.
            for(int j=0;j<2;++j) {
                I k=down(Wide(G)*(j?b:a),H);
                hist[j][clamp<I>(k+edge,0,G)]+=weight;
            }
            return;
        }
        I p=primes[i];
        int base=nums.size();
        for(auto v:states(p,s)) {
            I next=c;
            if(v.sign) for(int j=0;j<base;++j) {
                I n=nums[j], f=coef[n]*(1-p*v.mark);
                for(I m=n*p;m<=N;m*=p) {
                    f*=v.sign;
                    coef[m]=f;
                    nums.push_back(m);
                    I denom=(s==1?m:m*m)*(1+m*m);
                    next+=down(H*f,denom);
                }
            }
            visit(i+1,next,lambda+v.logval,weight*v.weight);
            nums.resize(base);
        }
    }
};

void solve(int s,const vector<int>& primes) {
    int y=s==1?29:19, R=s==1?40000:12000;
    I delta=N+up(H,2*N*N)+up(H,U*U);
    Wide variance=up(Wide(2)*H*H,s==1?U:2*U*U);
    for(I p:primes) {
        if(p>y) delta+=up(5*H,4*p*p*p);
        if(p>R) variance+=up(Wide(H)*H*(p+5),Wide(p)*p*p*(s==1?1:p));
    }
    I V=up(variance,H);
    Small small(s,delta);
    I den=1;
    for(I p:primes) if(p<=y) {
        small.primes.push_back(p);
        den*=2*(p+1);
    }
    small.visit(0,H/2,0,1);
    assert(small.mass==den);
    cout<<"family "<<s<<"  y "<<y<<"  R "<<R<<"  delta "<<delta<<"  V "<<V<<'\n';
    cout<<"states "<<small.count<<"  weight "<<den<<"  c "<<small.low<<" "<<small.high<<'\n';

    vector<I> v(G+1), z(G+1);
    v[edge]=B;
    I center=0, K=0;
    for(I p:primes) if(y<p && p<=R) {
        ++K;
        fill(z.begin(),z.end(),0);
        I remainder=0, divisor=2*(p+1);
        assert(divisor*Wide(B)<(Wide(1)<<63));
        for(auto a:states(p,s)) {
            I shift=down(G*a.logval+H/2,H);
            remainder+=a.weight*(G*a.logval-H*shift);
            int first=max<I>(0,-shift), last=min<I>(G,G-shift);
            for(int k=first;k<=last;++k) z[k+shift]+=a.weight*v[k];
        }
        center+=down(remainder,divisor);
        for(int k=0;k<=G;++k) v[k]=z[k]/divisor;
    }
    I m=2;
    while((m-2)*(m-2)<10*K) ++m;
    assert(K*(1+3*G)<H);
    I retained=0;
    for(I b:v) retained+=b;
    cout<<"K "<<K<<"  center "<<center<<"  m "<<m<<"  retained "<<retained<<'\n';
    // Use a geometric staircase of distances, with steps at least one.
    for(int j=0;j<2;++j) {
        vector<I> prefix(G+1);
        for(int i=0;i<=G;++i) prefix[i]=(i?prefix[i-1]:0)+v[j?G-i:i];
        Wide total=0;
        I old=0;
        I adjust=down((j?center:-center)-G*V,H)-m;
        for(I d=1;d<=G+abs(adjust);d+=max<I>(1,d/16)) {
            I level=down(Wide(D)*H*d*d,Wide(H)*d*d+Wide(V)*G*G);
            Wide mass=0;
            for(int i=0;i<=G;++i) if(small.hist[j][i]) {
                I k=i+adjust-d;
                // Discard the left bin since it includes lower thresholds.
                if(i==0) continue;
                if(k>=0) mass+=Wide(small.hist[j][i])*prefix[min<I>(G,k)];
            }
            total+=(level-old)*mass;
            old=level;
        }
        I bound=down(total,Wide(10)*B*den)-10;
        cout<<(j?"positive":"negative")<<" lower billionths "<<bound<<'\n';
    }
}
int main() {
    vector<bool> composite(U+1);
    vector<int> primes;
    for(int i=2;i<=U;++i) if(!composite[i]) {
        primes.push_back(i);
        for(int j=2*i;j<=U;j+=i) composite[j]=true;
    }
    for(int s:{1,2}) solve(s,primes);
}
