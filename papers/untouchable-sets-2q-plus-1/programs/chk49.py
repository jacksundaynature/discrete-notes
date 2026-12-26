"""Independent check for q = 49: GF(49) = F_7[i], i^2 = -1, elements as pairs (a,b) = a+bi (separate code from shape3pp.py).
Builds S(c,e) of Theorem 1 with c = (1,2,6), e = (1,1,-1), counts tangent lines; control: e = (1,1,1) violates (A)."""
p=7
F=[(a,b) for a in range(p) for b in range(p)];Z=(0,0);O=(1,0)
add=lambda x,y:((x[0]+y[0])%p,(x[1]+y[1])%p)
mul=lambda x,y:((x[0]*y[0]-x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0])%p)
def pw(x,n):
    r=O
    for _ in range(n):r=mul(r,x)
    return r
chi=lambda x:0 if x==Z else (1 if pw(x,24)==O else -1)   # Euler's criterion in GF(49)
NS=[x for x in F if chi(x)==-1]
def S_of(c,e):
    S={(Z,O,Z),(O,Z,Z),(Z,Z,O)}|{(O,Z,t) for t in NS}
    for ci,ei in zip(c,e):
        for y in F:
            if chi(y)==ei:S.add((O,y,mul(ci,mul(y,y))))
    return S
pts=[(Z,Z,O)]+[(Z,O,a) for a in F]+[(O,a,b) for a in F for b in F]
def tangents(S):
    t=0
    for l in pts:
        n=sum(1 for x in S if add(add(mul(x[0],l[0]),mul(x[1],l[1])),mul(x[2],l[2]))==Z)
        t+=n==1
    return t
c=((1,0),(2,0),(6,0))
S=S_of(c,(1,1,-1));print("q=49 size",len(S),"tangent lines",tangents(S))
S=S_of(c,(1,1,1));print("control e=(1,1,1): size",len(S),"tangent lines",tangents(S))
