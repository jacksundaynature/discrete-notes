#include <algorithm>
#include <array>
#include <cstdio>
#include <cassert>
#include <set>
#include <vector>
using namespace std;
using S=array<int,16>;
int M[64][64],I[64],P[65][4096];
int mul(int a,int v){return M[a][v%64]+64*M[a][v/64];}
vector<int> reps(vector<int> H,int n){
    vector<int> r;
    bool taken[4096]={};
    for(int x=0;x<n;x++)if(!taken[x]){
        r.push_back(x);
        for(int y:H)taken[x^y]=true;
    }
    return r;
}
set<S> extend(vector<int> H,int n){
    set<vector<int>> L={H};
    while(L.begin()->size()<16){
        set<vector<int>> A;
        for(auto v:L)for(int x:reps(v,n))if(x){
            auto u=v;
            for(int y:v)u.push_back(x^y);
            sort(u.begin(),u.end());
            A.insert(u);
        }
        L.swap(A);
    }
    set<S> out;
    for(auto v:L){S w;copy(v.begin(),v.end(),w.begin());out.insert(w);}
    return out;
}
int main(){
    int a=1,E[126];
    for(int i=0;i<63;i++){
        E[i]=E[i+63]=a;
        a*=2;
        if(a>=64)a^=67;
    }
    assert(a==1 && set<int>(E,E+63).size()==63);
    for(int i=0;i<63;i++)for(int j=0;j<63;j++){
        M[E[i]][E[j]]=E[i+j];
        I[E[i]]=E[63-i];
    }
    for(int x=0;x<4096;x++){
        for(int j=0;j<=63;j++)P[j][x]=M[j][x%64]^(x/64);
        P[64][x]=x%64;
    }
    auto A=extend({0,1,64,65},4096);
    auto D=extend({0,1},64);
    printf("normalized %zu %zu\n",A.size(),D.size());
    vector<S> W,T;
    while(!A.empty()){
        S w=*A.begin();
        A.erase(w);
        int h[65]={};
        for(int i=1;i<16;i++)for(int j=0;j<=64;j++)h[j]+=P[j][w[i]]==0;
        if(*max_element(h,h+65)>3)continue;
        W.push_back(w);
        // Erase normalized images by using each ordered frame as a basis.
        for(int f=0;f<6;f++){
            for(int x:w)for(int y:w){
                int d=M[x%64][y/64]^M[x/64][y%64];
                if(!d)continue;
                S v;
                for(int i=0;i<16;i++){
                    int z=w[i];
                    int u=M[z%64][y/64]^M[z/64][y%64];
                    int b=M[z%64][x/64]^M[z/64][x%64];
                    v[i]=mul(I[d],u+64*b);
                }
                sort(v.begin(),v.end());
                A.erase(v);
            }
            for(int &z:w)z=M[z%64][z%64]+64*M[z/64][z/64];
        }
    }
    while(!D.empty()){
        S t=*D.begin();
        T.push_back(t);
        for(int x:t)if(x){
            S v=t;
            for(int &y:v)y=M[I[x]][y];
            sort(v.begin(),v.end());
            D.erase(v);
        }
    }
    printf("representatives %zu %zu\n",W.size(),T.size());
    long long total[16]={},pass[16]={},large[16]={},disjoint[16]={};
    for(S w:W){
        vector<int> B=reps({w.begin(),w.end()},4096);
        int heavy=0;
        vector<int> J;
        for(int j=0;j<65;j++){
            int h=0;
            for(int x:w)h+=P[j][x]==0;
            if(h==1)J.push_back(j);
            heavy+=h==4;
        }
        unsigned E0[65][64]={};
        for(int j=0;j<=64;j++)for(int i=0;i<16;i++)E0[j][P[j][w[i]]]|=1u<<i;
        for(S t:T){
            int b=t[8],c=t[4],d=t[2];
            vector<int> H;
            for(int x:w)for(int y:w)H.push_back(x^mul(b,y));
            vector<int> C=reps(H,4096);
            total[heavy]+=C.size()*65536LL;
            unsigned char Q[65][4096],bad[65][64]={};
            int n=0;
            // Pack the three quotient labels as base-four digits.
            for(int j:J){
                int q[64],s=0;
                for(int x=0;x<64;x++){
                    int y=x;
                    for(int v:w)y=min(y,x^P[j][v]);
                    q[x]=(x==y?s++:q[y]);
                }
                assert(s==4);
                for(int x=0;x<4096;x++)Q[n][x]=q[P[j][x]];
                for(int e=0;e<64;e++){
                    if(q[e])continue;
                    int shift=16*q[M[b][e]]+4*q[M[c][e]]+q[M[d][e]];
                    bad[n][shift]=1;
                }
                n++;
            }
            for(int x:C)for(int y:B){
                int L[65];
                for(int j=0;j<n;j++)L[j]=16*Q[j][x]+4*Q[j][y];
                for(int z:B){
                    int j=n-1;
                    while(j>=0&&!bad[j][L[j]+Q[j][z]])--j;
                    if(j>=0)continue;
                    pass[heavy]++;
                    int v[16],u[16];
                    for(int i=0;i<16;i++){
                        v[i]=(i&1?1:0)^(i&2?b:0)^(i&4?c:0)^(i&8?d:0);
                        u[i]=(i&2?x:0)^(i&4?y:0)^(i&8?z:0);
                    }
                    // Each row lists the allowed W indices for each element of T.
                    vector<array<unsigned,16>> rows;
                    bool big=false;
                    for(int a=0;a<65;a++)if(E0[a][0]>1){
                        for(int e=0;e<64;e++){
                            array<unsigned,16> K;
                            int size=0;
                            for(int i=0;i<16;i++){
                                K[i]=E0[a][P[a][u[i]]^M[e][v[i]]];
                                size+=__builtin_popcount(K[i]);
                            }
                            if(size>16)big=true;
                            if(size==16)rows.push_back(K);
                        }
                    }
                    if(big){large[heavy]++;continue;}
                    bool fail=false;
                    for(auto &l:rows)for(auto &r:rows){
                        bool hit=(l[0]&r[0])!=1;
                        for(int i=1;i<16;i++)if(l[i]&r[i])hit=true;
                        if(!hit)fail=true;
                    }
                    if(fail)disjoint[heavy]++;
                    else {printf("SURVIVOR\n");return 1;}
                }
            }
        }
    }
    printf("r triples passed large disjoint solutions\n");
    for(int i=0;i<16;i++)if(total[i])printf("%d %lld %lld %lld %lld %lld\n",i,total[i],pass[i],large[i],disjoint[i],pass[i]-large[i]-disjoint[i]);
}
