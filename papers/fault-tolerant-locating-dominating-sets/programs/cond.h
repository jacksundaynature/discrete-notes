// conditions of Jean and Seo.  M[v] = N(v)&S (open), detectors = vertices 0..s-1 (find) or the set S (brute). returns the number of violations
typedef unsigned long long u64;
#define PC __builtin_popcountll
static inline int need(int K,bool iu,bool iv,u64 a,u64 b,u64 bu,u64 bv){ // u,v different; a=N(u)&S, b=N(v)&S
  if(K==0){ if(iu&&iv)return 0; if(!iu&&!iv){int k=PC(a^b);return k<2?2-k:0;} u64 r=iu?bu:bv; return ((a^b)&~r)?0:1; }
  if(K==1){ if(iu&&iv)return a==b; if(!iu&&!iv)return !(PC(a&~b)>=2||PC(b&~a)>=2); if(iu){u64 t=a;a=b;b=t;} /* a: non-detector, b: detector */ return !(PC(a&~b)>=2||PC(b&~a)>=1); }
  int k=PC((a^b)&~((iu?bu:0)|(iv?bv:0))),w=3-iu-iv; return k<w?w-k:0; }
