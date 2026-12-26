// Exhaustive search: is there X of exactly k points off the conic xz=y^2 in PG(2,q), q prime or 9, with conic+X untouchable?  One exterior point is fixed (Lemma 4). usage: ex_unt q k
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
using namespace std;int q,k,N;int ad(int a,int b){return q==9?(a%3+b%3)%3+3*((a/3+b/3)%3):(a+b)%q;}
int mu(int a,int b){if(q==9){int x=a%3,y=a/3,u=b%3,v=b/3;return(x*u+2*y*v)%3+3*((x*v+y*u)%3);}return a*b%q;}
vector<array<int,3>>P;vector<vector<int>>L;vector<int>m;vector<char>out;vector<int>X;long nodes=0;int mx;long found=0;
bool rec(int bad){nodes++;int rem=k-X.size();if(bad==0){ if(rem==0){found++;return true;} /* add any allowed point */ for(int i=0;i<N;i++)if(!out[i]){/*fallthrough*/}}
 if(rem==0)return false; if(bad>(long)rem*mx)return false;
 // choose a bad line with fewest allowed points; if none, branch on every allowed point
 vector<int>c;if(bad){int b=1e9,bl=-1;for(int l=0;l<N;l++)if(m[l]==1){int n=0;for(int i:L[l])n+=!out[i];if(n<b){b=n;bl=l;}}if(!b)return false;for(int i:L[bl])if(!out[i])c.push_back(i);}
 else for(int i=0;i<N;i++)if(!out[i])c.push_back(i);
 bool r=false;for(int i:c){out[i]=1;int nb=bad;for(int l:L[i]){nb-=m[l]==1;m[l]++;nb+=m[l]==1;}X.push_back(i);r=rec(nb);if(r)return true;X.pop_back();for(int l:L[i])m[l]--;}
 for(int i:c)out[i]=0;return false;}
int main(int a,char**v){q=atoi(v[1]);k=atoi(v[2]);P.push_back({0,0,1});for(int i=0;i<q;i++)P.push_back({0,1,i});for(int i=0;i<q;i++)for(int j=0;j<q;j++)P.push_back({1,i,j});N=P.size();L.resize(N);
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(ad(ad(mu(P[i][0],P[j][0]),mu(P[i][1],P[j][1])),mu(P[i][2],P[j][2]))==0)L[i].push_back(j);
 m.assign(N,0);out.assign(N,0);for(int i=0;i<N;i++)if(mu(P[i][0],P[i][2])==mu(P[i][1],P[i][1])){out[i]=1;for(int l:L[i])m[l]++;}
 // points on two tangents: exterior. X must contain one (interior points block no tangent); PGL(2,q) is transitive on them.
 int e=-1;mx=0;for(int i=0;i<N;i++)if(!out[i]){int t=0,s=0;for(int l:L[i]){t+=m[l]==1;s+=m[l]==0;}if(t==2&&e<0)e=i;mx=max(mx,t+s);}
 out[e]=1;X.push_back(e);int bad=0;for(int l:L[e])m[l]++;for(int l=0;l<N;l++)bad+=m[l]==1;bool r=rec(bad);
 printf("q=%d |X|=%d %s nodes=%ld :",q,k,r?"FOUND":"NONE",nodes);if(r)for(int i:X)printf(" %d,%d,%d",P[i][0],P[i][1],P[i][2]);puts("");}
