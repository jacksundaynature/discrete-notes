// second program for the class G; written separately from genseed.cpp.  words on stdin; args: directory, part, parts
// (G1) no linear abelian square; (G2) the first and last 30 letters agree with the reference word;
// (G3) every instance (c0<=c1<=c2, c2-c0<=K+1) of type 0..4 whose defect is in D is in the list, with the reference letters at its cuts; (G4) no full-circle instance in F
#include <iostream>
#include <fstream>
#include <vector>
#include <string>
#include <set>
#include <array>
#include <map>
using namespace std;typedef array<long,8> E8;
static unsigned char T[64][64][64][64];
int main(int c,char**v){string dir=v[1],ref,w,t;ifstream(dir+"/t85h.txt")>>ref;set<E8>R;ifstream f(dir+"/dump.txt");while(f>>t){int s=7,d[4];if(t=="R"){E8 q;for(long&x:q)f>>x;R.insert(q);continue;}if(t=="D")f>>s;for(int&x:d)f>>x;T[d[0]+32][d[1]+32][d[2]+32][d[3]+32]|=1<<s;}
 int lo[8],hi[8];for(int s=0;s<8;s++){lo[s]=99;hi[s]=-99;}for(int a=0;a<64;a++)for(int b=0;b<64;b++)for(int e=0;e<64;e++)for(int g=0;g<64;g++)for(int s=0;s<8;s++)if(T[a][b][e][g]>>s&1){int z=a+b+e+g-128;lo[s]=min(lo[s],z);hi[s]=max(hi[s],z);}
 int part=atoi(v[2]),parts=atoi(v[3]);long no=0;int n=ref.size();
 while(cin>>w){if(no++%parts!=part)continue;int K=w.size(),J=K+1;string why;auto let=[&](int p){return p==0||(p>0?w[p-1]==ref[p-1]:w[K+p]==ref[n+p]);};
  if(K<60)why="short";if(!getenv("NOENDS"))for(int p=1;p<=30&&why.empty();p++)if(!let(p)||!let(-p))why="ends";
  // counts of three letters and of the position (4th letter from the length); index = position + J, '#' at multiples of J
  vector<int>A[4];for(auto&a:A)a.assign(3*J+1,0);for(int i=0;i<3*J;i++)for(int q=0;q<4;q++)A[q][i+1]=A[q][i]+(i%J&&w[i%J-1]=='0'+q);
  const int*P[4]={&A[0][J],&A[1][J],&A[2][J],&A[3][J]};
  if(why.empty())for(int m=1;2*m<=K&&why.empty();m++){int z=0;for(int i=1;i+2*m<=J;i++)z|=(2*P[0][i+m]==P[0][i]+P[0][i+2*m])&(2*P[1][i+m]==P[1][i]+P[1][i+2*m])&(2*P[2][i+m]==P[2][i]+P[2][i+2*m])&(2*P[3][i+m]==P[3][i]+P[3][i+2*m]);if(z)why="linear";}
  auto one=[&](int s,int c0,int c1,int c2){unsigned d[4];for(int q=0;q<4;q++){d[q]=2*P[q][c1]-P[q][c0]-P[q][c2]+32;if(d[q]>63)return;}if(!(T[d[0]][d[1]][d[2]][d[3]]>>s&1))return;if(s<5&&R.count(E8{s,c0,c1,c2,(long)d[0]-32,(long)d[1]-32,(long)d[2]-32,(long)d[3]-32})&&let(c0)&&let(c1)&&let(c2))return;why=s==7?"full":"instance"+to_string(s);};
  // a run of instances with fixed block lengths m1,m2: first a coarse filter on two letters, then the table
  auto run=[&](int s,int a,int e,int m1,int m2){if(e<a)return;int z=0;const int*x=P[0],*y=P[1],*u=P[2];for(int i=a;i<=e;i++)z|=((unsigned)(2*x[i+m1]-x[i]-x[i+m1+m2]+32)<64u)&((unsigned)(2*y[i+m1]-y[i]-y[i+m1+m2]+32)<64u)&((unsigned)(2*u[i+m1]-u[i]-u[i+m1+m2]+32)<64u);if(z)for(int i=a;i<=e;i++)one(s,i,i+m1,i+m1+m2);};
  // lengths m1,m2 in positions; weight difference is m1-m2 minus 1 if '#' is in the first block, plus 1 if in the second
  for(int m1=0;m1<=J&&why.empty();m1++)for(int k=-30;k<=30&&why.empty();k++){int m2=m1-k;if(m2<0||m1+m2>J)continue;
    if(k-1>=lo[0]&&k-1<=hi[0])run(0,max(1-m1,-K),-1,m1,m2);          // c0<0<c1<=c2
    if(k+1>=lo[1]&&k+1<=hi[1])run(1,max(1-m1-m2,-K),-m1-1,m1,m2);     // c0<=c1<0<c2
    if(m1>=1&&m1+m2<=K)one(2,0,m1,m1+m2);if(m1>=1&&m2>=1)one(3,-m1,0,m2);if(m2>=1&&m1+m2<=K)one(4,-m1-m2,-m2,0);}
  for(int c1=1;c1<=K&&why.empty();c1++)one(7,0,c1,J);
  cout<<K<<" "<<(why.empty()?"ok":why)<<"\n"<<flush;}}
