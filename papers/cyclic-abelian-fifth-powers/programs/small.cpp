// exhaustive search: number of good words W of length n (avoiding abelian N-powers cyclically), and how many of them have W0 good, W1 good, both good
#include <vector>
#include <cstdio>
#include <cstdlib>
#include <string>
using namespace std;
int NN=5;
bool good(const vector<int>&w){int n=w.size();if(n<2)return true;vector<int>S(2*n+1,0);for(int i=0;i<2*n;i++)S[i+1]=S[i]+w[i%n];
  for(int m=1;m<=n/2;m++){int run=0,prev=-1; // scan chains start,start+m,.. around circle
    for(int s=0;s<n;s++){int p=s;int c=S[p+m]-S[p];int j=1;for(;j<NN;j++){p=(p+m)%n;if(S[p+m]-S[p]!=c)break;}if(j==NN)return false;}}
  return true;}
int main(int c,char**v){if(c>1)NN=atoi(v[1]);int mx=c>2?atoi(v[2]):22;for(int n=1;n<=mx;n++){long g=0,h=0,ha=0,hb=0;string ex;for(long b=0;b<(1L<<n);b++){vector<int>w(n);for(int i=0;i<n;i++)w[i]=b>>i&1;if(!good(w))continue;g++;auto a=w,z=w;a.push_back(0);z.push_back(1);bool ga=good(a),gz=good(z);ha+=ga;hb+=gz;if(ga&&gz){h++;if(ex.empty())for(int i:w)ex+=char('0'+i);}}
  printf("n=%d good=%ld W&W0=%ld W&W1=%ld H=%ld %s\n",n,g,ha,hb,h,ex.c_str());fflush(stdout);}}
