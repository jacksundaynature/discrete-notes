// Maximum induced matching threshold test on each hole graph.
#include <cassert>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using Bits = __uint128_t;
int sizeOf(Bits w) {
    return __builtin_popcountll(w)+__builtin_popcountll(w>>64);
}
int indexOf(Bits w) {
    return uint64_t(w) ? __builtin_ctzll(w) : 64+__builtin_ctzll(w>>64);
}
Bits adj[90];
bool has(Bits v,int k) {
    if (!k) return true;
    if(sizeOf(v)<2*k) return false;
    int pivot=-1,degree=0;
    for(Bits u=v;u;u&=u-1) {
        int i=indexOf(u);
        int d=sizeOf(v&adj[i]);
        if(d>degree) {
            degree=d;
            pivot=i;
        }
        if(!d) v^=Bits(1)<<i;
    }
    if(pivot<0 || sizeOf(v)<2*k) return false;
    v ^= Bits(1)<<pivot;
    Bits neighbors=v&adj[pivot];
    for(Bits u=neighbors;u;u&=u-1) {
        int j=indexOf(u);
        if(has(v & ~(neighbors|adj[j]),k-1)) return true;
    }
    return has(v,k);
}
int main(){
    int m,word;
    int count=0;
    while(cin>>m){
        assert(m==20);
        vector<int> w;
        for(int j=0;j<256-9*m;j++){
            if(!(cin>>word)) return 1;
            w.push_back(word);
        }
        for(int i=0;i<int(w.size());i++){
            adj[i]=0;
            for(int j=0;j<int(w.size());j++)
                if(__builtin_popcount(w[i]^w[j])==2) adj[i]|=Bits(1)<<j;
        }
        Bits all=(Bits(1)<<w.size())-1;
        assert(!has(all,31-m));
        assert(has(all,10));
        ++count;
    }
    assert(count==2);
    cout<<"Both hole sets admit 10 pairs and reject 11."<<endl;
}
