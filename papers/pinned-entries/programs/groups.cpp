#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Mask=unsigned long long;
int bit(int i){return 1<<i;}
int sizeM(Mask m){return __builtin_popcountll(m);}
int diff(int x,int y,int q,bool vectorGroup){
    if(vectorGroup) return (x%3-y%3+3)%3+3*((x/3-y/3+3)%3);
    return (x-y+q)%q;
}
// Coordinates in order: X columns, X symbols, Y rows.
// The remaining copies pair symbols with rows, then rows with columns.
int q,k;
bool vec;
vector<int> subsets;
int full;
bool place(int i,int j,int h,int c,int s,int r){
    if(!(i|j|h))return true;
    int &u = i ? c : (j ? s : r);
    int &v = i ? s : (j ? r : c);
    int &labels = i ? i : (j ? j : h);
    // Use the first outstanding difference of the first unfinished type.
    int d=__builtin_ctz(labels);
    labels^=bit(d);
    for(int a=u;a;a&=a-1){
        int x=__builtin_ctz(a);
        int y=diff(x,diff(0,d,q,vec),q,vec); // x+d in the group
        if(v&bit(y)){
            u^=bit(x);v^=bit(y);
            if(place(i,j,h,c,s,r))return true;
            u^=bit(x);v^=bit(y);
        }
    }
    return false;
}
int main(){
    for(q=6;q<=9;q++){
        if(q==8)continue;
        for(int mode=0;mode<=(q==9);mode++){
            vec=mode;k=(q-1)/2;full=bit(q)-1;
            subsets.clear();
            for(int a=2;a<=full;a+=2)if(sizeM(a)==k)subsets.push_back(a);
            int count=0;
            for(int i:subsets)for(int j:subsets)for(int h:subsets){
                bool ok=false;
                for(int u=full-1;u;u=(u-1)&(full-1)){
                    if(sizeM(u)==2*k&&place(i,j,h,u,u,u)){ok=true;break;}
                }
                count+=ok;
            }
            cout<<"order "<<q<<", vector group "<<mode<<", successful triples "<<count<<endl;
            assert(count==(q==6?364:q==7?8000:343000));
        }
    }
}
