// Theorem 3 (a), second program. Every orbit is S_k modulo a common refinement of the partitions P_M (w ~ w if M.w = M.w). Enumerate all of them.
// For each: poset of classes; mu(x,z) for all z; complexes K_x(z) for z>x: is each a cone?
#include <bits/stdc++.h>
using namespace std; typedef vector<unsigned char> Pt; typedef unsigned __int128 U;
int k,N; vector<vector<int>> S; map<vector<int>,int> ix; vector<vector<int>> R; // R[w][i] = w*pi_i (0-Hecke product)
Pt canon(const Pt&p){ Pt q(N); int c[256]; memset(c,-1,sizeof c); int n=0; for(int i=0;i<N;i++){ if(c[p[i]]<0)c[p[i]]=n++; q[i]=c[p[i]];} return q;}
int main(int c,char**v){ k=atoi(v[1]); vector<int> w(k); iota(w.begin(),w.end(),0); do{ix[w]=S.size();S.push_back(w);}while(next_permutation(w.begin(),w.end())); N=S.size(); R.assign(N,vector<int>(k-1));
 for(int a=0;a<N;a++)for(int i=0;i<k-1;i++){auto u=S[a]; if(u[i]<u[i+1])swap(u[i],u[i+1]); R[a][i]=ix[u];}
 // class of w under M: word read through w. Start word b, apply reduced word of w; build by BFS from identity
 auto part=[&](int M){ vector<int> val(N,-1); val[0]=M; vector<int> q={0}; for(size_t t=0;t<q.size();t++)for(int i=0;i<k-1;i++){int y=R[q[t]][i]; if(y==q[t])continue; int m=val[q[t]]; if((m>>(i+1)&1)&&!(m>>i&1))m^=3<<i; if(val[y]<0){val[y]=m;q.push_back(y);} else if(val[y]!=m){puts("not well defined");exit(1);} } map<int,int> id; Pt p(N); for(int i=0;i<N;i++)p[i]=id.emplace(val[i],id.size()).first->second; return canon(p);};
 set<Pt> L; L.insert(Pt(N,0)); int gens=0; for(int M=1;M<(1<<k)-1;M++){ Pt g=part(M); vector<Pt> nw; for(auto&p:L){ // meet
     map<int,int> id; Pt q(N); for(int i=0;i<N;i++)q[i]=id.emplace(p[i]*256+g[i],id.size()).first->second; nw.push_back(q);} size_t b=L.size(); L.insert(nw.begin(),nw.end()); if(L.size()>b)gens++; }
 printf("k=%d distinct orbits %zu\n",k,L.size()); fflush(stdout);
 map<int,long> H; long noncone=0,badHR=0,tot=0; vector<vector<int>> wJ(1<<(k-1)); vector<int> lw(1<<(k-1)); for(int J=0;J<(1<<(k-1));J++){int a=0;bool ch=true;while(ch){ch=false;for(int i=0;i<k-1;i++)if(J>>i&1&&R[a][i]!=a){a=R[a][i];ch=true;}}lw[J]=a;}
 // topological order of S_k by length
 vector<int> len(N,0); {vector<int> q={0};vector<char>s(N,0);s[0]=1;for(size_t t=0;t<q.size();t++)for(int i=0;i<k-1;i++){int y=R[q[t]][i];if(!s[y]){s[y]=1;len[y]=len[q[t]]+1;q.push_back(y);}}}
 for(auto&p:L){ int n=*max_element(p.begin(),p.end())+1; vector<int> h(n,0); for(int a=0;a<N;a++)h[p[a]]=max(h[p[a]],len[a]); // maximal length in class is a linear extension
   vector<set<int>> up(n); for(int a=0;a<N;a++)for(int i=0;i<k-1;i++){int y=p[R[a][i]]; if(y!=p[a]){up[p[a]].insert(y); if(h[y]<=h[p[a]]){puts("order fail");return 1;}}}
   vector<int> o(n); iota(o.begin(),o.end(),0); sort(o.begin(),o.end(),[&](int a,int b){return h[a]<h[b];}); vector<U> dn(n); for(int a=0;a<n;a++)dn[a]=(U)1<<a; for(int a:o)for(int b:up[a])dn[b]|=dn[a];
   vector<int> mu(n,0); int x=p[0]; mu[x]=1; for(int a:o)if(a!=x){int s=0;for(int b=0;b<n;b++)if(b!=a&&(dn[a]>>b&1))s+=mu[b];mu[a]=-s;} int D=0;for(int i=0;i<k-1;i++)if(p[R[0][i]]!=x)D|=1<<i;
   for(int a=0;a<n;a++){H[mu[a]]++;tot++; if(a==x)continue; int cone=D; int cap=D; vector<int> K; int exact=-1; for(int J=D;;J=(J-1)&D){ int z=p[lw[J]]; if(dn[a]>>z&1)K.push_back(J); if(z==a)exact=J; if(!J)break;} // cone apex: i with J+i in K for all J in K
     set<int> Ks(K.begin(),K.end()); bool ok=false; for(int i=0;i<k-1;i++)if(D>>i&1){bool g=true;for(int J:K)if(!Ks.count(J|1<<i)){g=false;break;} if(g){ok=true;break;}} if(!ok)noncone++; int ex=exact<0?0:(__builtin_popcount(exact)&1?-1:1); if(ex!=mu[a])badHR++; } }
 printf("elements %ld  mu:",tot); for(auto&q:H)printf(" %d:%ld",q.first,q.second); printf("\nK_x(z) not a cone: %ld ; mu(x,z) differs from the value predicted by x w_J = z: %ld\n",noncone,badHR); }
