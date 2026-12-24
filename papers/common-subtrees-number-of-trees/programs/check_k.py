#!/usr/bin/env python3
"""Checks for the dependence on k.  Integers only.
Words over 1..q of length 2^(k-1), k lexicographic orders with reversed letters: no set of q+1 words is
        monotone in all orders; the k caterpillars with these orders have no common subtree on q+3 leaves.
"""
import itertools
def orders(k,q):
    E=list(itertools.product((1,-1),repeat=k-1)); W=list(itertools.product(range(q),repeat=len(E)))
    key=[lambda w:w]+[(lambda i:lambda w:tuple(x*e[i] for x,e in zip(w,E)))(i) for i in range(k-1)]
    P=[]
    for f in key:
        s=sorted(range(len(W)),key=lambda a:f(W[a])); p=[0]*len(W)
        for n,a in enumerate(s): p[a]=n
        P.append(p)
    return len(W),P
def longest_monotone(n,P):
    best=1
    o=sorted(range(n),key=lambda a:P[0][a])
    for sg in itertools.product((1,-1),repeat=len(P)-1):
        L={}
        for i,b in enumerate(o):
            L[b]=1+max((L[a] for a in o[:i] if all((p[b]-p[a])*s>0 for p,s in zip(P[1:],sg))),default=0); best=max(best,L[b])
    return best
def quartet(p,Q):
    s=sorted(Q,key=lambda a:p[a]); return frozenset((frozenset(s[:2]),frozenset(s[2:])))
def common(n,P,cap):
    """largest common subtree of the caterpillars, by extension; stops at cap"""
    good={frozenset(Q) for Q in itertools.combinations(range(n),4) if len({quartet(p,Q) for p in P})==1}
    level=[frozenset(Q) for Q in good]; size=4 if level else 3
    while level and size<cap:
        nxt=set()
        for S in level:
            for x in range(n):
                if x not in S and all(frozenset(t)|{x} in good for t in itertools.combinations(S,3)): nxt.add(S|{x})
        if not nxt: break
        level=list(nxt); size+=1
    return size
if __name__=='__main__':
    print('k q n | longest set monotone in all orders | largest common subtree of the caterpillars, bound q+2')
    for k,q in ((2,2),(2,3),(2,4),(3,2),(3,3),(4,2)):
        n,P=orders(k,q); l=longest_monotone(n,P); assert l==q
        c=common(n,P,q+3) if n<=20 else '-'
        print(k,q,n,'|',l,'|',c,q+2 if c!='-' else ''); assert c=='-' or c<=q+2
    n,P=orders(3,2); P=P[:2]; l=longest_monotone(n,P); print('CONTROL one order left out, n =',n,': longest monotone set',l,'exceeds 2',l>2); assert l>2
