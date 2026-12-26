# All free trees on n vertices (level sequences, Wright-Richmond-Odlyzko-McKay via canonical forms), no libraries.
def canon(adj):
    n=len(adj)
    if n==1: return '()'
    deg=[len(a) for a in adj]; lay=[v for v in range(n) if deg[v]<=1]; left=n; d=deg[:]
    while left>2:
        left-=len(lay); nx=[]
        for v in lay:
            for u in adj[v]:
                d[u]-=1
                if d[u]==1: nx.append(u)
        lay=nx
    def enc(v,p): return '('+''.join(sorted(enc(u,v) for u in adj[v] if u!=p))+')'
    return min(enc(c,-1) for c in lay)
def trees(n):
    cur=[[[]]]
    for m in range(1,n):
        seen={}
        for adj in cur:
            for v in range(m):
                b=[a[:] for a in adj]+[[v]]; b[v].append(m)
                seen.setdefault(canon(b),b)
        cur=list(seen.values())
    return cur
def dist(adj):
    n=len(adj); D=[]
    for s in range(n):
        d=[-1]*n; d[s]=0; q=[s]
        for v in q:
            for u in adj[v]:
                if d[u]<0: d[u]=d[v]+1; q.append(u)
        D.append(d)
    return D
