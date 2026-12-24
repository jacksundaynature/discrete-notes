"""Lemma 4.1: the recursions for U_r, W_r against their definition, symbols p,q,r,u,z, n<=4. Lemma 5.2 for U_p computed from (2), n<=4.
Controls: the recursion for W_r without the factor u; p^(n+1) in Lemma 5.2. needs sympy"""
import itertools
from functools import lru_cache
from sympy import *
p,q,r,z,u=symbols('p q r z u'); t=p*q
@lru_cache(None)
def UW(n,bad=0):
    if n==0: return Integer(1),Integer(1)
    U,W=UW(n-1,bad); A=cancel((p*U.subs(r,p)-r*U)/(p-r)); B=cancel((r*W-r*(r*q)**(n-1)*W.subs(r,1/q))/(1-r*q))
    return expand(r**n*z**n+A+B),expand(r**n*z**n+(1 if bad else u)*A+B)
def flows(k,n):
    f=[-1]*(n+1-len(k))
    for s,e in reversed(k):
        g=[s]; c=e
        for x in f:
            if x==-s and c: g.append(s); c-=1
            else: g.append(x)
        if s==-1 and all(x==-1 for x in g): return None
        f=g
    return f
def direct(n):
    U=W=0
    for M in range(n+1):
        for ss in itertools.product((1,-1),repeat=M):
            cu=sum(a!=b for a,b in zip((1,)+ss,ss+(-1,))); cw=sum(a!=b for a,b in zip((-1,)+ss,ss+(-1,)))
            for ee in itertools.product(range(n+2),repeat=M):
                f=flows(list(zip(ss,ee)),n)
                if f is None or f[n]!=-1: continue
                x=r**f[:n].count(-1)*z**(n-M)
                for s,e in zip(ss,ee): x*=(p if s>0 else q)**e
                U+=u**((cu-1)//2)*x; W+=u**(cw//2)*x
    return expand(U),expand(W)
def P(a,N=6):
    e=[Integer(1)]
    for n in range(N): e.append(expand(((1-t)*z-1-a)*e[n]-(u*a*(1-t**n)*e[n-1] if n else 0)))
    return e
Pp,Pq=P(p),P(q)
def TU(f): return sum(c*UW(d)[0].subs(r,p) for (d,),c in Poly(f,z).terms())
if __name__=='__main__':
    for n in range(5):
        d=direct(n); print('Lemma 4.1',n,[expand(a-b)==0 for a,b in zip(d,UW(n))],'control',[expand(a-b)==0 for a,b in zip(d,UW(n,1))])
    for n in range(5): print('U_p P_n^+ = p^n P_n^-',n,cancel(TU(Pp[n])-p**n*Pq[n])==0,'control',cancel(TU(Pp[n])-p**(n+1)*Pq[n])==0)
