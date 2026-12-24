#!/usr/bin/env python3
"""The lower bound: R(a,d) with D(a,d) leaves and U(r) with p_(r+1) leaves.  Control: the middle part put at the wrong place."""
import itertools
from chains import Tree,edges,delannoy,pell
def R(a,d,s,wrong=False):
    if a==0 or d==0: return s,1
    if wrong: A,n1=R(a,d-1,s,1); H,n3=R(a-1,d,s+n1,1); M,n2=R(a-1,d-1,s+n1+n3,1)
    else: A,n1=R(a,d-1,s); M,n2=R(a-1,d-1,s+n1); H,n3=R(a-1,d,s+n1+n2)
    return ((A,H),M),n1+n2+n3
def U(r,wrong=False):
    s=0; t=None
    for j in range(r+1): b,n=R(r-j,j,s,wrong); t=b if t is None else (t,b); s+=n
    return t,s
def brute(t,n):
    """largest agreement set from the definition (quartets), by extension; does not use chains.py"""
    C=[]
    def go(t):
        s={t} if isinstance(t,int) else go(t[0])|go(t[1]); C.append(s); return s
    go(t); good={q for q in itertools.combinations(range(n),4) if any([x in c for x in q] in([1,1,0,0],[0,0,1,1]) for c in C)}; best=[3]
    def ext(S,cand):
        best[0]=max(best[0],len(S))
        for i,x in enumerate(cand):
            if len(S)+len(cand)-i<=best[0]: return
            ext(S+[x],[y for y in cand[i+1:] if all((p,q,x,y) in good for p,q in itertools.combinations(S,2))])
    ext([],list(range(n))); return best[0]
if __name__=='__main__':
    for a in range(1,6):
        for d in range(1,6):
            t,n=R(a,d,0); E=edges(t,n); assert n==delannoy(a,d) and Tree(n,E).ad(E[-1],frozenset(range(n)))==(a,d)
    print('R(a,d): D(a,d) leaves, a and d steps, for 1<=a,d<=5')
    for r in range(2,8):
        t,n=U(r); assert n==pell(r+1); k=Tree(n,edges(t,n)).largest(); assert k==r+1
        print('m',r+2,'leaves',n,'largest agreement set',k,'(from the definition: %s)'%(brute(t,n) if n<=70 else 'not computed'))
    for r in range(3,6):
        t,n=U(r,True); print('CONTROL m',r+2,'leaves',n,'largest agreement set',Tree(n,edges(t,n)).largest())
