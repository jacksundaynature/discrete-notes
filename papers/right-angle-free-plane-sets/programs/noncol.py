"""Independent (field.py) check: does a non-collinear right-angle-free q-set exist?  Loop over third points off the line
through (0,0) and a second point; normalisation by translation only (first point (0,0), minimal index)."""
import sys
from field import GF
from verify import form,right_angles,vsub
q=int(sys.argv[1]);typ=sys.argv[2];F=GF(q);B=form(F,typ);z=F.zero
P=[(a,b) for a in F.els for b in F.els];N=len(P);ix={p:i for i,p in enumerate(P)}
def ra(X,Y,Z): return B(vsub(F,Y,X),vsub(F,Z,X))==z
mask={}
for i in range(N):
    for j in range(i+1,N):
        m=0
        for k in range(N):
            if k not in(i,j) and (ra(P[i],P[j],P[k]) or ra(P[j],P[i],P[k]) or ra(P[k],P[i],P[j])): m|=1<<k
        mask[i,j]=mask[j,i]=m
def col(S):
    a,b=P[S[0]],P[S[1]];u=vsub(F,b,a)
    return all(F.mul(u[0],vsub(F,P[s],a)[1])==F.mul(u[1],vsub(F,P[s],a)[0]) for s in S[2:])
nodes=0
def rec(S,c):
    global nodes;nodes+=1
    if len(S)==q: return None if col(S) else S
    while c and len(S)+bin(c).count('1')>=q:
        x=(c&-c).bit_length()-1;c&=c-1;d=c
        for s in S:d&=~mask[x,s]
        r=rec(S+[x],d)
        if r:return r
r=rec([0],((1<<N)-1)&~1)   # translation: the smallest-index point need not be 0, but any set contains a point movable to 0
print(q,typ,'NONCOLLINEAR' if r else 'only lines',[P[i] for i in r] if r else '', 'check',len(right_angles(F,B,[P[i] for i in r])) if r else '','nodes',nodes)
