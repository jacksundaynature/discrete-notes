#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
// Independent scalar mex recurrence. No author modules are used here.
int main() {
 std::ifstream in("replay_expected.tsv");
 int k,a,c,ell,p,E; char win; long long cases=0,terms=0,bad=0,reducible=0,surviving_reducible=0,reducible_cases=0; int maxn=0,maxc=0;
 while(in>>k>>a>>c>>ell>>p>>E>>win){
  int N=std::max((E+4)*c+2*p,ell+c+2*p+1);
  std::vector<uint8_t> g(N);
  for(int n=0;n<N;n++){
   unsigned seen=0;
   if(n>=a)seen|=1u<<g[n-a];
   if(n>=k*a)seen|=1u<<g[n-k*a];
   if(n>=c)seen|=1u<<g[n-c];
   uint8_t value=0; while(seen&(1u<<value))value++; g[n]=value;
  }
  int last=-1; for(int n=0;n+p<N;n++)if(g[n]!=g[n+p])last=n;
  if(last+1!=ell){bad++;if(bad<8)std::cout<<"FAIL ell "<<k<<' '<<a<<' '<<c<<' '<<ell<<' '<<last+1<<'\n';}
  // Every proper divisor of p divides p/r for some prime divisor r.
  int rest=p; std::vector<int> prime;
  for(int r=2;r*r<=rest;r++)if(rest%r==0){prime.push_back(r);while(rest%r==0)rest/=r;}
  if(rest>1)prime.push_back(rest);
  bool case_reducible=false;
  for(int r:prime){int d=p/r;bool match=true;for(int n=ell;n<ell+c;n++)if(g[n]!=g[n+d]){match=false;break;}
   if(match){case_reducible=true;reducible++;surviving_reducible+=(win!='0');if(reducible<8)std::cout<<"REDUCIBLE candidate period "<<k<<' '<<a<<' '<<c<<' '<<p<<' '<<d<<'\n';}}
  reducible_cases+=case_reducible;cases++;terms+=N;maxn=std::max(maxn,N);maxc=std::max(maxc,c);
 }
 std::cout<<"cases="<<cases<<" terms="<<terms<<" max_N="<<maxn<<" max_c="<<maxc<<" onset_mismatch="<<bad<<" reducible_candidate_period="<<reducible<<" reducible_cases="<<reducible_cases<<" surviving_reducible="<<surviving_reducible<<'\n';
 return bad||surviving_reducible;
}
