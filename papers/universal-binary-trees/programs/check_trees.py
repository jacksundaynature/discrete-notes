#!/usr/bin/env python3
"""Checks directly that the trees in data/minimal_trees.txt and data/trees_18_20.txt are n-universal.
For every vertex v of the tree, bottom up, it computes which binary trees with at most n leaves are induced below v.
usage: check_trees.py [control]   (control: one leaf is removed from the trees for n = 12, 18, 19, 20; the check must fail)"""
import os,sys
CONTROL=sys.argv[1:]==['control'];here=os.path.dirname(os.path.abspath(__file__));bad=0
A=[-1];B=[-1];start=[0,0,1] # shapes, numbered by the number of leaves; shape i>0 has the children A[i], B[i]
def shapes(n):
    while len(start)<n+2:
        m=len(start)-1
        for a in range(1,m//2+1):
            for x in range(start[a],start[a+1]):
                for y in range(x if 2*a==m else start[m-a],start[m-a+1]): A.append(x);B.append(y)
        start.append(len(A))
def parse(s):
    st=[[]]
    for c in s:
        if c=='.': st[-1].append(())
        elif c=='(': st.append([])
        else:
            x=st.pop();assert len(x)==2;st[-1].append(tuple(sorted(x)))
    assert len(st)==1 and len(st[0])==1
    return st[0][0]
def leaves(t): return 1 if not t else leaves(t[0])+leaves(t[1])
def below(t,K,memo):
    if t in memo: return memo[t]
    r=bytearray(K);r[0]=1
    if t:
        x=below(t[0],K,memo);y=below(t[1],K,memo)
        for i in range(1,K):
            p=A[i];q=B[i]
            if x[i] or y[i] or (x[p] and y[q]) or (x[q] and y[p]): r[i]=1
    memo[t]=r;return r
for name in ('minimal_trees.txt','trees_18_20.txt'):
    for line in open(os.path.join(here,'..','data',name)):
        n,m,s=line.split();n=int(n);m=int(m)
        if CONTROL:
            if n not in (12,18,19,20): continue
            s=s.replace('(..)','.',1);m-=1
        t=parse(s);assert leaves(t)==m
        shapes(n);r=below(t,start[n+1],{});miss=sum(1 for i in range(start[n],start[n+1]) if not r[i])
        bad+=miss>0;print('n',n,'leaves',m,'n-leaf trees',start[n+1]-start[n],'missing',miss,'' if not miss else 'FAIL',flush=True)
print('ALL OK' if not bad else f'{bad} FAILURES');sys.exit(bad>0)
