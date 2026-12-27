// Independent inverse-subset checks, including the labelled mutation census.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Letter = vector<int>;
using Machine = array<Letter,2>;
constexpr int S = 15 + (1<<8) - (1<<2);
int size_of(int bits) { return __builtin_popcount(unsigned(bits)); }

int pull(int target, const Letter& m) {
    int pre = 0;
    for (int i=0; i<int(m.size()); ++i)
        if (target & (1<<m[i])) pre |= 1<<i;
    return pre;
}

int first(const Machine& m, int target, int limit) {
    vector<int> todo{target};
    vector<bool> seen(1<<m[0].size());
    seen[target]=true;
    for (int d=1; d<=limit; ++d) {
        vector<int> next;
        for (int t : todo) for (auto& letter : m) {
            int u=pull(t,letter);
            if (size_of(u)>size_of(target)) return d;
            if (!seen[u]) {
                seen[u]=true;
                next.push_back(u);
            }
        }
        todo.swap(next);
        if (todo.empty()) break;
    }
    return limit+1;
}

bool strong(const Machine& m) {
    int n=m[0].size(), full=(1<<n)-1;
    int forward=1, back=1;
    for (int d=1; d<n; ++d) {
        for (auto& letter:m) {
            back |= pull(back,letter);
            for (int i=0;i<n;++i)
                if (forward & (1<<i)) forward |= 1<<letter[i];
        }
    }
    return forward==full && back==full;
}

bool syncable(const Machine& m) {
    int n=m[0].size();
    bool can[11][11]={};
    for (int i=0;i<n;++i) can[i][i]=true;
    bool changed=true;
    while (changed) {
        changed=false;
        for (int i=0;i<n;++i) for (int j=0;j<n;++j)
            for (auto& letter:m)
                if (!can[i][j] && can[letter[i]][letter[j]]) {
                    can[i][j]=true;
                    changed=true;
                }
    }
    for (int i=0;i<n;++i) for (int j=i+1;j<n;++j)
        if (!can[i][j]) return false;
    return true;
}

// Solve the homogeneous balance equations by cofactors, deleting column 0.
long long minor_det(const Machine& m,int skip) {
    int n=m[0].size();
    long long t[11][11]={};
    int row=0;
    for(int i=0;i<n;++i) if(i!=skip) {
        for(int j=1;j<n;++j)
            t[row][j-1]=2*(i==j)-(m[0][i]==j)-(m[1][i]==j);
        ++row;
    }
    long long divisor=1, sign=1;
    for(int k=0;k<n-2;++k) {
        int pivot=k;
        while(pivot<n-1 && t[pivot][k]==0) ++pivot;
        if(pivot==n-1) return 0;
        if(pivot!=k) {
            swap(t[pivot],t[k]);
            sign=-sign;
        }
        for(int i=k+1;i<n-1;++i) for(int j=k+1;j<n-1;++j) {
            long long v=t[k][k]*t[i][j]-t[i][k]*t[k][j];
            assert(v%divisor==0);
            t[i][j]=v/divisor;
        }
        divisor=t[k][k];
    }
    return sign*t[n-2][n-2];
}

long long bias(const Machine& m,int subset) {
    int n=m[0].size();
    long long scale=0, total=0, part=0;
    vector<long long> e(n), balance(n);
    for(int i=0;i<n;++i) {
        e[i]=(i%2?-1:1)*minor_det(m,i);
        assert(e[i]>0);
        scale=gcd(scale,e[i]);
        total+=e[i];
        if(subset & (1<<i)) part+=e[i];
        balance[i]+=2*e[i];
        for(auto& letter:m) balance[letter[i]]-=e[i];
    }
    for(auto v:balance) assert(v==0);
    return (n*part-size_of(subset)*total)/scale;
}

void family(int z) {
    vector<int> names={4,2,6,9,10};
    names.resize(z);
    sort(names.begin(),names.end());
    // Use core indices 0,1,3,5,7,8 and compress gaps for small z.
    vector<int> order={0,1,3,5,7,8};
    order.insert(order.end(),names.begin(),names.end());
    auto id=[&](int v){return int(find(order.begin(),order.end(),v)-order.begin());};
    Machine m={Letter{5,2,0,4,3,0},Letter{0,0,id(4),3,1,3}};
    int all=0, connected=0, stuck=0, sync=0;
    int count=1;
    for(int i=0;i<z;++i) count*=z+1;
    do {
        m[0].resize(6);
        for(int x:names) m[0].push_back(id(x));
        for(int i=0;i<count;++i) {
            int code=i;
            m[1].resize(6);
            for(int j=0;j<z;++j) {
                int digit=code%(z+1);
                code/=z+1;
                m[1].push_back(digit==0?3:5+digit);
            }
            ++all;
            if(!strong(m)) continue;
            ++connected;
            if(first(m,39,5+z)<6+z) continue;
            ++stuck;
            sync+=syncable(m);
            cout<<"survivor z="<<z<<" bias="<<bias(m,39)<<" maps";
            for(auto& l:m) {
                cout<<" [";
                for(int j=6;j<6+z;++j) cout<<order[l[j]]<<" ";
                cout<<"]";
            }
            cout<<"\n";
        }
    } while(next_permutation(names.begin(),names.end()));
    cout<<z<<" "<<all<<" "<<connected<<" "<<stuck<<" "<<sync<<"\n";
}

const Machine original={Letter{8,3,4,0,2,7,6,5,0},Letter{0,0,6,4,5,5,2,1,5}};
struct Counts { int tested=0, good=0, zero=0, positive=0; };
void mutate(Machine& m,int start,int left,Counts& counts) {
    if(left==0) {
        ++counts.tested;
        if(first(m,S,8)<=8 || !strong(m) || !syncable(m)) return;
        ++counts.good;
        auto value=bias(m,S);
        counts.zero+=value==0;
        counts.positive+=value>0;
        if(value==0) {
            cout<<"zero";
            for(auto& l:m) for(int i:l) cout<<" "<<i;
            cout<<"\n";
        }
        return;
    }
    for(int i=start;i<=18-left;++i) {
        int& entry=m[i/9][i%9];
        int old=entry;
        for(int j=0;j<9;++j) if(j!=old) {
            entry=j;
            mutate(m,i+1,left-1,counts);
        }
        entry=old;
    }
}

int main() {
    cout<<"z total strong strong_stuck also_sync (survivor order sorted Z)\n";
    for(int z=1;z<=5;++z) family(z);
    cout<<"r tested strong_sync_stuck zero positive\n";
    Machine m=original;
    for(int r=0;r<=3;++r) {
        Counts counts;
        mutate(m,0,r,counts);
        cout<<r<<" "<<counts.tested<<" "<<counts.good<<" "<<counts.zero<<" "<<counts.positive<<"\n";
    }
    assert(!syncable({Letter{0,1,2}, Letter{1,2,0}}));
    assert(!strong({Letter{0,0,0}, Letter{0,0,0}}));
    cout<<"negative controls passed\n";
}
