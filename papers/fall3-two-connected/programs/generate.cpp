// gen n part parts : all connected simple cubic bipartite graphs on n+n vertices as two permutations added to the identity.
// prints one line per isomorphism class found by this part: "key g: y_i1 y_i2 y_i3 ..." ; merge with sort -u on the key
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long u64; int n; int nb[24][3];
static inline u64 mix(u64 x){x^=x>>31;x*=0x9E3779B97F4A7C15ULL;x^=x>>29;x*=0xBF58476D1CE4E5B9ULL;x^=x>>32;return x;}
u64 key(){u64 t[2]={0,0};int N=2*n;u64 h[24],k[24];for(int r=0;r<N;r++){for(int v=0;v<N;v++)h[v]=1;h[r]=7;for(int q=0;q<n/2+4;q++){for(int v=0;v<N;v++)k[v]=mix(h[v]*5+mix(h[nb[v][0]]*3+1)+mix(h[nb[v][1]]*3+1)+mix(h[nb[v][2]]*3+1));memcpy(h,k,sizeof h);}u64 s=0;for(int v=0;v<N;v++)s+=mix(h[v]);t[r>=n]+=mix(s);}
 return mix(min(t[0],t[1]))+3*max(t[0],t[1]);}
int main(int c,char**a){n=atoi(a[1]);int part=atoi(a[2]),parts=atoi(a[3]);vector<vector<int>>ty;vector<int>cur;function<void(int,int)>f=[&](int r,int m){if(!r){ty.push_back(cur);return;}for(int k=min(r,m);k>=2;k--){cur.push_back(k);f(r-k,k);cur.pop_back();}};f(n,n);
 unordered_set<u64>seen;long job=0;
 for(auto&t:ty){int s[12],x=0;for(int k:t){for(int i=0;i<k;i++)s[x+i]=x+(i+1)%k;x+=k;}
  // q(0),q(1) fixed per job, then depth first over the rest
  for(int p0=0;p0<n;p0++)for(int p1=0;p1<n;p1++){if(p0==p1||p0==0||p0==s[0]||p1==1||p1==s[1])continue;if(job++%parts!=part)continue;int q[12];q[0]=p0;q[1]=p1;
   function<void(int,int)>d=[&](int i,int us){if(i==n){int cn[12]={0};for(int b=0;b<n;b++){int y[3]={b,s[b],q[b]};for(int j=0;j<3;j++){nb[b][j]=n+y[j];nb[n+y[j]][cn[y[j]]++]=b;}}
      int mk=1,st[24],sp=0;st[sp++]=0;int ct=1;while(sp){int v=st[--sp];for(int j=0;j<3;j++){int w=nb[v][j];if(!(mk>>w&1)){mk|=1<<w;ct++;st[sp++]=w;}}}if(ct<2*n)return;
      u64 h=key();if(seen.insert(h).second){printf("%016llx",h);for(int b=0;b<n;b++)printf(" %d,%d,%d",b,s[b],q[b]);puts("");}return;}
     for(int y=0;y<n;y++)if(!(us>>y&1)&&y!=i&&y!=s[i]){q[i]=y;d(i+1,us|1<<y);}};
   d(2,1<<p0|1<<p1);}}}
