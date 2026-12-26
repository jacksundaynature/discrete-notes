"""Exact (rational) checks for the finite statements of the paper. Standard library only."""
from fractions import Fraction as Q
from itertools import product, combinations
import sys
def comps(n,k):
    if k==1: yield (n,); return
    for a in range(n+1):
        for r in comps(n-a,k-1): yield (a,)+r
def G(al,b): return tuple(b**a if a else Q(1) for a in al)
bad=0
def ck(ok,msg):
    global bad
    if not ok: bad+=1; print("FAIL",msg)
B=[Q(1,50),Q(1,5),Q(1,2),Q(9,10),Q(99,100)]
# A. q=3: the 3d consecutive pairs of types are supporting edges of the polygon (all other types strictly on one side)
n=0
for d in range(1,15):
    for b in B:
        P={al:G(al,b) for al in comps(d,3)}
        for z in range(3):
            x,y=[c for c in range(3) if c!=z]
            for a in range(d):
                t1=[0]*3;t1[x]=a;t1[y]=d-a; t2=[0]*3;t2[x]=a+1;t2[y]=d-a-1
                p,r=P[tuple(t1)],P[tuple(t2)]
                N=(p[1]*r[2]-p[2]*r[1],p[2]*r[0]-p[0]*r[2],p[0]*r[1]-p[1]*r[0])
                s={ (v>0)-(v<0) for al,g in P.items() if al not in(tuple(t1),tuple(t2)) for v in [sum(i*j for i,j in zip(N,g))]}
                ck(s in ({1},{-1}) or (d==1 and len(s)==1 and s!={0}),("edge",d,b,t1,t2)); n+=1
print("A q=3 edges checked",n)
# B. q>=4: the zero set of the functional Phi is exactly the triangle face; its centre fails the integrality condition
n=0
for q in range(4,8):
    for d in range(2,8):
        for b in B:
            w=[None,b**(-(d-2)),Q(1),Q(1)]+[Q(0)]*(q-4)
            k=[0,d-2,0,0]+[0]*(q-4)
            face=set()
            for pr in combinations((1,2,3),2):
                t=k[:]; 
                for c in pr:t[c]+=1
                face.add(tuple(t))
            g0=G(next(iter(face)),b); m=sum(w[c]*g0[c] for c in range(1,q))/g0[0]
            z={al for al in comps(d,q) for g in [G(al,b)] if sum(w[c]*g[c] for c in range(1,q))-m*g[0]==0}
            neg=[al for al in comps(d,q) for g in [G(al,b)] if sum(w[c]*g[c] for c in range(1,q))-m*g[0]<0]
            ck(z==face and not neg,("face",q,d,b)); n+=1
print("B q>=4, 0<beta<1 faces checked",n)
# C. beta=0, q>=4, 2<=d<=q-2 ; zero set is {words covering T and two of S}
n=0
for q in range(4,9):
    for d in range(2,q-1):
        T=range(4,4+d-2); w=[None]+[Q(1)]*3+[Q(3) if c in T else Q(0) for c in range(4,q)]
        face=set()
        for pr in combinations((1,2,3),2): face.add(tuple(1 if (c in pr or c in T) else 0 for c in range(q)))
        V={al:G(al,Q(0)) for al in comps(d,q)}
        val={al:sum(w[c]*g[c] for c in range(1,q))-g[0] for al,g in V.items()}
        ck(min(val.values())==0 and {al for al in val if val[al]==0}==face,("beta0",q,d)); n+=1
print("C beta=0 faces checked",n)
# D. every word selection over product supports: with 3 varying colours no product of supports with two varying coordinates stays on the face
n=0
for d in (2,3,4):
    cols=(1,2,3); subs=[s for r in (1,2,3) for s in combinations(cols,r)]
    for sup in product(subs,repeat=d):
        on=all(tuple(w.count(c)-(d-2 if c==1 else 0) for c in cols) in {(1,1,0),(1,0,1),(0,1,1)} for w in product(*sup))
        nt=sum(len(s)>1 for s in sup)
        if on:
            ck(nt<=1,("supp",d,sup)); n+=1
            # some colour has excess exactly 1 for every selection
            ck(any(all(w.count(c)-(d-2 if c==1 else 0)==1 for w in product(*sup)) for c in cols),("x=1",d,sup))
print("D support patterns on the face",n)
# E. universal fields: constant word is strictly worse than the balanced words on colours 2..q
n=0
for q in range(3,8):
    for d in range(2,9):
        for b in [Q(0)]+B:
            R={al:sum(G(al,b)) for al in comps(d,q-1)}
            m=min(R.values()); arg={a for a in R if R[a]==m}
            bal={a for a in R if max(a)-min(a)<=1}
            ck((arg==bal) if b>0 or d<=q-1 else bal<=arg,("bal",q,d,b)); ck(R[(d,)+(0,)*(q-2)]>m,("const",q,d,b)); n+=1
print("E field comparisons",n)
# F. the example of the paper, q=4 and beta=1/2, d=2..8: all patterns of supports (up to the order of the positions) inside the face
from itertools import combinations_with_replacement as cwr
b=Q(1,2); n=0
for d in range(2,9):
    fc={(d-1,1,0),(d-1,0,1),(d-2,1,1)}; g=[(Q(1),)+G(t,b) for t in sorted(fc)]
    t=[sum(x) for x in zip(*g)]; z=[x/sum(t) for x in t]
    w=(Q(-1)*(sum(x*y for x,y in zip((b**-(d-2),1,1),g[0][1:]))),b**-(d-2),Q(1),Q(1))
    ck(all(sum(x*y for x,y in zip(w,v))==0 for v in g+[z]),("ex phi",d))
    subs=[s for r in (1,2,3) for s in combinations((0,1,2),r)]; hit=0
    for sup in cwr(subs,d):
        if all((x.count(0),x.count(1),x.count(2)) in fc for x in product(*sup)):
            n+=1; const=[c for c in range(3) if len({x.count(c) for x in product(*sup)})==1]
            ks=(d-2,0,0); ok=False
            for c in const:
                e=next(product(*sup)).count(c)
                if e==ks[c]+1: ok=True; ck(b**e!=z[c+1]/z[0],("ex value",d,sup,c))
            ck(ok,("ex const",d,sup))
    print("F example d=%d Phi=(%s) z=(%s)"%(d,", ".join(map(str,w)),", ".join(map(str,z))))
print("F support patterns inside the face",n)
# controls: statements that must fail
b=Q(1,2)
R={al:sum(G(al,b)) for al in comps(3,1)}; print("control q=2 (constant word IS the minimum):",R[(3,)]==min(R.values()))
P=[G(al,b) for al in comps(4,3)]; p,r=G((0,4,0),b),G((2,2,0),b)
N=(p[1]*r[2]-p[2]*r[1],p[2]*r[0]-p[0]*r[2],p[0]*r[1]-p[1]*r[0]); s={(v>0)-(v<0) for g in P for v in [sum(i*j for i,j in zip(N,g))]}
print("control non-consecutive pair is not an edge:",s=={-1,0,1})
print("FAILURES",bad); sys.exit(bad>0)
