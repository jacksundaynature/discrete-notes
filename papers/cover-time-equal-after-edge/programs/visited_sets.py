# Any connected graph, exact integers only.
# Expected remaining time for every (visited set, position), decreasing visited sets; exact integer elimination
# (Bareiss) on the connected visited sets reachable from the start.
from fractions import Fraction
import sys
def bareiss(M,rhs):
    n=len(M); A=[r[:]+[b] for r,b in zip(M,rhs)]; prev=1
    for k in range(n-1):
        if A[k][k]==0:
            j=next(i for i in range(k+1,n) if A[i][k]); A[k],A[j]=A[j],[-x for x in A[k]]
        for i in range(k+1,n):
            for j in range(k+1,n+1): A[i][j]=(A[i][j]*A[k][k]-A[i][k]*A[k][j])//prev
            A[i][k]=0
        prev=A[k][k]
    x=[Fraction(0)]*n
    for i in range(n-1,-1,-1): x[i]=(A[i][n]-sum(A[i][j]*x[j] for j in range(i+1,n)))/Fraction(A[i][i])
    return x
def cover_all(n,edges):
    nb=[set() for _ in range(n)]
    for u,v in edges: nb[u].add(v); nb[v].add(u)
    memo={}; everything=frozenset(range(n))
    sys.setrecursionlimit(10000)
    def val(S):
        if S in memo: return memo[S]
        if S==everything: memo[S]={v:Fraction(0) for v in S}; return memo[S]
        o=sorted(S); den=1; rhs=[]
        for v in o:
            r=Fraction(len(nb[v]))
            for w in nb[v]-S: r+=val(S|{w})[w]
            rhs.append(r)
        from math import lcm
        den=lcm(*[r.denominator for r in rhs]); R=[int(r*den) for r in rhs]
        M=[[len(nb[v]) if v==w else (-1 if w in nb[v] else 0) for w in o] for v in o]
        x=bareiss(M,R); memo[S]={v:a/den for v,a in zip(o,x)}; return memo[S]
    out=[val(frozenset([s]))[s] for s in range(n)]
    return out,len(memo)
if __name__=='__main__':
    N=14; path=[(i,i+1) for i in range(N)]
    t0,k0=cover_all(N+1,path); t1,k1=cover_all(N+1,path+[(6,8)])
    print('path          ',*t0); print('path + {6,8}  ',*t1); print('visited sets',k0,k1)
    assert t0==[N*N+s*(N-s) for s in range(N+1)]
    print('start 7:',t0[7],t1[7],'equal',t0[7]==t1[7]); print('worst start:',max(t0),max(t1),'equal',max(t0)==max(t1),'attained at',[s for s in range(N+1) if t1[s]==max(t1)])
    from fractions import Fraction as F
    for r in range(1,10):   # hand formula, and controls r!=6 must not be equal
        n=2*r+3; e=[(i,i+1) for i in range(n-1)]; x=cover_all(n,e+[(r,r+2)])[0][r+1]
        assert x==5*r*r+F(31*r,3)+3 and (x==5*(r+1)**2)==(r==6)
    print('hand formula 5r^2+31r/3+3 confirmed for r=1..9; equality only at r=6')
