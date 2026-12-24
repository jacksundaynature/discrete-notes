#!/usr/bin/env python3
"""CNF for the relaxation of m=4: classes of sizes a,b,c and s orders with no two leaves of one colour separated, in every order,
from two leaves not of that colour.  Symmetry: labels in a class increase in order 1; in every other order leaf 0 comes before leaf n-1.
Extra clauses (consequences of the counting in the proof), q=2^(s-1), n>3q: in every order let Z be the first class to reach q+1
leaves; before the (q+1)-st leaf of Z there are at most q leaves of each other class, and at most q leaves not in Z after it.
One selector variable for each possible (Z, counts of the other classes before that leaf); the same from the other end.
usage: sat3col_skel.py S A B C OUT.cnf   |   sat3col_skel.py --check S A B C SOLVER_OUTPUT"""
import itertools,sys
chk=sys.argv[1]=='--check'; s,a,b,c=map(int,sys.argv[1+chk:5+chk]); n=a+b+c; col=[0]*a+[1]*b+[2]*c
var={}; 
for i in range(s):
    for x in range(n):
        for y in range(x+1,n): var[i,x,y]=len(var)+1
def lt(i,x,y): return var[i,x,y] if x<y else -var[i,y,x]
def quads():
    for x,y in itertools.combinations(range(n),2):
        if col[x]!=col[y]: continue
        o=[z for z in range(n) if col[z]!=col[x]]
        for z,w in itertools.combinations(o,2):
            if col[z]==col[w] and x>z: continue
            yield x,y,z,w
if chk:
    M=set(); 
    for l in open(sys.argv[6]):
        if l[0]=='v': M|={int(t) for t in l.split()[1:]}
    O=[]
    for i in range(s):
        p=[sum(lt(i,y,x) in M for y in range(n) if y!=x) for x in range(n)]; assert sorted(p)==list(range(n)); O.append(p)
    sep=lambda p,x,y,z,w: max(p[x],p[y])<min(p[z],p[w]) or max(p[z],p[w])<min(p[x],p[y])
    print('model checked, separated quartets:',sum(all(sep(p,*q) for p in O) for q in quads()),'positions',O); sys.exit()
cl=[]; nv=len(var)
for i in range(s):
    for x,y,z in itertools.permutations(range(n),3):
        if x<y and x<z: cl.append([-lt(i,x,y),-lt(i,y,z),lt(i,x,z)])
for x in range(n-1):
    if col[x]==col[x+1]: cl.append([lt(0,x,x+1)])
for i in range(1,s): cl.append([lt(i,0,n-1)])
for x,y,z,w in quads():
    L=[]
    for i in range(s):
        r=[]
        for f in(1,-1):
            nv+=1; r.append(nv); cl.append([nv]+[-f*lt(i,p,q) for p in(x,y) for q in(z,w)])
        L.append(r)
    for e in itertools.product((0,1),repeat=s): cl.append([-L[i][e[i]] for i in range(s)])
q=2**(s-1); assert n>3*q
cls=[range(a),range(a,a+b),range(a+b,n)]
for i in range(s):
    F={}
    def first(j,t):
        """variables: x is among the first t leaves of class j in order i"""
        global nv
        if (j,t) in F: return F[j,t]
        X=cls[j]; h={}
        for x in X: nv+=1; h[x]=nv
        F[j,t]=h
        for x in X:
            for y in X:
                if x!=y: cl.append([-h[y],h[x],lt(i,y,x)])
        if t<len(X):
            for S in itertools.combinations(X,t+1): cl.append([-h[x] for x in S])
        for S in itertools.combinations(X,len(X)-t+1): cl.append([h[x] for x in S])
        return h
    for back in(0,1):
        sel=[]
        for Z in range(3):
            z=len(cls[Z]); o=[j for j in range(3) if j!=Z]
            if z<q+1: continue
            for u in range(min(q,len(cls[o[0]]))+1):
                for v in range(min(q,len(cls[o[1]]))+1):
                    if len(cls[o[0]])+len(cls[o[1]])-u-v>q: continue
                    nv+=1; e=nv; sel.append(e)
                    # the pivot is the (q+1)-st leaf of Z from the chosen end
                    k=z-q if back else q+1; f1,f0=first(Z,k),first(Z,k-1)
                    for j,w in zip(o,(u,v)):
                        m=len(cls[j]); g=first(j,m-w if back else w)
                        for x in cls[Z]:
                            for y in cls[j]: cl.append([-e,-f1[x],f0[x],-g[y],lt(i,y,x)]); cl.append([-e,-f1[x],f0[x],g[y],lt(i,x,y)])
        cl.append(sel); 
        if i==0: print('selectors',len(sel),end=' ',file=sys.stderr)
with open(sys.argv[5],'w') as g:
    g.write(f'p cnf {nv} {len(cl)}\n'); g.writelines(' '.join(map(str,x))+' 0\n' for x in cl)
