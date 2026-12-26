// GF(q) tables for q=p^k (k<=3), directions of AG(2,q), involution m->c/m
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <algorithm>
#include <chrono>
using namespace std;
int p,k,q; vector<vector<int>> Ad,Mu; vector<int> Iv,Ng;
void mkfield(int Q){q=Q;for(p=2;q%p;p++);k=0;for(int t=q;t>1;t/=p)k++;
 auto dig=[&](int a){vector<int>d(k);for(int i=0;i<k;i++){d[i]=a%p;a/=p;}return d;};
 auto und=[&](vector<int>&d){int r=0;for(int i=k-1;i>=0;i--)r=r*p+d[i];return r;};
 for(int f=0;f<q;f++){ // monic x^k = -(f) try until field
  auto F=dig(f);Ad.assign(q,vector<int>(q));Mu=Ad;Iv.assign(q,0);Ng.assign(q,0);
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){auto x=dig(a),y=dig(b);vector<int>s(k),m(2*k,0);
   for(int i=0;i<k;i++)s[i]=(x[i]+y[i])%p;Ad[a][b]=und(s);if(!Ad[a][b])Ng[a]=b;
   for(int i=0;i<k;i++)for(int j=0;j<k;j++)m[i+j]=(m[i+j]+x[i]*y[j])%p;
   for(int i=2*k-1;i>=k;i--)if(m[i]){int c=m[i];m[i]=0;for(int j=0;j<k;j++)m[i-k+j]=(m[i-k+j]+c*(p-F[j]))%p;}
   m.resize(k);Mu[a][b]=und(m);if(Mu[a][b]==1)Iv[a]=b;}
  if(k==1)return; bool ok=1;for(int a=1;a<q;a++)if(!Iv[a])ok=0; for(int a=1;a<q&&ok;a++)for(int b=1;b<q;b++)if(!Mu[a][b])ok=0;
  if(ok)return;}
 exit(1);}
vector<vector<int>> dirn; vector<int> perp;
void mkdir_(int c){int N=q*q;dirn.assign(N,vector<int>(N,0));perp.assign(q+1,0);
 for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(a!=b){int x=Ad[a%q][Ng[b%q]],y=Ad[a/q][Ng[b/q]];dirn[a][b]=x?Mu[y][Iv[x]]:q;}
 perp[0]=q;perp[q]=0;for(int m=1;m<q;m++)perp[m]=Mu[c][Iv[m]];}
