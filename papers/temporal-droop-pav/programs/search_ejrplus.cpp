// Droop EJR+ (temporal): value(o)=max h_(t)(t+1)/(k n) over k, S=U_k cap V_{r,c} (not all of S approve o_r), t>=k; h_(t) = t-th largest of h_q(S).
// o provides Droop EJR+ iff value(o)<=1.  Maximise min_o value(o) by hill climbing.
#include <vector>
#include <random>
#include <chrono>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
using namespace std; typedef vector<vector<int>> El; // e[r][c]=mask
int n,l,C; double val(const El&e,const vector<int>&o){int u[16]={0};for(int r=0;r<l;r++)for(int i=0;i<n;i++)u[i]+=e[r][o[r]]>>i&1;double b=0;
 for(int k=1;k<=l;k++){int U=0;for(int i=0;i<n;i++)if(u[i]<k)U|=1<<i;for(int r=0;r<l;r++)for(int c=0;c<C;c++)if(c!=o[r]){int S=U&e[r][c];if(!(S&~e[r][o[r]]))continue;int h[8];
  for(int q=0;q<l;q++){h[q]=0;for(int d=0;d<C;d++)h[q]=max(h[q],__builtin_popcount(S&e[q][d]));}sort(h,h+l,greater<int>());
  for(int t=k;t<=l;t++)b=max(b,h[t-1]*(t+1.0)/(k*n));}}return b;}
double f(const El&e){vector<int>o(l,0);double b=9;while(1){b=min(b,val(e,o));int r=0;while(r<l&&++o[r]==C)o[r++]=0;if(r==l)break;}return b;}
int main(int a,char**v){n=atoi(v[1]);l=atoi(v[2]);C=atoi(v[3]);double sec=atof(v[4]);mt19937 g(atoi(v[5]));auto t0=chrono::steady_clock::now();double best=0;El be;long it=0;
 while(chrono::duration<double>(chrono::steady_clock::now()-t0).count()<sec){El e(l,vector<int>(C));for(auto&x:e)for(auto&y:x)y=g()&((1<<n)-1);double cur=f(e);
  for(int k=0;k<1500;k++){El h=e;int m=1+g()%3;while(m--)h[g()%l][g()%C]^=1<<(g()%n);double w=f(h);it++;if(w>=cur){cur=w;e=h;}}
  if(cur>best){best=cur;be=e;}}
 printf("n%d l%d C%d it%ld best %.6f :",n,l,C,it,best);for(auto&x:be){for(int y:x)printf(" %x",y);printf(" |");}puts("");}
