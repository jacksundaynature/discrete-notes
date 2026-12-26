// Droop EJR+ (temporal): value(o)=max h_(t)(t+1)/(k n) over k, S=U_k cap V_{r,c} (not all of S approve o_r), t>=k; h_(t) = t-th largest of h_q(S).
// WEIGHTED voters (integer weights W[i], n = total weight).
// o provides Droop EJR+ iff value(o)<=1.  Maximise min_o value(o) by hill climbing.
#include <vector>
#include <random>
#include <chrono>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
using namespace std; typedef vector<vector<int>> El; // e[r][c]=mask
int n,l,C,W[16],N,sm[1<<12];void pre(){N=0;for(int i=0;i<n;i++)N+=W[i];for(int m=1;m<1<<n;m++)sm[m]=sm[m&(m-1)]+W[__builtin_ctz(m)];} double val(const El&e,const vector<int>&o){int u[16]={0};for(int r=0;r<l;r++)for(int i=0;i<n;i++)u[i]+=e[r][o[r]]>>i&1;double b=0;
 for(int k=1;k<=l;k++){int U=0;for(int i=0;i<n;i++)if(u[i]<k)U|=1<<i;for(int r=0;r<l;r++)for(int c=0;c<C;c++)if(c!=o[r]){int S=U&e[r][c];if(!(S&~e[r][o[r]]))continue;int h[8];
  for(int q=0;q<l;q++){h[q]=0;for(int d=0;d<C;d++)h[q]=max(h[q],sm[S&e[q][d]]);}sort(h,h+l,greater<int>());
  for(int t=k;t<=l;t++)b=max(b,h[t-1]*(t+1.0)/(double)(k*N));}}return b;}
double f(const El&e){vector<int>o(l,0);double b=9;while(1){b=min(b,val(e,o));int r=0;while(r<l&&++o[r]==C)o[r++]=0;if(r==l)break;}return b;}
int BW[16];int main(int a,char**v){n=atoi(v[1]);l=atoi(v[2]);C=atoi(v[3]);double sec=atof(v[4]);mt19937 g(atoi(v[5]));auto t0=chrono::steady_clock::now();double best=0;El be;long it=0;
 while(chrono::duration<double>(chrono::steady_clock::now()-t0).count()<sec){El e(l,vector<int>(C));for(auto&x:e)for(auto&y:x)y=g()&((1<<n)-1);for(int i=0;i<n;i++)W[i]=1+g()%6;pre();double cur=f(e);
  for(int k=0;k<1500;k++){El h=e;int Q[16];copy(W,W+16,Q);if(g()%3==0){int i=g()%n;W[i]=max(1,min(40,W[i]+(int)(g()%7)-3));pre();}int m=g()%4;while(m--)h[g()%l][g()%C]^=1<<(g()%n);double w=f(h);it++;if(w>=cur){cur=w;e=h;}else{copy(Q,Q+16,W);pre();}}
  if(cur>best){best=cur;be=e;copy(W,W+16,BW);}}
 printf("n%d l%d C%d it%ld best %.6f :",n,l,C,it,best);for(auto&x:be){for(int y:x)printf(" %x",y);printf(" |");}printf(" W");for(int i=0;i<n;i++)printf(" %d",BW[i]);puts("");}
