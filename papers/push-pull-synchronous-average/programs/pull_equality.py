"""Exact mean time for pull only on the path x_1..x_n and on the path with the additional edge x_{n-2}x_n, started at x_1; both must be 2n-3 (n = 4,...,8).
Control: the same two graphs started at x_2 must not have this value.  Exit status 3 if a value is wrong."""
import sys
from fractions import Fraction as F
from itertools import combinations
def pull(n,E,s):
    nb=[{b for a,b in E if a==v}|{a for a,b in E if b==v} for v in range(n)];m={}
    def g(S):
        if len(S)==n:return F(0)
        if S in m:return m[S]
        B=[v for v in range(n) if v not in S and nb[v]&S];p0=1;z=F(0)
        for r in range(len(B)+1):
            for H in combinations(B,r):
                p=F(1)
                for v in B:
                    x=F(len(nb[v]&S),len(nb[v]));p*=x if v in H else 1-x
                if not r:p0=p
                elif p:z+=p*g(S|set(H))
        m[S]=(1+z)/(1-p0);return m[S]
    return g(frozenset([s]))
bad=0
for n in range(4,9):
    P=[(i,i+1) for i in range(n-1)];Q=P+[(n-3,n-1)];a=[pull(n,G,s) for s in (0,1) for G in (P,Q)];bad+=a[0]!=2*n-3 or a[1]!=2*n-3 or a[2]==2*n-3 or a[3]==2*n-3
    print(f'n {n} 2n-3 = {2*n-3}  from x_1: path {a[0]}, with the edge {a[1]}  control, from x_2: {a[2]}, {a[3]}')
sys.exit(3 if bad else 0)
