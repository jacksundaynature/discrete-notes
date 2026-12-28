// Exact scan. Arguments: upper size, optional lower size, optional defect cap.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <gmpxx.h>
using namespace std;
using Z = mpz_class;
int bits(const Z& a) { return mpz_sizeinbase(a.get_mpz_t(),2); }
int width(int p) { return 32-__builtin_clz((unsigned)p); }

struct Layer {
    int p, size;
    vector<int> mask;
};
struct Winner {
    Z den, mult; // Cost is L(2n-1) * mult / den
    int d, x, rows;
};
vector<Winner> win;
vector<int> inc, taken, used;
int stamp, cap;
long long calls, tasks;
int valuation(int n,int p){
    int v=0;
    while(n%p==0){ ++v; n/=p; }
    return v;
}

// Half-row count from full-row maximum carries and reflection.
int count_top(int x,int p){
    int c=1;
    while(x>=p){ c*=p-x%p; x/=p; }
    return (c*x+1)/2;
}
template<class F> void intervals(int x,int p,F visit){
    int m=(x+1)/2;
    for(int a=x%p;a<m;a+=p)
        for(int k=a;k<min(m,a+p-x%p);++k)
            if(!visit(k)) return;
}

// Sum charges over all h by activation size. Each position may pay two bits.
void charge(int x,int limit,const vector<Layer>& layers, vector<int>& loss){
    ++stamp;
    for(auto &l:layers){
        if(l.size>limit) break;
        int w=width(l.p), need=(w+1)/2;
        auto reserve=[&](int k){
            if(taken[k]!=stamp){ taken[k]=stamp; --need; }
            return need>0;
        };
        if(l.mask.empty()) intervals(x,l.p,reserve);
        else for(int k:l.mask) if(!reserve(k)) break;
        if(need) loss[l.size]+=w;
    }
}
bool by_size(const Layer& a,const Layer& b){
    if(a.size!=b.size) return a.size<b.size;
    return a.p>b.p;
}

struct Search {
    int x, n, h, m;
    const vector<Layer>& layers;
    Z ratio; // L(x)/L(2n-1)
    Z target;
    vector<int> holes;
    void visit(int end, const Z& saved){
        ++calls;
        if(saved>=target){
            int k=m-1, slack=h-(int)holes.size();
            while(slack || used[k]){
                if(!used[k]) --slack;
                --k;
            }
            int defect=k+1-n;
            Z den=saved*x;
            Z rhs=ratio*win[n].den;
            if(den*win[n].mult>=rhs){
                if(den*win[n].mult>rhs){
                    win[n]={den,ratio,defect,x,1};
                    target=saved;
                }else{
                    if(win[n].x!=x) ++win[n].rows;
                    if(defect<win[n].d) win[n].d=defect,win[n].x=x;
                }
            }
        }
        // All further omissions must fit individually alongside the current union.
        Z bound=saved;
        int next=-1;
        for(int i=end-1;i>=0;--i){
            int space=h-(int)holes.size();
            for(int k:layers[i].mask) if(!used[k] && --space<0) break;
            if(space>=0){
                if(next<0) next=i;
                bound*=layers[i].p;
            }
        }
        if(next<0 || bound<target) return;
        const auto& layer=layers[next];
        size_t old=holes.size();
        for(int k:layer.mask) if(!used[k]){
            used[k]=1;
            holes.push_back(k);
        }
        visit(next,saved*layer.p);
        if(old==holes.size()) return;
        while(holes.size()>old){
            used[holes.back()]=0;
            holes.pop_back();
        }
        visit(next,saved);
    }
};

int main(int argc,char **argv){
    assert(argc>=2 && argc<=4);
    int N=atoi(argv[1]), first=argc>2?atoi(argv[2]):1;
    cap=argc>3?atoi(argv[3]):N*4+40;
    assert(N<=30000 && first>=1 && first<=N && cap>=0 && cap<=4*N+40);
    int R=4*N+40;
    inc.assign(R+1,1);
    vector<int> primes;
    for(int p=2;p<=R;++p) if(inc[p]==1){
        primes.push_back(p);
        for(int i=p;i<=R;i+=p) inc[i]=0;
        for(long long q=p;q<=R;q*=p) inc[q]=p;
    }
    for(int &v:inc) if(!v) v=1;
    taken.resize(R);
    used.resize(R);
    win.resize(N+1);
    vector<int> lengths(N+1);
    Z L=1, cutoff=1;
    for(int n=1;n<=N;++n){
        int a=2*n-1;
        if(n>1){
            L*=inc[a-1]; L*=inc[a];
            // From C(4n+36,n-2) to C(4n+40,n-1).
            for(int i=4*n+37;i<=4*n+40;++i) cutoff*=i;
            cutoff/=n-1;
            for(int i=3*n+39;i<=3*n+41;++i) cutoff/=i;
            assert(cutoff>L/a);
        }
        lengths[n]=bits(L/a);
        win[n]={a,1,0,a,1};
    }
    L=1;
    for(int x=2*max(first,2)-1;x<R;++x){
        if(x==2*max(first,2)-1){
            for(int i=2;i<x;++i) L*=inc[i];
        }
        L*=inc[x];
        int m=(x+1)/2, lo=max({first,2,(x-40+3)/4}), hi=min(N,m);
        if(lo>hi) continue;
        int maxh=m-lo, minh=m-hi;
        int lower=bits(L)-width(x)-1;
        vector<int> loss(maxh+1);
        vector<Layer> layers;
        vector<pair<int,int>> small;
        for(int p:primes){
            if(p>=x) break;
            if(1LL*p*p<=x){
                int e=0;
                for(int q=p;q<=x;q*=p) if(x%q) ++e;
                int z=count_top(x,p);
                if(e && z<=maxh){
                    small.emplace_back(p,e);
                    loss[z]+=e*width(p);
                }
            }else if(x%p){
                int z=(x/p*(p-x%p)+1)/2;
                if(z<=maxh) layers.push_back({p,z,{}});
            }
        }
        sort(layers.begin(),layers.end(),by_size);
        charge(x,maxh,layers,loss);
        int last=-1, debt=0;
        for(int h=0;h<=maxh;++h){
            debt+=loss[h];
            if(h>=minh && lower<=lengths[m-h]+2*h+debt) last=h;
        }
        if(last<0) continue;
        while(!layers.empty() && layers.back().size>last) layers.pop_back();
        for(auto &l:layers)
            intervals(x,l.p,[&](int k){l.mask.push_back(k);return true;});
        for(auto [p,e]:small){
            if(count_top(x,p)>last) continue;
            vector<vector<int>> sets(e);
            int v=0;
            for(int k=1;k<m;++k){
                v+=valuation(x-k,p)-valuation(k,p);
                for(int i=v-1;i>=0;--i){
                    if((int)sets[i].size()>last) break;
                    sets[i].push_back(k);
                }
            }
            assert((int)sets.back().size()==count_top(x,p));
            for(auto &s:sets) if((int)s.size()<=last)
                layers.push_back({p,(int)s.size(),std::move(s)});
        }
        sort(layers.begin(),layers.end(),by_size);
        loss.assign(last+1,0);
        charge(x,last,layers,loss);
        Z ratio=1, possible=1;
        int edge=x, end=0;
        debt=0;
        for(int h=0;h<=last;++h){
            int n=m-h;
            debt+=loss[h];
            if(h<minh || lower>lengths[n]+2*h+debt) continue;
            while(edge>2*n-1) ratio*=inc[edge--];
            while(end<(int)layers.size() && layers[end].size<=h)
                possible*=layers[end++].p;
            Z target=(ratio*win[n].den+x*win[n].mult-1)/(x*win[n].mult);
            if(possible<target) continue;
            ++tasks;
            // Enforce a cap by preselecting the excluded tail as unavailable.
            Search s{x,n,h,m,layers,ratio,target,{}};
            for(int k=n+cap;k<m;++k){ used[k]=1; s.holes.push_back(k); }
            s.visit(end,1);
            for(int k:s.holes) used[k]=0;
        }
    }
    cerr<<"row-size searches "<<tasks<<" visits "<<calls<<"\n";
    for(int n=first;n<=N;++n)
        cout<<n<<" "<<win[n].d<<" "<<win[n].x<<" "<<win[n].den<<" "<<win[n].mult<<"\n";
    if(N>=18829 && first<=18829) cerr<<"18829 winning row count "<<win[18829].rows<<"\n";
}
