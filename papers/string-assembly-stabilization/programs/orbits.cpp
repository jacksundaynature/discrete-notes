#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using U = unsigned __int128;
int bits(U x) {return __builtin_popcountll(x)+__builtin_popcountll(x>>64);}
int val(U x) {return uint64_t(x)?__builtin_ctzll(x):64+__builtin_ctzll(x>>64);}
int band(int n,int q) {
    return n<=q ? 0 : 32-__builtin_clz((n-1)/q);
}
int g(int n,int h) {return (n>>h)+bits(n% (1<<h));}
constexpr int Q=16, N=16384;
int level[Q+1][N], hit[Q+1][N], when2[Q+1][N];
U a[100]={1,2}, common[100]={0,1};

int chosen[35];
void witness(int n,int q,int t,int e,int r,int used) {
    printf("%d %d %d %d",n,q,t,e);
    for(int i=0;i<=r;i++){assert(a[i]<(U(1)<<62));printf(" %lld",(long long)a[i]);}
    printf(" /");
    for(int i=0;i<used;i++)printf(" %d",chosen[i]);
    puts("");
}

// At shift zero and at short shifts try each pending target.
// Residues are attached to a whole prefix, for sums of at most m coins.
struct Goal {int n,q;};
vector<Goal> todo;
uint32_t reachable[24][17];
int length,shiftBy,excess,threshold;
long long terminals;
bool makeSum(int j,int m,int x){
    if(!x)return true;
    if(!m || int(a[j])*m<x || !(reachable[j][m] & (1u<<(x%32))))return false;
    while(int(a[j])>x)--j;
    for(;j>=0 && int(a[j])*m>=x;--j){
        chosen[m-1]=j;
        if(makeSum(j,m-1,x-int(a[j])))return true;
    }
    return false;
}
void shortSearch(int k,bool odd){
    if(todo.empty())return;
    if(k==length){
        if(shiftBy && !odd)return;
        ++terminals;
        int last=int(a[k]);
        for(int pos=int(todo.size())-1;pos>=0;--pos){
            auto [n,q]=todo[pos];
            int target=n<<shiftBy;
            if(target>last*q || target<last)continue;
            fill(chosen,chosen+q,0);
            chosen[q-1]=k;
            if(!makeSum(k,q-1,target-last))continue;
            // Recover a valid short list even if the recursion ended early.
            int remain=target-last, bottom=q-1;
            while(remain>0)remain-=int(a[chosen[--bottom]]);
            for(int j=bottom;j<q;j++)chosen[j-bottom]=chosen[j];
            if(shiftBy)when2[q][n]=shiftBy;
            else level[q][n]=excess;
            if(shiftBy||excess==2)witness(n,q,shiftBy,excess,k,q-bottom);
            todo[pos]=todo.back();
            todo.pop_back();
        }
        return;
    }
    int floor=max(int(a[k]),threshold>>(length-k-1));
    int next[300],size=0;
    for(int i=k;i>=0 && 2*int(a[i])>floor;i--){
        for(int j=i;j>=0;--j){
            int x=int(a[i]+a[j]);
            if(x<=floor)break;
            if(find(next,next+size,x)!=next+size)continue;
            next[size++]=x;
            a[k+1]=x;
            reachable[k+1][0]=1;
            for(int m=1;m<=Q;m++){
                uint32_t b=reachable[k+1][m-1];
                reachable[k+1][m]=reachable[k][m]|(b<<(x%32))|(b>>((32-x%32)%32));
            }
            shortSearch(k+1,odd||(x&1));
        }
    }
}
void sweep(int d,int e,int t){
    length=d+e+t;
    shiftBy=t;excess=e;
    threshold=1<<26;
    todo.clear();
    for(int q=4;q<=Q;q++)for(int n=(q*(1<<d)/2+1)|1;n<N && n<=q*(1<<d);n+=2){
        if(level[q][n]<=e || (t && (hit[q][n]<100 || when2[q][n]<100)))continue;
        if(!t && g(n,length)<=q){
            level[q][n]=e;
            if(e==2){
                for(int j=0;j<=length;j++)a[j]=U(1)<<j;
                int m=0;
                for(int j=length,x=n;j>=0;j--)while(x>=1<<j){chosen[m++]=j;x-=1<<j;}
                witness(n,q,0,2,length,m);
            }
            continue;
        }
        todo.push_back({n,q});
        threshold=min(threshold,((n<<t)-1)/q);
    }
    terminals=0;
    if(!todo.empty()){
        assert(length<=20);
        shortSearch(1,false);
        fprintf(stderr,"d=%d e=%d t=%d chains=%lld left=%zu\n",d,e,t,terminals,todo.size());
    }
}

// Index by the upper endpoint of a bin for the normalized maximum.
// Each bound is taken over all pairs still needing a first-hit test.
struct Limits {
    int slots=0, cut=100;
    int budget[5]={-100,-100,-100,-100,-100};
    int deficit[17]={};
    int slack[17];
    Limits(){fill(slack,slack+17,1000);}
};
Limits bounds[7][1025];
int horizon, first[17][N],fib[]={2,3,5,8,13,21,34},pathSize[]={1,2,4,8,12,16,20};
void prepare(){
    int worst[17]={};
    for(int q=4;q<=Q;q++)for(int n=q|1;n<N;n+=2)if(level[q][n]>1){
        int d=band(n,q);
        assert(d>=5 && d<=12);
        int G=g(n,d-3), W=bits(n);
        for(int f=0;f<=6;f++){
            if((n<<f)>q*fib[f]*(1<<d))continue;
            int H=2*d+2-f+2*(pathSize[f]+min(4*q-W-4,8*q-G-1));
            worst[q]=max(worst[q],H);
            horizon=max(horizon,H);
            int bin=((n<<10)-1)/(q<<d)+1;
            for(int b=bin;b<=1024;b++){
                auto &p=bounds[f][b];
                p.slots=max(p.slots,q);
                p.cut=min(p.cut,-d-1);
                for(int w=1;w<=4;w++)p.budget[w]=max(p.budget[w],d+1+min(w*q-W,8*q-G));
                for(int m=1;m<=q;m++){
                    p.deficit[m]=max(p.deficit[m],1024*q-((n<<10)>>d));
                    p.slack[m]=min(p.slack[m],G-8*(q-m));
                }
            }
        }
    }
    assert(horizon==90);
    for(int q=4;q<=Q;q++)printf("horizon %d %d\n",q,worst[q]);
}
int r,cutoff,low,weight,order[100],valuation[100];
const Limits *lim;
long long screened,branches;
void pick(U s,int m,int start,U mask){
    ++branches;
    // The odd part fixes the only possible base and shift.
    int v=val(s);
    if(!mask && v>=cutoff && v<r-1){
        int d=r-1-v;
        if((s>>v)<N){
            int n=int(s>>v);
            for(int q=max(4,m);q<=lim->slots;q++){
                if(level[q][n]>1 && band(n,q)==d && v<first[q][n]){
                    first[q][n]=v;
                    witness(n,q,v,1,r,m);
                }
            }
        }
    }
    int room=lim->slots-m;
    if(!room)return;
    // Force the low residue before charging the high part.
    U scale=U(1)<<cutoff;
    int missing=bits((-s)&(scale-1));
    if(missing>weight*room)return;
    if(r>=16){
        U rounded=(s+scale-1)&-scale;
        int cost=int(rounded>>(r-4))+bits(rounded% (U(1)<<(r-4)));
        if(cost<missing+lim->slack[m])return;
    }
    U ceiling=U(lim->deficit[m+1])<<max(0,r-11);
    U need=(U(m+1)<<(r-1))-s;
    for(int pos=start;pos>=0;--pos){
        int i=order[pos];
        if(valuation[i]>v && v<cutoff)break;
        if(r>=11 && need-a[i]>ceiling)continue;
        chosen[m]=i;
        pick(s+a[i],m+1,pos,mask&common[i]);
    }
}
// Round up so a target mean in the same bin is never excluded.
constexpr int upperBin(U endpoint,U P){
    return int(((endpoint<<10)+P-1)/P);
}
static_assert(upperBin(2050,4096)==513 && upperBin(2048,4096)==512);
void checkLong(int k,int f){
    int b=upperBin(a[k],U(1)<<(k-1));
    assert(f<=6 && b<=1024);
    lim=&bounds[f][b];
    if(!lim->slots)return;
    ++screened;
    weight=1;
    for(int i=k;i>=0;i--){
        weight=max(weight,bits(a[i]));
        valuation[i]=val(a[i]);
    }
    assert(weight<=4);
    low=k-lim->budget[weight];
    U mask=common[k];
    for(int i=k-1;i>=0 && mask;i--)if(valuation[i]>=low)mask&=common[i];
    if(mask)return;
    // Read backwards to select in nondecreasing order of valuation.
    int count=0;
    for(int i=k;i>=0;i--)if(valuation[i]>=low){
        int j=count++;
        while(j && valuation[order[j-1]]<valuation[i]){
            order[j]=order[j-1];--j;
        }
        order[j]=i;
    }
    r=k;cutoff=max(1,k+lim->cut);
    chosen[0]=k;
    pick(a[k],1,count-1,common[k]);
}
void longSearch(int k,int f,bool odd){
    if(odd && k>=7 && a[k]<=(U(1)<<(k-1)))checkLong(k,f);
    if(k>=horizon)return;
    // A first odd term after 1 would need a sum with 1.
    if(!odd && a[k]<(U(1)<<(k-1)))return;
    U floor=max(a[k],U(1)<<(k-1));
    U seen[200];int size=0;
    for(int i=k;i>=0 && 2*a[i]>floor;--i){
        for(int j=i;j>=0;--j){
            U x=a[i]+a[j];
            if(x<=floor)break;
            if(find(seen,seen+size,x)!=seen+size)continue;
            assert(size<200);
            seen[size++]=x;
            a[k+1]=x;
            bool twice=x==2*a[k];
            common[k+1]=twice?(common[k]|(U(1)<<k)):(common[i]&common[j]);
            longSearch(k+1,f+!twice,odd||bool(x&1));
        }
    }
}
int main(){
    for(int m=0;m<=Q;m++)reachable[1][m]=m==16?~0u:(1u<<(2*m+1))-1;
    for(int q=4;q<=Q;q++)for(int n=q|1;n<N;n+=2){
        level[q][n]=n==q?0:3;
        hit[q][n]=first[q][n]=when2[q][n]=100;
    }
    for(int e=0;e<=2;e++)for(int d=1;d<=12;d++)sweep(d,e,0);
    prepare();
    longSearch(1,0,false);
    assert(first[4][1111]==1 && first[7][15839]==2);
    printf("screened %lld branches %lld\n",screened,branches);
    for(int q=4;q<=Q;q++)for(int n=q|1;n<N;n+=2)hit[q][n]=first[q][n];
    for(int t=1;t<=6;t++)for(int d=1;d<=12;d++)sweep(d,2,t);
    assert(when2[5][10117]==3);
    for(int q=4;q<=Q;q++)for(int n=q|1;n<N;n+=2)
        printf("row %d %d %d %d %d\n",n,q,level[q][n],hit[q][n],when2[q][n]);
}
