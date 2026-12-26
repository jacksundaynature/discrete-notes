// AMR-2026-197. Random search for a partition of the derangements of n points into perfect sets (n-1 pairwise disjoint derangements),
// invariant under conjugation by a permutation group G. Usage: search n group seed threshold outfile
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <random>
#include <string>
#include <functional>
using namespace std;
typedef unsigned __int128 M; typedef vector<int> P;
int n; mt19937_64 rng;
vector<P> G; vector<P> D; vector<M> mask; map<P,int> idx;
vector<int> orb; vector<vector<int>> orbs;           // orbit of each derangement
vector<int> tr;                                      // tr[d]: g with g*rep*g^-1 = d
vector<vector<int>> stab;                            // stabiliser of each representative
map<P,int> gi; vector<vector<int>> gm; vector<int> ginv;
P conj(const P&g,const P&s){P r(n);for(int i=0;i<n;i++)r[g[i]]=g[s[i]];return r;}
P comp(const P&a,const P&b){P r(n);for(int i=0;i<n;i++)r[i]=a[b[i]];return r;}
int act(int g,int d){return idx[conj(G[g],D[d])];}
vector<P> gens(const string&s){
  vector<P> R; auto affine=[&](int q,function<int(int,int)>add,function<int(int,int)>mul,int w,int frob,bool inf,int p){};
  if(s=="AGL18"||s=="AGaL18"||s=="E8"){ // field F_8 = F_2[w]/(w^3+w+1)
    auto mul=[](int a,int b){int r=0;for(int i=0;i<3;i++)if(b>>i&1)r^=a<<i;for(int i=4;i>=3;i--)if(r>>i&1)r^=11<<(i-3);return r;};
    for(int t:{1,2,4}){P g(n);for(int i=0;i<8;i++)g[i]=i^t;R.push_back(g);}
    if(s!="E8"){P g(n);for(int i=0;i<8;i++)g[i]=mul(2,i);R.push_back(g);}
    if(s=="AGaL18"){P g(n);for(int i=0;i<8;i++)g[i]=mul(i,i);R.push_back(g);}
  } else if(s=="F21"||s=="F42"||s=="C7"||s=="PSL27"||s=="PGL27"){ // points 0..6 and 7 = infinity
    P g(n);for(int i=0;i<7;i++)g[i]=(i+1)%7;g[7]=7;R.push_back(g);
    if(s!="C7"){int w=(s=="F42"||s=="PGL27")?3:2;for(int i=0;i<7;i++)g[i]=w*i%7;g[7]=7;R.push_back(g);}
    if(s[0]=='P'){for(int i=1;i<7;i++)for(int j=1;j<7;j++)if((i*j)%7==6)g[i]=j;g[0]=7;g[7]=0;R.push_back(g);}
  } else if(s=="AGL19"||s=="AGL23"||s=="AGaL19"||s=="E9"){ // points x+3y, F_9 = F_3[i]
    for(int t:{1,3}){P g(n);for(int x=0;x<3;x++)for(int y=0;y<3;y++)g[x+3*y]=(t==1)?(x+1)%3+3*y:x+3*((y+1)%3);R.push_back(g);}
    auto lin=[&](int a,int b,int c,int d){P g(n);for(int x=0;x<3;x++)for(int y=0;y<3;y++)g[x+3*y]=(a*x+b*y)%3+3*((c*x+d*y)%3);R.push_back(g);};
    if(s=="AGL19"||s=="AGaL19")lin(1,2,1,1); // multiplication by 1+i
    if(s=="AGaL19")lin(1,0,0,2);
    if(s=="AGL23"){lin(1,1,0,1);lin(0,1,1,0);lin(2,0,0,1);}
  } else if(s=="AGaL19f"||s=="PSL29"||s=="PGL29"||s=="M10"||s=="PGaL29"){ // points x+3y of F_9 = F_3[i], and 9 = infinity
    auto mul=[](int a,int b){int x=a%3,y=a/3,u=b%3,w=b/3;return ((x*u+2*y*w)%3)+3*((x*w+y*u)%3);};
    auto frob=[](int a){return a%3+3*((2*(a/3))%3);};
    P g(n);for(int i=0;i<9;i++)g[i]=(i%3+1)%3+3*(i/3);g[9]=9;R.push_back(g);
    int w=4,w2=mul(4,4);
    int k=(s=="PSL29"||s=="M10")?w2:w; for(int i=0;i<9;i++)g[i]=mul(k,i);g[9]=9;R.push_back(g);
    if(s=="AGaL19f"||s=="PGaL29"){for(int i=0;i<9;i++)g[i]=frob(i);g[9]=9;R.push_back(g);}
    if(s=="M10"){for(int i=0;i<9;i++)g[i]=mul(w,frob(i));g[9]=9;R.push_back(g);}
    if(s!="AGaL19f"){for(int i=1;i<9;i++)for(int j=1;j<9;j++)if(mul(i,j)==2)g[i]=j;g[0]=9;g[9]=0;R.push_back(g);}
  } else exit(3);
  return R;
}
vector<char> avail; // per orbit
struct Block{vector<int> d; vector<int> os;};
// add derangement t to (B,H) and close; false on conflict
bool close_(vector<int>&B,M&m,vector<char>&H,vector<int>&Hl,map<int,int>&byorb,int t0){
  vector<int> q{t0};
  auto addg=[&](int g,vector<int>&ng){if(!H[g]){H[g]=1;Hl.push_back(g);ng.push_back(g);}};
  while(!q.empty()){
    int t=q.back();q.pop_back();
    if(find(B.begin(),B.end(),t)!=B.end())continue;
    if(!avail[orb[t]]||(m&mask[t])||(int)B.size()>=n-1)return false;
    vector<int> ng; int o=orb[t];
    for(int s:stab[o])addg(gm[gm[tr[t]][s]][ginv[tr[t]]],ng);
    auto it=byorb.find(o);
    if(it!=byorb.end())addg(gm[tr[t]][ginv[tr[it->second]]],ng); else byorb[o]=t;
    B.push_back(t);m|=mask[t];
    if(!ng.empty()){ // group closure
      for(size_t i=0;i<Hl.size();i++)for(size_t j=0;j<Hl.size();j++){int g=gm[Hl[i]][Hl[j]];if(!H[g]){H[g]=1;Hl.push_back(g);i=0;j=0;}}
    }
    if(Hl.size()>1)for(int h:Hl)for(size_t i=0;i<B.size();i++){int u=act(h,B[i]);if(find(B.begin(),B.end(),u)==B.end()&&find(q.begin(),q.end(),u)==q.end())q.push_back(u);}
    if(q.size()>2000)return false;
  }
  return true;
}
long nodes,nodelimit; bool strict_=false; // strict_: the elements of a block must lie in different orbits
// enumerate blocks through s; cb returns true to stop
bool rec(vector<int>&B,M m,vector<char>&H,vector<int>&Hl,map<int,int>&bo,vector<int>&cand,bool rnd,const function<bool(const vector<int>&)>&cb){
  if((int)B.size()==n-1)return cb(B);
  if(++nodes>nodelimit)return true;
  vector<int> c; vector<int> cnt(n*n,0);
  for(int t:cand)if(!(mask[t]&m)&&avail[orb[t]]&&!(strict_&&bo.count(orb[t]))){c.push_back(t);for(int i=0;i<n;i++)cnt[i*n+D[t][i]]++;}
  int best=-1;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&!(m>>(i*n+j)&1)&&(best<0||cnt[i*n+j]<cnt[best]))best=i*n+j;
  if(best<0||cnt[best]==0)return false;
  vector<int> br;for(int t:c)if(D[t][best/n]==best%n)br.push_back(t);
  if(rnd)shuffle(br.begin(),br.end(),rng);
  for(int t:br){auto B2=B;M m2=m;auto H2=H;auto Hl2=Hl;auto bo2=bo;
    if(close_(B2,m2,H2,Hl2,bo2,t)&&rec(B2,m2,H2,Hl2,bo2,c,rnd,cb))return true;}
  return false;
}
vector<int> orbsOf(const vector<int>&B){set<int>s;for(int t:B)s.insert(orb[t]);return vector<int>(s.begin(),s.end());}
bool through(int s,bool rnd,long lim,const vector<int>&pool,const function<bool(const vector<int>&)>&cb){
  vector<int> B,Hl{gi[G[0]]};vector<char>H(G.size(),0);H[Hl[0]]=1;M m=0;map<int,int>bo;nodes=0;nodelimit=lim;
  if(!close_(B,m,H,Hl,bo,s))return false;
  return rec(B,m,H,Hl,bo,const_cast<vector<int>&>(pool),rnd,cb);
}
int main(int c,char**v){
  n=atoi(v[1]);string gn=v[2];rng.seed(atol(v[3]));int thr=atoi(v[4]);
  P id(n);for(int i=0;i<n;i++)id[i]=i;
  G={id};gi[id]=0;auto ge=gens(gn);for(size_t i=0;i<G.size();i++)for(auto&g:ge){P h=comp(g,G[i]);if(!gi.count(h)){gi[h]=G.size();G.push_back(h);}}
  int g=G.size();gm.assign(g,vector<int>(g));ginv.resize(g);for(int a=0;a<g;a++)for(int b=0;b<g;b++){gm[a][b]=gi[comp(G[a],G[b])];if(gm[a][b]==0)ginv[a]=b;}
  P p=id;do{bool ok=true;for(int i=0;i<n;i++)if(p[i]==i)ok=false;if(ok){idx[p]=D.size();D.push_back(p);M m=0;for(int i=0;i<n;i++)m|=(M)1<<(i*n+p[i]);mask.push_back(m);}}while(next_permutation(p.begin(),p.end()));
  int N=D.size();orb.assign(N,-1);tr.assign(N,0);
  for(int d=0;d<N;d++)if(orb[d]<0){int o=orbs.size();orbs.push_back({});stab.push_back({});for(int a=0;a<g;a++){int u=act(a,d);if(orb[u]<0){orb[u]=o;tr[u]=a;orbs[o].push_back(u);}if(u==d)stab[o].push_back(a);}}
  map<int,int> hs;for(auto&s:stab)hs[s.size()]++;
  printf("n=%d group %s order %d, derangements %d, orbits %zu; stabiliser order: number of orbits:",n,gn.c_str(),g,N,orbs.size());for(auto&x:hs)printf(" %d:%d",x.first,x.second);puts("");fflush(stdout);
  // weights: log of prod_i det(v_i,v_s(i)) for the points x+3y of F_9 (and infinity); the sum over a block is a constant
  vector<int> w(orbs.size(),0);int md=0,C=0;
  if(n==9||n==10){auto mul=[](int a,int b){int x=a%3,y=a/3,u=b%3,v=b/3;return ((x*u+2*y*v)%3)+3*((x*v+y*u)%3);};
    vector<int> lg(9,0);for(int k=0,a=1;k<8;k++,a=mul(a,4))lg[a]=k;
    auto L=[&](int i,int j){if(i==9)return 0;if(j==9)return lg[2];return lg[(i%3-j%3+3)%3+3*((i/3-j/3+3)%3)];};
    auto W=[&](int d){int t=0;for(int i=0;i<n;i++)t+=L(i,D[d][i]);return t%8;};
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j)C+=L(i,j);
    md=8;for(size_t o=0;o<orbs.size();o++){w[o]=W(orbs[o][0]);for(int u:orbs[o])while((W(u)-w[o])%md)md/=2;}
    C%=md;printf("weights are invariant modulo %d; sum over a block %d\n",md,C);}
  auto residue_ok=[&](int left){if(md<2)return true;int t=0;for(size_t o=0;o<orbs.size();o++)if(avail[o])t+=w[o];return (t-left/(n-1)*C)%md==0;};
  vector<int> all(N);for(int i=0;i<N;i++)all[i]=i;
  for(int att=1;att<=1000;att++){
    avail.assign(orbs.size(),1);vector<vector<int>> sol;int left=orbs.size();
    auto take=[&](const vector<int>&B){sol.push_back(B);for(int o:orbsOf(B)){avail[o]=0;left--;}};
    vector<int> sh;for(size_t o=0;o<orbs.size();o++)if(stab[o].size()>1)sh.push_back(o);
    shuffle(sh.begin(),sh.end(),rng);stable_sort(sh.begin(),sh.end(),[&](int a,int b){return stab[a].size()>stab[b].size();});
    bool fail=false;
    // cover the orbits with non-trivial stabiliser; on failure, or if the weight condition fails, remove some blocks and repair
    auto drop=[&](int k){while(k--&&!sol.empty()){swap(sol[rng()%sol.size()],sol.back());for(int o:orbsOf(sol.back())){avail[o]=1;left++;}sol.pop_back();}};
    for(int it=0;;it++){
      if(it==4000){fail=true;break;}
      int o=-1;for(int x:sh)if(avail[x]){o=x;break;}
      if(o<0){int t=0;for(size_t x=0;x<orbs.size();x++)if(avail[x])t+=w[x];
        if(md<2||C||t%md==0)break;
        fprintf(stderr,"(weight %d) ",t%md);drop(6);continue;}
      vector<int> r;for(int k=0;k<4&&r.empty();k++)through(orbs[o][0],true,1500,all,[&](const vector<int>&B){r=B;return true;});
      if(r.empty())drop(1+rng()%6);else take(r);}
    if(fail){printf("attempt %d: short orbits not covered\n",att);fflush(stdout);continue;}
    int rem=left%(n-1);
    if(rem){vector<int> f;for(size_t o=0;o<orbs.size();o++)if(avail[o]&&(int)orbs[o].size()==g)f.push_back(o);shuffle(f.begin(),f.end(),rng);
      for(int o:f){if(!rem)break; // blocks inside one orbit
        vector<char> sv=avail;fill(avail.begin(),avail.end(),0);avail[o]=1;vector<int> r;through(orbs[o][0],true,2000,orbs[o],[&](const vector<int>&B){r=B;return true;});avail=sv;
        if(!r.empty()){take(r);rem--;}}
      if(rem){printf("attempt %d: residue %d left\n",att,rem);continue;}}
    if(!residue_ok(left)){printf("attempt %d: %d orbits left, weight condition fails\n",att,left);fflush(stdout);continue;}
    printf("attempt %d: short orbits done, %d orbits left%s\n",att,left,md>1?", weight condition holds":"");fflush(stdout);
    while(left>thr&&!fail){vector<int> f;for(size_t o=0;o<orbs.size();o++)if(avail[o])f.push_back(o);int o=f[rng()%f.size()];vector<int> pool;for(int x:f)for(int t:orbs[x])pool.push_back(t);
      vector<int> r;for(int k=0;k<5&&r.empty();k++)through(orbs[o][0],true,20000,pool,[&](const vector<int>&B){if(orbsOf(B).size()!=(size_t)n-1)return false;r=B;return true;});
      if(r.empty())fail=true;else take(r);if(left%90==0||left<60){fprintf(stderr,"%d ",left);fflush(stderr);}}fprintf(stderr,"\n");
    if(fail){printf("  stopped at %d\n",left);continue;}
    vector<int> f;for(size_t o=0;o<orbs.size();o++)if(avail[o])f.push_back(o);vector<int> pool;for(int x:f)for(int t:orbs[x])pool.push_back(t);
    map<vector<int>,vector<int>> bl;
    strict_=n>=10; // for n=8,9 also blocks with several elements in one orbit are listed
    for(int o:f){through(orbs[o][0],false,2000000000L,pool,[&](const vector<int>&B){bl.emplace(orbsOf(B),B);return bl.size()>3000000;});
      fprintf(stderr,"[%ld nodes, %zu sets] ",nodes,bl.size());if(strict_)avail[o]=0;} // all blocks through o are listed
    if(strict_)for(int o:f)avail[o]=1;
    strict_=false;
    map<int,vector<pair<vector<int>,vector<int>>>> by;for(auto&b:bl)for(int o:b.first)by[o].push_back(b);
    long cn=0;function<bool()> ex=[&]()->bool{if(!left)return true;if(++cn>20000000)return false;int bo=-1;size_t bc=0;
      for(int o:f)if(avail[o]){size_t k=0;for(auto&b:by[o]){bool ok=true;for(int x:b.first)if(!avail[x]){ok=false;break;}k+=ok;}if(bo<0||k<bc){bo=o;bc=k;}if(!bc)return false;}
      for(auto&b:by[bo]){bool ok=true;for(int x:b.first)if(!avail[x]){ok=false;break;}if(!ok)continue;
        for(int x:b.first)avail[x]=0;left-=b.first.size();sol.push_back(b.second);if(ex())return true;sol.pop_back();left+=b.first.size();for(int x:b.first)avail[x]=1;}
      return false;};
    bool ok=ex();printf("  final %zu orbits, %zu orbit sets of blocks, exact cover: %s\n",f.size(),bl.size(),ok?"FOUND":"none");fflush(stdout);
    if(ok){FILE*F=fopen(v[5],"w");size_t tot=0;for(auto&B:sol)tot+=orbsOf(B).size();
      fprintf(F,"# n=%d; base blocks (n-1 permutations each, as images of 0..n-1); the partition consists of all conjugates by the group %s\n",n,gn.c_str());
      for(auto&B:sol){for(size_t i=0;i<B.size();i++){if(i)fputc(' ',F);for(int x:D[B[i]])fputc('0'+x,F);}fputc('\n',F);}fclose(F);printf("base blocks %zu, orbits %zu\n",sol.size(),tot);return 0;}
  }
}
