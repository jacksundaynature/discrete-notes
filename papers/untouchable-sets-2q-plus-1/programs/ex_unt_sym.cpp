// Exhaustive search over sets X of exactly k points off the conic xz=y^2 in PG(2,q), q prime, that are unions of orbits of <g>, g=(A B;C D) in PGL(2,q) acting on the conic, such that conic+X has no tangent line. usage: ex_unt_sym q k A B C D
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
using namespace std;int q,k,N;int ad(int a,int b){return q==9?(a%3+b%3)%3+3*((a/3+b/3)%3):(a+b)%q;}
int mu(int a,int b){if(q==9){int x=a%3,y=a/3,u=b%3,v=b/3;return(x*u+2*y*v)%3+3*((x*v+y*u)%3);}return a*b%q;}
vector<array<int,3>>P;vector<vector<int>>L;vector<int>m;vector<char>out;vector<int>X;long nodes=0;int mx;long found=0;
vector<vector<int>>O;vector<int>oid;
bool rec(int bad){nodes++;int rem=k-(int)X.size();if(!bad&&!rem){found++;return true;}if(!rem||bad>(long)rem*mx)return false;
 vector<int>c;if(bad){int b=1e9;for(int l=0;l<N;l++)if(m[l]==1){vector<int>d;for(int i:L[l])if(oid[i]>=0&&!out[oid[i]]&&(int)O[oid[i]].size()<=rem){bool dup=false;for(int e:d)dup|=e==oid[i];if(!dup)d.push_back(oid[i]);}if((int)d.size()<b){b=d.size();c=d;if(!b)return false;}}}
 else for(int i=0;i<(int)O.size();i++)if(!out[i]&&(int)O[i].size()<=rem)c.push_back(i);
 bool r=false;for(int o:c){out[o]=1;int nb=bad;for(int i:O[o]){X.push_back(i);for(int l:L[i]){nb-=m[l]==1;m[l]++;nb+=m[l]==1;}}r=rec(nb);if(r)return true;for(int i:O[o]){X.pop_back();for(int l:L[i])m[l]--;}}
 for(int o:c)out[o]=0;return false;}
int main(int a,char**v){q=atoi(v[1]);k=atoi(v[2]);long A=atoi(v[3]),B=atoi(v[4]),C=atoi(v[5]),D=atoi(v[6]);P.push_back({0,0,1});for(int i=0;i<q;i++)P.push_back({0,1,i});for(int i=0;i<q;i++)for(int j=0;j<q;j++)P.push_back({1,i,j});N=P.size();L.resize(N);
 for(int i=0;i<N;i++)for(int j=0;j<N;j++)if((P[i][0]*P[j][0]+P[i][1]*P[j][1]+P[i][2]*P[j][2])%q==0)L[i].push_back(j);
 m.assign(N,0);oid.assign(N,-1);vector<char>con(N,0);for(int i=0;i<N;i++)if(P[i][0]*P[i][2]%q==P[i][1]*P[i][1]%q){con[i]=1;for(int l:L[i])m[l]++;}
 auto idx=[&](int x,int y,int z){for(int s=1;s<q;s++){array<int,3>w={x*s%q,y*s%q,z*s%q};if(w[0]==1)return 1+q+w[1]*q+w[2];if(!w[0]&&w[1]==1)return 1+w[2];if(!w[0]&&!w[1])return 0;}return -1;};
 auto g=[&](int i){long x=P[i][0],y=P[i][1],z=P[i][2];return idx((A*A*x+2*A*B*y+B*B*z)%q,(A*C*x+(A*D+B*C)*y+B*D*z)%q,(C*C*x+2*C*D*y+D*D*z)%q);};
 size_t ord=1;mx=0;for(int i=0;i<N;i++)if(!con[i]){int t=0;for(int l:L[i])t+=m[l]<2;if(t>mx)mx=t;if(oid[i]<0){vector<int>o;int j=i;do{oid[j]=O.size();o.push_back(j);j=g(j);}while(j!=i);ord=max(ord,o.size());O.push_back(o);}}
 out.assign(O.size(),0);int bad=0;for(int x:m)bad+=x==1;bool r=rec(bad);
 printf("q=%d |X|=%d order=%zu orbits=%zu %s nodes=%ld :",q,k,ord,O.size(),r?"FOUND":"NONE",nodes);if(r)for(int i:X)printf(" %d,%d,%d",P[i][0],P[i][1],P[i][2]);puts("");}
