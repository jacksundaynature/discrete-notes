// mu(x,I) for all x in ASM_n, I = identity matrix (the largest element). Usage: asm_top n. n=7: seconds; n=8: about 9 minutes, 650 MB (not part of run_checks.sh).
#include <bits/stdc++.h>
#include <thread>
#include <atomic>
using namespace std; typedef unsigned long long u64; typedef unsigned u32;
int n; vector<vector<u32>> nxt; vector<u64> A;
bool inter(u32 a,u32 b){ // |b|=|a|+1, b1<=a1<=b2<=...
  int d=0; for(int i=0;i<n;i++){ if(b>>i&1)d++; if(a>>i&1)d--; if(d<0||d>1)return false;} return d==1;}
int main(int c,char**v){ n=atoi(v[1]); nxt.resize(1<<n); for(u32 a=1;a<(1u<<n);a++)for(u32 b=1;b<(1u<<n);b++)if(__builtin_popcount(b)==__builtin_popcount(a)+1&&inter(a,b))nxt[a].push_back(b);
 function<void(u64,u32,int)> rec=[&](u64 s,u32 a,int j){ if(j==n-1){A.push_back(s);return;} for(u32 b:nxt[a])rec(s|(u64)b<<(8*j),b,j+1);}; for(int i=0;i<n;i++)rec(1u<<i,1u<<i,1);
 sort(A.begin(),A.end()); size_t N=A.size(); vector<vector<int>> lev(n*n*n); vector<int> up(N*(n-1),-1);
 auto find=[&](u64 s){return (int)(lower_bound(A.begin(),A.end(),s)-A.begin());};
 for(size_t x=0;x<N;x++){ int h=0; for(int j=0;j<n-1;j++)for(int i=0;i<n;i++)if(A[x]>>(8*j+i)&1)h+=i; lev[h].push_back(x);
   for(int i=0;i<n-1;i++){ u64 m=0; for(int j=0;j<n-1;j++)m|=1ull<<(8*j+i); u64 t=~A[x]&(A[x]>>1)&m; u64 s=A[x]^t^(t<<1); if(s!=A[x]){int y=find(s); if(A[y]!=s){puts("BAD");return 1;} up[x*(n-1)+i]=y;} } }
 vector<int> mu(N,0); vector<vector<int>> st(4,vector<int>(N,-1)),Q(4); atomic<u64> tot(0); bool first=true; map<int,long> H;
 for(auto&L:lev){ if(L.empty())continue; if(first){mu[L[0]]=1;first=false;H[1]++;if(L.size()!=1)puts("??");continue;} atomic<size_t> p(0); vector<thread> th; for(int t=0;t<4;t++)th.emplace_back([&,t]{auto&s=st[t];auto&q=Q[t];u64 tt=0; for(;;){size_t a=p.fetch_add(64);if(a>=L.size())break; for(size_t z=a;z<min(L.size(),a+64);z++){int x=L[z];q.clear();q.push_back(x);s[x]=x;int S=0;for(size_t g=0;g<q.size();g++)for(int i=0;i<n-1;i++){int y=up[(size_t)q[g]*(n-1)+i];if(y>=0&&s[y]!=x){s[y]=x;q.push_back(y);S+=mu[y];}} mu[x]=-S;tt+=q.size();}} tot+=tt;}); for(auto&t:th)t.join(); for(int x:L){H[mu[x]]++;} }
 printf("n=%d N=%zu intervals to top %llu :",n,N,(u64)tot); for(auto&p:H)printf(" %d:%ld",p.first,p.second); puts(""); int best=max(H.rbegin()->first,-H.begin()->first),cnt=0; for(size_t x=0;x<N&&cnt<12;x++)if(abs(mu[x])==best){cnt++;printf("mu %d ",mu[x]);for(int j=0;j<n-1;j++){if(j)printf("|");for(int i=0;i<n;i++)if(A[x]>>(8*j+i)&1)printf("%d",i+1);}puts("");} }
