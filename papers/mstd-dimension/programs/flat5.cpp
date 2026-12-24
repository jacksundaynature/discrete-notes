// Exhaustive search of MSTD configurations A = P u E, P = -P (|P|=p maximal over all centres), |E|=a, affine dimension >= target.
// Linear algebra mod q=131071 (faithful: every minor that occurs is < 4^8 < q in absolute value).
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <set>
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
int main(int c,char**v){ p=atoi(v[1]);a=atoi(v[2]);target=atoi(v[3]);if(c>5){part=atoi(v[4]);parts=atoi(v[5]);} n=p+a;
  inv_[1]=1;for(int i=2;i<Q;i++)inv_[i]=(int)((ll)(Q-Q/i)*inv_[Q%i]%Q);
  int m=p/2;D0=m+a;St s;memset(&s,0,sizeof s);s.D=D0; if(D0>9){puts("D0 too large");return 1;}
  for(int i=0;i<m;i++){s.v[2*i][i]=1;s.v[2*i+1][i]=Q-1;} for(int j=0;j<a;j++)s.v[p+j][m+j]=1; // if p odd, element p-1 is 0
  for(int j=p;j<n;j++)for(int i=0;i<n;i++)if(i!=j)items.push_back({i,j});
  An A;analyse(s,A);if(!A.ok){puts("root bad");return 1;} vector<int> mark;
  if(c>6){ frDepthG=atoi(v[6]); int P0=part,N0=parts; part=0;parts=1; buildGroup(); itemIdx.assign(n*n,-1); for(size_t i=0;i<items.size();i++)itemIdx[items[i].first*n+items[i].second]=(int)i;
    rec(s,A,mark,0,0); frDepthG=0; printf("FRONTIER depth=%s group=%zu states=%zu dup=%lld nodes=%lld\n",v[6],grp.size(),frontier.size(),dup,nodes); fflush(stdout); part=P0;parts=N0; if(parts==0)return 0;
    for(size_t i=0;i<frontier.size();i++)if((int)(i%parts)==part){An B;analyse(frontier[i].s,B);if(!B.ok)continue; rec(frontier[i].s,B,frontier[i].mark,0,7);} }
  else rec(s,A,mark,0,0);
  printf("DONE p=%d a=%d target=%d part=%d/%d nodes=%lld last=%lld leaves=%lld found=%lld distinct=%zu\n",p,a,target,part,parts,nodes,hist,leaves,found,outs.size()); }
