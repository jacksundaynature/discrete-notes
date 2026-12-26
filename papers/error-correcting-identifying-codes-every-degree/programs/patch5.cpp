// Search program for the patches of data/cert.json.  usage: patch5 R D P patternfile Wc e mcols nodes, with D = R+4 and the
// environment variables RHO4=1 (put rho = sum(need) mod 3 random 4-sets near the window), REPN (nodes per restart), SEED.
// The other options are left over from earlier experiments.  Every result is checked separately by check_cert.py.
// ERR:IC patch search on the actual cycle.  H: prism with m columns, kept rungs at columns 0..e-1
// (no middle vertex), order a_i,b_i,[m(a_ib_i)],m(a_ia_{i+1}),m(b_ib_{i+1}).
// Columns Wc..m-1 carry a P-periodic pattern (read from a file, lines "x y z" with 0<=x<P);
// pattern triples that do not fit inside the periodic region are dropped; then a DFS completes the
// short triples (span < D cyclically, weak forbidden pairs and triples) so that every detector u gets
// need(u)=R (+1 for middle vertices) short triples, except rho = sum(need) mod 3 missing incidences
// at vertices of the window.  usage: patch R D P patternfile Wc e mcols [maxnodes]
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <map>
#include <array>
#include <algorithm>
using namespace std;
int s,R,D,P;long maxn,nodes=0;
vector<int> need,deg;vector<vector<int>> adj;
map<pair<int,int>,int> pairId;vector<char> forb,used;
vector<array<int,3>> tp,tv;vector<vector<int>> byPair;vector<int> sol;
int cd(int x,int y){int z=((x-y)%s+s)%s;return min(z,s-z);}
int pidOf(int x,int y){if(x>y)swap(x,y);auto it=pairId.find({x,y});if(it!=pairId.end())return it->second;int id=pairId.size();pairId[{x,y}]=id;forb.push_back(0);used.push_back(0);return id;}
vector<char> badT;
bool canAdd(int i){if(!badT.empty()&&badT[i])return 0;for(int q:tp[i])if(used[q])return 0;for(int k=0;k<3;k++){int v=tv[i][k];if(deg[v]+1>need[v])return 0;}return 1;}
void add(int i,int sg){for(int q:tp[i])used[q]=sg;for(int v:tv[i])deg[v]+=sg?1:-1;}
vector<vector<int>> partners; int missLeft=0,P0=0; vector<int> missed;
bool rec(){
  if(++nodes>maxn)return 0;
  int bv=-1;long bo=1e18;int bp=-1;
  for(int v=0;v<s;v++){int def=need[v]-deg[v];if(!def)continue;int fr=0,fq=-1;for(int q:partners[v]){if(forb[q]||used[q])continue;fr++;if(fq<0)fq=q;}
    int dd=def;if(missLeft&&v<P0)dd-=min(def,missLeft);int sk=fr-2*dd;if(sk<0)return 0;long o=(long)sk*1000+fr;if(o<bo){bo=o;bv=v;bp=fq;}}
  if(bv<0)return 1;
  if(bo<1000){ // tight vertex: all its free pairs must be covered; pick the free pair (over all tight vertices) with fewest triples
    int bc=1<<30;for(int v=0;v<s;v++){int def=need[v]-deg[v];if(!def)continue;int fr=0;for(int q:partners[v])if(!forb[q]&&!used[q])fr++;int dd=def;if(missLeft&&v<P0)dd-=min(def,missLeft);if(fr-2*dd)continue;
      for(int q:partners[v]){if(forb[q]||used[q])continue;int cnt=0;for(int i:byPair[q])if(canAdd(i))cnt++;if(cnt<bc){bc=cnt;bp=q;bv=v;}}}
    if(bc==0&&!(missLeft&&bv<P0))return 0;}
  for(int i:byPair[bp])if(canAdd(i)){add(i,1);sol.push_back(i);if(rec())return 1;sol.pop_back();add(i,0);if(nodes>maxn)return 0;}
  used[bp]=2;if(rec())return 1;used[bp]=0;if(nodes>maxn)return 0;
  if(missLeft&&bv<P0){missLeft--;need[bv]--;missed.push_back(bv);if(rec())return 1;missed.pop_back();need[bv]++;missLeft++;}return 0;}
int main(int c,char**v){R=atoi(v[1]);D=atoi(v[2]);P=atoi(v[3]);int Wc=atoi(v[5]),e=atoi(v[6]),m=atoi(v[7]);maxn=c>8?atol(v[8]):50000000;
  // build H
  vector<int> A(m),B(m),MAB(m,-1),MA(m),MB(m);int p=0;
  int ksp=getenv("KSP")?atoi(getenv("KSP")):1;vector<char> kept(m,0);for(int i=0;i<e;i++)kept[i*ksp]=1;
  for(int i=0;i<m;i++){A[i]=p++;B[i]=p++;if(!kept[i])MAB[i]=p++;MA[i]=p++;MB[i]=p++;}
  s=p;adj.assign(s,{});auto ed=[&](int x,int y){adj[x].push_back(y);adj[y].push_back(x);};
  for(int i=0;i<m;i++){int j=(i+1)%m;if(kept[i])ed(A[i],B[i]);else{ed(A[i],MAB[i]);ed(B[i],MAB[i]);}ed(A[i],MA[i]);ed(MA[i],A[j]);ed(B[i],MB[i]);ed(MB[i],B[j]);}
  need.assign(s,0);deg.assign(s,0);for(int x=0;x<s;x++)need[x]=R+(adj[x].size()==2);
  partners.assign(s,{});for(int x=0;x<s;x++)for(int y=x+1;y<s;y++)if(cd(x,y)<D){int q=pidOf(x,y);partners[x].push_back(q);partners[y].push_back(q);}
  set<array<int,3>> ft;
  for(int x=0;x<s;x++){vector<int> N=adj[x];N.push_back(x);sort(N.begin(),N.end());
    if(N.size()==3){for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){if(cd(N[a],N[b])>=D){printf("forbidden pair too far\n");return 1;}forb[pidOf(N[a],N[b])]=1;}}
    else for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int cc=b+1;cc<4;cc++)ft.insert({N[a],N[b],N[cc]});}
  // candidate triples: span < D cyclically: x, x+al, x+be (mod s), be<D
  for(int x=0;x<s;x++)for(int al=1;al<D;al++)for(int be=al+1;be<D;be++){int y=(x+al)%s,z=(x+be)%s;array<int,3> T={x,y,z};sort(T.begin(),T.end());
    array<int,3> q={pidOf(x,y),pidOf(y,z),pidOf(x,z)};if(forb[q[0]]||forb[q[1]]||forb[q[2]]||ft.count(T))continue;tp.push_back(q);tv.push_back(T);}
  byPair.assign(pairId.size(),{});for(size_t i=0;i<tp.size();i++)for(int q:tp[i])byPair[q].push_back(i);
  // periodic pattern
  int p0=A[Wc];
  vector<array<int,3>> fixedT;FILE*f=fopen(v[4],"r");int x,y,z;long placed=0;
  while(fscanf(f,"%d %d %d",&x,&y,&z)==3){for(int base=p0;base+x<s;base+=P){int X=base+x,Y=base+y,Z=base+z;if(Z>=s)continue;
      array<int,3> q={pidOf(X,Y),pidOf(Y,Z),pidOf(X,Z)};bool ok=!forb[q[0]]&&!forb[q[1]]&&!forb[q[2]]&&!used[q[0]]&&!used[q[1]]&&!used[q[2]];
      array<int,3> T={X,Y,Z};if(!ok||ft.count(T)){printf("pattern triple bad %d %d %d\n",X,Y,Z);return 1;}
      for(int qq:q)used[qq]=1;deg[X]++;deg[Y]++;deg[Z]++;placed++;fixedT.push_back(T);}}
  fclose(f);
  for(int u=0;u<s;u++)if(deg[u]>need[u]){printf("over %d\n",u);return 1;}
  long sum=0;for(int u=0;u<s;u++)sum+=need[u]-deg[u];long tot=0;for(int u=0;u<s;u++)tot+=need[u];int rho=tot%3;
  vector<int> W;for(int u=0;u<s;u++)if(need[u]>deg[u])W.push_back(u);
  printf("s %d e %d Wc %d placed %ld deficit %ld rho %d deficient vertices %zu\n",s,e,Wc,placed,sum,rho,W.size());fflush(stdout);
  long total=maxn;unsigned long long rs=88172645463325252ULL^(getenv("SEED")?atoll(getenv("SEED"))*0x9E3779B97F4A7C15ULL:0ULL);auto rnd=[&](int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (int)((rs>>11)%n);};
  vector<int> needSave=need,degSave=deg;vector<char> usedSave=used;
  for(int rep=0;rep*2000000L<total;rep++){need=needSave;deg=degSave;used=usedSave;sol.clear();missed.clear();missLeft=rho;P0=getenv("ANYMISS")?s:p0;nodes=0;maxn=getenv("REPN")?atol(getenv("REPN")):2000000;
    for(auto&l:byPair)for(int i=(int)l.size()-1;i>0;i--)swap(l[i],l[rnd(i+1)]);
    vector<vector<int>> Qs;
    if(getenv("RHO4")&&rho){missLeft=0;badT.assign(tp.size(),0);int tries=0;
      while((int)Qs.size()<rho&&tries<100000){tries++;int x=rnd(p0+2*D)-D;x=(x+s)%s;vector<int> Q={x};while(Q.size()<4){int y=(x+1+rnd(D-1))%s;if(find(Q.begin(),Q.end(),y)==Q.end())Q.push_back(y);}
        sort(Q.begin(),Q.end());bool ok=1;for(int u:Q)if(deg[u]>=need[u])ok=0;
        for(int u=0;u<s&&ok;u++){int c=0;for(int w:adj[u])c+=count(Q.begin(),Q.end(),w);c+=count(Q.begin(),Q.end(),u);if(adj[u].size()==2?c==3:c>=3)ok=0;}
        for(auto&T:fixedT){if(!ok)break;int c=0;for(int w:T)c+=count(Q.begin(),Q.end(),w);if(c>=3)ok=0;}
        for(auto&Q2:Qs){int c=0;for(int w:Q2)c+=count(Q.begin(),Q.end(),w);if(c>=3)ok=0;}
        if(!ok)continue;Qs.push_back(Q);for(int u:Q)deg[u]++;}
      if((int)Qs.size()<rho)continue;
      for(size_t i=0;i<tv.size();i++)for(auto&Q:Qs){int c=0;for(int w:tv[i])c+=count(Q.begin(),Q.end(),w);if(c>=3)badT[i]=1;}}
    if(rec()){printf("FOUND rep %d fours",rep);for(auto&Q:Qs)printf(" {%d,%d,%d,%d}",Q[0],Q[1],Q[2],Q[3]);printf(" missing");for(int u:missed)printf(" %d",u);printf(" nodes %ld\n",nodes);
      for(int i:sol)printf("(%d,%d,%d) ",tv[i][0],tv[i][1],tv[i][2]);printf("\n");return 0;}
    if(nodes<=maxn&&!getenv("RHO4")){printf("NONE (complete at rep %d)\n",rep);return 0;}}
  maxn=0;nodes=1;
  printf("%s\n",nodes>maxn?"LIMIT":"NONE");return 0;}
