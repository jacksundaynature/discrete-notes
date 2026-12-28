#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Z = __int128_t;
using Int = long long;
constexpr int limit = 1000000;
constexpr Int unit = 10000000000000000LL;
constexpr Int pi_floor = 31415926535897932LL;
Z mag(Z x) { return x < 0 ? -x : x; }

struct Ball {
    Z mid, rad;
    int sign() const { return (mid > rad) - (mid < -rad); }
    void add(Ball b, Int weight) {
        mid += weight*b.mid;
        rad += mag(weight)*b.rad;
    }
};
Ball product(Ball x, Ball y) {
    return {x.mid*y.mid, mag(x.mid)*y.rad + mag(y.mid)*x.rad + x.rad*y.rad};
}

// Kronecker symbol (-f/m), with positive denominator.
int symbol(int f, int m) {
    int s = 1;
    while (m%2 == 0) {
        if (f%2 == 0) return 0;
        if (f%8 == 3 || f%8 == 5) s = -s;
        m /= 2;
    }
    int a = (m-f%m)%m;
    while (a) {
        while (a%2 == 0) {
            a /= 2;
            if (m%8 == 3 || m%8 == 5) s = -s;
        }
        if (m%4 == 3 && a%4 == 3) s = -s;
        int rem = m%a;
        m = a;
        a = rem;
    }
    return m == 1 ? s : 0;
}

Ball first(int f, int h) {
    int w = f == 3 ? 3 : f == 4 ? 2 : 1;
    Z low = 0, high = 1001*Z(unit);
    while (high-low > 1) {
        Z t = (low+high)/2;
        if (t*t <= f*Z(unit)*unit) low = t;
        else high = t;
    }
    Z left = Z(h)*pi_floor*unit/(w*high);
    Z right = Z(h)*(pi_floor+1)*unit/(w*low)+1;
    return {left,right-left};
}

int endpoint(const array<Ball,11>& a, int d) {
    Ball sum{0,0};
    for (int i=0; i<=d; ++i) {
        int weight = d%2 ? -i : 1;
        sum.add(product(a[i],a[d-i]), i%2 ? -weight : weight);
    }
    return sum.sign();
}

int odd_sign(Ball I, Ball J, int d) {
    assert(d >= 11 && d <= 1000000 && d%2);
    Ball test = J;
    test.add(I,d);
    test.rad += 1 + 4*Z(unit)*d/(Z(1) << (2*min(d,32)));
    return test.sign();
}

struct Row { int even, odd, sign, cutoff; Int lower, upper; };
Row solve(int f, int h) {
    Ball zero = first(f,h);
    Ball I = zero, J{unit/2,0};
    I.mid -= unit/2;
    array<Ball,11> a{};
    a[0] = zero;
    for (int r=1;r<=10;r++) a[r].mid = unit;
    int last = 1;
    for (int B=16;B<=1048576;B*=2) {
        for (Int m=last+1;m<=B;m++) {
            int c = symbol(f,m);
            if (!c) continue;
            Int q = m*m + 1;
            I.mid -= c*(unit/(m*q));
            J.mid += c*((2*Z(unit)*m)/(Z(q)*q));
            Int term = unit/m;
            for (int r=1;r<=10 && term;r++) {
                term /= m*m;
                a[r].mid += c*term;
            }
        }
        last = B;
        Z tail = Z(unit)/(Z(B)*B)+1;
        I.rad = zero.rad+B+tail;
        J.rad = B+tail;
        if (mag(I.mid)-I.rad <= 58840000000LL && B<524288) continue;
        if (mag(I.mid)-I.rad <= 3*Z(unit)/(1<<24)) continue;
        Int rem = unit;
        for (int r=1;r<=10;r++) {
            rem /= Int(B)*B;
            a[r].rad = B+1+rem/(2*r);
        }
        int e=0, o=0;
        bool certain = true;
        for (int d=2;d<=10;d+=2) {
            int t = endpoint(a,d);
            if (!t) { certain=false; break; }
            if (t!=I.sign()) e=d;
        }
        if (!certain) continue;
        if (I.sign()<0) {
            o=1;
            for (int d=3;d<=9;d+=2) {
                int t = endpoint(a,d);
                if (!t) { certain=false; break; }
                if (t>0) o=d;
                else break;
            }
            if (!certain) continue;
            if (o==9) {
                int lo=9, hi=1000001;
                // Search with centers only, then certify both boundaries.
                while (hi-lo>2) {
                    int d=lo+2*((hi-lo)/4);
                    if (d*I.mid+J.mid>=0) lo=d;
                    else hi=d;
                }
                if (hi>1000000 || odd_sign(I,J,hi)!=-1) continue;
                if (lo>9 && odd_sign(I,J,lo)!=1) continue;
                o=lo;
            }
        }
        return {e,o,I.sign(),B,Int(mag(I.mid)-I.rad),Int(mag(I.mid)+I.rad)};
    }
    cerr<<"undecided at "<<f<<'\n';
    exit(1);
}

int main() {
    vector<int> forms(limit+1);
    for (int a=1;3*a*a<=limit;a++)
        for (int b=0;b<=a;b++) {
            int start=4*a*a-b*b;
            for (int f=start;f<=limit;f+=4*a)
                forms[f]+=1+(b>0 && b<a && f!=start);
        }
    vector<bool> free_of_squares(limit+1,true);
    for (int j=2;j*j<=limit;j++)
        for (int k=j*j;k<=limit;k+=j*j) free_of_squares[k]=false;
    int total=0, neg=0, record=0, winner=0, maxB=0, smallest=0;
    Int least=unit, other=unit;
    array<int,6> dist{};
    cout<<"limit count negative e0 e2 e4 e6 e8 e10 max_o conductor max_n0\n";
    for (int f=3;f<=limit;f++) {
        if ((f%4==3 && free_of_squares[f]) ||
            ((f%16==4 || f%16==8) && free_of_squares[f/4])) {
            assert(forms[f]>0 && forms[f]*forms[f]<=36*f);
            Row t=solve(f,forms[f]);
            total++;
            maxB=max(maxB,t.cutoff);
            if (t.sign<0) {
                ++neg;
                dist[t.even/2]++;
                assert(t.odd>t.even);
                if (t.odd>record) { record=t.odd; winner=f; }
            } else assert(t.even==0);
            if (f==117723) {
                least=t.upper;
                smallest=f;
            } else other=min(other,t.lower);
            if (f==899563 || f==892747 || f==117723 || f==929467 || f==163 || f==850228)
                cout<<"sample "<<f<<" h="<<forms[f]<<" sign="<<t.sign<<" e="<<t.even<<" o="<<t.odd<<'\n';
        }
        if (f==1000 || f==10000 || f==100000 || f==limit) {
            cout<<f<<' '<<total<<' '<<neg;
            for (int count:dist) cout<<' '<<count;
            cout<<' '<<record<<' '<<winner<<' '<<record+2<<'\n';
        }
    }
    cout<<"largest cutoff "<<maxB<<"\nother lower bound (scaled) "<<other<<'\n';
    assert(other>58840000000LL && smallest && least<other);
    assert(total==303968 && neg==7025 && record==41127 && winner==899563);
}
