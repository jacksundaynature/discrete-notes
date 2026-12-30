#include <algorithm>
#include <cstdlib>
#ifdef NDEBUG
#error Enable assertions for this verifier
#endif
#include <cstdio>
#include <cstdint>
#include <set>
#include <vector>
#include <map>
#include <utility>
#include <cassert>
using namespace std;
using X=uint64_t;
using L=long long;
using Site=pair<int,int>;
struct Node {X mask; L w;};
int main() {
    FILE* f=fopen("certs/king26.txt","r");
    int n,d,q;
    assert(fscanf(f,"KING %d%d%d",&n,&d,&q)==3);
    vector<Site> W;
    map<Site,int> id;
    for(int i=0;i<n;i++) {
        int x,y;
        assert(fscanf(f,"%d%d",&x,&y)==2);
        W.push_back({x,y});
        id[{x,y}]=i;
    }
    map<Site,vector<int>> t;
    for(int i=0;i<q;i++){
        int a,b,k,v;
        assert(fscanf(f,"%d%d%d%d",&a,&b,&k,&v)==4);
        auto& z=t[{a,b}];
        if(z.empty()) z.resize(1<<21);
        z[k]=v;
    }
    fclose(f);
    vector<vector<int>> tab;
    vector<vector<int>> indices;
    for(auto& [delta,table]:t) {
        auto [a,b]=delta;
        for(int sign:{1,-1})for(int sy:{1,-1})for(int dx:{0,1}){
            vector<int> pos;
            for(auto [x,y]:W) if(id.count({x+a,y+b})) {
                int i=x+dx*a, j=y+dx*b;
                pos.push_back(id.at({sign==1?i:5-i,sy==1?j:4-j}));
            }
            tab.push_back(table);
            indices.push_back(pos);
        }
    }
    auto report=[](int x,int y,int i,int j) {
        if(i==x&&j==y) return 2;
        return int(abs(x-i)<=1 && abs(y-j)<=1);
    };
    set<pair<int,int>> full;
    for(int x=-5;x<=10;x++)for(int y=-5;y<=9;y++)
    for(int a=-2;a<=2;a++)for(int b=-2;b<=2;b++) {
        int outside=0,m=0;
        for(int i=x-3;i<=x+3;i++)for(int j=y-3;j<=y+3;j++){
            if(report(x,y,i,j)==((a||b)?report(x+a,y+b,i,j):0))continue;
            if(id.count({i,j})) m+=1<<id.at({i,j});
            else outside++;
        }
        if(outside<3) full.insert({m,3-outside});
    }
    assert(full.size()==71);
    // Column-major encoding. Each column has room for eight sites.
    vector<pair<int,int>> rules(full.begin(),full.end());
    sort(rules.begin(),rules.end(),[](auto a,auto b){return a.second>b.second;});
    vector<Node> small;
    int num=0,zero=0;
    for(int p=0;p<(1<<26);p++) {
        bool ok=true;
        for(auto [mask,k]:rules) if(__builtin_popcount(p&mask)<k){ok=false;break;}
        if(!ok) continue;
        num++;
        L value=4LL*d*__builtin_popcount(p)-523900000;
        for(int l=0;l<24;l++){
            unsigned z=0;
            for(int r:indices[l]) z=(z>>1)|(((p>>r)&1u)<<23);
            value+=(l%2?26LL:-26LL)*tab[l][z>>(24-indices[l].size())];
        }
        assert(value>=0);
        zero+=value==0;
        if(value>=76300000) continue;
        X bits=0;
        for(int j=0;j<n;j++) if(p>>j&1) bits|=X(1)<<(W[j].first*8+W[j].second);
        small.push_back({bits,value});
    }
    printf("%d legal, %d tight\n",num,zero);
    X window=0;
    for(auto [x,y]:W) window|=X(1)<<(8*x+y);
    vector<Node> cur=small;
    X region=window;
    for(int j=1;j<=3;j++){
        X intersect=region&(window<<j);
        vector<pair<X,int>> order;
        order.reserve(cur.size());
        for(int k=0;k<int(cur.size());k++) order.push_back({cur[k].mask&intersect,k});
        sort(order.begin(),order.end());
        vector<Node> acc;
        for(auto [m,w]:small){
            X key=(m<<j)&intersect;
            auto it=lower_bound(order.begin(),order.end(),pair<X,int>{key,-1});
            for(;it!=order.end()&&it->first==key;it++) {
                auto a=cur[it->second];
                if(a.w+w<76300000) acc.push_back({a.mask|(m<<j),a.w+w});
            }
        }
        cur.swap(acc);
        region|=window<<j;
        printf("level %d: %zu\n",j+1,cur.size());
    }
    X overlap=(region>>8)&region;
    vector<pair<X,int>> right,left;
    right.reserve(cur.size());
    left.reserve(cur.size());
    for(int i=0;i<int(cur.size());i++) {
        right.push_back({(cur[i].mask>>8)&overlap,i});
        left.push_back({cur[i].mask&overlap,i});
    }
    sort(left.begin(),left.end());sort(right.begin(),right.end());
    vector<L> label(cur.size());
    vector<L> best(cur.size());
    for(int r=0;r<100;r++){
        size_t k=0;
        X prev=~X(0);
        L high=0;
        int changes=0;
        for(auto [key,j]:left){
            if(key!=prev){
                while(k<right.size() && right[k].first<key) ++k;
                high=0;
                while(k<right.size() && right[k].first==key)
                    high=max(high,label[right[k++].second]);
                prev=key;
            }
            best[j]=high;
        }
        for(int i=0;i<int(cur.size());i++){
            L x=max(0LL,67542540+best[i]-17*cur[i].w);
            assert(x>=label[i] && x+67542540<=17LL*76300000);
            changes+=x!=label[i];
            label[i]=x;
        }
        if(!changes){printf("fixed %d\n",r+1);break;}
        assert(r<99);
    }
    map<X,vector<L>> check;
    for(int i=0;i<int(cur.size());i++) {
        L e=17*cur[i].w+label[i]-best[i]-67542540;
        assert(e>=0);
        if(e>=11000000) continue;
        X b=0;
        for(int x=0;x<6;x++)for(int y=0;y<8;y++)
            if((cur[i].mask>>(8*x+y))&1) b|=X(1)<<(x+6*y);
        check[b]={17*cur[i].w,label[i],e};
    }
    printf("retained %zu\n",check.size());
    FILE* g=fopen("strips.txt","r");
    unsigned long long b;
    L a,dv,e;
    while(fscanf(g,"%llu%lld%lld%lld",&b,&a,&dv,&e)==4) {
        assert((check.at(b)==vector<L>{a,dv,e}));
        check.erase(b);
    }
    assert(check.empty());
    puts("independent labels agree");
}
