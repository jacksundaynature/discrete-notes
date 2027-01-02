// Upper bounds: writes down the sets S explicitly and checks the definition.
// A: bipartition sets for q=3,...,15, B: the set with 8 words for q=5. For q<=8 every one of the q^q words is tested directly;
// for all q also the exact dynamic programme over the sets of rows that a word can meet.
#include <algorithm>
#include <cstdio>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std; typedef unsigned long long u;
typedef vector<vector<int>> Arr;  // rows = words, letters 0..q-1
long binom(int n,int k){long b=1;for(int i=1;i<=k;i++)b=b*(n-k+i)/i;return b;}
bool direct(const Arr&S,int q){ vector<int> y(q,0); while(1){ bool sk=false; for(auto&x:S){bool all=true;for(int j=0;j<q;j++)if(x[j]==y[j]){all=false;break;} if(all){sk=true;break;}} if(!sk)return false; int j=0; while(j<q&&++y[j]==q)y[j++]=0; if(j==q)return true; } }
// sets of rows not met so far, one letter per position; only minimal sets are needed. The set is skirting iff the empty set is never reached.
bool dp(const Arr&S,int q){ int N=S.size(); vector<u> st={(1ULL<<N)-1}; for(int j=0;j<q;j++){ unordered_set<u> nw; for(u s:st)for(int l=0;l<q;l++){u m=0;for(int i=0;i<N;i++)if(S[i][j]==l)m|=1ULL<<i; u t=s&~m; if(!t)return false; nw.insert(t);}
    // a word can still meet one row for each remaining position; sets with at most that many rows lead to a word that meets all rows
    vector<u> v(nw.begin(),nw.end()); for(u t:v)if(__builtin_popcountll(t)<=q-1-j)return false;
    // a set that contains another one is not needed
    sort(v.begin(),v.end(),[](u a,u b){return __builtin_popcountll(a)<__builtin_popcountll(b);}); vector<u> keep; for(u t:v){bool dom=false;for(u k:keep)if((k&t)==k){dom=true;break;} if(!dom)keep.push_back(t);} st=keep; } return true; }
int distinct(const Arr&S,int q){ vector<vector<int>> T=S; sort(T.begin(),T.end()); return unique(T.begin(),T.end())-T.begin(); }
Arr fromClasses(int q,const vector<vector<vector<int>>>&P){ int N=0; { int ex=0; for(auto&c:P[0])ex+=c.size()-1; N=q+ex; } Arr S(N,vector<int>(q)); for(int j=0;j<q;j++){ int l=0; vector<int> lab(N,-1); for(auto&c:P[j]){for(int x:c)lab[x]=l; l++;} for(int i=0;i<N;i++){ if(lab[i]<0)lab[i]=l++; S[i][j]=lab[i]; } if(l!=q){printf("wrong number of letters\n");} } return S; }
int main(){ bool bad=false;
  for(int q=3;q<=15;q++){ int g=4; while(binom(g-1,g/2-1)<q)g++; // g points, sets of size floor(g/2) that contain point 0
    vector<vector<vector<int>>> P; for(int m=1;m<(1<<g)&&(int)P.size()<q;m+=2)if(__builtin_popcount(m)==g/2){ vector<int>a,b; for(int i=0;i<g;i++)(m>>i&1?a:b).push_back(i); P.push_back({a,b}); }
    Arr S=fromClasses(q,P); bool d=dp(S,q); string t=q<=8?(direct(S,q)?"all words tested: ok":"FAIL"):"-"; if(!d||t=="FAIL"||distinct(S,q)!=(int)S.size()||(int)S.size()!=q+g-2)bad=true;
    printf("q=%2d g=%d words=%2zu  dynamic programme: %s  %s\n",q,g,S.size(),d?"ok":"FAIL",t.c_str()); fflush(stdout); }
  { vector<vector<vector<int>>> A={{{0,2},{3,4},{1,5}},{{1,2},{0,3,5}},{{1,3},{0,4},{2,5}}}; vector<vector<vector<int>>> P={A[0],A[0],A[1],A[2],A[2]}; Arr S=fromClasses(5,P); bool d=dp(S,5),e=direct(S,5); if(!d||!e||S.size()!=8)bad=true; printf("q= 5, 8 words: dynamic programme: %s  all words tested: %s\n",d?"ok":"FAIL",e?"ok":"FAIL"); for(auto&x:S){printf("  ");for(int l:x)printf("%d",l);puts("");} }
  return bad; }
