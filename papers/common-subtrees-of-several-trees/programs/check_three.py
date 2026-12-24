#!/usr/bin/env python3
"""Check of the section on three trees.  Leaves are words of length h over 0..q-1 in lexicographic order;
delta(i,j) is the first position where they differ.  A: i|jl iff delta(i,j)<=delta(j,l), B: iff <.
Checks: (1) A and B are the trees of the nested combs of check_mast; (2) the largest set for each pair of
types; (3) exact common subtrees of the caterpillar, A and B against 3*(max(q,h+1)).  Integers only."""
from check_mast import lcomb,rcomb,power,table,chains,mast
def word(i,q,h):
    w=[]
    for _ in range(h): w.append(i%q); i//=q
    return w[::-1]
def delta(i,j,q,h):
    a,b=word(i,q,h),word(j,q,h); return next(p for p in range(h) if a[p]!=b[p])
for q,h in ((2,2),(3,2),(2,3),(3,3),(2,4),(4,2),(5,2)):
    N=q**h; T=power([lcomb(q),rcomb(q)],h); A,B=[table(d) for d in T]
    for i in range(N):
        for j in range(i+1,N):
            for l in range(j+1,N):
                x,y=delta(i,j,q,h),delta(j,l,q,h)
                assert (A[i][j]<A[j][l])==(x<=y) and (B[i][j]<B[j][l])==(x<y)
    c={s:chains([A,B],N,s) for s in ((0,0),(1,1),(0,1),(1,0))}
    assert c=={(0,0):h+1,(1,1):h+1,(0,1):max(q,2),(1,0):2}
    m=mast([A,B],N,True); assert m<=3*max(q,h+1)
    print('q,h,N =',q,h,N,'| LL,RR,LR,RL =',*c.values(),'| exact common subtree',m,'<=',3*max(q,h+1),flush=True)
q,h=4,2; T=power([lcomb(q),lcomb(q)],h); c=chains([table(d) for d in T],16,(0,0))
print('CONTROL B replaced by A: LL =',c,'exceeds h+1 =',h+1,c>h+1); assert c>h+1
