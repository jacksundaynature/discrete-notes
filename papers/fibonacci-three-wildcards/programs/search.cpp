#include <algorithm>
#include <utility>
#include <cstdio>
#include <cstdlib>
#include <set>
#include <vector>
using namespace std;

using Int = __int128_t;
using List = vector<Int>;
constexpr int first[] = {3,6,7}, gap[] = {4,8,12};
Int fib[140];
long long visited[3], tests[4], hits, doubles;
int maxIndex;

void require(bool ok) {
    if (!ok) { fputs("check failed\n",stderr); exit(1); }
}
void normalize(List& v) {
    sort(v.begin(),v.end());
    v.erase(unique(v.begin(),v.end()),v.end());
}
bool has(const List& v, Int x) { return binary_search(v.begin(),v.end(),x); }
Int dist(Int a, Int b) { return a>b ? a-b : b-a; }

struct Point {
    Int x;
    int loss;
    List fresh;
};

struct Search {
    List b, sums, diffs;
    int k, budget;
    vector<Point> fixed;
    explicit Search(List core): b(std::move(core)), k(b.size()) {}

    bool filter() {
        // Count the distinct endpoints of each sum, including diagonal pairs.
        for (int i=0;i<k;i++) for (int j=0;j<=i;j++) {
            sums.push_back(b[i]+b[j]);
            if (i!=j) diffs.push_back(b[i]-b[j]);
        }
        normalize(diffs);
        sort(sums.begin(),sums.end());
        int weight[13]={};
        for (int i=0,j; i<int(sums.size()); i=j) {
            j=i+1;
            while (j<int(sums.size()) && sums[j]==sums[i]) ++j;
            int w=2*(j-i);
            if (has(b,sums[i]/2)) --w;
            require(w<=k);
            ++weight[w];
        }
        sums.erase(unique(sums.begin(),sums.end()),sums.end());
        budget=int(sums.size())-2*int(diffs.size())-1+3*k+6;
        int left=k, j=0;
        for (int w=k;w>0;--w) {
            for (int n=0;n<weight[w];++n) {
                if (2*left+3*j<budget || left+3*(j+1)<budget) return true;
                left=max(0,left-w);
                if (++j>k) return false;
            }
        }
        return false;
    }

    Point point(Int x) const {
        int loss=has(sums,2*x);
        List fresh;
        for (Int a:b) {
            loss+=has(sums,x+a);
            if (!has(diffs,dist(x,a))) fresh.push_back(dist(x,a));
        }
        normalize(fresh);
        return {x,loss,std::move(fresh)};
    }
    void prepare() {
        List xs;
        for (Int s:sums) {
            xs.push_back(s/2);
            for (Int a:b) xs.push_back(s-a);
        }
        normalize(xs);
        for (Int x:xs) if (!has(b,x)) {
            auto p=point(x);
            if (2*int(p.fresh.size())+p.loss<budget) fixed.push_back(std::move(p));
        }
        sort(fixed.begin(),fixed.end(),[](const Point& p,const Point& q){
            return p.loss<q.loss;
        });
    }
    void evaluate(Int x,Int y,Int z,int kind) const {
        require(x!=y && y!=z && x!=z && !has(b,x) && !has(b,y) && !has(b,z));
        ++tests[kind];
        List a=b;
        a.insert(a.end(),{x,y,z});
        set<Int> plus,minus;
        for (Int i:a) for (Int j:a) {
            plus.insert(i+j);
            minus.insert(i-j);
        }
        if (plus.size()>minus.size()) ++hits;
    }
    static List unite(const List& a,const List& b) {
        List v=a;
        for (Int d:b) if (!has(a,d)) v.push_back(d);
        sort(v.begin(),v.end());
        return v;
    }
    bool triples(bool screening) const {
        for (auto i=fixed.begin();i!=fixed.end();++i) {
            if (2*int(i->fresh.size())+3*i->loss>=budget) continue;
            for (auto j=i+1;j!=fixed.end();++j) {
                if (i->loss+2*j->loss>=budget) break;
                List u=unite(i->fresh,j->fresh);
                int cost=2*int(u.size())+i->loss+j->loss;
                for (auto l=j+1;l!=fixed.end() && cost+l->loss<budget;++l) {
                    int charge=cost+l->loss;
                    for (Int d:l->fresh) if (!has(u,d)) charge+=2;
                    if (charge>=budget) continue;
                    if (screening) return true;
                    evaluate(i->x,j->x,l->x,0);
                }
            }
        }
        return false;
    }
    bool freePoint(Int x) const {
        return !has(b,x) && !has(sums,2*x) &&
            none_of(b.begin(),b.end(),[&](Int a){return has(sums,x+a);});
    }
    void withFree() const {
        int r=budget-2*k;
        if (r<=0) return;
        // One free point. Check the disconnected case, then generate neighbours.
        for (auto& p:fixed) {
            if (p.loss+1>=r) break;
            for (auto& q:fixed) {
                if (p.loss+q.loss>=r) break;
                if (q.x>p.x) require(2*int(unite(p.fresh,q.fresh).size())+p.loss+q.loss>=r);
            }
            List links;
            for (Int s:sums) links.push_back(s-p.x);
            for (Int d:diffs) {
                links.push_back(p.x+d);
                links.push_back(p.x-d);
            }
            normalize(links);
            for (Int x:links) if (freePoint(x)) {
                List u=unite(point(x).fresh,p.fresh);
                int cost=2*int(u.size())+p.loss;
                for (auto& q:fixed) {
                    if (cost+q.loss>=budget) break;
                    if (p.x!=q.x && 2*int(unite(u,q.fresh).size())+p.loss+q.loss<budget)
                        evaluate(x,p.x,q.x,1);
                }
            }
        }
        // Any two free points must have both kinds of link.
        for (Int s:sums) {
            int count=0;
            for (Int a:b) count+=has(b,s-a);
            require(2*(k-count)+1>=r);
        }
        for (Int d:diffs) {
            int count=0;
            for (Int a:b) count+=has(b,a+d);
            require(2*(k-count)>=r);
            for (Int s:sums) {
                Int x=(s-d)/2, y=(s+d)/2;
                if (!freePoint(x) || !freePoint(y)) continue;
                int cost=2*int(unite(point(x).fresh,point(y).fresh).size())+1+count;
                if (cost>=budget) continue;
                ++doubles;
                for (auto& p:fixed) if (cost+p.loss<budget) evaluate(x,y,p.x,2);
                for (Int e:diffs) if (freePoint(y+e)) evaluate(x,y,y+e,3);
            }
        }
    }
};

void walk(int n,bool zero,int level,vector<int>& g,int pos=0) {
    if (pos<n-int(zero)) {
        int old=g[pos], lo=pos ? 1 : 2;
        int hi=pos ? gap[level] : first[level];
        if (level) {
            lo=old;
            if (old<(pos ? gap[level-1] : first[level-1])) hi=old;
        }
        for (int t=lo;t<=hi;t++) {
            g[pos]=t;
            walk(n,zero,level,g,pos+1);
        }
        g[pos]=old;
        return;
    }
    ++visited[level];
    List b;
    if (zero) b.push_back(0);
    int idx=0;
    for (int t:g) {
        idx+=t;
        require(idx<=139);
        b.push_back(2*fib[idx]);
    }
    maxIndex=max(idx,maxIndex);
    Search core(std::move(b));
    if (!core.filter()) return;
    if (level==0) {
        walk(n,zero,1,g);
        return;
    }
    if (level==1 && core.budget>2*n) {
        walk(n,zero,2,g);
        return;
    }
    core.prepare();
    if (level==1) {
        if (core.triples(true)) walk(n,zero,2,g);
    } else {
        core.triples(false);
        core.withFree();
    }
}

int main(int argc,char** argv) {
    fib[1]=1;
    for (int i=2;i<=139;i++) fib[i]=fib[i-1]+fib[i-2];
    int start=argc>1 ? atoi(argv[1]) : 7;
    require(start==6 || start==7);
    puts("k zero cores4 cores12 cores28 maxIndex fixed3 free1 free2 free3 doublePairs hits");
    for (int n=start;n<=12;++n) for (int zero=0;zero<=1;++zero) {
        fill_n(visited,3,0);
        fill_n(tests,4,0);
        maxIndex=0;
        doubles=hits=0;
        vector<int> g(n-zero);
        if (n==6) {
            g={2,1,1,1,1,1};
            walk(n,false,0,g,int(g.size()));
        } else walk(n,zero,0,g);
        printf("%d %d %lld %lld %lld %d %lld %lld %lld %lld %lld %lld\n",
               n,zero,visited[0],visited[1],visited[2],maxIndex,
               tests[0],tests[1],tests[2],tests[3],doubles,hits);
        fflush(stdout);
        if (hits) return 1;
        require(n>=7);
    }
}
