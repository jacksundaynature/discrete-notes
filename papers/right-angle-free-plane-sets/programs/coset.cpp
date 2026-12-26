// coset tabu search: E = union of cosets of a random F_p-subspace H of order p^m (m=0: single points). usage q ell(1 elliptic/0 hyperbolic) degen m seconds seed
#include "gf.h"
#include <cmath>
int main(int ac,char**v){mkfield(atoi(v[1]));int ell=atoi(v[2]),dg=atoi(v[3]),m=atoi(v[4]);double T=atof(v[5]);mt19937_64 rg(atoi(v[6]));
 vector<char>sq(q,0);for(int a=1;a<q;a++)sq[Mu[a][a]]=1;int nu=0;for(int a=1;a<q;a++)if(sq[a]!=ell){nu=a;break;}
 if(p==2)nu=1; mkdir_(Iv[nu]);int N=q*q;[[maybe_unused]] auto mul=[&](int z,int w){int a=z%q,b=z/q,c=w%q,d=w/q;return Ad[Mu[a][c]][Mu[nu][Mu[b][d]]]+q*Ad[Mu[a][d]][Mu[b][c]];};
 size_t best=0;vector<int>BB;int bg=0;auto t0=chrono::steady_clock::now();auto el=[&]{return chrono::duration<double>(chrono::steady_clock::now()-t0).count();};
 while(el()<T){int g=0; auto pl=[&](int z,int w){return Ad[z%q][w%q]+q*Ad[z/q][w/q];}; vector<int>H={0};
  while((int)H.size()<(int)(pow(p,m)+.5)){int v=rg()%N;if(find(H.begin(),H.end(),v)!=H.end())continue;vector<int>H2;int kv=0;for(int i=0;i<p;i++){for(int h:H)H2.push_back(pl(h,kv));kv=pl(kv,v);}H=H2;}
  vector<vector<int>>O;vector<int>id(N,-1);for(int z=0;z<N;z++)if(id[z]<0){vector<int>o;for(int h:H){int x=pl(z,h);id[x]=O.size();o.push_back(x);}O.push_back(o);}
  int n=O.size();vector<vector<int>>A(N,vector<int>(q+1,0));vector<char>in(n,0);vector<long>tb(n,0);vector<int>S;int sz=0;
  auto upd=[&](int o,int s){for(int x:O[o])for(int y=0;y<N;y++)if(y!=x)A[y][dirn[y][x]]+=s;};
  // conflict count of orbit o given S (o in S or temporarily added): use representative counts
  auto self=[&](int o){// right angles inside orbit alone
    for(int x:O[o])for(int y:O[o])for(int z:O[o])if(x!=y&&x!=z&&y!=z){int d=dirn[x][y],e=perp[d];if(e==dirn[x][z]&&(d!=e||dg))return true;}return false;};
  vector<char>dead(n);for(int o=0;o<n;o++)dead[o]=self(o);
  auto cf=[&](int o){ // conflicts with S\{o}
    int r=0;int x=O[o][0];static vector<int>B;B=A[x];if(!in[o])for(int y:O[o])if(y!=x)B[dirn[x][y]]++;
    for(int d=0;d<=q;d++)if(B[d]){int e=perp[d];if(e==d){if(dg)r+=B[d]*(B[d]-1);}else r+=B[d]*B[e];}
    for(int s:S)if(s!=o){int y=O[s][0];static vector<int>C;C.assign(q+1,0);for(int z:O[o])C[dirn[y][z]]++;
      for(int z:O[o]){int d=dirn[y][z],e=perp[d];if(e==d){if(dg)r+=2*(A[y][d]-(in[o]?1:0));}else r+=2*(A[y][e]);} }
    return r;};
  long it=0;double t1=el();
  while((it&15)||(el()<T&&el()-t1<max(0.3,T/40))){it++;double bc=1e18;vector<int>C;for(int o=0;o<n;o++)if(!in[o]&&!dead[o]&&tb[o]<it){double r=cf(o)/(double)1;if(r<bc)bc=r,C.clear();if(r==bc)C.push_back(o);}
   if(C.empty()){if(it>1000)break;continue;}int x=C[rg()%C.size()];in[x]=1;S.push_back(x);upd(x,1);sz+=O[x].size();
   while(1){int mm=0;vector<int>D;for(int s:S)if(s!=x){int r=cf(s);if(r>mm)mm=r,D.clear();if(r&&r==mm)D.push_back(s);}
     if(D.empty())break;int s=D[rg()%D.size()];S.erase(find(S.begin(),S.end(),s));in[s]=0;upd(s,-1);sz-=O[s].size();tb[s]=it+2+rg()%4;}
   if(cf(x)){S.pop_back();in[x]=0;upd(x,-1);sz-=O[x].size();tb[x]=it+5;}
   if((size_t)sz>best){vector<int>E;for(int s:S)for(int z:O[s])E.push_back(z);
     bool ok=1;for(int P:E)for(int Q:E)for(int R:E)if(P!=Q&&P!=R&&Q!=R){int d=dirn[P][Q],e=dirn[P][R];if(perp[d]==e&&(d!=e||dg))ok=0;}
     if(ok){best=sz;BB=E;bg=g;}}}
 }
 printf("q=%d nu=%d ell=%d degen=%d m=%d best=%zu %s g=%d :",q,nu,ell,dg,m,best,best>(size_t)q?"**":"",bg);if(best>(size_t)q)for(int z:BB)printf(" %d,%d",z%q,z/q);puts("");}
