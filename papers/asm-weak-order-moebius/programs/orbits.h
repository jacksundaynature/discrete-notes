// Common part of families.cpp and bounds.cpp: orbits of families of subsets of [k] under the sorting action, directly on the words.
#include <bits/stdc++.h>
using namespace std; typedef vector<unsigned short> Fam; typedef unsigned long long u64;
inline int sortpi(int m,int i){ return ((m>>i&1)&&!(m>>(i-1)&1)) ? m^(3<<(i-1)) : m; } // bit i-1 stands for the element i; pi_i: i+1 -> i
struct Orbit{ int k; vector<Fam> el; vector<vector<int>> nx; map<Fam,int> id; vector<vector<u64>> dn; vector<int> mu,ord; int top;
  Orbit(const Fam&x,int k_):k(k_){ el={x}; id[x]=0; for(size_t a=0;a<el.size();a++){ vector<int> u(k); for(int i=1;i<k;i++){ Fam y=el[a]; for(auto&m:y)m=sortpi(m,i); auto p=id.emplace(y,(int)el.size()); if(p.second)el.push_back(y); u[i]=p.first->second; } nx.push_back(u);} }
  int apply(int a,int J)const{ for(bool c=true;c;){c=false;for(int i=1;i<k;i++)if((J>>i&1)&&nx[a][i]!=a){a=nx[a][i];c=true;}} return a; } // a.w_J
  int D()const{int d=0;for(int i=1;i<k;i++)if(nx[0][i])d|=1<<i;return d;}
  void moebius(){ int N=el.size(),W=(N+63)/64; vector<long> h(N,0); for(int a=0;a<N;a++)for(int m:el[a])for(int b=0;b<k;b++)if(m>>b&1)h[a]+=b; ord.resize(N); iota(ord.begin(),ord.end(),0); stable_sort(ord.begin(),ord.end(),[&](int a,int b){return h[a]>h[b];}); top=ord.back();
    dn.assign(N,vector<u64>(W,0)); for(int a=0;a<N;a++)dn[a][a/64]|=1ull<<(a%64); for(int a:ord)for(int i=1;i<k;i++){int b=nx[a][i];if(b!=a){ if(h[b]>=h[a]){puts("order error");exit(1);} for(int w=0;w<W;w++)dn[b][w]|=dn[a][w];}}
    mu.assign(N,0); mu[0]=1; for(int a:ord)if(a){ int s=0; for(int w=0;w<W;w++)for(u64 d=dn[a][w];d;d&=d-1){int b=w*64+__builtin_ctzll(d); if(b!=a)s+=mu[b];} mu[a]=-s; } }
  bool le(int a,int b)const{return dn[b][a/64]>>(a%64)&1;}
  // K_x(z): sets J (bits 1..k-1) inside D with z >= x.w_J
  vector<int> K(int z)const{ vector<int> r; int d=D(); for(int J=d;;J=(J-1)&d){ if(le(apply(0,J),z))r.push_back(J); if(!J)break;} return r; }
  bool cone(const vector<int>&c)const{ set<int> s(c.begin(),c.end()); int d=D(); for(int i=1;i<k;i++)if(d>>i&1){bool g=true;for(int J:c)if(!s.count(J|1<<i)){g=false;break;} if(g)return true;} return false; }
  int predicted(int z)const{ int d=D(); for(int J=d;;J=(J-1)&d){ if(apply(0,J)==z)return __builtin_popcount(J)&1?-1:1; if(!J)break;} return 0; } };
inline Fam parse(const string&s){Fam f;stringstream ss(s);string r;while(getline(ss,r,'|')){int m=0;for(char c:r)m|=1<<(c-'1');f.push_back(m);}return f;}
inline string show(const Fam&f,int k){string s;for(size_t j=0;j<f.size();j++){if(j)s+='|';for(int i=0;i<k;i++)if(f[j]>>i&1)s+=char('1'+i);}return s;}
