"""Independent exact check: builds the graph, lists all core-by-core orders by permutations, computes every rate from
A(S)=sum |N(v)-S|/d(v) with Fractions, and tests (II) by the product of the j smallest rates >= j!/N^j.
usage: unequal_orders.py a b Lmax   -> graphs, orders, pairs, violations, smallest margin ln(prod*N^j/j!) for j>=2"""
import sys
from fractions import Fraction as Q
from itertools import permutations,combinations_with_replacement as CR
from math import log
a,b,M=map(int,sys.argv[1:4]);m=a+b;gr=no=pr=viol=0;best=(9e9,);cb=(9e9,)
for A in CR(range(M+1),a):
  for B in CR(range(M+1),b):
    if sum(A)+sum(B)>M: continue
    l=A+B;gr+=1;nb={i:set(range(a,m)) if i<a else set(range(a)) for i in range(m)};k=m;lv={}
    for i in range(m):
        lv[i]=list(range(k,k+l[i]));k+=l[i]
        for u in lv[i]: nb[u]={i};nb[i].add(u)
    N=k-1;seen=set()
    for p in permutations(range(m)):
        if (p[0]<a)==(p[1]<a): continue
        key=tuple((i<a,l[i]) for i in p)
        if key in seen: continue
        seen.add(key);no+=1;S=set();R=[]
        for i in p:
            for v in [i]+lv[i]:
                if S: R.append(sum(Q(len(nb[u]-S),len(nb[u])) for u in S))
                assert not S or any(u in S for u in nb[v]);S.add(v)
        assert len(R)==N;R.sort();pd=Q(1)
        for j in range(1,N+1):
            pd*=R[j-1]*Q(N,j);pr+=1
            if pd<1: viol+=1
            if j>1 and pd<best[0]: best=(pd,j,l,p)
            if j>1:                      # the quantity of unequal_margin.cpp: (j^j/j!) / prod over ALL stages of max(1,x/rate)
                x=Q(j,N);q=Q(1)
                for i in range(1,j+1): q*=Q(j,i)
                for A_ in R:
                    if A_<x: q*=A_/x
                if q<cb[0]: cb=(q,j,l)
print(f'K_{{{a},{b}}} leaves<={M}: graphs {gr} orders {no} pairs {pr} violations {viol} smallest margin {log(best[0]):.5f} at j {best[1]} l {best[2]} (product*N^j/j! = {best[0]})')
print(f'   smallest ln(j^j/j!)-C: {log(cb[0]):.5f} at j {cb[1]} l {cb[2]} (exact {cb[0]})')
sys.exit(1 if viol else 0)
