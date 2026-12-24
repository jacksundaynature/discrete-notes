// Necessary condition by colour counts for the relaxation of m=4 (three colours, J orders).
// A state (P,S) = colour counts (p0,p1,p2;s0,s1,s2) of two leaf sets separated in all orders used so far.
// W(0,P,S): no colour z with (p_z>=2 and S has >=2 leaves not of colour z) or the same with P and S exchanged.
// W(i,P,S): there is an interleaving of P and S (a lattice path of counts) such that at EVERY cut both
//   (P before, S after) and (P after, S before) are in W(i-1).
// J orders and class sizes (a,b,c): possible only if some lattice path v from 0 to (a,b,c) has (v, total-v) in W(J-1) for all v on it.
// usage: count_dp J NMIN NMAX [PARTMAX]   (class sizes at most PARTMAX, default 2^J)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
#include <unordered_map>
#include <algorithm>
using namespace std; typedef array<int,6> St; typedef unsigned long long U;
static const int pm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
U key(const St&v){ U best=~0ull; for(auto&p:pm)for(int f=0;f<2;f++){U k=0;for(int j=0;j<6;j++){int s=(j/3)^f;k=k*64+v[3*s+p[j%3]];} best=min(best,k);} return best; }
unordered_map<U,char> M[8]; long calls=0;
bool W0(const St&v){ int P=v[0]+v[1]+v[2],S=v[3]+v[4]+v[5]; for(int z=0;z<3;z++){ if(v[z]>=2&&S-v[3+z]>=2)return false; if(v[3+z]>=2&&P-v[z]>=2)return false; } return true; }
bool W(int i,const St&v){ if(i==0)return W0(v); int P=v[0]+v[1]+v[2],S=v[3]+v[4]+v[5],h=1<<i;
  for(int z=0;z<3;z++){ if(v[z]>h&&S-v[3+z]>h)return false; if(v[3+z]>h&&P-v[z]>h)return false; } // halving lemma
  if(min(P,S)<=1)return true;
  U k=key(v); auto it=M[i].find(k); if(it!=M[i].end())return it->second; calls++;
  int m[6]; long sz=1; for(int j=0;j<6;j++){m[j]=sz;sz*=v[j]+1;} vector<char>seen(sz,0); vector<St> st; 
  auto ok=[&](const St&x){ St a={x[0],x[1],x[2],v[3]-x[3],v[4]-x[4],v[5]-x[5]},b={v[0]-x[0],v[1]-x[1],v[2]-x[2],x[3],x[4],x[5]}; return W(i-1,a)&&W(i-1,b); };
  bool r=false; St o={0,0,0,0,0,0}; if(ok(o)){st.push_back(o);seen[0]=1;}
  while(!st.empty()&&!r){ St x=st.back();st.pop_back(); if(x==v){r=true;break;} for(int j=0;j<6;j++)if(x[j]<v[j]){ x[j]++; long id=0;for(int l=0;l<6;l++)id+=x[l]*(long)m[l]; if(!seen[id]){seen[id]=1; if(ok(x))st.push_back(x);} x[j]--; } }
  M[i][k]=r; return r; }
bool top(int J,int a,int b,int c){ int T[3]={a,b,c}; vector<char>seen((a+1)*(b+1)*(c+1),0); vector<array<int,3>>st; auto ok=[&](array<int,3>x){return W(J-1,St{x[0],x[1],x[2],a-x[0],b-x[1],c-x[2]});};
  array<int,3>o={0,0,0}; if(ok(o)){st.push_back(o);seen[0]=1;} while(!st.empty()){auto x=st.back();st.pop_back(); if(x[0]==a&&x[1]==b&&x[2]==c)return true; for(int j=0;j<3;j++)if(x[j]<T[j]){x[j]++;int id=(x[0]*(b+1)+x[1])*(c+1)+x[2];if(!seen[id]){seen[id]=1;if(ok(x))st.push_back(x);}x[j]--;}} return false; }
int main(int c,char**v){ int J=atoi(v[1]),n0=atoi(v[2]),n1=atoi(v[3]),pmx=c>4?atoi(v[4]):1<<J; for(int n=n0;n<=n1;n++){ int yes=0,all=0; 
  for(int a=min(n,pmx);a>=0;a--)for(int b=min(a,n-a);b>=0;b--){int d=n-a-b;if(d>b)continue; all++; bool r=top(J,a,b,d); yes+=r; if(r)printf("  J %d n %d classes %d %d %d passes\n",J,n,a,b,d); fflush(stdout);} 
  printf("J %d n %d: %d of %d class triples pass the necessary condition; states",J,n,yes,all); for(int i=1;i<J;i++)printf(" %zu",M[i].size()); puts(""); fflush(stdout);} }
