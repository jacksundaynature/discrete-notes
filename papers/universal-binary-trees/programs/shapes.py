#!/usr/bin/env python3
"""Counts, in data/smallest_trees_8_17.txt, the trees that are a path with smallest universal trees hanging at its vertices.
Also checks that the trees are different and have u(n) leaves. (That they are n-universal, and all of them, is the output of exact_univ2.)
usage: shapes.py"""
import os
from functools import lru_cache
u=[0,1,2,3,5,6,9,10,14,16,19,21,28,30,34,36,44,47]
def parse(s):
    st=[[]]
    for c in s:
        if c=='.': st[-1].append(())
        elif c=='(': st.append([])
        else: x=st.pop();assert len(x)==2;st[-1].append(tuple(sorted(x)))
    return st[0][0]
@lru_cache(None)
def nl(t): return 1 if not t else nl(t[0])+nl(t[1])
@lru_cache(None)
def trees(m): return frozenset([()]) if m==1 else frozenset(tuple(sorted((x,y))) for a in range(1,m//2+1) for x in trees(a) for y in trees(m-a))
@lru_cache(None)
def emb(s,t):
    if not s: return True
    if nl(s)>nl(t): return False
    return emb(s,t[0]) or emb(s,t[1]) or (emb(s[0],t[0]) and emb(s[1],t[1])) or (emb(s[0],t[1]) and emb(s[1],t[0]))
@lru_cache(None)
def smallest(t): # is t a smallest m-universal tree for some m?
    if nl(t) not in u: return False
    return all(emb(s,t) for s in trees(u.index(nl(t))))
@lru_cache(None)
def path(t): return not t or (smallest(t[0]) and path(t[1])) or (smallest(t[1]) and path(t[0]))
T={}
for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','data','smallest_trees_8_17.txt')):
    n,s=l.split();n=int(n);t=parse(s);assert t not in T.setdefault(n,set());T[n].add(t)
a=b=0
for n in sorted(T):
    assert all(nl(t)==u[n] for t in T[n]);k=sum(path(t) for t in T[n]);a+=len(T[n]);b+=k
    print('n',n,'leaves',u[n],'smallest trees',len(T[n]),'of the form',k,'others',len(T[n])-k)
print('total',a,'of the form',b,'others',a-b)
