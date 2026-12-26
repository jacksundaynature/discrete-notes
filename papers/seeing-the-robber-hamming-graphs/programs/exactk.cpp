// As exact.cpp, for k cops: exactk n k cap. State cap and time are reported; EXHAUSTED = robber wins.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <ctime>
#include <array>
#include <vector>
#include <map>
#include <set>
#include <bitset>
#include <algorithm>
#include <queue>
using std::vector; typedef std::bitset<1000> Bits;
int n,k; typedef vector<std::array<int,3>> Cops;
struct State{Cops c;Bits d;};
struct Wit{int pi;int perm[3][10];};
static void seenmask(const Cops&c,int*m){m[0]=m[1]=m[2]=0;for(auto&p:c)for(int i=0;i<3;i++)m[i]|=1<<p[i];}
static Bits unseen(const Cops&c){int m[3];seenmask(c,m);Bits r;for(int x=0;x<n;x++)if(!(m[0]>>x&1))for(int y=0;y<n;y++)if(!(m[1]>>y&1))for(int z=0;z<n;z++)if(!(m[2]>>z&1))r[(x*n+y)*n+z]=1;return r;}
static bool less(const Bits&a,const Bits&b){Bits x=a^b;if(x.none())return false;for(int i=n*n*n-1;i>=0;i--)if(x[i])return b[i];return false;}
static State normal(const State&s,Wit*wit=nullptr){
  static const int P[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
  vector<int> ord(k);for(int i=0;i<k;i++)ord[i]=i;
  vector<int> bestkey; vector<std::pair<vector<int>,int>> cand; // (cop order, coordinate perm) with minimal pattern
  do{for(int pi=0;pi<6;pi++){vector<int>key;for(int i=0;i<3;i++){vector<int>seen;for(int j=0;j<k;j++){int v=s.c[ord[j]][P[pi][i]];int t=std::find(seen.begin(),seen.end(),v)-seen.begin();if(t==(int)seen.size())seen.push_back(v);key.push_back(t);}}
      if(cand.empty()||key<bestkey){bestkey=key;cand.clear();} if(key==bestkey)cand.push_back({ord,pi});}
  }while(std::next_permutation(ord.begin(),ord.end()));
  State best;bool have=false;std::set<vector<int>> done;
  for(auto&cd:cand){
    int pi=cd.second; static int T[10][10][10];
    for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++){int q[3];q[P[pi][0]]=x;q[P[pi][1]]=y;q[P[pi][2]]=z;T[x][y][z]=s.d[(q[0]*n+q[1])*n+q[2]];}
    int perm[3][10],fixed[3];
    for(int i=0;i<3;i++){int m=0;unsigned used=0;for(int j=0;j<k;j++){int v=s.c[cd.first[j]][P[pi][i]];if(!(used>>v&1)){used|=1<<v;perm[i][m++]=v;}}fixed[i]=m;for(int v=0;v<n;v++)if(!(used>>v&1))perm[i][m++]=v;}
    vector<int>sigkey;for(int i=0;i<3;i++)for(int m=0;m<fixed[i];m++)sigkey.push_back(perm[i][m]);sigkey.push_back(pi);
    if(!done.insert(sigkey).second)continue;
    for(int it=0;it<3;it++)for(int i=0;i<3;i++){std::pair<uint64_t,int>sig[10];int j=(i+1)%3,l=(i+2)%3;
      for(int m=fixed[i];m<n;m++){int v=perm[i][m];uint64_t w=0,h=0;for(int a=0;a<n;a++){uint64_t line=0;for(int b=0;b<n;b++){int q[3];q[i]=v;q[j]=perm[j][a];q[l]=perm[l][b];int bit=T[q[0]][q[1]][q[2]];line=line*2+bit;w+=bit;}h=h*1031+line;}
        sig[m]={(w<<52)^(h&((1ULL<<52)-1)),v};}
      std::sort(sig+fixed[i],sig+n);for(int m=fixed[i];m<n;m++)perm[i][m]=sig[m].second;}
    State r;for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)if(T[perm[0][x]][perm[1][y]][perm[2][z]])r.d[(x*n+y)*n+z]=1;
    if(!have||less(r.d,best.d)){best.d=r.d;have=true;if(wit){wit->pi=pi;for(int i=0;i<3;i++)for(int m=0;m<n;m++)wit->perm[i][m]=perm[i][m];}}
  }
  best.c.assign(k,{0,0,0});for(int i=0;i<3;i++)for(int j=0;j<k;j++)best.c[j][i]=bestkey[i*k+j];
  return best;
}
int main(int argc,char**argv){
  n=atoi(argv[1]);k=atoi(argv[2]);long cap=atol(argv[3]);int limit=argc>4?atoi(argv[4]):500;time_t t0=time(0);
  vector<State>store;std::map<Cops,vector<int>>anti;std::priority_queue<std::pair<int,long>>pq;int smallest=1<<30;std::set<std::pair<Cops,size_t>>raw;
  auto push=[&](const State&s0)->bool{
    int sz=s0.d.count();if(!sz)return true;
    Cops sc=s0.c;std::sort(sc.begin(),sc.end());
    if(!raw.insert({sc,std::hash<Bits>()(s0.d)}).second)return false;
    State s=normal(s0);if(sz<smallest)smallest=sz;
    auto&v=anti[s.c];for(int id:v)if((store[id].d&~s.d).none())return false;
    v.push_back(store.size());store.push_back(s);pq.push({-sz,(long)store.size()-1});return false;};
  // initial placements: every multiset of k vertices, up to symbol patterns
  {vector<Cops>init{Cops()};for(int j=0;j<k;j++){vector<Cops>nx;for(auto&c:init)for(int a=0;a<=j;a++)for(int b=0;b<=j;b++)for(int d=0;d<=j;d++){Cops e=c;e.push_back({a,b,d});nx.push_back(e);}init=nx;}
   for(auto&c:init){State s;s.c=c;s.d=unseen(c);if(push(s)){puts("COPS WIN at once");return 0;}}}
  long done=0;
  while(!pq.empty()){
    State s=store[pq.top().second];pq.pop();done++;
    Bits e;{int lx[10][10]={{0}},ly[10][10]={{0}},lz[10][10]={{0}};
      for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)if(s.d[(x*n+y)*n+z])lx[y][z]=ly[x][z]=lz[x][y]=1;
      for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)if(lx[y][z]||ly[x][z]||lz[x][y])e[(x*n+y)*n+z]=1;
      e&=unseen(s.c);}
    // successor positions as multisets; symbols not used by any cop are interchangeable only up to D, so all are tried
    vector<vector<std::array<int,3>>>mv(k);for(int j=0;j<k;j++){mv[j].push_back(s.c[j]);for(int i=0;i<3;i++)for(int v=0;v<n;v++)if(v!=s.c[j][i]){auto p=s.c[j];p[i]=v;mv[j].push_back(p);}}
    std::set<Cops>next;vector<int>ix(k,0);
    while(true){Cops c(k);for(int j=0;j<k;j++)c[j]=mv[j][ix[j]];std::sort(c.begin(),c.end());next.insert(c);int j=0;while(j<k&&++ix[j]==(int)mv[j].size())ix[j++]=0;if(j==k)break;}
    // successors: keep one set per distinct D, drop those containing another with the same cops pattern later
    for(auto&c:next){State t;t.c=c;t.d=e&unseen(c);if(push(t)){puts("COPS WIN");return 0;}}
    if(done%20==0&&argc<=5){printf("expanded %ld stored %zu queue %zu smallest %d time %lds\n",done,store.size(),pq.size(),smallest,(long)(time(0)-t0));fflush(stdout);}
    if((long)store.size()>cap||time(0)-t0>limit){printf("LIMIT: expanded %ld stored %zu smallest %d (no decision)\n",done,store.size(),smallest);return 0;}
  }
  if(argc>5){ // write the certificate to stdout, for cert_check
    printf("CERT %d %d %zu\n",n,k,store.size());
    for(auto&s:store){for(auto&p:s.c)printf("%d %d %d ",p[0],p[1],p[2]);printf("%s\n",s.d.to_string().c_str());}
    auto emit=[&](const State&t){Wit w;State u=normal(t,&w);int id=-1;for(int i:anti[u.c])if((store[i].d&~u.d).none()){id=i;break;}
      if(id<0){puts("MISSING");exit(1);}
      for(auto&p:t.c)printf("%d %d %d ",p[0],p[1],p[2]);printf("%d %d",id,w.pi);for(int i=0;i<3;i++)for(int m=0;m<n;m++)printf(" %d",w.perm[i][m]);printf("\n");};
    {vector<Cops>init{Cops()};for(int j=0;j<k;j++){vector<Cops>nx;for(auto&c:init){int mx[3]={-1,-1,-1};for(auto&p:c)for(int i=0;i<3;i++)mx[i]=std::max(mx[i],p[i]);
        for(int a=0;a<=mx[0]+1;a++)for(int b=0;b<=mx[1]+1;b++)for(int d=0;d<=mx[2]+1;d++){Cops e=c;e.push_back({a,b,d});nx.push_back(e);}}init=nx;}
      for(auto&c:init){State t;t.c=c;t.d=unseen(c);emit(t);}}
    for(auto&s:store){
      Bits e;for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)if(s.d[(x*n+y)*n+z])for(int v=0;v<n;v++){e[(v*n+y)*n+z]=1;e[(x*n+v)*n+z]=1;e[(x*n+y)*n+v]=1;}
      e&=unseen(s.c);
      vector<vector<std::array<int,3>>>mv(k);for(int j=0;j<k;j++){mv[j].push_back(s.c[j]);for(int i=0;i<3;i++)for(int v=0;v<n;v++)if(v!=s.c[j][i]){auto p=s.c[j];p[i]=v;mv[j].push_back(p);}}
      std::set<Cops>next;vector<int>ix(k,0);
      while(true){Cops c(k);for(int j=0;j<k;j++)c[j]=mv[j][ix[j]];std::sort(c.begin(),c.end());next.insert(c);int j=0;while(j<k&&++ix[j]==(int)mv[j].size())ix[j++]=0;if(j==k)break;}
      for(auto&c:next){State t;t.c=c;t.d=e&unseen(c);emit(t);}
    }
    return 0;
  }
  printf("EXHAUSTED n=%d k=%d: robber wins; states %zu, smallest unseen set %d, time %lds\n",n,k,store.size(),smallest,(long)(time(0)-t0));
}
