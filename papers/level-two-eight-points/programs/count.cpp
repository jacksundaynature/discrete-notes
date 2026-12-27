// All unordered completions of the coordinate frame, without orbit pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using V = array<int,3>;
const int N = 1057;
int plusF[32][32], minusF[32][32], prod[32][32], reciprocal[32];
int joinID[N][N], pointID[32][32][32];
bool incident[N][N];
vector<V> plane;
int q;

void field(int order) {
    q = order;
    // Entries are the coefficients of T^d modulo the monic polynomial.
    map<int,vector<int>> reductions = {
        {4,{1,1}}, {8,{1,1,0}}, {9,{2,0}}, {16,{1,1,0,0}},
        {25,{3,0}}, {27,{2,1,0}}, {32,{1,0,1,0,0}}
    };
    vector<int> r = reductions.count(q) ? reductions[q] : vector<int>{0};
    int d = r.size(), p = 2;
    while(q%p) ++p;
    for(int a=0;a<q;++a) for(int b=0;b<q;++b) {
        int place=1, x=a, y=b, sum=0;
        for(int i=0;i<d;++i) {
            sum += ((x%p+y%p)%p)*place;
            x/=p; y/=p; place*=p;
        }
        assert(place==q);
        plusF[a][b]=sum;
        minusF[sum][a]=b;
    }
    for(int a=0;a<q;++a) for(int b=0;b<q;++b) {
        int x=a, y=b, z=0;
        for(int i=0;i<d;++i) {
            for(int j=0;j<y%p;++j) z=plusF[z][x];
            y/=p;
            int lead=x/(q/p);
            x=x*p%q;
            for(int k=d-1;k>=0;--k) {
                // Add lead*r[k]*T^k, one coefficient at a time.
                int place=1;
                for(int h=0;h<k;++h) place*=p;
                x=plusF[x][(lead*r[k]%p)*place];
            }
        }
        prod[a][b]=z;
    }
    for(int a=1;a<q;++a) {
        bool seen[32]={};
        for(int b=0;b<q;++b) {
            int c=prod[a][b];
            assert(!seen[c]);
            seen[c]=true;
            if(c==1) reciprocal[a]=b;
        }
    }
}

int id(V v) {
    for(int c:v) if(c) {
        for(int &x:v) x=prod[x][reciprocal[c]];
        return pointID[v[0]][v[1]][v[2]];
    }
    return -1;
}

void geometry() {
    plane.clear();
    auto insert=[](V v) {
        pointID[v[0]][v[1]][v[2]]=plane.size();
        plane.push_back(v);
    };
    insert({0,0,1});
    for(int i=0;i<q;++i) insert({0,1,i});
    for(int i=0;i<q;++i) for(int j=0;j<q;++j) insert({1,i,j});
    int n=plane.size();
    for(int i=0;i<n;++i) for(int j=0;j<n;++j) {
        V a=plane[i], b=plane[j], c;
        int s=0;
        for(int k=0;k<3;++k) {
            int u=(k+1)%3, v=(k+2)%3;
            c[k]=minusF[prod[a[u]][b[v]]][prod[a[v]][b[u]]];
            s=plusF[s][prod[a[k]][b[k]]];
        }
        joinID[i][j]=id(c);
        incident[i][j]=(s==0);
    }
}

// The newest point is paired with a. Pair b with each of c,d,e.
bool forbidden(int w,int a,int b,int c,int d,int e) {
    int line=joinID[w][a];
    return incident[line][joinID[joinID[b][c]][joinID[d][e]]] ||
           incident[line][joinID[joinID[b][d]][joinID[c][e]]] ||
           incident[line][joinID[joinID[b][e]][joinID[c][d]]];
}

bool appendable(const vector<int>& s,int w) {
    int n=s.size();
    for(int i=0;i<n;++i) {
        if(w==s[i]) return false;
        for(int j=0;j<i;++j) if(incident[joinID[s[i]][s[j]]][w]) return false;
    }
    for(int i=0;i<n;++i) for(int j=0;j<i;++j)
    for(int k=0;k<j;++k) for(int l=0;l<k;++l) for(int m=0;m<l;++m) {
        int a=s[i],b=s[j],c=s[k],d=s[l],e=s[m];
        if(forbidden(w,a,b,c,d,e) || forbidden(w,b,a,c,d,e) ||
           forbidden(w,c,a,b,d,e) || forbidden(w,d,a,b,c,e) ||
           forbidden(w,e,a,b,c,d)) return false;
    }
    return true;
}

long long counts[10];
vector<int> selected;
void enumerate_sets(const vector<int>& pool) {
    int k=selected.size();
    assert(k<=9);
    ++counts[k];
    vector<int> live;
    for(int x:pool) if(appendable(selected,x)) live.push_back(x);
    for(int i=0;i<int(live.size());++i) {
        selected.push_back(live[i]);
        enumerate_sets(vector<int>(live.begin()+i+1,live.end()));
        selected.pop_back();
    }
}

int main() {
    cout << "q N4 N5 N6 N7 N8 N9\n";
    for(int order:{2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31,32}) {
        field(order);
        geometry();
        selected={id({1,0,0}),id({0,1,0}),id({0,0,1}),id({1,1,1})};
        assert(!appendable(selected,id({1,1,0})));
        if(q==23) {
            vector<int> bad;
            for(int t:{0,1,2,22,3,21}) bad.push_back(id({1,t,prod[t][t]}));
            for(int i=0;i<6;++i) {
                auto five=bad;
                five.erase(five.begin()+i);
                assert(!appendable(five,bad[i]));
            }
        }
        vector<int> pool;
        for(int i=0;i<int(plane.size());++i)
            if(find(selected.begin(),selected.end(),i)==selected.end()) pool.push_back(i);
        fill(counts,counts+10,0);
        enumerate_sets(pool);
        cout << q;
        for(int k=4;k<=9;++k) cout << ' ' << counts[k];
        cout << endl;
        assert(counts[9]==0);
    }
}
