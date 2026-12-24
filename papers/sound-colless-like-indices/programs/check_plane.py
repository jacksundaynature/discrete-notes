#!/usr/bin/env python3
"""Checks for Section 5 of paper.md (exact arithmetic, standard library).
python3 check_plane.py            all claims; the last line must be ALL OK
python3 check_plane.py control    false versions of the claims; all lines must be FAIL"""
import sys
from fractions import Fraction as Q
from collections import Counter
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def t(name,ok,info=''):
    c[name]+=1
    if not ok:
        bad[name]+=1
        if bad[name]==1: print('FAIL',name,info)
def disjoint(p,d,q,e):
    """squares with corners p, q and sides 1/d, 1/e"""
    return any(p[i]+Q(1,d)<=q[i] or q[i]+Q(1,e)<=p[i] for i in (0,1))
def rows(d):
    k=d.bit_length()-1;return (Q(d-2**k,2**k),1-Q(2,2**k))
def rows_wrong(d):
    """all rows at the same height"""
    k=d.bit_length()-1;return (Q(d-2**k,2**k),Q(0))
def squares(name,g,N):
    P={d:g(d) for d in range(2,N+1)}
    for d in P:
        t(name+': inside the unit square',min(P[d])>=0 and max(P[d])+Q(1,d)<=1,d)
        for e in range(2,d): t(name+': disjoint',disjoint(P[d],d,P[e],e),(e,d))
def words(name,g,X,N):
    """words over 2..N with at most X leaves: (n, n*x) must be different"""
    L=[[] for _ in range(X+1)];L[1]=[((),Q(0),Q(0))];tot=0
    for n in range(1,X+1):
        seen={}
        for w,a,b in L[n]:
            tot+=1;t(name+': different words, different (n,x)',(a,b) not in seen,(n,seen.get((a,b)),w));seen[a,b]=w
            for d in range(2,min(N,X//n)+1):
                p,q=g(d);L[n*d].append((w+(d,),a+n*d*p,b+n*d*q))
        L[n]=None
    if not CONTROL: print(name+':',tot,'words with at most',X,'leaves, letters up to',N)
def R(d): return sum((-(-d//e)+1)**2 for e in range(2,d))
# the first free grid square in lexicographic order, d=2,...,26
TABLE={}
for d in range(2,27):
    for m in range(d*d):
        p=(Q(m//d,d),Q(m%d,d))
        if all(disjoint(p,d,(Q(a,e),Q(b,e)),e) for e,(a,b) in TABLE.items()):
            TABLE[d]=(m//d,m%d);break
    else: t('table: free square',False,d)
def grid(d): return (Q(TABLE[d][0],d),Q(TABLE[d][1],d))
if CONTROL:
    squares('rows at the same height',rows_wrong,40);words('rows at the same height',rows_wrong,300,300)
    for d in range(20,27): t('R(d)<d^2 already for d>=20',R(d)<d*d,(d,R(d),d*d))
    TABLE[7]=(0,0);squares('table with a wrong entry',grid,26)
    print('control:',dict(bad));sys.exit(1)
squares('rows',rows,400);words('rows',rows,1500,1500)
print('table (d,a,b):',' '.join('(%d,%d,%d)'%((d,)+TABLE[d]) for d in TABLE))
squares('table',grid,26);words('table',grid,1500,26)
for d in range(27,3001): t('R(d)<d^2 for 27<=d<=3000',R(d)<d*d,d)
print('R(26) =',R(26),'and 26^2 =',26*26)
print('ALL OK' if not bad else 'FAILURES',sum(c.values()));print(dict(c));sys.exit(bool(bad))
