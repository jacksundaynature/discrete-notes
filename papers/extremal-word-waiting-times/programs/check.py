# Exact checks for NOTE.md. Independent route: E by first-step linear system, not by correlations.
import sys, itertools, random
from fractions import Fraction as F
def words(q,k): return list(itertools.product(range(q),repeat=k))
def cor(u,v,q):
    k=len(u); return sum(q**m for m in range(1,k+1) if u[k-m:]==v[:m])
def r(q,n): return sum(q**m for m in range(1,n+1))
def Epair(A,B,q):
    a,b,c,d=cor(A,A,q),cor(A,B,q),cor(B,B,q),cor(B,A,q)
    return F(a*c-b*d,a+c-b-d)
def solve(A,y):
    n=len(A); A=[list(map(F,A[i]))+[F(y[i])] for i in range(n)]
    for c in range(n):
        p=next(i for i in range(c,n) if A[i][c]!=0); A[c],A[p]=A[p],A[c]
        v=1/A[c][c]; A[c]=[x*v for x in A[c]]
        for i in range(n):
            if i!=c and A[i][c]!=0:
                f=A[i][c]; A[i]=[x-f*z for x,z in zip(A[i],A[c])]
    return [A[i][n] for i in range(n)]
def Ecor(S,q):
    p=solve([[cor(u,v,q) for u in S] for v in S],[1]*len(S)); return 1/sum(p),[x/sum(p) for x in p]
def Edirect(S,q):
    S=set(S); P={w[:i] for w in S for i in range(len(w))}; P=sorted(P); ix={w:i for i,w in enumerate(P)}
    A=[[F(int(i==j)) for j in range(len(P))] for i in range(len(P))]
    for w in P:
        for x in range(q):
            y=w+(x,)
            if y in S: continue
            while y not in ix: y=y[1:]
            A[ix[w]][ix[y]]-=F(1,q)
    return solve(A,[1]*len(P))[ix[()]]
def family(A,B):
    k=len(A)
    for A,B in ((A,B),(B,A)):
        if len(set(A))==1 and (len(set(B))==1 or len(set(B[:-1]))==1 and B[:-1]==A[1:] or B[1:]==A[1:]): return True
    return len(set(A[:2]))==2 and all(A[i]==A[i-2] for i in range(2,k)) and B==(A[1],)+A[:-1]
def upper(q,k,s): return F(sum(min(s*q**m,q**k) for m in range(1,k+1)),s)
if __name__=="__main__":
  random.seed(1); bad=0
  def T(name,ok):
      globals()["bad"]+= not ok; print(('PASS ' if ok else 'FAIL ')+name,flush=True)
  # 1 formula vs direct system
  ok=True;n=0
  for _ in range(300):
      q=random.choice((2,3)); k=random.randint(1,4 if q==2 else 3); W=words(q,k); S=random.sample(W,random.randint(1,min(6,len(W))))
      e,p=Ecor(S,q); ok&= e==Edirect(S,q) and min(p)>=0; n+=1
  T(f"formula = direct first-step system, p>=0 ({n} random sets)",ok)
  # 2 pair theorem + equality family
  for q,ks in ((2,range(2,10)),(3,range(2,6)),(4,range(2,5)),(5,range(2,4))):
      for k in ks:
          W=words(q,k);R=r(q,k);eq=0;ok=True;ctl=0
          for A,B in itertools.combinations(W,2):
              e=Epair(A,B,q); ok&= 2*e<=R and ((2*e==R)==family(A,B)); eq+= 2*e==R; ctl+= 2*e>R-1
          T(f"pair q={q} k={k} pairs={len(W)*(len(W)-1)//2} equality={eq} expected={3*q*(q-1)}; control bound (R-1)/2 violated {ctl}x",ok and eq==3*q*(q-1) and ctl>0)
  # 3 lower/upper bounds on all or random sets
  for q,k in ((2,2),(2,3),(2,4),(3,2)):
      W=words(q,k); lo=up=True; c1=c2=0; n=0
      for s in range(1,len(W)+1):
          Ss=itertools.combinations(W,s) if (q,k)!=(2,4) else (random.sample(W,s) for _ in range(150))
          for S in Ss:
              e,_=Ecor(S,q); n+=1; N=q**k
              cbf=all(cor(u,v,q)==(N if u==v else 0) for u in S for v in S)
              lo&= s*e>=N and ((s*e==N)==cbf); up&= e<=upper(q,k,s)
              c1+= s*e<N+1; c2+= e>upper(q,k,s)-F(1,s)
      T(f"lower (with equality) and upper bound q={q} k={k} sets={n}; tight-by-1 control hits {c1},{c2}",lo and up and c1>0 and c2>0)
  # 4 run sets: size and lower estimate
  for q,k,j in ((2,4,1),(2,4,2),(2,6,1),(2,6,2),(2,6,3),(3,4,1),(3,4,2)):
      z=(0,)*(k-j); S=[w for w in words(q,k) if any(w[i:i+k-j]==z for i in range(j+1))]
      s=q**j+j*(q-1)*q**(j-1); e=Edirect(S,q); 
      T(f"run set q={q} k={k} j={j} s={len(S)} E={e} >= {r(q,k-j)}, upper={upper(q,k,s)}",len(S)==s and r(q,k-j)<=e<=upper(q,k,s))
  # 5 nonconstant-core inequality (case 4): direct
  print("failures",bad); sys.exit(bad>0)
