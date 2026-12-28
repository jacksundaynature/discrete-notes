#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>

#include <vector>
using namespace std;
using Bits=unsigned long long;
using Perm=array<int,7>;
int b(int x){return 1<<x;}
int sz(Bits x){return __builtin_popcountll(x);}
int rot(int x,int i){return ((x<<i)|(x>>(7-i)))&127;}
int mult(int x,int i){
    int y=0;
    for(int j=0;j<7;j++)if(x&b(j))y|=b(i*j%7);
    return y;
}
int main(){
    vector<Perm> der;
    vector<Bits> masks;
    Perm p={0,1,2,3,4,5,6};
    do{
        Bits mask=0;
        for(int i=0;i<7;i++)if(i!=p[i])mask|=1ULL<<(7*i+p[i]);
        if(sz(mask)==7){der.push_back(p);masks.push_back(mask);}
    }while(next_permutation(p.begin(),p.end()));
    vector<int> sub;
    for(int i=0;i<128;i+=2)if(sz(i)==3)sub.push_back(i);
    int mn=400, mx=0, forced=0, reps=0;
    bool control=false;
    for(int u:sub)for(int v:sub){
        bool rep=true;
        for(int t=1;t<=6;t++)if(make_pair(mult(u,t),mult(v,t))<make_pair(u,v))rep=false;
        if(!rep)continue;
        ++reps;
        // Partition the six outer symbols between X heads and Y tails.
        // Within each block use increasing differences.
        int allowed[128][128]={};
        int d[6],n=0;
        for(int mask:{u,v})for(int i=1;i<7;i++)if(mask&b(i))d[n++]=i;
        array<int,6> a={1,2,3,4,5,6};
        do{
            int cols=0,rows=0;
            for(int i=0;i<3;i++){
                cols|=b((a[i]+7-d[i])%7);
                rows|=b((a[i+3]+d[i+3])%7);
            }
            if(sz(rows)!=3||sz(cols)!=3||((rows|cols)&1))continue;
            for(int h=0;h<7;h++)allowed[rot(126^rows,h)][rot(126^cols,h)]|=b(h);
        }while(next_permutation(a.begin(),a.end()));
        int ct=0;
        for(auto &l:allowed)for(auto x:l)ct+=x!=0;
        mn=min(mn,ct);
        // Bit sets of third arcs. Track allowed omissions and omissions other than 0.
        Bits ext[49][49][2]={};
        for(int x=0;x<49;x++)for(int y=0;y<49;y++)for(int z=0;z<49;z++){
            if(x/7==x%7||y/7==y%7||z/7==z%7)continue;
            int a=b(x/7)|b(y/7)|b(z/7), e=b(x%7)|b(y%7)|b(z%7);
            int w=allowed[a][e];
            if(w)ext[x][y][0]|=1ULL<<z;
            if(w&126)ext[x][y][1]|=1ULL<<z;
        }
        for(int i=0;i<(int)der.size();i++){
            Bits opt[49][2]={};
            for(int j=0;j<7;j++)for(int y=0;y<49;y++)for(int h=0;h<2;h++)
                opt[y][h]|=ext[7*j+der[i][j]][y][h];
            for(int l=i+1;l<(int)der.size();l++){
                if(masks[i]&masks[l])continue;
                Bits miss[2]={};
                for(int h=0;h<2;h++){
                    Bits good=masks[i]|masks[l];
                    for(int j=0;j<7;j++)good|=opt[7*j+der[l][j]][h];
                    miss[h]=0x1ffffffffffffULL&~good&~0x1010101010101ULL;
                }
                mx=max(mx,sz(miss[0]));
                forced=max(forced,sz(miss[1]));
                if(sz(miss[1])>=7){
                    for(auto a:masks)if((a&miss[1])==a){
                        cout<<"Failed "<<u<<" "<<v<<" "<<masks[i]<<" "<<masks[l]<<" "<<a<<endl;
                        return 1;
                    }
                }
            }
        }
        if(u==14&&v==14){
            Perm f={1,0,3,2,5,6,4},g={2,3,0,4,6,1,5},h={3,4,5,6,0,2,1};
            int omissions=0;
            for(int i=0;i<7;i++)for(int j=0;j<7;j++)for(int k=0;k<7;k++)
                omissions|=allowed[b(i)|b(j)|b(k)][b(f[i])|b(g[j])|b(h[k])];
            assert(omissions==126);
            control=true;
            cout<<"negative control, possible omission mask "<<omissions<<endl;
        }
    }
    assert(control&&der.size()==1854&&reps==68&&mn==273&&mx==6&&forced==9);
    cout<<der.size()<<" "<<reps<<" "<<mn<<" "<<mx<<" "<<forced<<endl;
}
