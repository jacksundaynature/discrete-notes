"""All trees with 3 to NMAX vertices, one per isomorphism class, in graph6 format (add a leaf in all ways, remove isomorphic copies by the canonical form at the centre).
usage: trees.py NMAX > FILE"""
import sys
def canon(n,nb):
    d=[len(x) for x in nb];L=[v for v in range(n) if d[v]<=1];left=n
    while left>2:
        left-=len(L);M=[]
        for v in L:
            for u in nb[v]:
                d[u]-=1
                if d[u]==1:M.append(u)
        L=M
    def f(v,p):return '('+''.join(sorted(f(u,v) for u in nb[v] if u!=p))+')'
    return min(f(c,-1) for c in L)
def g6(n,nb):
    b=[int(i in nb[j]) for j in range(1,n) for i in range(j)];b+=[0]*(-len(b)%6)
    return chr(63+n)+''.join(chr(63+int(''.join(map(str,b[i:i+6])),2)) for i in range(0,len(b),6))
T=[[{1},{0}]]
for n in range(3,int(sys.argv[1])+1):
    seen={}
    for t in T:
        for v in range(n-1):
            u=[set(x) for x in t]+[{v}];u[v].add(n-1);seen.setdefault(canon(n,u),u)
    T=list(seen.values());print(n,len(T),file=sys.stderr)
    for t in T:print(g6(n,t))
