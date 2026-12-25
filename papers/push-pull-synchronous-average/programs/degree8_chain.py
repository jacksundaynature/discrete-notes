"""Chain of complete graphs K_m joined by bridges (the bridges start and end at different vertices), maximum degree m, c = 1/3, synchronous push&pull, exact.
The course in which every complete graph is informed in two steps: first its entrance v, then all other vertices at once.  Each complete graph contributes
  L1 = lam(m,m) (B={v}, both ends of the bridge have degree m)   and   L2 = (1-D)/p (v knows, the m-1 others do not; one of them has the next bridge).
unit = L1 + L2.  If unit > 0, the sum of L along this course grows without bound with the number of complete graphs.   This is about the method of Theorem 5, not a counterexample to the bound for the mean.
usage: degree8_chain.py (table)   or   degree8_chain.py m R (whole chains with R and R+1 complete graphs, from the definition; the start is a vertex of degree one)"""
import sys
from fractions import Fraction as F
def unit(m):
    L1=F(m*m,2*m-1)-F(m+2,3);push=F(1,m);po=1-(1-F(1,m-1))*(1-push);pu=1-(1-F(1,m))*(1-push)
    none=(1-F(1,m-1))**(m-2)*(1-F(1,m))*(1-(m-1)*push);D=(m-2)*po+pu*F(4,3);p=1-none;return L1,(1-D)/p
def direct(m,r):                                      # the whole chain with r complete graphs behind a start vertex of degree 1: L(S) from the definition along the course
    n=1+r*m+1;A=[set() for _ in range(n)]
    def e(a,b):A[a].add(b);A[b].add(a)
    e(0,1)
    for q in range(r):
        o=1+q*m
        for i in range(m):
            for j in range(i):e(o+i,o+j)
        e(o+m-1,o+m)
    S={0};tot=F(0)
    while len(S)<n:
        B={v for v in range(n) if v not in S and A[v]&S};R=set(range(n))-S-B
        def none(Y):
            q=F(1)
            for v in range(n):
                if v in Y:q*=1-F(len(A[v]&S),len(A[v]))
                elif v in S and A[v]&Y:q*=1-F(len(A[v]&Y),len(A[v]))
            return q
        D=sum(1-none({v}) for v in B)+sum(1-none(A[w]&B) for w in R)*F(1,3);tot+=(1-D)/(1-none(B));S|=B
    return tot
if len(sys.argv)>1:
    m,r=map(int,sys.argv[1:3]);x=direct(m,r);y=direct(m,r+1);print(f'm={m}: sum along the course for {r}, {r+1} complete graphs {float(x):.6f}, {float(y):.6f}; difference {float(y-x):.6f}, unit {float(sum(unit(m))):.6f}, equal: {y-x==sum(unit(m))}; needed: at most -1/3')
else:
    for m in range(3,17):a,b=unit(m);print(f'm={m:2d}: loss {float(a):8.4f}  gain {float(-b):7.4f}  unit = {a+b if m<9 else ""} {float(a+b):8.4f}',"POSITIVE" if a+b>0 else '')
