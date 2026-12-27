// Seven-stack exclusion on the 10 by 22 board. C++17.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <iostream>
#include <string>
#include <vector>
using namespace std;

constexpr int N=220;
using Set=bitset<N>;
using Family=vector<Set>;
Set adj[N], one[N], board, leftOK, rightOK;
vector<int> nb[N];
Set grow(Set a) {
    return a | (a<<10) | (a>>10) | ((a&leftOK)>>1) | ((a&rightOK)<<1)
             | ((a&leftOK)<<9) | ((a&rightOK)>>9);
}
struct Center {
    int x,y;
    Set ball[5], core;
    bool single() const {return x==y;}
};
vector<Center> centers;
int edges;
void initialize() {
    board.set();
    for(int x=0;x<N;x++){
        one[x].set(x);
        if(x%10>0) leftOK.set(x);
        if(x%10<9) rightOK.set(x);
        for(int y=0;y<N;y++){
            int a=x%10-y%10,b=x/10-y/10;
            if(max({abs(a),abs(b),abs(a+b)})==1){
                adj[x].set(y);
                nb[x].push_back(y);
            }
        }
    }
    for(int x=0;x<N;x++) assert(grow(one[x])==(adj[x]|one[x]));
    for(int type=0;type<=1;type++){
        for(int x=0;x<N;x++) for(int y=x;y<N;y++){
            if(type==0 ? !adj[x][y] : (x!=y || x>=N/2)) continue;
            Center e{x,y,{},{}};
            e.ball[0]=one[x]|one[y];
            for(int j=1;j<=4;j++) e.ball[j]=grow(e.ball[j-1]);
            e.core=e.ball[1];
            if(type==0){
                if(e.core.count()!=10 || e.ball[2].count()<21) continue;
            }else{
                if(e.ball[2].count()!=19) continue;
                for(int v=0;v<N;v++) if((adj[v]&adj[x]).count()==2 && !e.core[v])
                    e.core.set(v);
                assert(e.core.count()==13);
            }
            centers.push_back(e);
        }
        if(type==0) edges=int(centers.size());
    }
}

using Pattern=array<int,4>;
vector<Pattern> pattern[17];
void makePatterns(Pattern a={},int j=0,int h=1){
    if(j==4){
        if(h>=12){
            // The transfer order need not be the order of the four cells.
            sort(a.begin(),a.end());
            do {pattern[h].push_back(a);} while(next_permutation(a.begin(),a.end()));
        }
        return;
    }
    for(int t=(j?a[j-1]:1);t<=h;t++){
        a[j]=t;
        makePatterns(a,j+1,h+t);
    }
}

// Build a branch in chronological order. Each direct child brings at
// most four. Its own children can only be singletons or pairs.
// Cache complete branch families before restriction to a particular layout.
Family shapes[3*N][8][9];
bool built[3*N][8][9];
struct Branches {
    int id;
    int position[8];
    Set freeCells;
    Family full[8][9];
    bool ready[8][9]={};
    const Family& get(int index,int v,int size){
        Family &result=full[index][size];
        if(!ready[index][size]){
            ready[index][size]=true;
            int j=position[index];
            auto &base=shapes[id][j][size];
            if(!built[id][j][size]){
                built[id][j][size]=true;
                Set saved=freeCells;
                freeCells=centers[id].ball[4]&~centers[id].core;
                extend(v,size,one[v],1,3,base);
                freeCells=saved;
                if(base.size()>1){
                    sort(base.begin(),base.end(),[](const Set &a,const Set &b){
                        for(int i=0;i<N;i++) if(a[i]!=b[i]) return a[i]<b[i];
                        return false;
                    });
                    base.erase(unique(base.begin(),base.end()),base.end());
                }
            }
            for(auto &p:base) if((p&~(freeCells|one[v])).none()) result.push_back(p);
        }
        return result;
    }
    void extend(int v,int size,Set used,int mass,int slots,Family &out){
        if(size==mass){out.push_back(used);return;}
        if(slots==0 || (mass<<slots)<size) return;
        for(int w:nb[v]) if(freeCells[w] && !used[w]){
            for(int t=1;t<=min(mass,size-mass);t++){
                Family children;
                extend(w,t,one[w],1,3,children);
                for(const Set &piece:children)
                    if((used&piece).none())
                        extend(v,size,used|piece,mass+t,slots-1,out);
            }
        }
    }
};

struct Bounds {Set must,may;};
long long tests,positive;
struct Join {
    Set need,common=board,possible;
    int n=0;
    const Family *rows[8];
    Family filtered[8];
    Set suffix[9];
    bool visit(int level,Set used){
        if((need & ~(used|suffix[level])).any()) return false;
        if(level==8){
            common&=used;
            possible|=used;
            // On early termination the caller keeps the original domain.
            return ++n>=65000;
        }

        for(auto &p:*rows[level])
            if((p&used).none() && visit(level+1,used|p)) return true;
        return false;
    }
};
Bounds generate(int id,int size,Bounds b){
    auto &e=centers[id];
    assert(!e.single());
    Set outside=b.may&~e.core;
    Join join;
    join.need=b.must;
    Set shared=adj[e.x]&adj[e.y];
    for(int z:nb[e.x]) if(shared[z]){
        int v[8],i=0;
        for(int x:{e.x,e.y}){
            for(int y:nb[x]) if(!e.ball[0][y] && (!shared[y] || ((x==e.x)==(y==z))))
                v[i++]=y;
        }
        assert(i==8);
        Branches gen;
        gen.freeCells=outside;
        gen.id=id;
        for(i=0;i<8;i++){
            gen.position[i]=0;
            for(int j=0;j<8;j++) if(v[j]<v[i]) ++gen.position[i];
        }
        int cap[8];
        Set doors[8];
        Set reach[8][4];
        for(int j=0;j<8;j++){
            reach[j][0]=one[v[j]];
            for(int r=1;r<=3;r++)
                reach[j][r]=one[v[j]]|(grow(reach[j][r-1])&outside);
        }
        auto reachable=[&](int offset,Pattern a){
            Set cells;
            for(int j=0;j<4;j++) cells|=reach[offset+j][31-__builtin_clz(a[j])];
            return cells;
        };
        Set left=one[e.x],right=one[e.y];
        for(int j=0;j<4;j++){
            left|=reach[j][3];
            right|=reach[4+j][3];
        }
        if((b.must&~(left|right)).any()) continue;
        for(i=0;i<8;i++){
            doors[i]=adj[v[i]]&outside;
            cap[i]=1<<doors[i].count();
        }
        for(int h=size-16;h<=16;h++){
            if(int(left.count())<h || int(right.count())<size-h ||
               int((b.must&~right).count())>h || int((b.must&~left).count())>size-h) continue;
            for(auto &a:pattern[h]){
                if(a[0]>cap[0] || a[1]>cap[1] || a[2]>cap[2] || a[3]>cap[3]) continue;
                Set first=reachable(0,a)|e.ball[0];
                if((b.must&~(first|right)).any() || int(first.count())<h+1) continue;
                for(auto &d:pattern[size-h]){
                    if(d[0]>cap[4] || d[1]>cap[5] || d[2]>cap[6] || d[3]>cap[7]) continue;
                    Set second=reachable(4,d);
                    if((b.must&~(first|second)).any() || int((first|second).count())<size) continue;
                    int t[8]={a[0],a[1],a[2],a[3],d[0],d[1],d[2],d[3]};
                    Set forced;
                    for(i=0;i<8;i++){
                        if(t[i]*2>cap[i]){
                            if((forced&doors[i]).any()) break;
                            forced|=doors[i];
                        }
                    }
                    if(i<8) continue;
                    for(i=0;i<8;i++){
                        if(t[i]*2<=cap[i] && (1ULL<<(doors[i]&~forced).count())<unsigned(t[i])) break;
                    }
                    if(i<8) continue;
                    for(i=0;i<8;i++){
                        join.rows[i]=&gen.get(i,v[i],t[i]);
                        if(join.rows[i]->empty()) break;
                    }
                    if(i<8) continue;
                    Set all,overlap,unions[8],common[8],blocked;
                    for(i=0;i<8;i++){
                        common[i]=board;
                        for(auto &p:*join.rows[i]){
                            unions[i]|=p;
                            common[i]&=p;
                        }
                        if((blocked&common[i]).any()) break;
                        blocked|=common[i];
                        overlap|=all&unions[i];
                        all|=unions[i];
                    }
                    if(i<8 || (b.must&~(all|e.ball[0])).any()) continue;
                    for(i=0;i<8;i++){
                        Set own=unions[i]&b.must&~overlap;
                        Set other=blocked&~common[i];
                        Family &f=join.filtered[i];
                        f.clear();
                        for(auto &p:*join.rows[i]) if((p&other).none() && (own&~p).none()) f.push_back(p);
                        if(f.empty()) break;
                        join.rows[i]=&f;
                    }
                    if(i<8) continue;
                    sort(join.rows,join.rows+8,[](auto p,auto q){return p->size()<q->size();});
                    for(i=7;i>=0;i--){
                        join.suffix[i]=join.suffix[i+1];
                        for(auto &p:*join.rows[i]) join.suffix[i]|=p;
                    }
                    if(join.visit(0,e.ball[0])) return b;
                }
            }
        }
    }
    return {join.common,join.possible};
}
struct Memo {
    Bounds box;
    int id=-1,n=0;
    Bounds summary;
};
Memo memo[1<<19];
Bounds compute(int id,int n,Bounds b){
    size_t key=hash<Set>{}(b.must)*17+hash<Set>{}(b.may)*101+id*53+n;
    auto &entry=memo[key%std::size(memo)];
    if(entry.id!=id || entry.n!=n || entry.box.must!=b.must || entry.box.may!=b.may)
        entry={b,id,n,generate(id,n,b)};
    return entry.summary;
}
using Index=array<int,7>;
Index pick;
struct State {
    Bounds box[7];
    Index low,high; // lower and upper bounds on deficits
};
long long layouts,screened,covers;

bool reduce(State &s){
    for(;;){
        State old=s;
        Set reach2[7],reach3[7],seen,twice;
        int least=0,most=0;
        for(int i=0;i<7;i++){
            auto &c=centers[pick[i]];
            auto &[f,u]=s.box[i];
            if((c.core&~u).any()) return false;
            reach2[i]=c.ball[2]&u;
            reach3[i]=grow(reach2[i])&u;
            u=grow(reach3[i])&u;
            twice|=seen&u;
            seen|=u;
        }
        if(seen!=board) return false;
        Set taken;
        for(int i=0;i<7;i++){
            auto &[f,u]=s.box[i];
            f|=u&~twice;
            int r=reach2[i].count();
            if((f&~u).any() || (f&~reach3[i]).count()>2 || (f&~reach2[i]).count()>10)
                return false;
            if(centers[pick[i]].single()){
                if(r<18) return false;
            }else{
                if(r<21) return false;
                if(r==21) s.low[i]=4;
            }
            s.low[i]=max({s.low[i],32-int(u.count()),30-int(reach3[i].count())});
            s.high[i]=min(s.high[i],32-int(f.count()));
            least+=s.low[i];
            most+=s.high[i];
            if((taken&f).any()) return false;
            taken|=f;
        }
        if(least>4 || most<4) return false;
        bool changed=false;
        for(int i=0;i<7;i++){
            auto &[f,u]=s.box[i];
            int lo=s.low[i],hi=s.high[i];
            s.low[i]=max(lo,4-most+hi);
            s.high[i]=min(hi,4-least+lo);
            if(s.low[i]>s.high[i]) return false;
            int count=centers[pick[i]].single()?18:(s.high[i]==4?21:22);
            if(int(reach2[i].count())<count) return false;
            u&=~taken|f;
            if(int(reach2[i].count())==count) f|=reach2[i];
            if(int(f.count())==32-s.low[i]) u&=f;
            if((f&~reach3[i]).count()==2) u&=f|reach3[i];
            if((f&~reach2[i]).count()==10) u&=f|reach2[i];
            changed|=f!=old.box[i].must || u!=old.box[i].may ||
                     s.low[i]!=lo || s.high[i]!=hi;
        }
        if(!changed) return true;
    }
}

void solve(State s,int checked=0){
    ++tests;
    while(true){
        State old=s;
        if(!reduce(s)) return;
        int best=-1,score=1000;
        for(int i=0;i<7;i++){
            auto &b=s.box[i];
            if(b.must!=old.box[i].must || b.may!=old.box[i].may) checked&=~(1<<i);
            if(centers[pick[i]].single() || (checked&(1<<i))) continue;
            int c=int((b.may^b.must).count())+4*s.low[i];
            if(c<score) best=i,score=c;
        }
        if(best<0) break;
        int i=best;
        if(s.low[i]!=s.high[i]){
            State t=s;
            t.high[i]=t.low[i];
            solve(t,checked);
            ++s.low[i];
            continue;
        }
        auto a=compute(pick[i],32-s.low[i],s.box[i]);
        if(a.may.none()) return;
        ++positive;
        s.box[i]=a;
        checked|=1<<i;
    }
    // Split a possible ownership if any cell still has several owners.
    Set seen,ambiguous;
    for(auto &b:s.box){
        ambiguous|=seen&b.may;
        seen|=b.may;
    }
    int cell=-1,winner=-1,score=-1000;
    for(int x=0;x<N;x++) if(ambiguous[x]){
        int merits=0,last=-1;
        for(int i=0;i<7;i++) if(s.box[i].may[x]){
            last=i;
            merits-=19;
            for(int j=1;j<=3;j++) if(!centers[pick[i]].ball[j][x]) merits+=6;
        }
        if(merits>score) score=merits,cell=x,winner=last;
    }
    if(cell>=0){
        State t=s;
        t.box[winner].may.reset(cell);
        solve(t);
        s.box[winner].must.set(cell);
        solve(s);
        return;
    }
    ++covers;
}
constexpr int words=(3*N+63)/64;
using List=array<unsigned long long,words>;
List compatible[3*N],hits[N],everything;
int order[N];
void prepare(){
    assert(edges<=3*N);
    iota(order,order+N,0);
    int freq[N]={};
    for(int i=0;i<edges;i++){
        auto &a=centers[i];
        everything[i/64]|=1ULL<<(i%64);
        for(int x=0;x<N;x++) if(a.ball[4][x]){
            hits[x][i/64]|=1ULL<<(i%64);
            ++freq[x];
        }
        for(int j=0;j<edges;j++){
            auto &b=centers[j];
            if((a.core&b.core).none() && (a.ball[2]&~b.core).count()>=21 &&
               (b.ball[2]&~a.core).count()>=21)
                compatible[i][j/64]|=1ULL<<(j%64);
        }
    }
    stable_sort(order,order+N,[&](int a,int b){return freq[a]<freq[b];});
}
bool special;
void enumerate(int k,List live,Set core,Set two,Set three,Set four){
    if(k==7){
        ++layouts;
        State s;
        for(int i=0;i<7;i++){
            auto &e=centers[pick[i]];
            s.box[i]={e.core,e.ball[4]&~(core^e.core)};
            s.low[i]=e.single()?4:0;
            s.high[i]=4;
        }
        if(reduce(s)){
            ++screened;
            solve(s);
        }
        return;
    }
    // Remove a candidate from later siblings only when it was a pivot choice.
    List choices=live;
    for(int x:order) if(!four[x]){
        for(int w=0;w<words;w++) choices[w]&=hits[x][w];
        break;
    }
    for(int w=0;w<words;w++) while(choices[w]){
        int j=64*w+__builtin_ctzll(choices[w]);
        choices[w]&=choices[w]-1;
        live[w]&=~(1ULL<<(j%64));
        auto &e=centers[j];
        if((core&e.core).any()) continue;
        Set h=core|e.core,t=two|e.ball[2],u=three|e.ball[3],v=four|e.ball[4];
        if(int(t.count())<22*(k+1)-(special?4:1) ||
           int(u.count())<30*(k+1)-4 || int(v.count())<32*(k+1)-4) continue;
        pick[k]=j;
        int credit=special?0:1;
        for(int i=0;i<=k;i++){
            auto &p=centers[pick[i]];
            int spare=int((p.ball[2]&~h).count())-(p.single()?5:12);
            if(spare<0) credit+=spare;
        }
        if(credit<0) continue;
        List next;
        for(int z=0;z<words;z++) next[z]=live[z]&compatible[j][z];
        enumerate(k+1,next,h,t,u,v);
    }
}
void run(bool mode){
    special=mode;
    layouts=screened=covers=tests=positive=0;
    if(mode){
        for(int i=edges;i<int(centers.size());i++){
            auto &e=centers[i];
            pick[0]=i;
            enumerate(1,everything,e.core,e.ball[2],e.ball[3],e.ball[4]);
        }
    }else enumerate(0,everything,{},{},{},{});
    printf("single=%d layouts=%lld screened=%lld nodes=%lld positive=%lld survivors=%lld\n",
           int(mode),layouts,screened,tests,positive,covers);
    fflush(stdout);
    if(covers) exit(1);
}

// Read exact masks from the independent replay program.
void controls(){
    int x,y,n,expected,number=0;
    while(cin>>x>>y>>n>>expected){
        int id=0;
        while(id<edges && (centers[id].x!=x || centers[id].y!=y)) ++id;
        assert(id<edges && n>=28 && n<=32);
        Set cells;
        for(int i=0;i<n;i++){
            int v;
            if(!(cin>>v) || v<0 || v>=N || cells[v]) exit(2);
            cells.set(v);
        }
        assert((centers[id].core&~cells).none());
        bool ok=compute(id,n,{cells,cells}).may.any();
        if(ok!=bool(expected)){
            printf("unexpected result for control %d, size %d, got %d\n",number,n,int(ok));
            exit(2);
        }
        ++number;
    }
    if(number!=15) exit(2);
    puts("5 legal and 10 altered footprints checked");
}
int main(int argc,char **argv){
    initialize();
    makePatterns();
    if(argc==2 && string(argv[1])=="controls"){
        controls();
        return 0;
    }
    if(argc!=1) return 2;
    prepare();
    printf("edges=%d singles=%d\n",edges,int(centers.size())-edges);
    fflush(stdout);
    run(true);
    run(false);
}
