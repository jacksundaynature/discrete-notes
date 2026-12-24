#!/usr/bin/env python3
"""CNF for m=4: a binary tree with a vertex whose three parts have a,b,c leaves, and s orders, with no common quartet.
The three rooted parts are given by rooted triples with the 4-leaf consistency rules; quartets of the tree follow from them.  Symmetry: labels in a class increase in order 1; in every other order leaf 0 comes before leaf n-1.
usage: sat4.py S A B C OUT.cnf   |   sat4.py --check S A B C SOLVER_OUTPUT"""
import itertools,sys
chk=sys.argv[1]=='--check'; s,a,b,c=map(int,sys.argv[1+chk:5+chk]); n=a+b+c; col=[0]*a+[1]*b+[2]*c
var={}; 
for i in range(s):
    for x in range(n):
        for y in range(x+1,n): var[i,x,y]=len(var)+1
def lt(i,x,y): return var[i,x,y] if x<y else -var[i,y,x]
def tr(x,y,z):
    """variable: xy|z in the rooted part containing x,y,z"""
    k=('t',min(x,y),max(x,y),z)
    if k not in var: var[k]=len(var)+1
    return var[k]
parts=[range(0,a),range(a,a+b),range(a+b,n)]
for P in parts:
    for x,y,z in itertools.combinations(P,3): tr(x,y,z),tr(x,z,y),tr(y,z,x)
def inner():
    """quartets xy|zw that depend on the rooted parts: (quartet, list of literals that imply it)"""
    for P in parts:
        for t in itertools.combinations(P,3):
            for z in t:
                x,y=[u for u in t if u!=z]
                for w in range(n):
                    if w not in P: yield (x,y,z,w),[tr(x,y,z)]
        for f in itertools.combinations(P,4):
            for x,y in itertools.combinations(f,2):
                z,w=[u for u in f if u not in(x,y)]; yield (x,y,z,w),[tr(x,y,z),tr(x,y,w)]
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
    def newick(P):
        if len(P)==1: return P[0]
        # split at the root: x,y on the same side iff xy|z for some z
        g=[P[0]]; ch=True
        while ch:
            ch=False
            for y in P:
                if y not in g and any(tr(x,y,z) in M for x in g for z in P if z!=x and z!=y): g.append(y); ch=True
        r=[y for y in P if y not in g]; assert r
        return (newick(g),newick(r))
    t=tuple(newick(list(P)) for P in parts); D={}
    def rec(t,d):
        if isinstance(t,int): return [t]
        S=[rec(u,d+1) for u in t]
        for A,B in itertools.combinations(S,2):
            for x in A:
                for y in B: D[x,y]=D[y,x]=d
        return sum(S,[])
    rec((t[0],(t[1],t[2])),0); bad=0
    for x,y,z,w in itertools.combinations(range(n),4):
        for p,q,r,u in((x,y,z,w),(x,z,y,w),(x,w,y,z)):
            if D[p,q]+D[r,u]>max(D[p,r]+D[q,u],D[p,u]+D[q,r]): bad+=all(sep(o,p,q,r,u) for o in O)
    print('model checked from the tree and orders alone, common quartets:',bad,'tree',t,'orders',[sorted(range(n),key=o.__getitem__) for o in O]); sys.exit()
cl=[]; nv=len(var)
for i in range(s):
    for x,y,z in itertools.permutations(range(n),3):
        if x<y and x<z: cl.append([-lt(i,x,y),-lt(i,y,z),lt(i,x,z)])
for x in range(n-1):
    if col[x]==col[x+1]: cl.append([lt(0,x,x+1)])
for i in range(1,s): cl.append([lt(i,0,n-1)])
for P in parts:
    for x,y,z in itertools.combinations(P,3):
        v=[tr(x,y,z),tr(x,z,y),tr(y,z,x)]; cl.append(v); cl+=[[-v[0],-v[1]],[-v[0],-v[2]],[-v[1],-v[2]]]
    for x,y,z,w in itertools.permutations(P,4):
        cl.append([-tr(x,y,z),-tr(x,w,z),tr(y,w,z)]); cl.append([-tr(x,y,z),-tr(x,w,y),tr(y,w,z)]); cl.append([-tr(x,y,z),-tr(x,w,y),tr(x,w,z)])
        cl.append([-tr(x,y,z),-tr(z,w,y),tr(x,y,w)]); cl.append([-tr(x,y,z),-tr(z,w,y),tr(z,w,x)])
for (x,y,z,w),lits in [(q,[]) for q in quads()]+list(inner()):
    L=[]
    for i in range(s):
        r=[]
        for f in(1,-1):
            nv+=1; r.append(nv); cl.append([nv]+[-f*lt(i,p,q) for p in(x,y) for q in(z,w)])
        L.append(r)
    for e in itertools.product((0,1),repeat=s): cl.append([-L[i][e[i]] for i in range(s)]+[-t for t in lits])
with open(sys.argv[5],'w') as g:
    g.write(f'p cnf {nv} {len(cl)}\n'); g.writelines(' '.join(map(str,x))+' 0\n' for x in cl)
