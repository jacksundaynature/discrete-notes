"""Exact check of the local inequality for trees.  u has degree D, i children that are not leaves, of degrees x_1..x_i >= 2.  M = number of rounds until all i children know the rumour.
non-root (i<=D-1): E M <= D/3 + sum x/3 + 2(D-1-i)/3;   root (i<=D): E M <= 2D/3 + sum x/3 + 2(D-i)/3 - 1/3.      usage: local.py DMAX XMAX"""
import sys
from fractions import Fraction as F
from itertools import combinations_with_replacement as cw
from functools import lru_cache
DM,XM=map(int,sys.argv[1:3]);c={}
def chk(k,v,eq=False):b=c.setdefault(k,[0,0,0]);b[0]+=1;b[1]+=not v;b[2]+=eq
for D in range(1,DM+1):
    @lru_cache(None)
    def G(R):                                       # exact E M for the remaining children R (sorted tuple)
        if not R:return F(0)
        r=len(R);Z=F(0);p0=F(0)
        for m in range(1<<r):                       # m = children that call u
            p=F(1)
            for j in range(r):p*=F(1,R[j]) if m>>j&1 else F(R[j]-1,R[j])
            for k in range(-1,r):                   # k = child that u calls, -1: another neighbour
                q=p*(F(D-r,D) if k<0 else F(1,D));h=m|(1<<k if k>=0 else 0)
                if q==0:continue
                if h==0:p0+=q
                else:Z+=q*G(tuple(R[j] for j in range(r) if not h>>j&1))
        return (1+Z)/(1-p0)
    for i in range(1,D+1):
        for x in cw(range(2,XM+1),i):
            g=G(x)
            if i<=D-1:
                b=F(D+sum(x)+2*(D-1-i),3);chk('non-root',g<=b,g==b);chk('control non-root, bound - 1/10',g<=b-F(1,10))
                if g==b:print('equality, non-root: D',D,'x',x)
            b=F(2*D+sum(x)+2*(D-i)-1,3);chk('root',g<=b,g==b);chk('control root, bound - 1/10',g<=b-F(1,10))
            if g==b:print('equality, root: D',D,'x',x)
for k,(a,b,e) in c.items():print(f'{k:36s} tested {a:7d} failures {b} equalities {e}')
sys.exit(3 if any((b>0)!=k.startswith('control') for k,(a,b,e) in c.items()) else 0)
