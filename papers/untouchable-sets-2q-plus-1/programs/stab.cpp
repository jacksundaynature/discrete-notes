// stabilizer in PGL(3,q), q prime, of a point set read from stdin as "x,y,z" tokens; prints line-intersection distribution and group order, and element orders.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <array>
#include <set>
#include <map>
#include <iostream>
#include <string>
using namespace std;int q;
int inv(int a){a%=q;if(a<0)a+=q;for(int b=1;b<q;b++)if(a*b%q==1)return b;return 0;}
typedef array<int,3> V;
V norm(V v){for(int i=0;i<3;i++)if(v[i]%q){int s=inv(v[i]);for(int&x:v)x=((x*s)%q+q)%q;return v;}return v;}
int det3(const int*m){long d=(long)m[0]*(m[4]*m[8]-m[5]*m[7])-(long)m[1]*(m[3]*m[8]-m[5]*m[6])+(long)m[2]*(m[3]*m[7]-m[4]*m[6]);return ((d%q)+q)%q;}
// matrix with columns c0,c1,c2 scaled so that c0+c1+c2 = c3
bool frame(V a,V b,V c,V d,int*M){int m[9]={a[0],b[0],c[0],a[1],b[1],c[1],a[2],b[2],c[2]};int D=det3(m);if(!D)return false;
 // solve m*l = d by Cramer
 int l[3];for(int k=0;k<3;k++){int t[9];for(int i=0;i<9;i++)t[i]=m[i];for(int i=0;i<3;i++)t[3*i+k]=d[i];l[k]=det3(t)*inv(D)%q;if(!l[k])return false;}
 for(int i=0;i<3;i++)for(int k=0;k<3;k++)M[3*i+k]=m[3*i+k]*l[k]%q;return true;}
void inv3(const int*m,int*r){int D=inv(det3(m));int c[9]={m[4]*m[8]-m[5]*m[7],m[2]*m[7]-m[1]*m[8],m[1]*m[5]-m[2]*m[4],m[5]*m[6]-m[3]*m[8],m[0]*m[8]-m[2]*m[6],m[2]*m[3]-m[0]*m[5],m[3]*m[7]-m[4]*m[6],m[1]*m[6]-m[0]*m[7],m[0]*m[4]-m[1]*m[3]};for(int i=0;i<9;i++)r[i]=((long)(c[i]%q+q)%q*D)%q;}
int main(int c,char**v){q=atoi(v[1]);vector<V>S;string t;while(cin>>t){V p;sscanf(t.c_str(),"%d,%d,%d",&p[0],&p[1],&p[2]);S.push_back(norm(p));}
 set<V>Ss(S.begin(),S.end());int n=S.size();
 vector<V>P;P.push_back({0,0,1});for(int a=0;a<q;a++)P.push_back({0,1,a});for(int a=0;a<q;a++)for(int b=0;b<q;b++)P.push_back({1,a,b});
 map<int,int>dist;for(auto&l:P){int k=0;for(auto&p:S)k+=(p[0]*l[0]+p[1]*l[1]+p[2]*l[2])%q==0;dist[k]++;}
 printf("q=%d n=%d distinct=%zu dist:",q,n,Ss.size());for(auto&x:dist)printf(" %d:%d",x.first,x.second);puts("");
 // base frame
 int f[4]={-1,-1,-1,-1};
 for(int a=0;a<n&&f[0]<0;a++)for(int b=a+1;b<n&&f[0]<0;b++)for(int cc=b+1;cc<n&&f[0]<0;cc++)for(int d=cc+1;d<n;d++){int M[9];if(frame(S[a],S[b],S[cc],S[d],M)){f[0]=a;f[1]=b;f[2]=cc;f[3]=d;break;}}
 int M0[9],I0[9];frame(S[f[0]],S[f[1]],S[f[2]],S[f[3]],M0);inv3(M0,I0);
 map<int,int>ords;int G=0;
 for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(b!=a)for(int cc=0;cc<n;cc++)if(cc!=a&&cc!=b)for(int d=0;d<n;d++)if(d!=a&&d!=b&&d!=cc){int M1[9];if(!frame(S[a],S[b],S[cc],S[d],M1))continue;
  int T[9];for(int i=0;i<3;i++)for(int k=0;k<3;k++){long s=0;for(int j=0;j<3;j++)s+=M1[3*i+j]*I0[3*j+k];T[3*i+k]=s%q;}
  bool ok=true;for(auto&p:S){V w;for(int i=0;i<3;i++)w[i]=(T[3*i]*p[0]+T[3*i+1]*p[1]+T[3*i+2]*p[2])%q;if(!Ss.count(norm(w))){ok=false;break;}}
  if(!ok)continue;G++;
  // order
  int o=1;int U[9];for(int i=0;i<9;i++)U[i]=T[i];
  while(true){bool sc=true;int s=0;for(int i=0;i<3&&sc;i++)for(int k=0;k<3;k++){int x=U[3*i+k];if(i==k){if(!s)s=x;if(x!=s||!x)sc=false;}else if(x)sc=false;}if(sc)break;int W[9];for(int i=0;i<3;i++)for(int k=0;k<3;k++){long s2=0;for(int j=0;j<3;j++)s2+=U[3*i+j]*T[3*j+k];W[3*i+k]=s2%q;}for(int i=0;i<9;i++)U[i]=W[i];o++;}
  ords[o]++;}
 printf("stabilizer order %d; element orders:",G);for(auto&x:ords)printf(" %d:%d",x.first,x.second);puts("");}
