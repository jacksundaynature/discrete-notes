# Lemmas 3 and 4: blocks and letters, M=2,3,4, five turns; outside the hypotheses as control; duality remark
from core import *
from collections import Counter
def word(a,N,s,D,I,y,M,t=5):
    """(four blocks right with 2,3 not distinguished, letters 2 and 3 constant as in the lemma)"""
    _,b,c=game(a,N,s,D,I,y,M);n=t*c+3*(a+b);g=grundy(a,b,c,n);x,A=seq(N,D,M*N+I,M*D+y,n//(2*a)+3*a+30);L=True
    for K in range(len(x)-1):
        p=x[K-1] if K else 0
        e=[p,A[K],a+x[K],a+A[K],2*a+x[K]] if s>0 else [-A[K],-x[K],a-A[K+1],a-x[K],2*a-A[K+1]]
        o=2*a*K
        if o+e[4]>n: return True,L
        if sorted(e)!=e: return False,False
        for i,ok in enumerate(((2,3),(0,),(2,3),(1,))):
            for m in range(e[i],e[i+1]):
                if g[o+m] not in ok: return False,False
                if i==0: L&=g[o+m]==(2 if s>0 else 3)
                if i==2: L&=g[o+m]==(3 if s>0 else 2)
C=Counter()
for s in (1,-1):
 for a in range(1,10):
  for N in range(1 if s>0 else 2,6):
   for D in range(1,a+1):
    for I in range(N):
     for y in range(D+1):
      for M in (2,3,4):
       w,l=word(a,N,s,D,I,y,M)
       if s>0: C['s=+1','blocks',w]+=1;C['s=+1','letters 2 on B, 3 on B*',l]+=1
       elif admissible(a,N,s,D,I,y):
           C['s=-1','blocks',w]+=1;C['s=-1','a>=2D' if a>=2*D else 'D<a<2D','letters 3 on B, 2 on B*',l]+=1
       else: C['s=-1, D=a, not used' if I<=N-2 or 2*D-y<=a else 'control: s=-1, (2) violated','blocks',w]+=1
for N in range(1,8):
 for D in range(1,8):
  for M in (2,3,4):
   for I in range(N):
    for y in range(D+1):
     J=M*N+I;Y=M*D+y;n=12*(J+N);x,A=seq(N,D,J,Y,n+1);X,B=seq(N,-D,J,-Y,n)
     C['remark: solution for -D,-Y',all(B[K]==-x[K] and X[K]==-A[K+1] for K in range(n))]+=1
show(C)
