// Largest mean time ast_s of synchronous push&pull (number of rounds) over graphs in graph6 format, all starts.  Double precision.
// usage: sync FILE NMAX [LOWER]   prints for each n: graphs in the file, largest ast_s, (4/3)n-2, the graphs within 1e-9 of the maximum and whether they are paths, the next value.
// Exit status 3 if a graph has ast_s > (4/3)n-2-LOWER+1e-9 (default LOWER = 0; with a positive LOWER this is a control).
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <string>
#include <map>
#include <algorithm>
#include <cmath>
using namespace std;
int main(int c,char**a){
  FILE*f=fopen(a[1],"r");int NM=atoi(a[2]);char s[256];map<int,vector<pair<double,string>>> R;long above=0;double low=c>3?atof(a[3]):0;
  while(fscanf(f,"%255s",s)==1){
    int n=s[0]-63;if(n>NM)continue;
    vector<int> nb(n,0),d(n);int k=0;
    for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1){nb[i]|=1<<j;nb[j]|=1<<i;}
    for(int i=0;i<n;i++)d[i]=__builtin_popcount(nb[i]);
    int full=(1<<n)-1;vector<double> E(full+1,0.);
    for(int S=full-1;S>0;S--){
      vector<int> B;for(int v=0;v<n;v++)if(!(S>>v&1)&&(nb[v]&S))B.push_back(v);
      int b=B.size();vector<double> p(1<<b);vector<int> X(1<<b);
      for(int m=0;m<1<<b;m++){            // P(new vertices inside X[m]): nobody in o=complement of S and X learns the rumour
        int x=0;for(int i=0;i<b;i++)if(m>>i&1)x|=1<<B[i];X[m]=x;int o=full^S^x;double q=1;
        for(int v=0;v<n;v++){if(S>>v&1)q*=double(d[v]-__builtin_popcount(nb[v]&o))/d[v];else if(o>>v&1)q*=double(d[v]-__builtin_popcount(nb[v]&S))/d[v];}
        p[m]=q;}
      for(int i=0;i<b;i++)for(int m=0;m<1<<b;m++)if(m>>i&1)p[m]-=p[m^(1<<i)];
      double z=1;for(int m=1;m<1<<b;m++)z+=p[m]*E[S|X[m]];
      E[S]=z/(1-p[0]);}
    double M=0;for(int v=0;v<n;v++)M=max(M,E[1<<v]);
    R[n].push_back({M,s});if(M>4.*n/3-2-low+1e-9)above++;
  }
  for(auto&x:R){auto&v=x.second;sort(v.rbegin(),v.rend());int n=x.first;size_t j=0;bool path=true;
    for(;j<v.size()&&v[j].first>v[0].first-1e-9;j++){                 // connected with n-1 edges and degrees at most 2: a path
      const string&g=v[j].second;vector<int> d(n,0);int k=0,e=0;
      for(int q=1;q<n;q++)for(int i=0;i<q;i++,k++)if((g[1+k/6]-63)>>(5-k%6)&1){d[i]++;d[q]++;e++;}
      if(e!=n-1||*max_element(d.begin(),d.end())>2)path=false;}
    printf("n %2d graphs %7zu largest ast_s %.10f  4n/3-2 = %.10f  attained %zu times, only by paths: %s  next %.6f\n",n,v.size(),v[0].first,4.*n/3-2,j,path?"yes":"no",j<v.size()?v[j].first:0.);}
  printf("graphs above (4/3)n-2-%g: %ld\n",low,above);return above?3:0;
}
