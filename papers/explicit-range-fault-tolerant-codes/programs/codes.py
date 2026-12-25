"""Definitions of the eight kinds, from the texts of AMR-2026-064, 058 and 072.  Graph = list of neighbour bit masks, S = bit mask."""
KINDS=('ID','LD','RED:IC','DET:IC','ERR:IC','RED:LD','DET:LD','ERR:LD')
pc=lambda x:bin(x).count('1')
def valid(kind,N,S,need=None):
    n=len(N);T=[(N[v]|1<<v)&S for v in range(n)];B=[N[v]&S for v in range(n)];D=[S>>v&1 for v in range(n)]
    if kind=='ID':return all(T) and len(set(T))==n
    if kind=='LD':
        X=[B[v] for v in range(n) if not D[v]];return all(X) and len(set(X))==len(X)
    low=3 if kind[:3]=='ERR' else 2
    if any(pc(t)<low for t in T):return False
    for u in range(n):
        for v in range(u):
            if kind=='RED:IC':ok=pc(T[u]^T[v])>=2
            elif kind=='ERR:IC':ok=pc(T[u]^T[v])>=3
            elif kind=='DET:IC':ok=pc(T[u]&~T[v])>=2 or pc(T[v]&~T[u])>=2
            elif kind=='ERR:LD':ok=pc((B[u]^B[v])&~(1<<u|1<<v))>=3-D[u]-D[v]
            elif kind=='RED:LD':
                if D[u] and D[v]:ok=True
                elif D[u] or D[v]:
                    a=u if D[u] else v;ok=(B[u]^B[v])&~(1<<a)!=0
                else:ok=pc(B[u]^B[v])>=2
            else:
                if D[u] and D[v]:ok=B[u]!=B[v]
                elif D[u] or D[v]:
                    a,b=(u,v) if D[u] else (v,u);ok=pc(B[b]&~B[a])>=2 or B[a]&~B[b]!=0
                else:ok=pc(B[u]&~B[v])>=2 or pc(B[v]&~B[u])>=2
            if not ok:return False
    return True
def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b
def comp(N,v,cut=()):
    """vertex set reachable from v without the edges in cut"""
    seen=1<<v;q=[v]
    while q:
        a=q.pop();m=N[a]
        for e in cut:
            if a in e:m&=~(1<<(e[0]+e[1]-a))
        m&=~seen;seen|=m;q.extend(bits(m))
    return seen
def comps(N):
    r=[];left=(1<<len(N))-1
    while left:
        c=comp(N,(left&-left).bit_length()-1);r.append(c);left&=~c
    return r
def nonbridge(N,u,v):return comp(N,u,((u,v),))>>v&1==1
def change(N,rem,add):
    N=list(N)
    for u,v in rem:
        assert N[u]>>v&1;N[u]^=1<<v;N[v]^=1<<u
    for u,v in add:
        assert u!=v and not N[u]>>v&1;N[u]|=1<<v;N[v]|=1<<u
    return N
