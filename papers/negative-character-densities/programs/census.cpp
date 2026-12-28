// Direct arithmetic check. Evaluate only the even numerator.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int limit=1000000;
constexpr I unit=1000000000000LL;
int least[limit+1], muRad[limit+1];
bool squarefree[limit+1];

int kronecker(int a,int n) {
    int sign=1;
    while(n>1) {
        while(n%2==0) {
            if(a%2==0) return 0;
            if(a%8==3 || a%8==5) sign=-sign;
            n/=2;
        }
        if(n==1) break;
        a%=n;
        if(!a) return 0;
        while(a%2==0) {
            if(n%8==3 || n%8==5) sign=-sign;
            a/=2;
        }
        if(a%4==3 && n%4==3) sign=-sign;
        swap(a,n);
    }
    return sign;
}
bool fundamental(int d) {
    return ((d-1)%4==0 && squarefree[abs(d)]) ||
           (d%4==0 && ((d/4-2)%4==0 || (d/4-3)%4==0) && squarefree[abs(d/4)]);
}
bool negative(int f,int k) {
    I a=1,b=1;
    for(int t=k;t>1;) {
        int p=least[t];
        a*=p-kronecker(f,p);
        b*=p;
        do t/=p; while(t%p==0);
    }
    assert(b<=200000 && a<=4*b);
    I L=0,C=0;
    for(I n=1;n<=1048576;++n) {
        int x=kronecker(f,n);
        L+=unit*x/(n*n);
        C+=unit*x*muRad[gcd<int>(k,n)]/(n*n)/(1+n*n);
        if(n<16 || (n&(n-1))) continue;
        I test=a*L-b*C;
        I error=a*(n+unit/n+1)+b*(n+unit/(2*n*n)+1);
        if(abs(test)>error) return test<0;
    }
    cerr<<"undecided "<<f<<" "<<k<<'\n';
    exit(1);
}
int main() {
    fill(squarefree+1,squarefree+limit+1,true);
    for(I p=2;p<=limit;++p) if(!least[p]) {
        for(I n=p;n<=limit;n+=p) if(!least[n]) least[n]=p;
        for(I n=p*p;n<=limit;n+=p*p) squarefree[n]=false;
    }
    muRad[1]=1;
    for(int n=2;n<=limit;++n) {
        int p=least[n];
        muRad[n]=muRad[n/p]*((n/p)%p?1-p:1);
    }
    I odd=0,even=0,wrong=0,neg=0;
    for(int f=2;f<=limit;++f) {
        if(fundamental(-f)) ++odd;
        if(!fundamental(f) || 2*f>limit) continue;
        ++wrong;
        for(int k=2;k<=limit/f;++k) {
            ++even;
            neg+=negative(f,k);
        }
    }
    cout<<"odd total "<<odd<<"\neven total "<<even<<"  negative "<<neg<<'\n';
    cout<<"one per even conductor "<<wrong<<'\n';
    assert(odd==303968 && even==3422260 && neg==1995 && wrong!=even);
}
