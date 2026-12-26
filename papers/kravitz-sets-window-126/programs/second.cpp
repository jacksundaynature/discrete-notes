// second program (left to right). Written from the definition: counters blk[t] = number of reasons why t cannot be added; undo by lists.
// Computes U(n)=max |X|, X in {0..n-1}, no x+y-2z=2h (x,y,z in X, equality allowed), for n=1..N, and prints for each n a set that attains it (tested by brute force).
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
int h,N,n;long nodes;vector<int>U,blk,X;
bool legal(const vector<int>&A){vector<char>m(n+1,0);for(int a:A){if(a<0||a>=n||m[a])return false;m[a]=1;}for(int x:A)for(int y:A)for(int z:A)if(x+y-2*z==2*h)return false;return true;}
bool rec(int lo,int need){nodes++;if(!need)return true;
 vector<int>last(h,-1000000);int s=0; // most cells in lo..t: in a class mod h two cells differ by at least 3h; after t at most U[n-1-t]
 if(U[n-lo]<need)return false;
 for(int t=lo;t<n;t++){if(blk[t]==0&&t-last[t%h]>=3*h){last[t%h]=t;s++;if(s>=need)break;}if(s+U[n-1-t]<need)return false;}
 for(int v=lo;v<n;v++){if(U[n-v]<need)return false;if(blk[v])continue;
  vector<int>ch;ch.reserve(2*X.size()+4);auto B=[&](int t){if(t>v&&t<n){blk[t]++;ch.push_back(t);}};
  for(int t=v+1;t<n&&t<=v+2*h;t++){if(t+t-2*v==2*h||t+v-2*v==2*h||v+v-2*t==2*h||v+t-2*t==2*h)B(t);}
  for(int w:X){B(2*h-v+2*w);B(2*h-w+2*v);} // x=t with {y,z}={v,w}; z=t would need v+w-2h=2t>2v, impossible for w<v
  X.push_back(v);bool r=(blk[n-1]==0||v==n-1)&&rec(v+1,need-1);if(!r)X.pop_back();for(int t:ch)blk[t]--;if(r)return true;
  if(X.empty())return false;} // U(n-1)<K: 0 is in X
 return false;}
int main(int c,char**v){h=atoi(v[1]);N=atoi(v[2]);FILE*o=fopen(v[3],"w");U.assign(N+2,0);vector<int>best;long tot=0;for(n=1;n<=N;n++){int K=U[n-1]+1;U[n]=K;blk.assign(n,0);X.clear();nodes=0;if(rec(0,K))best=X;else U[n]=K-1;tot+=nodes;
  if((int)best.size()!=U[n]||!legal(best)){printf("BAD SET n %d\n",n);return 1;}fprintf(o,"%d %d %ld",n,U[n],nodes);for(int x:best)fprintf(o," %d",x);fprintf(o,"\n");fflush(o);}printf("h %d U(%d)=%d nodes %ld\n",h,N,U[N],tot);}
