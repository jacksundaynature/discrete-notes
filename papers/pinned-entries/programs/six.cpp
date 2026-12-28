// Order 11. Two cyclic arrays and an arbitrary third array.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Perm = array<int,6>;
using Mask = __uint128_t;
int bit(int x){ return 1<<x; }
int countBits(int x){ return __builtin_popcount(x); }
vector<int> pairs5, fours;
int indexOf[32];

// Each bit represents the missing row pair and missing column pair.
vector<Mask> corePatterns(){
    vector<array<int,5>> permutations;
    array<int,5> p={0,1,2,3,4};
    do{ permutations.push_back(p); }while(next_permutation(p.begin(),p.end()));
    vector<Mask> patterns;
    for(auto a:permutations)for(auto c:permutations)if(a<c)
    for(auto e:permutations)if(c<e){
        bool latin=true;
        for(int i=0;i<5;i++)
            if(a[i]==c[i]||a[i]==e[i]||c[i]==e[i])latin=false;
        if(!latin)continue;
        Mask mask=0;
        for(int i=0;i<5;i++)for(int j=0;j<5;j++)for(int h=0;h<5;h++){
            int rows=bit(i)|bit(j)|bit(h);
            int cols=bit(a[i])|bit(c[j])|bit(e[h]);
            if(countBits(rows)==3&&countBits(cols)==3)
                mask|=Mask(1)<<(10*indexOf[31^rows]+indexOf[31^cols]);
        }
        patterns.push_back(mask);
    }
    return patterns;
}

int main(){
    for(int i=0;i<32;i++)if(countBits(i)==2){
        indexOf[i]=pairs5.size();
        pairs5.push_back(i);
    }
    for(int i=0;i<64;i++)if(countBits(i)==4&&(i&1))fours.push_back(i);
    vector<Perm> derangements;
    Perm p={0,1,2,3,4,5};
    do{
        bool ok=true;
        for(int i=0;i<6;i++)if(i==p[i])ok=false;
        if(ok)derangements.push_back(p);
    }while(next_permutation(p.begin(),p.end()));
    vector<pair<Perm,Perm>> choices;
    for(auto f:derangements)for(auto g:derangements)if(f<g){
        bool disjoint=true;
        for(int i=0;i<6;i++)if(f[i]==g[i])disjoint=false;
        if(disjoint)choices.emplace_back(f,g);
    }
    auto patterns=corePatterns();
    cout<<"rectangles "<<patterns.size()<<", permutation pairs "<<choices.size()<<endl;
    assert(patterns.size()==11040&&choices.size()==10640);
    for(int ban=0;ban<=5;ban++){
        vector<Mask> support(choices.size());
        for(int I=0;I<10;I++)for(int J=0;J<10;J++){
            auto steps=[](int mask){
                vector<int> d;
                for(int i=1;i<=5;i++)if(mask&bit(i-1))d.push_back(i);
                return d;
            };
            auto x=steps(pairs5[I]),y=steps(pairs5[J]);
            bool remaining[64][64]={};
            for(int R:fours)for(int a=0;a<6;a++)for(int c=0;c<6;c++){
                if((a==0&&x[0]==ban)||(c==0&&x[1]==ban))continue;
                int cols=bit(a)|bit(c);
                int syms=bit((a+x[0])%6)|bit((c+x[1])%6);
                if(countBits(cols)!=2||countBits(syms)!=2||((cols|syms)&~R))continue;
                for(int u=0;u<6;u++)for(int v=0;v<6;v++){
                    if((bit(u)|bit(v))!=(R^syms))continue;
                    int rows=bit((u+y[0])%6)|bit((v+y[1])%6);
                    if(countBits(rows)==2&&!(rows&~R))remaining[R^rows][R^cols]=true;
                }
            }
            for(size_t j=0;j<choices.size();j++){
                const auto &[f,g]=choices[j];
                bool ok=false;
                for(int a=0;a<6;a++)for(int c=0;c<6;c++)
                    ok|=remaining[bit(a)|bit(c)][bit(f[a])|bit(g[c])];
                if(ok)support[j]|=Mask(1)<<(10*I+J);
            }
        }
        int bad=0;
        for(Mask m:support)for(Mask w:patterns)if(!(w&m)){++bad;break;}
        cout<<"excluded X difference "<<ban<<" (0 means none), exceptional pairs "<<bad<<endl;
        assert(bad==2);
    }
}
