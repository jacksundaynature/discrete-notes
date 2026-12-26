import sys
def enc(adj,r,p): return '('+''.join(sorted(enc(adj,c,r) for c in adj[r] if c!=p))+')'
def canon(par):
    n=len(par); adj=[[] for _ in range(n)]
    for i in range(1,n): adj[i].append(par[i]); adj[par[i]].append(i)
    alive=set(range(n)); deg=[len(a) for a in adj]
    while len(alive)>2:
        lv=[v for v in alive if deg[v]<=1]
        for v in lv:
            alive.discard(v)
            for w in adj[v]: deg[w]-=1
    return max(enc(adj,c,-1) for c in alive)
L=[(-1,)]
for n in range(2,int(sys.argv[1])+1):
    D={}
    for t in L:
        for p in range(n-1): u=t+(p,); D.setdefault(canon(u),u)
    L=list(D.values()); print('trees',n,len(L),file=sys.stderr)
    if n>=8:
        for t in L: print(n,*t[1:])
