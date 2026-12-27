// Enumerate column subsets. For exact counts use inclusion-exclusion on
// the set of columns hit by a map choosing one allowed entry per row.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <string>
using namespace std;

using Perm = array<int,8>;
using Square = array<Perm,8>;
const Perm id = {0,1,2,3,4,5,6,7};
int bits[256];

Perm digits(string s) {
    Perm f;
    for (int i=0; i<8; ++i) f[i]=s.at(i)-'0';
    Perm sorted=f;
    sort(sorted.begin(),sorted.end());
    assert(sorted==id);
    return f;
}

Square square(int a) {
    Square s;
    for (int i=0; i<8; ++i) for (int j=0; j<8; ++j) {
        int x=i%4, y=j%4, e=i/4, h=j/4;
        if (a==0) s[i][j]=(i+j)%8;
        if (a==1) s[i][j]=(x+y)%4+4*(e^h);
        if (a==2) s[i][j]=i^j;
        if (a==3 || a==4) s[i][j]=(4+x+(e?-y:y)+2*(a-3)*e*h)%4+4*(e^h);
        if (a>=5) s[i][j]=((i+j)%8) ^ (x==0 && y<a-4 ? 4 : 0);
    }
    return s;
}

Perm graph(const Square& l, const Square& r, const Perm& f, const Perm& pi) {
    Perm neighbours{};
    for (int j=0; j<8; ++j) for (int k=0; k<8; ++k) {
        int i=0;
        while (i<8 && l[i][j]!=f[r[pi[i]][k]]) ++i;
        if (i==8) neighbours[j] |= 1<<k;
    }
    return neighbours;
}

bool hall(const Perm& g) {
    int u[256]={};
    for (int s=1; s<256; ++s) {
        u[s]=u[s&(s-1)] | g[__builtin_ctz(s)];
        if (bits[u[s]]<bits[s]) return false;
    }
    return true;
}

int count_maps(const Perm& g) {
    int total=0;
    for (int s=1; s<256; ++s) {
        int ways=1;
        for (int mask:g) ways*=bits[mask&s];
        total+=(bits[s]%2 ? -ways : ways);
    }
    return total;
}

int main(int argc, char** argv) {
    for (int s=1; s<256; ++s) bits[s]=bits[s/2]+s%2;
    Square a[7];
    for (int k=0; k<7; ++k) {
        a[k]=square(k);
        int trades=0;
        for (int i=0; i<8; ++i) for (int j=0; j<8; ++j) {
            int row=0,col=0;
            for (int h=0; h<8; ++h) {
                row |= 1<<a[k][i][h];
                col |= 1<<a[k][h][i];
            }
            assert(row==255 && col==255);
            for (int u=0; u<i; ++u) for (int v=0; v<j; ++v)
                trades+=(a[k][i][j]==a[k][u][v] && a[k][i][v]==a[k][u][j]);
        }
        cout << k << " intercalates " << trades << '\n';
    }
    Perm shift=digits("02463175");
    Square fixed;
    for (int i=0; i<8; ++i) fixed[i]=a[2][shift[i]];
    Perm empty=graph(fixed,a[2],id,id);
    assert(empty==Perm{} && !hall(empty) && count_maps(empty)==0);
    if (argc==2 && string(argv[1])!="three") return 2;
    Perm pi=id;
    do {
        assert(!hall(graph(Square{},Square{},id,pi)));
    } while (next_permutation(pi.begin(),pi.end()));
    cout << "Fixed XOR rejected, zero arrays rejected for all rows\n";
    int cases=0;
    int by_trial[4]={};
    for (int i=0; i<7; ++i) for (int j=i; j<7; ++j) {
        int histogram[4]={};
        Perm f=id;
        do {
            pi=id;
            int trial=0;
            while (!hall(graph(a[i],a[j],f,pi))) {
                if (++trial==(argc==2?3:4)) {
                    cout << "No match in " << trial << " trials for " << i << ' ' << j << ' ';
                    for (int x:f) cout << x;
                    cout << '\n';
                    return 1;
                }
                next_permutation(pi.begin(),pi.end());
            }
            ++histogram[trial];
            ++by_trial[trial];
            ++cases;
        } while (next_permutation(f.begin(),f.end()));
        cout << i << ' ' << j << " first successes";
        for (int value:histogram) cout << ' ' << value;
        cout << '\n';
    }
    assert(cases==1128960);
    cout << "Total " << cases << '\n';
    cout << "By trial";
    for (int count:by_trial) cout << ' ' << count;
    cout << '\n';
    Perm f=digits("02457136"), rho=digits("62473051");
    pi=id;
    for (int k=0; k<4; ++k) {
        int count=count_maps(graph(a[5],a[6],f,pi));
        assert(count==(k==3?7:0));
        cout << "Trial " << k+1 << " count " << count << '\n';
        if (k<3) next_permutation(pi.begin(),pi.end());
    }
    for (int i=0; i<8; ++i) {
        for (int j=0; j<8; ++j) {
            int x=f[a[6][pi[i]][rho[j]]];
            assert(x!=a[5][i][j]);
            cout << x;
        }
        cout << '\n';
    }
    for (string pair:{"02","03","00","12","34","56","06","26","46","00*"}) {
        int i=pair[0]-'0',j=pair[1]-'0';
        Perm lab=pair.size()==3 ? digits("02461357") : id;
        int good=0, total=0;
        pi=id;
        do {
            Perm g=graph(a[i],a[j],lab,pi);
            int cnt=count_maps(g);
            assert(cnt>=0 && hall(g)==(cnt>0));
            good+=cnt>0;
            total+=cnt;
        } while (next_permutation(pi.begin(),pi.end()));
        cout << i << ' ' << j << ' ';
        for (int x:lab) cout << x;
        cout << ' ' << good << ' ' << total << '\n';
    }
}
