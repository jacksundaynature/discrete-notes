#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <vector>
#include <cstdint>
using namespace std;
using Space=array<int,16>;
using Mask=uint64_t;
int m[64][64],inv[64],dir[4096],proj[65][4096],sq[4096];
int scale(int a,int p){return m[a][p&63] ^ (m[a][p>>6]<<6);}
Space span(int a,int b,int c,int d){
    Space v={0,a,b,a^b};
    for(int i=0;i<4;i++) v[i+4]=v[i]^c;
    for(int i=0;i<8;i++) v[i+8]=v[i]^d;
    sort(v.begin(),v.end());
    return v;
}
vector<Space> spaces(int limit){
    set<Space> seen;
    // Choose two distinct nonzero vectors in the coordinate complement.
    for(int i=2;i<limit;i+=2)for(int j=i+2;j<limit;j+=2){
        int b=limit==4096?64:2;
        if((i&b)||(j&b))continue;
        auto w=span(1,b,i,j);
        if(w[1])seen.insert(w);
    }
    return {seen.begin(),seen.end()};
}
vector<Space> bases;
void getBases(){
    set<Space> seen;
    int hist[16]={};
    auto normalized=spaces(4096);
    printf("W containing e1 and e2: %zu\n",normalized.size());
    for(auto w:normalized){
        if(seen.count(w))continue;
        int h[65]={},r=0;
        for(int x:w)if(x)h[dir[x]]++;
        if(*max_element(h,h+65)>3)continue;
        for(int x:h)r+=(x==3);
        hist[r]++;
        bases.push_back(w);
        for(int f=0;f<6;f++){
            int mult[16][64];
            for(int i=1;i<16;i++)for(int j=0;j<64;j++) mult[i][j]=scale(j,w[i]);
            for(int x:w)for(int y:w)if(x&&y&&dir[x]!=dir[y]){
                int det=inv[m[x&63][y>>6]^m[x>>6][y&63]];
                Space v={};
                for(int i=1;i<16;i++){
                    int z=mult[i][det];
                    int a=m[z&63][y>>6]^m[z>>6][y&63];
                    int b=m[z&63][x>>6]^m[z>>6][x&63];
                    v[i]=a+64*b;
                }
                sort(v.begin(),v.end());
                seen.insert(v);
            }
            for(int &x:w)x=sq[x];
        }
    }
    for(int i=0;i<16;i++)if(hist[i])printf("W %d %d\n",i,hist[i]);
}
struct Filter{
    unsigned char p[4096];
    unsigned char *bad;
};
unsigned char bad[651][4096];
int T[4],lifts[4],weights[65],images[65][64];
long long totals[16][4];
int wid,tid;
bool accepts(){
    int lines[4161],n=0;
    for(int a=0;a<65;a++)if(weights[a]){
        for(int c=0;c<64;c++){
            int basis[6]={},r=0;
            for(int i=0;i<4;i++){
                int x=images[a][proj[a][lifts[i]]^m[T[i]][c]];
                while(x){
                    int j=5;
                    while(!(x & (1<<j)))--j;
                    if(!basis[j]){basis[j]=x;r++;break;}
                    x^=basis[j];
                }
            }
            // The kernel has dimension 4 + weights[a] - r.
            if(r<weights[a]+2)return false;
            if(r==weights[a]+2) lines[n++]=64*a+c;
        }
    }
    for(int i=0;i<n;i++)for(int j=0;j<i;j++){
        int a=lines[i]/64,b=lines[j]/64;
        if(a==b)continue;
        // Solve the two affine equations at last coordinate 1.
        int d=(lines[i]^lines[j])&63;
        int y=a==64?lines[i]%64:b==64?lines[j]%64:m[d][inv[a^b]];
        int x=a==64?((lines[j]&63)^m[b][y]):((lines[i]&63)^m[a][y]);
        bool found=false;
        for(int mask=1;mask<16;mask++){
            int z=0,v=0;
            for(int k=0;k<4;k++)if(mask>>k&1){z^=T[k];v^=lifts[k];}
            int diff=v^m[x][z]^(m[y][z]<<6);
            if(binary_search(bases[wid].begin(),bases[wid].end(),diff)){found=true;break;}
        }
        if(!found)return false;
    }
    return true;
}
void run(){
    set<Space> used;
    set<Space> ts;
    for(int i=2;i<64;i+=2)for(int j=i+2;j<64;j+=2)for(int k=j+2;k<64;k+=2){
        auto v=span(1,i,j,k);
        if(v[1])ts.insert(v);
    }
    printf("T containing 1: %zu\n",ts.size());
    for(auto t:ts){
        if(used.count(t))continue;
        for(int a=1;a<=63;a++){
            Space u=t;
            for(int &x:u)x=m[x][a];
            sort(u.begin(),u.end());
            used.insert(u);
        }
        T[0]=1;
        for(int k=1;k<4;k++)T[k]=t[1<<k];
        map<Mask,int> cache;
        wid=-1;
        for(auto w:bases){
            ++wid;
            int cnt[65]={},heavy=0;
            for(int x:w)if(x)cnt[dir[x]]++;
            for(int a=0;a<65;a++){weights[a]=cnt[a]/2+bool(cnt[a]);heavy+=cnt[a]==3;}

            Filter filters[65];
            int nf=0;
            for(int a=0;a<65;a++){
                Mask D=0;
                for(int x:w)D|=Mask(1)<<proj[a][x];
                int q[64]={},next=0;
                for(int x=0;x<64;x++){
                    int z=x;
                    for(int y=0;y<64;y++)if((D>>y)&1)z=min(z,x^y);
                    q[x]=z==x?next++:q[z];
                }
                for(int x=0;x<64;x++)images[a][x]=q[x];
                if(cnt[a])continue;
                assert(next==4);
                // T is fixed in this cache. Only the image subspace matters.
                auto [it,fresh]=cache.emplace(D,cache.size());
                auto &F=filters[nf++];
                F.bad=bad[it->second];
                for(int i=0;i<4096;i++)F.p[i]=q[proj[a][i]];
                if(fresh){
                    assert(it->second<651);
                    fill(F.bad,F.bad+4096,0);
                    for(int c=0;c<64;c++)if(q[c]==0){
                        int shift=q[m[c][T[1]]]|(q[m[c][T[2]]]<<4)|(q[m[c][T[3]]]<<8);
                        F.bad[shift]=1;
                    }
                }
            }
            vector<int> B,C;
            for(int i=0;i<4096;i++){
                bool least=true;
                for(int x:w)if((i^x)<i){least=false;break;}
                if(least){
                    B.push_back(i);
                    for(int x:w)for(int y:w)if((i^x^scale(T[1],y))<i)least=false;
                    if(least)C.push_back(i);
                }
            }
            auto &s=totals[heavy];
            s[0]++;s[1]+=C.size()*65536LL;
            lifts[0]=0;
            for(int u:C){
                lifts[1]=u;
                for(int v:B){
                    lifts[2]=v;
                    int low[65];
                    for(int i=0;i<nf;i++)low[i]=filters[i].p[u]+16*filters[i].p[v];
                    for(int z:B){
                        int i=0;
                        for(;i<nf;i++){
                            auto &F=filters[i];
                            if(F.bad[low[i]+256*F.p[z]])break;
                        }
                        if(i!=nf)continue;
                        lifts[3]=z;
                        s[2]++;
                        if(accepts()){
                            s[3]++;
                            printf("solution W %d T %d lifts %d %d %d\n",wid,tid,u,v,z);
                            exit(1);
                        }
                    }
                }
            }
        }
        printf("T %d %d %d %d cache %zu\n",tid++,T[1],T[2],T[3],cache.size());
        fflush(stdout);
    }
    printf("r: frames triples passed solutions\n");
    for(int i=0;i<16;i++)if(totals[i][0])printf("r %d: %lld %lld %lld %lld\n",i,totals[i][0],totals[i][1],totals[i][2],totals[i][3]);
}
int main(){
    for(int i=0;i<64;i++)for(int j=0;j<64;j++){
        int z=0;
        for(int x=i,y=j;y;y>>=1,x=(x<<1)^((x&32)?91:0))if(y&1)z^=x;
        m[i][j]=z;
        if(z==1)inv[i]=j;
    }
    for(int i=1;i<64;i++)assert(m[i][inv[i]]==1);
    for(int i=0;i<4096;i++){
        int x=i&63,y=i>>6;
        sq[i]=m[x][x]+64*m[y][y];
        dir[i]=y?m[x][inv[y]]:64;
        for(int j=0;j<64;j++)proj[j][i]=x^m[y][j];
        proj[64][i]=y;
    }
    getBases();
    run();
}
