// Enumerate alternating lists of extrema up to reflection. Zero-based vertices.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;

constexpr int N = 18;
using Row = array<int,N>;
int n, unit;
Row limit;
struct Choice {
    int a, b;
    Row prefix;
};
struct Site {
    int x, weight;
    vector<Choice> rows;
};
vector<Site> highs, lows;
Row lower[N], upper[N];
Choice witness[N];
int active[N];
long long cases, mixed;
bool tighten;

void require(bool ok) {
    if (!ok) {
        cerr << "invalid certificate or uncovered case at n=" << n << '\n';
        exit(1);
    }
}

int last(int x) { return max(x, n-1-x); }

Choice make_row(int x, int weight, int a, int b) {
    Choice row{a,b,{}};
    for (int r : {a,b}) {
        int l = max(0,x-r), h = min(n-1,x+r);
        int step = weight * (unit/2 / (h-l+1));
        for (int k=1; k<n; ++k)
            row.prefix[k] += step * clamp(k-l,0,h-l+1);
    }
    return row;
}

// Rebuild on vertices from distances, independently of the search rows.
void verify() {
    Row mass{};
    auto add = [&](int x, int r, int factor) {
        require(0 <= r && r <= last(x));
        int size = 0;
        for (int j=0; j<n; ++j) size += abs(j-x)<=r;
        require(unit % (2*size) == 0);
        for (int j=0; j<n; ++j)
            if (abs(j-x)<=r) mass[j] += factor*(unit/(2*size));
    };
    for (int j=0; j<int(highs.size()); ++j)
        add(highs[j].x,active[j],2*highs[j].weight);
    int halves = 0;
    for (int j=0; j<int(lows.size()); ++j) {
        add(lows[j].x,witness[j].a,-lows[j].weight);
        add(lows[j].x,witness[j].b,-lows[j].weight);
        halves += witness[j].a != witness[j].b;
    }
    require(halves<=1);
    int tail=0;
    for (int k=n-1; k>0; --k) {
        tail += mass[k];
        require(abs(tail)<=limit[k]);
    }
    require(tail+mass[0]==0);
}

bool fit(int j, const Row& balance, int pair_at) {
    if (j==int(lows.size())) {
        verify();
        return true;
    }
    for (const Choice& row : lows[j].rows) {
        bool pair = row.a!=row.b;
        if (pair && j!=pair_at) break;
        Row next{};
        int k=1;
        for (; k<n; ++k) {
            next[k]=balance[k]-row.prefix[k];
            if (next[k]<lower[j+1][k] || next[k]>upper[j+1][k]) break;
        }
        if (k==n) {
            witness[j]=row;
            if (fit(j+1,next,pair_at)) return true;
        }
    }
    return false;
}

void choose_highs(int j, Row balance) {
    if (j==int(highs.size())) {
        ++cases;
        if (fit(0,balance,-1)) return;
        ++mixed;
        for (int h=0; h<int(lows.size()); ++h)
            if (fit(0,balance,h)) return;
        require(false);
        return;
    }
    for (const Choice& row : highs[j].rows) {
        active[j]=row.a;
        Row next=balance;
        for (int k=1; k<n; ++k) next[k]+=row.prefix[k];
        choose_highs(j+1,next);
    }
}

void solve(const vector<int>& points, bool peak) {
    highs.clear();
    lows.clear();
    for (int x : points) {
        Site site{x,(x==0 || x==n-1)?1:2,{}};
        (peak ? highs : lows).push_back(site);
        peak=!peak;
    }
    for (int i=0; i<int(highs.size()); ++i) {
        Site& p=highs[i];
        p.rows.push_back(make_row(p.x,p.weight,0,0));
        if (i==0 || i+1==int(highs.size())) continue;
        for (int r=1; p.x-r>0 && p.x+r<n-1; ++r) {
            int inside=0;
            for (const Site& v : lows)
                if (abs(v.x-p.x)<r) inside |= v.x<p.x ? 1 : 2;
            if (inside==3) p.rows.push_back(make_row(p.x,p.weight,r,r));
        }
    }
    sort(lows.begin(),lows.end(),[](const Site& a, const Site& b){
        return last(a.x)>last(b.x);
    });
    int m=int(lows.size());
    for (int k=1; k<n; ++k) {
        lower[m][k]=-limit[k];
        upper[m][k]=limit[k];
    }
    for (int j=m-1; j>=0; --j) {
        Site& v=lows[j];
        int top=last(v.x);
        for (int r=0; r<=top; ++r)
            v.rows.push_back(make_row(v.x,v.weight,r,r));
        for (int k=1; k<n; ++k) {
            int lo=v.weight*unit, hi=0;
            for (const Choice& row : v.rows) {
                lo=min(lo,row.prefix[k]);
                hi=max(hi,row.prefix[k]);
            }
            lower[j][k]=lower[j+1][k]+lo;
            upper[j][k]=upper[j+1][k]+hi;
        }
        for (int a=0; a<top; ++a)
            for (int b=a+1; b<=top; ++b)
                v.rows.push_back(make_row(v.x,v.weight,a,b));
    }
    choose_highs(0,Row{});
}

int main(int argc,char** argv) {
    tighten=argc==2 && string(argv[1])=="--tighten";
    if (argc!=1 && !tighten) return 2;
    cout << "n cases mixed\n";
    for (n=3; n<=N; ++n) {
        cases=mixed=0;
        unit=2;
        for (int i=1; i<=n; ++i) unit=lcm(unit/2,i)*2;
        for (int k=1; k<n; ++k)
            limit[k]=unit-unit/(1+max(k,n-k))-int(tighten);
        for (int mask=0; mask<(1<<(n-2)); ++mask) {
            vector<int> points{0};
            for (int i=1; i<n-1; ++i)
                if (mask & (1<<(i-1))) points.push_back(i);
            points.push_back(n-1);
            int mirror=0;
            for (int x : points)
                if (x>0 && x<n-1) mirror |= 1<<(n-2-x);
            if (mask>mirror) continue;
            solve(points,true);
            if (mask!=mirror || points.size()%2==1) solve(points,false);
        }
        cout << n << ' ' << cases << ' ' << mixed << endl;
    }
}
