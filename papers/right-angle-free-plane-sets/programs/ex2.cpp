// exhaustive over GF(q): usage q c degen n ; symmetry: translation, E contains 0
#include "gf.h"
int n,dg;vector<vector<int>>A;vector<int>S;long nodes=0;
bool okp(int x){for(size_t i=0;i<S.size();i++){int s=S[i];int d=dirn[x][s],e=perp[d];if(e==d){if(!dg)continue;}if(A[s][e])return 0;}
 // at x: pairs
 static vector<char>z;z.assign(q+1,0);for(int s:S){int d=dirn[x][s],e=perp[d];if(z[e]&&(d!=e||dg))return 0;z[d]=1;}return 1;}
void add(int x,int s){for(int t:S)if(t!=x){A[t][dirn[t][x]]+=s;A[x][dirn[t][x]]+=s;}}
bool rec(vector<int>C){nodes++;while((int)(S.size()+C.size())>=n){int x=C.back();C.pop_back();add(x,1);S.push_back(x);if((int)S.size()==n)return 1;
  vector<int>D;for(int y:C)if(okp(y))D.push_back(y);if(rec(D))return 1;S.pop_back();add(x,-1);}return 0;}
int main(int ac,char**v){mkfield(atoi(v[1]));int c=atoi(v[2]);dg=atoi(v[3]);n=atoi(v[4]);mkdir_(c);int N=q*q;A.assign(N,vector<int>(q+1,0));S={0};vector<int>C;for(int i=1;i<N;i++)C.push_back(i);
 bool r=rec(C);printf("q=%d c=%d degen=%d n=%d %s nodes=%ld",q,c,dg,n,r?"FOUND":"NONE",nodes);if(r)for(int s:S)printf(" %d,%d",s%q,s/q);puts("");}
