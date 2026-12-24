// Exhaustive search of MSTD configurations A = P u E, P = -P (|P|=p maximal over all centres), |E|=a, affine dimension >= target.
// flat7 (= flat6 with any number nc>=2 of further centres): as flat5, but the search starts from flats on which nc further centres with r>=6 are imposed (three disjoint pairs each).
// Linear algebra mod q=16381: nondegenerate relation rows have norm <= sqrt(10), so minors of order <=8 are <=10^4 < q.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <set>
#include <map>
#include <string>
#include <cstdint>
using namespace std; typedef unsigned __int128 u128; typedef long long ll;
const int Q=16381; static int inv_[Q];
int p,a,n,D0,target; ll nodes=0,leaves=0,hist=0,found=0; int budgetMax; bool nopmax=false; int part=0,parts=1; int depthSplit=0;
struct St{ int D; int v[20][9]; };
static inline u128 packv(const int*x,int D){u128 r=0;for(int i=0;i<D;i++)r=(r<<14)|(unsigned)x[i];return r;}
static inline u128 sumv(const St&s,int i,int j){int x[10];for(int c=0;c<s.D;c++){x[c]=s.v[i][c]+s.v[j][c];if(x[c]>=Q)x[c]-=Q;}return packv(x,s.D);}
static inline u128 difv(const St&s,int i,int j){int x[10];for(int c=0;c<s.D;c++){x[c]=s.v[i][c]-s.v[j][c];if(x[c]<0)x[c]+=Q;}return packv(x,s.D);}
struct An{ vector<u128> T; vector<u128> U; int newE; bool ok; };
vector<pair<int,int>> items;
static bool inS(const vector<u128>&T,u128 x){return binary_search(T.begin(),T.end(),x);}
void analyse(const St&s,An&r){ // distinctness, maximality of p, T, U, newE
  r.ok=false; u128 e[20]; for(int i=0;i<n;i++)e[i]=packv(s.v[i],s.D);
  for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(e[i]==e[j])return;
  static thread_local vector<u128> all; all.clear();
  r.T.clear();
  for(int i=0;i<n;i++)for(int j=i;j<n;j++){u128 x=sumv(s,i,j);all.push_back(x);if(i!=j)all.push_back(x);if(i<p)r.T.push_back(x);}
  sort(all.begin(),all.end());
  if(!nopmax){int c=1;for(size_t i=1;i<all.size();i++){if(all[i]==all[i-1]){if(++c>p)return;}else c=1;}}
  sort(r.T.begin(),r.T.end());r.T.erase(unique(r.T.begin(),r.T.end()),r.T.end());
  static thread_local vector<u128> w; w.clear();
  for(int i=p;i<n;i++)for(int j=i;j<n;j++){u128 x=sumv(s,i,j);if(!inS(r.T,x))w.push_back(x);}
  sort(w.begin(),w.end());r.newE=unique(w.begin(),w.end())-w.begin();
  r.U.clear();for(auto&it:items){u128 x=difv(s,it.first,it.second);if(!inS(r.T,x))r.U.push_back(x);}
  sort(r.U.begin(),r.U.end());r.U.erase(unique(r.U.begin(),r.U.end()),r.U.end());
  r.ok=true; }
bool relate(const St&s,const int*w,St&t){ // impose w=0
  int j=-1;for(int c=s.D-1;c>=0;c--)if(w[c]){j=c;break;} if(j<0)return false; ll iv=inv_[w[j]];
  t.D=s.D-1;for(int i=0;i<n;i++){ll f=s.v[i][j]*iv%Q;int k=0;for(int c=0;c<s.D;c++)if(c!=j){ll z=(s.v[i][c]-f*w[c])%Q;if(z<0)z+=Q;t.v[i][k++]=(int)z;}}
  return true;}
set<string> outs;
void report(const St&s){ found++; string o="FOUND D="+to_string(s.D)+" p="+to_string(p)+" :"; for(int i=0;i<n;i++){o+=" (";for(int c=0;c<s.D;c++){o+=to_string(s.v[i][c]);if(c+1<s.D)o+=",";}o+=")";} if(outs.insert(o).second){puts(o.c_str());fflush(stdout);} }
static void unpack(u128 x,int D,int*o){for(int i=D-1;i>=0;i--){o[i]=(int)(x&16383);x>>=14;}}
void last(const St&s,const An&A){ // exactly one more relation allowed
  hist++; int need=(int)A.U.size()-(A.newE-1); // need>=1
  static thread_local vector<u128> dirs,loc; dirs.clear(); int D=s.D;
  for(size_t i=0;i<A.U.size();i++){ int x[10],y[10],d[10]; unpack(A.U[i],D,x); loc.clear();
    auto add=[&](u128 t){unpack(t,D,y);for(int c=0;c<D;c++){d[c]=x[c]-y[c];if(d[c]<0)d[c]+=Q;} int j=0;while(j<D&&!d[j])j++; if(j==D)return; ll iv=inv_[d[j]];for(int c=j;c<D;c++)d[c]=d[c]*iv%Q; loc.push_back(packv(d,D));};
    for(auto t:A.T)add(t); for(size_t j=0;j<A.U.size();j++)if(j!=i)add(A.U[j]);
    sort(loc.begin(),loc.end());loc.erase(unique(loc.begin(),loc.end()),loc.end()); dirs.insert(dirs.end(),loc.begin(),loc.end()); }
  sort(dirs.begin(),dirs.end());
  for(size_t i=0;i<dirs.size();){size_t j=i;while(j<dirs.size()&&dirs[j]==dirs[i])j++; if((int)(j-i)>=need){int w[10];unpack(dirs[i],D,w);St t;if(relate(s,w,t)){leaves++;An B;analyse(t,B);if(B.ok&&(int)B.U.size()<B.newE)report(t);}} i=j;} }
int frDepthG=0; bool captureF(const St&s,const vector<int>&mark,int depth);
void rec(const St&s,const An&A,vector<int>&mark,size_t pos,int depth){
  if(frDepthG&&depth>0&&captureF(s,mark,depth))return;
  nodes++;
  if((int)A.U.size()<A.newE){report(s);}
  if(s.D==target)return;
  // marked exceptions must stay uncovered and pairwise distinct
  { u128 m[32];int c=0;for(int i:mark){u128 x=difv(s,items[i].first,items[i].second);if(inS(A.T,x))return;for(int j=0;j<c;j++)if(m[j]==x)return;m[c++]=x;} if(c>=A.newE)return; }
  if(s.D==target+1){ if((int)A.U.size()>=A.newE) last(s,A); return; }
  // next item that is uncovered and not equal to a marked one
  size_t base=mark.size();
  for(;pos<items.size();pos++){
    u128 x=difv(s,items[pos].first,items[pos].second); if(inS(A.T,x))continue;
    bool eq=false;for(int i:mark)if(difv(s,items[i].first,items[i].second)==x)eq=true; if(eq)continue;
    int X[10],y[10],w[10];unpack(x,s.D,X);
    vector<u128> tg(A.T); for(int i:mark)tg.push_back(difv(s,items[i].first,items[i].second));
    for(auto t:tg){ unpack(t,s.D,y);for(int c=0;c<s.D;c++){w[c]=X[c]-y[c];if(w[c]<0)w[c]+=Q;}
      if(depth==0){ if((depthSplit++)%parts!=part)continue; }
      St z;if(!relate(s,w,z))continue;An B;analyse(z,B);if(!B.ok)continue; rec(z,B,mark,pos+1,depth+1);
    }
    mark.push_back((int)pos); if((int)mark.size()>=A.newE)break;
  }
  // all items processed or budget exhausted: the generic point of this flat dominates every specialisation on this branch (handled by the MSTD test above)
  mark.resize(base);
}
vector<vector<int>> grp; // signed column permutations: grp[g][i]=image index of element i
void buildGroup(){ int m=p/2; vector<int> pm(m),pe(a); for(int i=0;i<m;i++)pm[i]=i;
  do{ for(int sg=0;sg<(1<<m);sg++){ for(int j=0;j<a;j++)pe[j]=j; do{ vector<int> g(n); for(int i=0;i<m;i++){int s=(sg>>i)&1;g[2*i]=2*pm[i]+s;g[2*i+1]=2*pm[i]+1-s;} if(p&1)g[p-1]=p-1; for(int j=0;j<a;j++)g[p+j]=p+pe[j]; grp.push_back(g);}while(next_permutation(pe.begin(),pe.end())); } }while(next_permutation(pm.begin(),pm.end())); }
vector<int> itemIdx; // n*n -> item
string canon(const St&s,const vector<int>&mark){ int m=p/2; vector<int> bestM; vector<int> cand; 
  for(size_t gi=0;gi<grp.size();gi++){auto&g=grp[gi]; vector<int> M; for(int i:mark)M.push_back(itemIdx[g[items[i].first]*n+g[items[i].second]]); sort(M.begin(),M.end()); if(cand.empty()||M<bestM){bestM=M;cand.assign(1,(int)gi);}else if(M==bestM)cand.push_back((int)gi);}
  vector<int> best; int C=m+a; 
  for(int gi:cand){auto&g=grp[gi]; int A[10][10]; // column of generator k in image = vector of preimage element
    // image configuration v'[g[i]]=v[i]; generators are elements 2k (k<m) and p+j
    for(int i=0;i<n;i++){int e=g[i];int col=-1; if(e<2*m){if(e%2==0)col=e/2;}else if(e>=p)col=m+e-p; if(col>=0)for(int r=0;r<s.D;r++)A[r][col]=s.v[i][r];}
    int r=0; for(int cc=0;cc<C&&r<s.D;cc++){int pr=r;while(pr<s.D&&!A[pr][cc])pr++;if(pr==s.D)continue; if(pr!=r)for(int k=0;k<C;k++)swap(A[pr][k],A[r][k]); ll iv=inv_[A[r][cc]];for(int k=0;k<C;k++)A[r][k]=A[r][k]*iv%Q; for(int q=0;q<s.D;q++)if(q!=r&&A[q][cc]){ll f=A[q][cc];for(int k=0;k<C;k++){ll z=(A[q][k]-f*A[r][k])%Q;if(z<0)z+=Q;A[q][k]=(int)z;}} r++;}
    vector<int> f;for(int q=0;q<s.D;q++)for(int k=0;k<C;k++)f.push_back(A[q][k]); if(best.empty()||f<best)best=f; }
  string o; for(int x:bestM){o+=(char)x;} o+='|'; o.append((char*)best.data(),best.size()*sizeof(int)); return o; }
struct Fr{St s;vector<int> mark;}; vector<Fr> frontier; set<string> seen; int frDepth=0; ll dup=0;
bool captureF(const St&s,const vector<int>&mark,int depth){ // depth>=1 while building frontier: drop repeated orbits; store at frDepthG
  string k=canon(s,mark); if(!seen.insert(k).second){dup++;return true;} if(depth==frDepthG){frontier.push_back({s,mark});return true;} return false; }

struct Big{int D;int v[20][12];};
typedef vector<int> M3; // six indices: pairs (x0,x1)(x2,x3)(x4,x5), each pair sorted, pairs sorted
M3 norm3(M3 m){for(int k=0;k<6;k+=2)if(m[k]>m[k+1])swap(m[k],m[k+1]); vector<pair<int,int>>q={{m[0],m[1]},{m[2],m[3]},{m[4],m[5]}};sort(q.begin(),q.end());return {q[0].first,q[0].second,q[1].first,q[1].second,q[2].first,q[2].second};}
M3 img(const M3&m,const vector<int>&g){M3 r(6);for(int k=0;k<6;k++)r[k]=g[m[k]];return norm3(r);}
template<class A1> bool imposeRow(A1&s,const int*w0,bool&bad){ // w0=0 ; no-op if already zero
  int w[12];int j=-1;for(int c=0;c<s.D;c++){w[c]=((w0[c]%Q)+Q)%Q;if(w[c])j=c;} if(j<0)return false; ll iv=inv_[w[j]];
  for(int i=0;i<n;i++){ll f=s.v[i][j]*iv%Q;int k=0;int t[12];for(int c=0;c<s.D;c++)if(c!=j){ll z=(s.v[i][c]-f*w[c])%Q;if(z<0)z+=Q;t[k++]=(int)z;}for(int c=0;c<k;c++)s.v[i][c]=t[c];}
  s.D--;return true;}
template<class A1> void impose(A1&s,const M3&m){bool b=false;for(int k=2;k<6;k+=2){int w[12];for(int c=0;c<s.D;c++)w[c]=s.v[m[0]][c]+s.v[m[1]][c]-s.v[m[k]][c]-s.v[m[k+1]][c];imposeRow(s,w,b);}}
template<class A1> bool eqsum(const A1&s,int a1,int b1,int a2,int b2){for(int c=0;c<s.D;c++)if((s.v[a1][c]+s.v[b1][c]-s.v[a2][c]-s.v[b2][c])%Q)return false;return true;}
template<class A1> bool distinctB(const A1&s){for(int i=0;i<n;i++)for(int j=0;j<i;j++){bool e=true;for(int c=0;c<s.D;c++)if(s.v[i][c]!=s.v[j][c])e=false;if(e)return false;}return true;}
int main(int c,char**v){ // p a target nc part parts
  p=atoi(v[1]);a=atoi(v[2]);target=atoi(v[3]);int nc=atoi(v[4]);int PT=atoi(v[5]),PS=atoi(v[6]);n=p+a;
  inv_[1]=1;for(int i=2;i<Q;i++)inv_[i]=(int)((ll)(Q-Q/i)*inv_[Q%i]%Q);
  int m=p/2;Big s;memset(&s,0,sizeof s);s.D=m+a;if(s.D>12||s.D-target+1>8){puts("size");return 1;}
  for(int i=0;i<m;i++){s.v[2*i][i]=1;s.v[2*i+1][i]=Q-1;}for(int j=0;j<a;j++)s.v[p+j][m+j]=1;
  for(int j=p;j<n;j++)for(int i=0;i<n;i++)if(i!=j)items.push_back({i,j});
  buildGroup();
  vector<pair<int,int>>E;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!(j<2*m&&(i^1)==j))E.push_back({i,j});
  vector<M3> all;for(size_t x=0;x<E.size();x++)for(size_t y=x+1;y<E.size();y++)for(size_t z=y+1;z<E.size();z++){int q[6]={E[x].first,E[x].second,E[y].first,E[y].second,E[z].first,E[z].second};unsigned b=0;bool ok=true;for(int k=0;k<6;k++){if(b>>q[k]&1)ok=false;b|=1u<<q[k];}if(ok)all.push_back(M3(q,q+6));}
  map<M3,int> type;vector<M3> reps;vector<size_t> osz;for(auto&M:all)if(!type.count(M)){int id=reps.size();reps.push_back(M);size_t k=0;for(auto&g:grp){M3 r=img(M,g);if(type.emplace(r,id).second)k++;}osz.push_back(k);}
  size_t tot=0;for(auto k:osz)tot+=k; printf("matchings=%zu orbits=%zu orbit-sum=%zu group=%zu\n",all.size(),reps.size(),tot,grp.size());
  ll starts=0,done=0,degenerate=0,same=0;
  map<M3,int> idx;for(size_t i=0;i<all.size();i++)idx[all[i]]=(int)i; vector<int> ty(all.size());for(size_t i=0;i<all.size();i++)ty[i]=type[all[i]];
  auto go=[&](Big&b){ if(b.D>9){puts("D>9");exit(1);} St z;memset(&z,0,sizeof z);z.D=b.D;for(int i=0;i<n;i++)for(int q=0;q<b.D;q++)z.v[i][q]=b.v[i][q]; An B;analyse(z,B);if(!B.ok){degenerate++;return;} vector<int>mark;rec(z,B,mark,0,1);done++;};
  typedef vector<const vector<int>*> Stab; vector<M3> ch; vector<vector<int>> keys; // keys[l][M]: orbit number under the stabiliser of the first l choices
  // choose further centres one by one; the l-th has the smallest key (w.r.t. the stabiliser of the earlier ones) among all that remain
  auto rc=[&](auto&&self,const Big&b,const Stab&stab,const vector<int>&allowed,int left)->void{
    if(left==0){Big d=b;go(d);return;}
    vector<int> key(all.size(),-1);vector<int> rp;
    for(int i:allowed)if(key[i]<0){int id=(int)rp.size();rp.push_back(i);key[i]=id;if(stab.size()>1)for(auto g:stab)key[idx[img(all[i],*g)]]=id;}
    for(size_t t=0;t<rp.size();t++){const M3&M=all[rp[t]]; if((int)ch.size()==1&&(starts++%PS)!=PT)continue;
      auto isSame=[&](const Big&q){vector<M3> c2=ch;c2.push_back(M);for(size_t x=0;x<c2.size();x++){if(eqsum(q,0,1,c2[x][0],c2[x][1]))return true;for(size_t y=0;y<x;y++)if(eqsum(q,c2[x][0],c2[x][1],c2[y][0],c2[y][1]))return true;}return false;};
      Big d=b;impose(d,M);if(d.D<target)continue;if(!distinctB(d)){degenerate++;continue;} if(isSame(d)){same++;continue;}
      {bool cen=false;for(auto&C:ch){for(int x=0;x<6&&!cen;x+=2)for(int y=0;y<6;y+=2)if(C[x]==M[y]&&C[x+1]==M[y+1])cen=true;}if(cen){same++;continue;}}
      if(d.D==target){go(d);continue;}
      Stab st2;for(auto g:stab)if(img(M,*g)==M)st2.push_back(g);
      vector<int> al2;for(int i:allowed)if(key[i]>=(int)t)al2.push_back(i);
      ch.push_back(M);self(self,d,st2,al2,left-1);ch.pop_back();
      if(ch.empty()){printf("orbit %zu stab=%zu starts=%lld run=%lld nodes=%lld\n",t,st2.size(),starts,done,nodes);fflush(stdout);} } };
  Stab full;for(auto&g:grp)full.push_back(&g); vector<int> al(all.size());for(size_t i=0;i<al.size();i++)al[i]=(int)i;
  if(nc<2){puts("nc>=2 only");return 1;}
  rc(rc,s,full,al,nc);
  printf("DONE p=%d a=%d target=%d nc=%d part=%d/%d starts=%lld run=%lld degenerate=%lld same=%lld nodes=%lld last=%lld leaves=%lld found=%lld distinct=%zu\n",p,a,target,nc,PT,PS,starts,done,degenerate,same,nodes,hist,leaves,found,outs.size()); }
