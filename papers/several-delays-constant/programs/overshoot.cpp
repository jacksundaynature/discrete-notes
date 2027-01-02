// Test of Lemma 6 on exact solutions, and a search for worse ones.
// Instances: in step i one term j acts with a_j=1 for a length d, x'(t) = -x(r) with r a fixed earlier node (or a value
// in [-1,1] of the older history), such that the window of term j, measured to the end of the step, is at most M_j.
// Then x is piecewise linear and is computed without discretisation error (up to rounding).
// Lemma 6: if x(alpha)=0, x<0 afterwards, old history <=1, l = max of x on [s1,alpha], values after alpha not older than s1:
//    -x <= l*S - l^2 + 1 - mu + kappa(mu)   (rescaled if the history is bounded by H instead of 1).
#include <bits/stdc++.h>
using namespace std; typedef double D; mt19937_64 rng(1);
D U(){return (rng()>>11)*0x1.0p-53;}
D yy(D u,D M){D s=1,f=1;for(int k=1;u-(k-1)*M>0;k++){f=k==1?1:f;D z=u-(k-1)*M,p=1;for(int i=1;i<=k;i++)p*=z/i;s+=(k%2?-p:p);}return s;}
D kappa(D M){if(M<=exp(-1.0))return 0;D u=0;while(yy(u+.01,M)>0)u+=.01;D a=u,b=u+.01;for(int i=0;i<60;i++){D m=(a+b)/2;(yy(m,M)>0?a:b)=m;}return -yy(a+M,M);}
struct Op{int j;D d;D pick;D old;}; // pick in [0,1]: 0 = oldest allowed node; old = value used if the window reaches the old history
int n;vector<D>M;D S,mu,kap;
// returns -x(end) after the last zero and the bound; greedy=true takes the largest allowed value
bool run(const vector<Op>&o,bool greedy,D x0,D&over,D&bound,D&ell,D&minslack){
  vector<D>x{x0};vector<vector<D>>A(n,vector<D>{0});bool any=false;minslack=1e9;over=-1;
  auto extr=[&](int j,D end,D old,D pick,bool post,D zeroval)->D{ // value used
    int N=x.size();int i=N-1;while(i>0&&end-A[j][i-1]<=M[j]+1e-15)i--; if(end-A[j][i]>M[j]+1e-15)return 0;
    bool reach=(i==0&&end-A[j][0]<=M[j]+1e-15);
    if(greedy){D b=-9;for(int k=i;k<N;k++)b=max(b,x[k]);if(reach&&!post)b=max(b,old);return b;}
    int c=N-i+(reach&&!post?1:0);int k=min(c-1,(int)(pick*c));if(reach&&!post){if(k==0)return old;k--;}return x[i+k];};
  bool post=false;D l=0,H=1; // H: bound of the history (x itself may rise above 1)
  for(auto&q:o){D d=min(q.d,M[q.j]);if(d<=0)continue;D end=A[q.j].back()+d;
    D v=extr(q.j,end,q.old,q.pick,post,0);if(greedy&&v<0)v=0;
    D nx=x.back()-d*v;
    if(x.back()>0&&nx<0){ // split the step at the zero
      D d1=x.back()/v;for(int j=0;j<n;j++)A[j].push_back(A[j].back()+(j==q.j?d1:0));x.push_back(0);l=0;for(D z:x)l=max(l,z);post=true;
      d-=d1;end=A[q.j].back()+d;D w=v;if(w>l)w=l; // after alpha only values from [s1,alpha]
      nx=-d*w;}
    for(int j=0;j<n;j++)A[j].push_back(A[j].back()+(j==q.j?d:0));x.push_back(nx);H=max(H,nx);
    if(post&&nx>=0){post=false;} // positive again: a new descent
    if(post){over=-nx;ell=l;bound=l*S-l*l/H+H*(1-mu+kap);any=true;minslack=min(minslack,bound-over);}
  }
  return any;}
int main(int c,char**a){ // usage: overshoot index (0..9)
  vector<vector<D>>sets={{.7483},{1.5},{.74833,.74833},{.6,.8},{.9,.5},{.48448,.48448,.48448},{.45,.3,.7},{.3333,.3333,.3333,.3333},{.1,.4,.5},{.25,.25,.25,.25,.25}};
  int id=atoi(a[1]);rng.seed(1000+id);M=sets[id];n=M.size();S=0;mu=9;for(D z:M){S+=z;mu=min(mu,z);}kap=kappa(mu);
  long hit=0;D ms=1e9,mc=1e9,ov,b,l,s;
  for(long cnt=0;cnt<1000000;cnt++){ // random instances
    int K=3+rng()%60;vector<Op>o(K);D sc=pow(.02,U());for(auto&q:o)q={(int)(rng()%n),U()*sc*2,U()*U(),U()<.5?1:2*U()-1};
    if(run(o,false,U()<.3?1:2*U()-1,ov,b,l,s)){hit++;ms=min(ms,s);}}
  D best=0;
  for(int rep=0;rep<12;rep++){ // hill climbing with the largest allowed values
    int K=120;vector<Op>o(K);int z=rep%3;int g=rng()%n;for(int i=0;i<K;i++)o[i]={z==0?(int)(rng()%n):(z==1?(i<80?g:(int)(rng()%n)):(int)((i*n)/K)),.05*U(),0,1};
    D f=-1;if(run(o,true,1,ov,b,l,s)){f=ov;mc=min(mc,s);}
    for(int it=0;it<20000;it++){auto p=o;int i=rng()%K;int r=rng()%4;if(r==0)p[i].j=rng()%n;else if(r==1)p[i].d*=exp(2*U()-1);else if(r==2)swap(p[i],p[rng()%K]);else {int q=rng()%K;int j=rng()%n;for(int k=min(i,q);k<max(i,q);k++)p[k].j=j;}
      D f2=-1;if(run(p,true,1,ov,b,l,s)){f2=ov;mc=min(mc,s);}if(f2>=f){f=f2;o=p;}}
    best=max(best,f);}
  printf("M=(");for(D z:M)printf("%.5f ",z);
  printf(") 1000000 random, %ld below 0, least bound-overshoot %.5f | search: best overshoot %.5f, bound for l=1 %.5f, least bound-overshoot %.5f %s\n",hit,ms,best,S-mu+kap,mc,min(ms,mc)<-1e-9?"VIOLATION":"ok");
}
