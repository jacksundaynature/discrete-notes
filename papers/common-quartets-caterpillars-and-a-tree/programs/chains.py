#!/usr/bin/env python3
"""Unrooted binary trees with leaves 0..n-1; the other tree is the caterpillar with the order 0,1,...  Integers only.
Increasing chain x1<..<xa<w below a root: x1 leaves the path from the root to w first, then x2, ...; a steps."""
class Tree:
    def __init__(s,n,E):
        s.n=n; s.E=E; s.adj={}; s.memo={}
        for a,b in E: s.adj.setdefault(a,[]).append(b); s.adj.setdefault(b,[]).append(a)
    def branch(s,u,v,Y):
        """(I,D,L) for the leaves of Y behind the edge u->v: I[x], D[x] = most leaves of an increasing chain with labels
        >=x, of a decreasing chain with labels <x; L the set of leaves"""
        k=(u,v,Y)
        if k not in s.memo:
            n=s.n
            if v<n: i=v in Y; s.memo[k]=([int(i and x<=v) for x in range(n+1)],[int(i and x>v) for x in range(n+1)],frozenset([v]) if i else frozenset())
            else: a,b=[w for w in s.adj[v] if w!=u]; s.memo[k]=join(n,s.branch(v,a,Y),s.branch(v,b,Y))
        return s.memo[k]
    def ad(s,e,Y):
        """steps (a,d) of the leaves Y, rooted at the edge e"""
        I,D,L=join(s.n,s.branch(e[0],e[1],Y),s.branch(e[1],e[0],Y)); return I[0]-1,D[s.n]-1
    def largest(s,Y=None):
        """largest agreement set with at least two leaves on both sides or a single leaf at an end, over all edges"""
        Y=Y or frozenset(range(s.n)); b=min(len(Y),3)
        for u,v in s.E:
            A=s.branch(u,v,Y); B=s.branch(v,u,Y)
            for P,Q in((A,B),(B,A)):
                for x in range(s.n+1):
                    if P[1][x] and Q[0][x]: b=max(b,P[1][x]+Q[0][x])
        return b
def join(n,A,B):
    I=[0]*(n+1); D=[0]*(n+1)
    for x in range(n-1,-1,-1): I[x]=max(I[x+1],1+B[0][x+1] if x in A[2] else 1+A[0][x+1] if x in B[2] else 0,A[0][x],B[0][x])
    for x in range(1,n+1): D[x]=max(D[x-1],1+B[1][x-1] if x-1 in A[2] else 1+A[1][x-1] if x-1 in B[2] else 0,A[1][x],B[1][x])
    return I,D,A[2]|B[2]
def delannoy(a,d):
    if a<0 or d<0: return 0
    T=[[1]*(d+1) for _ in range(a+1)]
    for i in range(1,a+1):
        for j in range(1,d+1): T[i][j]=T[i-1][j]+T[i][j-1]+T[i-1][j-1]
    return T[a][d]
def pell(k):
    x,y=0,1
    for _ in range(k): x,y=y,2*y+x
    return x
def edges(t,n):
    """nested pairs -> edge list, inner nodes n, n+1, ..."""
    E=[]; nx=[n]
    def go(t):
        if isinstance(t,int): return t
        v=nx[0]; nx[0]+=1
        for c in t: E.append((v,go(c)))
        return v
    a=go(t[0]); b=go(t[1]); E.append((a,b)); return E
def random_tree(n,rng,shape):
    E=[(0,1)]; nx=n
    for l in range(2,n):
        i=rng.randrange(len(E)) if rng.random()>shape else len(E)-1-rng.randrange(min(4,len(E)))
        a,b=E[i]; E[i]=(a,nx); E+=[(nx,b),(nx,l)]; nx+=1
    p=list(range(n)); rng.shuffle(p); return [tuple(p[x] if x<n else x for x in e) for e in E]
