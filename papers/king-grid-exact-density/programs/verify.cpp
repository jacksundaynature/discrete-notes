#include <algorithm>
#include <array>
#include <limits>
#include <iterator>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Bits = uint64_t;
using Cost = int64_t;
struct State { Bits bits; Cost cost; };
struct Edge {size_t i,j; Cost weight;};
using Graph=vector<Edge>;

void require(bool ok, const char* what) {
    if (!ok) throw runtime_error(what);
}

// d is an upper bound on the excess of the target over past payments.
vector<Cost> prove(const vector<State>& states, const Graph& arcs, Cost cap, Cost rate) {
    vector<Cost> d(states.size());
    for (int round=1; round<=100; ++round) {
        auto next=d;
        for (size_t i=0; i<states.size(); ++i)
            next[i]=max(next[i],rate-states[i].cost);
        for (auto [i,j,w]:arcs)
            next[j]=max(next[j],d[i]+rate-w);
        Cost peak=*max_element(next.begin(),next.end());
        if (peak>cap-rate) {
            cout<<"rejected rate "<<rate<<" round "<<round<<" peak "<<peak<<endl;
            return {};
        }
        if (next==d) {
            for (size_t i=0;i<states.size();++i) {
                require(d[i]>=0 && d[i]<=cap-rate, "reset in");
                require(states[i].cost+d[i]>=rate, "reset out");
            }
            for (auto [i,j,w]:arcs)
                require(w+d[j]-d[i]>=rate, "arc");
            cout<<"verified rate "<<rate<<" round "<<round<<" peak "<<peak<<endl;
            return d;
        }
        d.swap(next);
    }
    throw runtime_error("iteration limit");
}

using Point=pair<int,int>;
vector<Point> cells;
map<Point,int> indexOf;
Bits bit(Point p) { return Bits(1)<<(p.first+6*p.second); }
int pop(Bits x) { return __builtin_popcountll(x); }

set<pair<unsigned,int>> constraints() {
    set<pair<unsigned,int>> tests;
    // Closed balls, then symmetric difference with endpoints restored.
    auto ball=[](int x,int y) {
        set<Point> s;
        for(int i=x-1;i<=x+1;i++)
            for(int j=y-1;j<=y+1;j++) s.emplace(i,j);
        return s;
    };
    for(int x=-3;x<=8;x++) for(int y=-3;y<=7;y++)
    for(int a=-2;a<=2;a++) for(int b=-2;b<=2;b++) {
        auto s=ball(x,y);
        if(a || b) {
            for(auto p:ball(x+a,y+b))
                if(!s.erase(p)) s.insert(p);
            s.emplace(x,y);
            s.emplace(x+a,y+b);
        }
        int need=3;
        unsigned mask=0;
        for(auto p:s) {
            auto it=indexOf.find(p);
            if(it==indexOf.end()) --need;
            else mask |= 1u<<it->second;
        }
        if(need>0) tests.emplace(mask,need);
    }
    return tests;
}

struct Term {
    vector<int> table;
    array<unsigned,8192> low{},high{};
    Term(const vector<int>& data, const vector<int>& positions):table(data) {
        for(unsigned i=0;i<8192;i++)
            for(unsigned j=0;j<positions.size();j++) {
                int k=positions[j];
                if(k<13) low[i] |= ((i>>k)&1u)<<j;
                else high[i] |= ((i>>(k-13))&1u)<<j;
            }
    }
    int get(unsigned p) const {return table[low[p%8192]+high[p/8192]];}
};

vector<Term> readTables() {
    ifstream f("certs/king26.txt");
    string grid;
    int n,D,count;
    require((f>>grid>>n>>D>>count) && grid=="KING" && n==26 &&
            D==11700000 && count==235252,"header");
    for(int y=0;y<5;y++) for(int x=0;x<6;x++) {
        if((y==0 || y==4) && (x==0 || x==5)) continue;
        int a,b;
        require((f>>a>>b) && a==x && b==y,"coordinates");
        indexOf[{x,y}]=int(cells.size());
        cells.emplace_back(x,y);
    }
    map<Point,vector<int>> tables;
    for(Point t:vector<Point>{{1,0},{0,1},{1,1}}) {
        int width=0;
        for(auto [x,y]:cells) width+=indexOf.count({x+t.first,y+t.second});
        tables[t].resize(1u<<width);
    }
    for(int row=0;row<count;row++) {
        int x,y,v;
        unsigned j;
        require(bool(f>>x>>y>>j>>v),"record");
        auto& slot=tables.at({x,y}).at(j);
        require(slot==0 && v && v>=-900000 && v<=900000,"value");
        slot=v;
    }
    f>>ws;
    require(f.eof(),"trailing data");
    vector<Term> terms;
    for(auto& [t,data]:tables) for(int h=0;h<4;h++) {
        auto reflect=[h](int x,int y){
            return indexOf.at({h&1?5-x:x,h&2?4-y:y});
        };
        vector<int> left,right;
        for(auto [x,y]:cells) {
            int u=x+t.first,v=y+t.second;
            if(!indexOf.count({u,v})) continue;
            left.push_back(reflect(x,y));
            right.push_back(reflect(u,v));
        }
        terms.emplace_back(data,left);
        terms.emplace_back(data,right);
    }
    return terms;
}

vector<State> enumerate(Cost cap) {
    auto terms=readTables();
    auto tests=constraints();
    vector<unsigned> one,two,three;
    for(auto [m,r]:tests) (r==1?one:r==2?two:three).push_back(m);
    cout<<"tests "<<tests.size()<<endl;
    // Use a small table of row-major embeddings into the full rectangle.
    Bits embed[8192]={},upper[8192]={};
    for(int i=0;i<8192;i++) for(int j=0;j<13;j++) if(i>>j&1) {
        embed[i]|=bit(cells[j]);
        upper[i]|=bit(cells[j+13]);
    }
    vector<State> low;
    int legal=0,tight=0;
    bool signRejected=false;
    Cost gap=numeric_limits<Cost>::max();
    for(unsigned p=0;p<(1u<<26);p++) {
        bool pass=true;
        for(auto m:three) if(pop(p&m)<3) {pass=false;break;}
        if(!pass) continue;
        for(auto m:two) if(pop(p&m)<2) {pass=false;break;}
        if(!pass) continue;
        for(auto m:one) if(!(p&m)) {pass=false;break;}
        if(!pass) continue;
        ++legal;
        Cost cost=46800000LL*pop(p)-523900000;
        for(size_t i=0;i<terms.size();i+=2)
            cost+=26LL*(terms[i+1].get(p)-terms[i].get(p));
        require(cost>=0,"negative slack");
        if(p==194756) {
            Cost reversed=2*(46800000LL*pop(p)-523900000)-cost;
            require(reversed==-223041520,"sign control");
            signRejected=true;
            cout<<"reversed transfer at "<<p<<" gives "<<reversed<<endl;
        }
        if(!cost) ++tight;
        else gap=min(gap,cost);
        if(cost<cap) low.push_back({embed[p%8192]|upper[p/8192],cost});
    }
    cout<<"legal "<<legal<<" tight "<<tight<<" gap "<<gap<<endl;
    require(signRejected,"missing sign control");
    require(tests.size()==71 && legal==22731533 && tight==190 && gap==1267136,"enumeration");
    return low;
}

// A bit at (x,y) has index x+6y. A stack of h windows spans h+4 rows.
Bits shape(int h) {
    require(h>=1 && h<=6,"height");
    Bits result=0;
    for(auto p:cells) for(int j=0;j<h;j++)
        result |= bit(p)<<(6*j);
    return result;
}

// Move the right pattern east one step or south by 'rows' rows.
// Both arguments use their own origin. Match all common coordinates.
template<class Emit>
void join(const vector<State>& a, int ha, const vector<State>& b, int hb,
          int rows, Emit emit) {
    int shift=rows?6*rows:1;
    const Bits oldShape=shape(ha), newShape=shape(hb);
    Bits common=0;
    for(int y=0;y<hb+4;y++) for(int x=0;x<6;x++) {
        int u=x+(rows==0),v=y+rows;
        if(u<6 && v<ha+4 && (oldShape&bit({u,v})) && (newShape&bit({x,y})))
            common |= bit({x,y});
    }
    vector<pair<Bits,size_t>> keys;
    keys.reserve(b.size());
    for(size_t j=0;j<b.size();j++) keys.emplace_back(b[j].bits&common,j);
    sort(keys.begin(),keys.end());
    for(size_t i=0;i<a.size();i++) {
        Bits key=(a[i].bits>>shift)&common;
        auto it=lower_bound(keys.begin(),keys.end(),make_pair(key,size_t(0)));
        for(;it!=keys.end() && it->first==key;++it) emit(i,it->second);
    }
}

// Each new block starts immediately below the previous block's last origin.
vector<State> buildStacks(const vector<State>& base,int size,int count,Cost cap) {
    auto layer=base;
    cout<<"height "<<size<<" states "<<layer.size()<<endl;
    for(int j=1;j<count;j++) {
        vector<State> more;
        join(layer,size+j-1,base,size,j,[&](size_t i,size_t k){
            Cost w=layer[i].cost+base[k].cost;
            if(w<cap) more.push_back({layer[i].bits|(base[k].bits<<(6*j)),w});
        });
        layer.swap(more);
        cout<<"height "<<size+j<<" states "<<layer.size()<<endl;
    }
    return layer;
}

constexpr Cost cap1=76300000, rate1=67542540, cap2=11000000, rate2=172380;

struct Label { Cost price,d,floor; };
using Labels=map<Bits,Label>;

Labels firstPass() {
    auto layer=buildStacks(enumerate(cap1),1,4,cap1);
    Graph arcs;
    arcs.reserve(5500000);
    for(auto& x:layer) x.cost*=17;
    join(layer,4,layer,4,0,[&](size_t i,size_t j){
        arcs.push_back({i,j,layer[j].cost});
    });
    cout<<"arcs "<<arcs.size()<<endl;
    require(arcs.size()==5400218 && layer.size()==9832701,"first graph");
    auto d=prove(layer,arcs,17*cap1,rate1);
    require(!d.empty(),"first potential");
    require(17*cap1-rate1-*max_element(d.begin(),d.end())>=cap2,"discard floor");

    vector<Cost> incoming(layer.size());
    for(auto arc:arcs) incoming[arc.j]=max(incoming[arc.j],d[arc.i]);
    Labels kept;
    ofstream file("strips.txt");
    for(size_t j=0;j<layer.size();j++) {
        Cost e=layer[j].cost+d[j]-rate1-incoming[j];
        require(e>=0,"floor");
        if(e>=cap2) continue;
        require(kept.emplace(layer[j].bits,Label{layer[j].cost,d[j],e}).second,"duplicate");
        file<<layer[j].bits<<" "<<layer[j].cost<<" "<<d[j]<<" "<<e<<"\n";
    }
    file.close();
    require(bool(file),"strip export");
    return kept;
}

void secondPass(const Labels& labels) {
    vector<State> small;
    for(auto [mask,l]:labels) small.push_back({mask,l.floor});
    auto triples=buildStacks(small,4,3,cap2);
    Bits mask=shape(4);
    Graph arcs;
    join(triples,6,triples,6,0,[&](size_t i,size_t j){
        Cost w=0;
        for(int r=0;r<3;r++) {
            const auto& a=labels.at((triples[i].bits>>(6*r))&mask);
            const auto& b=labels.at((triples[j].bits>>(6*r))&mask);
            w+=b.price+b.d-a.d-rate1;
        }
        require(w>=triples[j].cost,"triple floor");
        arcs.push_back({i,j,w});
    });
    cout<<"arcs "<<arcs.size()<<endl;
    require(arcs.size()==6418 && triples.size()==6060,"second graph");
    auto q=prove(triples,arcs,cap2,rate2);
    require(!q.empty(),"second potential");
    ofstream file("triples.txt");
    for(size_t j=0;j<triples.size();j++)
        file<<triples[j].bits<<" "<<triples[j].cost<<" "<<q[j]<<"\n";
    file.close();
    require(bool(file),"triple export");
}

int main() {
    // A run of two zeroes can recur after a payment of nine.
    vector<State> toy = {{0,0},{1,0}};
    Graph arcs = {{0,1,0}};
    require(!prove(toy,arcs,9,3).empty(), "toy optimum");
    require(prove(toy,arcs,9,4).empty(), "reset control");
    arcs.push_back({1,0,0});
    require(prove(toy,arcs,9,1).empty(), "cycle control");
    auto labels=firstPass();
    secondPass(labels);
}
