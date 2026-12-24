# Exact enumeration for Lemma 3.1 (small degrees).  Exit status 3 if a value is negative.
# f(D)=(1/3)sum(D_i+1)-sum_m 1/(m/d+sum_{i<=m}1/D_i), d=c+1, D descending.
import sys
from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr
def f(L):
    c=len(L);d=c+1;s=0;t=0
    for D in sorted(L,reverse=True): t+=F(1,D)+F(1,d);s+=1/t
    return F(sum(L)+c,3)-s
neg=0
for c,M in ((1,200),(2,120),(3,40),(4,20),(5,14),(6,10)):
    v=sorted((f(L),L[::-1]) for L in cwr(range(1,M+1),c));neg+=sum(x<0 for x,_ in v);print('c=%d D<=%d: min'%(c,M),[(str(x),L) for x,L in v[:5]],'negative:',sum(x<0 for x,_ in v),flush=True)
sys.exit(3 if neg else 0)
