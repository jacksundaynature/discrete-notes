// Pairs (r,c), r>=c>e, with r-1 | e(e-1), c-1 | e(e-1), and among them those with e | rc, for 2<=e<=N.
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std; typedef unsigned long long u;
int main(int n,char**a){ u N=n>1?atoll(a[1]):100000,pairs=0,hit=0;
  vector<vector<u>> d(N+1); for(u i=1;i<=N;i++) for(u j=i;j<=N;j+=i) d[j].push_back(i);
  for(u e=2;e<=N;e++){ vector<u> R;                       // e and e-1 are coprime
    for(u x:d[e]) for(u y:d[e-1]) if(x*y>=e) R.push_back(x*y+1);
    for(size_t i=0;i<R.size();i++) for(size_t j=0;j<=i;j++){ pairs++; if((R[i]%e)*(R[j]%e)%e==0) hit++; } }
  printf("e<=%llu: pairs %llu, with e | rc: %llu\n",N,pairs,hit); }
