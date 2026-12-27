#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <algorithm>
using namespace std;
using Word = uint64_t;
using Profile = array<signed char,38>;
int n, weight, multiplier;
Word mask;
vector<int> units;
long long sets_seen, affine, tested, real_count, three_count, orbit_total;
set<Profile> real_profiles, three_profiles;
int pop(Word x) { return __builtin_popcountll(x); }
int low(Word x) { return __builtin_ctzll(x); }
Word rotate_by(Word x,int k) {return ((x>>k)|(x<<(n-k)))&mask;}
Word remap(Word x,int u){
    Word out=0;
    while(x){
        out |= 1ULL << (low(x)*u%n);
        x &= x-1;
    }
    return out;
}
bool representative(Word x){
    int stabilizer=0;
    for(int u: units){
        Word image=remap(x,u);
        for(Word rest=image;rest;rest&=rest-1){
            Word other=rotate_by(image,low(rest));
            if(other<x) return false;
            stabilizer+=other==x;
        }
    }
    orbit_total+=n*units.size()/stabilizer;
    return true;
}
int skew(Word x,Word y,int s){
    return pop(y&rotate_by(x,s))-pop(y&rotate_by(x,n-s));
}
int equal_count(Word x,Word y,int s){
    Word z=mask^x^y;
    return pop(x&rotate_by(x,s))+pop(y&rotate_by(y,s))+pop(z&rotate_by(z,s));
}
void save(Word x,Word y,bool real){
    int e[38],d[38];
    for(int s=0;s<n;s++){
        e[s]=equal_count(x,y,s);
        d[s]=skew(x,y,s);
    }
    for(int s=1;s<n;s++){
        int t=real?n-s:s*multiplier%n;
        if(e[s]!=e[t] || d[s]!=d[t]) return;
    }
    if(real) ++real_count;
    else ++three_count;
    Profile best;
    best.fill(100);
    for(int u:units){
        Profile p{};
        for(int s=1;s<=n/2;s++){
            p[2*s-2]=e[s*u%n];
            p[2*s-1]=d[s*u%n];
        }
        best=min(best,p);
    }
    (real?real_profiles:three_profiles).insert(best);
}
void enumerate(Word x,bool real){
    Word support=mask^x;
    Word basis[38]={};
    auto add=[&](Word row){
        row&=support;
        while(row){
            int j=low(row);
            if(!basis[j]){basis[j]=row;return;}
            row^=basis[j];
        }
    };
    auto row=[&](int s){return rotate_by(x,s)^rotate_by(x,n-s);};
    for(int s=1;s<n/2;s++){
        if(real) add(row(s));
        else add(row(s)^row(multiplier*s%n));
    }
    vector<Word> generators;
    for(int i=n-1;i>=0;i--){
        if(!(support>>i&1) || basis[i]) continue;
        Word v=1ULL<<i;
        for(int j=i-1;j>=0;j--)
            if(__builtin_parityll(v&basis[j])) v|=1ULL<<j;
        generators.push_back(v);
    }
    generators.pop_back();
    Word limit=1ULL<<generators.size();
    tested+=limit;
    Word y=0;
    for(Word i=1;i<limit;i++){
        y^=generators[low(i)];
        if(pop(y)!=weight+1) continue;
        if(real){
            if(skew(x,y,1) || skew(x,y,2) || skew(x,y,3)) continue;
        }else{
            if(skew(x,y,1)!=skew(x,y,multiplier)) continue;
            if(equal_count(x,y,1)!=equal_count(x,y,multiplier)) continue;
            if(skew(x,y,2)!=skew(x,y,2*multiplier)) continue;
        }
        save(x,y,real);
    }
}
void extend(Word x,int last,int remaining,int gap){
    if(!remaining){
        ++sets_seen;
        if(!representative(x)) return;
        ++affine;
        enumerate(x,true);
        enumerate(x,false);
        return;
    }
    int bound=min(last+gap,n-gap-remaining);
    for(int j=last+1;j<=bound;j++)
        extend(x|(1ULL<<j),j,remaining-1,gap);
}
void check(const set<Profile>& profiles){
    int hits=0;
    for(Profile p:profiles){
        Profile best;
        best.fill(100);
        int e[38],d[38];
        for(int s=1;s<=n/2;s++){
            e[s]=e[n-s]=2*weight-p[2*s-2];
            d[s]=-p[2*s-1];
            d[n-s]=p[2*s-1];
        }
        for(int u:units){
            Profile q{};
            for(int s=1;s<=n/2;s++){
                q[2*s-2]=e[s*u%n];
                q[2*s-1]=d[s*u%n];
            }
            best=min(best,q);
        }
        hits+=profiles.count(best);
    }
    cout<<profiles.size()<<" profiles, "<<hits<<" matching profiles\n";
    if((n==26)!=(hits>0)) exit(1);
}
int main(){
    for(int length:{26,38}){
        n=length;
        weight=(n-2)/3;
        multiplier=n==26?3:7;
        mask=(1ULL<<n)-1;
        units.clear();
        real_profiles.clear();
        three_profiles.clear();
        sets_seen=affine=tested=real_count=three_count=orbit_total=0;
        for(int i=1;i<n;i++) if(gcd(i,n)==1) units.push_back(i);
        for(int gap=(n+weight-1)/weight;gap<=n-weight+1;gap++){
            extend(1ULL|(1ULL<<(n-gap)),0,weight-2,gap);
            cerr<<gap<<" "<<affine<<" "<<tested<<" "<<real_count<<" "<<three_count<<endl;
        }
        cout<<n<<" sets "<<sets_seen<<" orbits "<<affine<<" mass "<<orbit_total<<" assignments "<<tested<<endl;
        long long expected=1;
        for(int k=1;k<=weight;k++) expected=expected*(n+1-k)/k;
        if(orbit_total!=expected) return 1;
        cout<<"real "<<real_count<<" ";
        check(real_profiles);
        cout<<"order three "<<three_count<<" ";
        check(three_profiles);
    }
}
