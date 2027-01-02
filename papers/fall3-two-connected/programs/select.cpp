// reads graphs "key y,y,y ..."; keeps those that are 3-edge-connected and have an extremal signing; prints n, the neighbours of the black vertices
// and one signing (bit mask of the minus edges; edge 3*i+j joins black i to its j-th neighbour). Stops if flips do not give all extremal signings.
#include <bits/stdc++.h>
using namespace std;typedef unsigned long long u64;int n;int A[12][3];
bool conn(const vector<int>&rm,int*big){int N=2*n;vector<char>s(N,0);vector<vector<pair<int,int>>>ad(N);for(int i=0;i<n;i++)for(int j=0;j<3;j++){int e=3*i+j;if(find(rm.begin(),rm.end(),e)==rm.end()){ad[i].push_back({n+A[i][j],e});ad[n+A[i][j]].push_back({i,e});}}
 vector<int>st{0};s[0]=1;int c=1;while(st.size()){int v=st.back();st.pop_back();for(auto&p:ad[v])if(!s[p.first]){s[p.first]=1;c++;st.push_back(p.first);}}*big=min(c,N-c);return c==N;}
int main(){string line;long tot=0,at=0,pf=0;while(getline(cin,line)){stringstream ss(line);string k,t;ss>>k;n=0;while(ss>>t){sscanf(t.c_str(),"%d,%d,%d",&A[n][0],&A[n][1],&A[n][2]);n++;}tot++;
  bool ok=true;int m=3*n,b;for(int x=0;x<m&&ok;x++)for(int y=0;y<x&&ok;y++){if(!conn({x,y},&b)){ok=false;break;}}
  if(!ok)continue;at++;
  // extremal signing over GF(2): sum_{e in M} w_e + c = sgn(M)
  vector<pair<u64,int>>piv(64,{0,-1});bool good=true;vector<int>p(n);function<void(int,int,u64,int)>r=[&](int i,int us,u64 es,int par){if(!good)return;if(i==n){u64 x=es|1ULL<<40;int q=par;for(int h=40;h>=0;h--)if(x>>h&1){if(piv[h].second>=0){x^=piv[h].first;q^=piv[h].second;}else{piv[h]={x,q};return;}}if(q)good=false;return;}
    for(int j=0;j<3;j++){int y=A[i][j];if(!(us>>y&1))r(i+1,us|1<<y,es|1ULL<<(3*i+j),par^(__builtin_popcount(us>>y)&1));}};r(0,0,0,0);
  if(!good)continue;{int rank=0;for(auto&q:piv)rank+=q.second>=0;if(rank!=n+2){fprintf(stderr,"rank %d\n",rank);return 1;}}pf++;u64 x=0;for(int h=0;h<=40;h++)if(piv[h].second>=0){int q=piv[h].second^(__builtin_popcountll(piv[h].first&x)&1);if(q)x|=1ULL<<h;}
  printf("%d",n);for(int i=0;i<n;i++)printf(" %d %d %d",A[i][0],A[i][1],A[i][2]);printf(" %llu\n",x&((1ULL<<40)-1));}
 fprintf(stderr,"graphs %ld 3-connected %ld with extremal signing %ld\n",tot,at,pf);}
