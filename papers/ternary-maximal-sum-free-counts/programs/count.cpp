// Enumerate legal subsets, then test all one-point extensions.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Mask = uint64_t;
Mask bit(int x) { return Mask(1) << x; }

struct Problem {
    int n;
    vector<Mask> edges;
    Mask forbidden = 0, pair_with[40] = {}, third[40][40] = {};

    Problem(int order, const vector<int>& factors, bool distinct) : n(order) {
        for (int x=0; x<n; ++x) for (int y=0; y<n; ++y) {
            int z=0, stride=1;
            for (int d : factors) {
                z += ((x/stride%d + y/stride%d)%d)*stride;
                stride *= d;
            }
            Mask e = bit(x) | bit(y) | bit(z);
            if (distinct && __builtin_popcountll(e)!=3) continue;
            edges.push_back(e);
            for (int v : {x,y,z}) {
                Mask rest=e ^ bit(v);
                if (!rest) forbidden |= bit(v);
                else if (!(rest & (rest-1))) pair_with[v] |= rest;
                else {
                    int i=__builtin_ctzll(rest);
                    third[v][i] |= rest ^ bit(i);
                }
            }
        }
    }
    bool extends(Mask a, int v) const {
        if ((forbidden & bit(v)) || (pair_with[v] & a)) return false;
        for (Mask s=a; s; s &= s-1)
            if (third[v][__builtin_ctzll(s)] & a) return false;
        return true;
    }
    void visit(Mask a, int start, vector<Mask>& out) const {
        bool maximal=true;
        for (int v=start; v<n; ++v) {
            if (extends(a,v)) {
                maximal=false;
                visit(a | bit(v),v+1,out);
            }
        }
        if (!maximal) return;
        for (int v=0; v<start; ++v)
            if (!(a & bit(v)) && extends(a,v)) return;
        out.push_back(a);
    }
    vector<Mask> brute() const {
        vector<Mask> result;
        for (Mask a=0; a<bit(n); ++a) {
            Mask covered=a;
            for (Mask e : edges) {
                Mask missing=e & ~a;
                if (!missing) { covered=0; break; }
                if (!(missing & (missing-1))) covered |= missing;
            }
            if (covered==bit(n)-1) result.push_back(a);
        }
        return result;
    }
};

void require(bool ok) {
    if (!ok) throw runtime_error("count check failed");
}
int groups=0, equalities=0;
long long total[2]={};
void list_groups(int n, int remaining, int divisor, vector<int> factors) {
    if (remaining>1) {
        for (int d=divisor; d<=remaining; d+=divisor) {
            if (d==1 || remaining%d) continue;
            auto next=factors;
            next.push_back(d);
            list_groups(n,remaining/d,d,next);
        }
        return;
    }
    ++groups;
    cout << n << " ";
    if (factors.empty()) cout << "1";
    for (size_t j=0;j<factors.size();++j) cout << (j?",":"") << factors[j];
    vector<Mask> family[2];
    for (int mode=0; mode<2; ++mode) {
        Problem p(n,factors,mode);
        auto &sets=family[mode];
        p.visit(0,0,sets);
        sort(sets.begin(),sets.end());
        if (n<=15) require(sets==p.brute());
        total[mode]+=sets.size();
        cout << " " << sets.size();
    }
    cout << "\n";
    if (family[0].size()==family[1].size()) ++equalities;
    require(family[0].size()<=family[1].size());
    require((family[0].size()==family[1].size())==all_of(factors.begin(),factors.end(),[](int d){return d==2;}));
    if (n==3) {
        require(family[0]==vector<Mask>{2,4});
        require(family[1]==vector<Mask>{3,5,6});
    }
    if (n==4 && factors.size()==1) {
        require(family[0]==vector<Mask>{4,10});
        require(family[1]==vector<Mask>{7,10,13});
    }
}
int main() {
    cout << "order factors ordinary distinct\n";
    for (int n=1;n<=40;++n) list_groups(n,n,1,{});
    cout << "groups " << groups << " equal " << equalities << " totals " << total[0] << " " << total[1] << "\n";
    require(groups==68 && equalities==6 && total[0]==134795 && total[1]==731571);
}
