# Section 8.1: s=-1, options at all late places in the blocks B, B* (a<2D and a>=2D); control: shift p+1. Lemma 8 (b): g near tMh for M and M+1; control: shifted by 1
from core import *
from collections import Counter
C=Counter()
for N in range(2,6):
 for a in (3,5,8):
  for D in range(1,a):
   for I in range(N):
    for y in range(D+1):
     if not admissible(a,N,-1,D,I,y): continue
     T,k,_=orbit(N,D,I,y);M=2*T+3*N+8;J=M*N+I;_,b,c=game(a,N,-1,D,I,y,M);tt=T+N+9;n=tt*c;g=grundy(a,b,c,n);x,A=seq(N,D,J,M*D+y,n//(2*a)+5)
     p={'A':a+c,'B':b+c}.get(k,a+b);z='a>=2D' if a>=2*D else 'a<2D'
     for K in range((tt-3)*(J+1),len(x)-3):
      o=2*a*K
      if o+2*a>n: break
      for lo,hi,bl in ((-A[K],-x[K],'B'),(a-A[K+1],a-x[K],'B*')):
       for q in range(o+lo,o+hi):
        va,vb,vc=g[q-a],g[q-b],g[q-c]
        if k=='A': C['(A): no B, g(n-b)<=1',z,bl=='B*' and vb<2]+=1;C['(A): places with an option >=2',z]+=max(va,vc)>1
        elif k=='B': C['(B): (g(n-b),g(n-c)) = (1,0) on B, (0,1) on B*',z,(vb,vc)==((1,0) if bl=='B' else (0,1))]+=1
        else: C['(H): no B, all options <=1',z,bl=='B*' and max(va,vb,vc)<2]+=1
        C['g(n)=g(n-p)',z,g[q]==g[q-p]]+=1;C['control g(n)=g(n-p-1)',g[q]==g[q-p-1]]+=1
     if N<5 and a<8:
      V=3*(a+b);t1=T+3;G2=[]
      for m in (M,M+1): _,_,cc=game(a,N,-1,D,I,y,m);G2.append((m*(a+b),grundy(a,b,cc,t1*cc+2*V)))
      (h1,g1),(h2,g2)=G2
      R=lambda e:all(g1[t*h1-V:t*h1+V+t*(a+b)]==g2[t*h2-V+e:t*h2+V+t*(a+b)+e] for t in range(1,t1))
      C['Lemma 8 (b): g near tMh for M and M+1',z,R(0)]+=1;C['control: shifted by 1',R(1)]+=1
show(C)
