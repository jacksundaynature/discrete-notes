# Is T(N) Hamiltonian-connected (laceable if bipartite), unless it is a single cycle or tiny?
import sys
sys.path.insert(0,sys.argv[0].rsplit('/',1)[0])
from hc import *
sys.setrecursionlimit(10000)
M=int(sys.argv[1]);L=nets(M);seen=set();st={};ex={}
for m in range(3,M+1):
    for t in L[m]:
        c=canon(t)
        if c in seen:continue
        seen.add(c);n,E=build(t)
        if len(set(map(frozenset,E)))<len(E):continue
        V=forests(n,E,False)
        if len(V)>30 or len(V)<3:continue
        A=flip(E,V)
        if all(bin(a).count('1')==2 for a in A):k='cycle'
        else:k=check(A)[0]
        st[k]=st.get(k,0)+1
        if k not in ('ok','lace','cycle'):ex.setdefault(k,[]).append((c,len(V),bool(bip(A))))
    print(m,st,flush=True)
for k,v in ex.items():print(k,len(v),v[:12])
