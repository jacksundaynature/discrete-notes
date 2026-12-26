// lines "n m limit d1..dm" (cost sets). EFX+EQX allocations with own costs <=1: distinct cost matrices, each with one allocation.
#include <cstdio>
#include <map>
#include <vector>
#include <string>
#include <algorithm>
using namespace std;
int main(){int n,m;long lim;while(scanf("%d %d %ld",&n,&m,&lim)==3){vector<int>d(m);for(auto&x:d)scanf("%d",&x);
 map<string,string>S;string a(m,'0');vector<vector<int>>c(n,vector<int>(n,0));vector<int>z(n,0);bool stop=false;unsigned long rs=88172645463325252ULL;
 auto rec=[&](auto&&f,int k)->void{if(stop)return;if(k==m){
   for(int i=0;i<n;i++){int mn=99;for(int j=0;j<n;j++)mn=min(mn,min(c[i][j],c[j][j]));if(c[i][i]-(z[i]?0:1)>mn)return;}
   string s;for(int i=0;i<n;i++)for(int j=0;j<n;j++)s+=char('0'+min(c[i][j],70));S.emplace(s,a);if((long)S.size()>=lim)stop=true;return;}
  int lo=(k&&d[k]==d[k-1])?a[k-1]-'0':0;
  rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;int off=rs%n;
  for(int q=0;q<n;q++){int j=(q+off)%n;if(j<lo)continue;int co=d[k]>>j&1;if(co&&c[j][j])continue;a[k]='0'+j;for(int i=0;i<n;i++)c[i][j]+=d[k]>>i&1;z[j]+=!co;
   f(f,k+1);for(int i=0;i<n;i++)c[i][j]-=d[k]>>i&1;z[j]-=!co;}};
 rec(rec,0);printf("%zu\n",S.size());for(auto&s:S)printf("%s %s\n",s.first.c_str(),s.second.c_str());fflush(stdout);}}
