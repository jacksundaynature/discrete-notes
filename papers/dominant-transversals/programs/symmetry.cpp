#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;
using Row = array<int,11>;
int p, f, n, L[11][11];
int move_by(int x,int d){
    return x==f ? f : (x/p)*p+(x%p+p+d)%p;
}
bool mate(int rows,int cols,int syms){
    if(!rows)return true;
    int best=12, r=-1, choices=0;
    for(int u=rows;u;u&=u-1){
        int i=__builtin_ctz(u), avail=0;
        for(int v=cols & ~(1<<i);v;v&=v-1){
            int j=__builtin_ctz(v);
            if(syms & (1<<L[i][j]))avail|=1<<j;
        }
        int count=__builtin_popcount(avail);
        if(count<best){
            best=count;r=i;choices=avail;
            if(best<=1)break;
        }
    }
    for(int w=choices;w;w&=w-1){
        int c=__builtin_ctz(w);
        if(mate(rows^(1<<r),cols^(1<<c),syms^(1<<L[r][c])))return true;
    }
    return false;
}
// Orbit of a column-symbol pair. In the fixed column only the cycle matters.
int orbit(int c,int s){
    if(c==f)return 2*n+s/p;
    return (c/p)*n+move_by(s,-(c%p));
}
map<int,vector<Row>> lists(int r){
    map<int,vector<Row>> groups;
    Row v{};
    for(int j=0;j<n;j++)v[j]=j;
    do{
        if(v[r]!=r)continue;
        int mask=0;
        for(int j=0;j<n;j++)if(j!=r){
            if(j==v[j])break;
            mask|=1<<orbit(j,v[j]);
        }
        if(__builtin_popcount(mask)==2*p)groups[mask].push_back(v);
    }while(next_permutation(v.begin(),v.begin()+n));
    return groups;
}
void install(int r,const Row &v){
    for(int d=0;d<p;d++)for(int j=0;j<n;j++)L[r+d][move_by(j,d)]=move_by(v[j],d);
}
int main(){
    for(int prime:{3,5}){
        p=prime;f=2*p;n=f+1;
        int all=(1<<(2*n+2))-1;
        all^=1<<orbit(0,0);
        all^=1<<orbit(p,p);
        auto A=lists(0),B=lists(p);
        long long count=0,fail=0;
        L[f][f]=f;
        for(int a:{1,p})for(int b=0;b<f;b++){
            if(b==p||a/p==b/p)continue;
            int weight=(a==1?p-1:p);
            for(int d=0;d<p;d++){
                L[f][d]=move_by(a,d);
                L[f][p+d]=move_by(b,d);
            }
            int rest=all^(1<<orbit(0,a))^(1<<orbit(p,b));
            for(auto &[m,left]:A){
                if(m & ~rest)continue;
                auto it=B.find(rest^m);
                if(it==B.end())continue;
                for(auto &u:left){
                    install(0,u);
                    for(auto &v:it->second){
                        install(p,v);
                        count+=weight;
                        int free=(1<<n)-1;
                        if(!mate(free,free,free))fail+=weight;
                    }
                }
            }
        }
        printf("order %d labelled %lld dominant %lld\n",n,count,fail);
        if(p==3)assert(count==804&&fail==162);
        if(p==5)assert(count==44392080&&fail==0);
    }
}

