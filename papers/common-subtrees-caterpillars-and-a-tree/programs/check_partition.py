#!/usr/bin/env python3
"""The partition of Section 4.  For a leaf c let B, B' be the two branches at its neighbour (all other leaves).
up(c): if a branch has a leaf <c, the other one has a leaf >c.      down(c): the same with < and > exchanged.
top(c): some branch has a decreasing chain with r-1 leaves, all <c.   bottom(c): an increasing one with leaves >c.
Here r+1 is the size of the largest agreement set.  L: up, and not (down and top);  M: up, down, top, bottom, and both
branches have smaller and larger leaves;  H: the rest.  Claims for r>=3: largest(L)<=r, largest(H)<=r, largest(M)<=r-1."""
import random,sys
from chains import Tree,edges,random_tree,pell
from check_construct import U
def partition(T,r,weak=0):
    n=T.n; Y=frozenset(range(n)); L=[];M=[];H=[]
    for c in range(n):
        v=T.adj[c][0]; Q=[T.branch(v,w,Y) for w in T.adj[v] if w!=c]
        lo=[any(x<c for x in q[2]) for q in Q]; hi=[any(x>c for x in q[2]) for q in Q]
        up=all(hi[1-i] or not lo[i] for i in(0,1)); dn=all(lo[1-i] or not hi[i] for i in(0,1)); assert up or dn
        both=all(lo) and all(hi); assert (up and dn)==(both or (lo!=hi and sum(lo)==1==sum(hi)))
        top=any(q[1][c]>=r-1+weak for q in Q); bot=any(q[0][c+1]>=r-1+weak for q in Q)
        if up and not(both and top): L.append(c)
        elif both and bot:
            M.append(c)
            if r>=3 and not weak:
                q=[q[2] for q in Q if len(q[2])==2]; assert any(min(x)<c<max(x) for x in q)
        else: H.append(c)
    return L,M,H
def big(T,Y): return T.largest(frozenset(Y)) if Y else 0
def check(T):
    r=T.largest()-1
    if r<3: return r,None
    P=partition(T,r); s=tuple(big(T,X) for X in P); assert s[0]<=r and s[1]<=r-1 and s[2]<=r,(T.E,P,s); return r,tuple(map(len,P))
def read(l):
    import ast
    sh=lambda t:t-1 if isinstance(t,int) else (sh(t[0]),sh(t[1])); n=l.count(',')+1; return Tree(n,edges(sh(ast.literal_eval(l)),n))
if __name__=='__main__':
    for r in range(3,8):
        t,n=U(r); print('tree of Section 3, r',r,'leaves',n,'(|L|,|M|,|H|)',check(Tree(n,edges(t,n)))[1],'bounds',pell(r),pell(r-1),pell(r))
    rng=random.Random(11); st={}
    for _ in range(int(sys.argv[1])):
        n=rng.randrange(5,34); T=Tree(n,random_tree(n,rng,rng.choice((0,.5,.9,1)))); r=check(T)[0]; st[r]=st.get(r,0)+1
    print('random trees by r:',sorted(st.items()),'no exception for r>=3')
    if len(sys.argv)>2:
        k=0; mx=[0,0,0]
        for l in open(sys.argv[2]):
            r,s=check(read(l)); assert r==3; k+=1; mx=[max(a,b) for a,b in zip(mx,s)]
        print('all rooted trees with 12 leaves and r=3:',k,'largest |L|,|M|,|H|',mx)
    bad=tot=0
    for _ in range(2000):   # control: r in the place of r-1 in the definitions of top and bottom
        n=rng.randrange(12,34); T=Tree(n,random_tree(n,rng,.5)); r=T.largest()-1
        if r>=3: P=partition(T,r,1); tot+=1; bad+=big(T,P[0])>r or big(T,P[2])>r or big(T,P[1])>r-1
    print('CONTROL: with chains of r instead of r-1 leaves in top and bottom:',bad,'exceptions in',tot)
