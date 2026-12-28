// C++17. Sets of vertices are unsigned 64-bit masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask = uint64_t;
int wt(Mask m) { return __builtin_popcountll(m); }
int first(Mask m) { return __builtin_ctzll(m); }
Mask bit(int i) { return Mask(1) << i; }
struct Block { Mask mask; bool half; };
vector<Block> through[64];
vector<Mask> second;
int n;
long long nodes;

bool solve(Mask freeSet, Mask usedHalves, int b, int t) {
    ++nodes;
    int waste = (n+1)*b + 4*t - wt(freeSet);
    if (waste < 0) return false;
    if (!freeSet) return t == 0;
    int best = 400;
    Block branch[32];
    for (Mask points=freeSet; points; points &= points-1) {
        int count=0;
        Block candidates[32];
        for (Block c : through[first(points)]) {
            if (c.half) {
                if (!t || (c.mask & usedHalves)) continue;
            } else if (!b) continue;
            if (wt(c.mask & ~freeSet)>waste) continue;
            candidates[count++]=c;
            if (count>=best) break;
        }
        if (!count) return false;
        if (count<best) {
            best=count;
            copy(candidates,candidates+best,branch);
        }
    }
    for (int i=0;i<best;i++) {
        auto c=branch[i];
        Mask nextHalves = c.half ? usedHalves | c.mask : usedHalves;
        if (solve(freeSet & ~c.mask,nextHalves,b-int(!c.half),t-int(c.half))) return true;
    }
    return false;
}

void prepare() {
    for (auto &v:through) v.clear();
    second.clear();
    set<Mask> halves;
    for (int x=0;x<(1<<n);x++) {
        Mask ball=bit(x);
        for(int i=0;i<n;i++) ball |= bit(x^(1<<i));
        for(Mask m=ball;m;m&=m-1) through[first(m)].push_back({ball,false});
        for(int j=1;j<(1<<n);j++) if(wt(j)==3) {
            Mask h=0;
            for(int z=j;;z=(z-1)&j) {
                if(wt(z)==2 || z==0) h |= bit(x^z);
                if(!z) break;
            }
            halves.insert(h);
        }
    }
    assert(int(halves.size())==(n*(n-1)*(n-2)/6)*(1<<(n-2)));
    for(auto h:halves)
        for(Mask m=h;m;m&=m-1) through[first(m)].push_back({h,true});

    // Generate the stabilizer of the first half by simple generators.
    Mask base=*halves.begin();
    assert(base==(bit(0)|bit(3)|bit(5)|bit(6)));
    set<Mask> seen;
    for(auto h:halves) if(!(base&h) && !seen.count(h)) {
        second.push_back(h);
        vector<Mask> todo{h};
        seen.insert(h);
        while(!todo.empty()) {
            Mask u=todo.back();
            todo.pop_back();
            for(int i=0;i<n-1;i++) {
                Mask v=0;
                for(Mask m=u;m;m&=m-1) {
                    int x=first(m);
                    if(i==2) x ^= 3;
                    else if(((x>>i)^(x>>(i+1)))&1) x ^= 3<<i;
                    v |= bit(x);
                }
                assert(halves.count(v) && !(v&base));
                if(seen.insert(v).second) todo.push_back(v);
            }
        }
    }
    cout<<"dimension "<<n<<" second orbits "<<second.size()<<endl;
}

bool feasible(int k,int t) {
    Mask all=~Mask(0)>>(64-(1<<n));
    if(t==0) return solve(all ^ through[0][0].mask,0,k-1,0);
    Mask base=bit(0)|bit(3)|bit(5)|bit(6);
    Mask rest=all ^ base;
    if(t==1) return solve(rest,base,k-1,0);
    for(Mask h:second) if(solve(rest^h,base|h,k-t,t-2)) return true;
    return false;
}
int main() {
    for(n=5;n<=6;n++) {
        prepare();
        int optimum=n==5 ? 7 : 12;
        for(int k=optimum-1;k<=optimum;k++) {
            for(int t=0;k*(n+1)-(n-3)*t>=(1<<n);t++) {
                nodes=0;
                bool ok=feasible(k,t);
                cout<<n<<" "<<k<<" "<<t<<" "<<(ok?"yes":"no")<<" "<<nodes<<endl;
                assert(ok==(k==optimum && (t==0 || t==1+(n==6)*3 || (n==5 && t==3))));
            }
        }
    }
}
