# Generate shapes by edge insertion, then pair tips and permute colors.
from itertools import permutations, product
from collections import Counter

def link(g,u,v):
    g.setdefault(u,set()).add(v)
    g.setdefault(v,set()).add(u)
def unlink(g,u,v):
    g[u].remove(v)
    g[v].remove(u)
def copy(g):
    return {v:a.copy() for v,a in g.items()}
def put(g,u,v,w,i):
    unlink(g,u,v)
    for x in (u,v,i):link(g,x,w)
def key(g,colors):
    # Parentheses delimit internal vertices. The minimum forgets the root.
    def rec(u,p):
        if u in colors:return colors[u]
        return '('+''.join(sorted(rec(v,u) for v in g[u] if v!=p))+')'
    return min(rec(u,None) for u in g if u not in colors)
def edges(g):
    return [(u,v) for u in g for v in g[u] if u<v]
def shapes():
    G={0:{1},1:{0}}
    L=[G]
    for i in range(2,8):
        D={}
        for g in L:
            for u,v in edges(g):
                h=copy(g)
                put(h,u,v,10+i,i)
                D[key(h,{j:'a' for j in range(i+1)})]=h
        L=list(D.values())
    return L
def match(S):
    if not S:
        yield ()
        return
    for y in S[1:]:
        for m in match([z for z in S[1:] if z!=y]):
            yield ((S[0],y),)+m
def good(g,c):
    # Join tips of like color. Require connectivity after each tree-edge removal.
    d=copy(g)
    for a in 'ABCD':
        p=[v for v in c if c[v]==a]
        if p:link(d,*p)
    for u,v in edges(g):
        if len(g[u])==1 or len(g[v])==1:continue
        seen={u}
        q=[u]
        while q:
            w=q.pop()
            for z in d[w]-seen:
                if (w,z)!=(u,v):
                    q.append(z)
                    seen.add(z)
        if v not in seen:return False
    return True
def remove(g,c,a):
    # Each deletion removes a tip and splices its two remaining branches.
    h=copy(g)
    b=c.copy()
    for i in [j for j in c if c[j]==a]:
        u,=h.pop(i)
        del b[i]
        h[u].remove(i)
        v,w=h.pop(u)
        h[v].remove(u)
        h[w].remove(u)
        link(h,v,w)
    return key(h,b) if good(h,b) else '-'
def mark(g,e):
    h=copy(g)
    put(h,*e,30,8)
    return h
def main():
    L=shapes()
    cnt=Counter()
    seen=set()
    for g in L:
        for M in match(list(range(8))):
            c={v:a for pair,a in zip(M,'ABCD') for v in pair}
            if not good(g,c):continue
            if key(g,c) in seen:continue
            variants={key(g,{v:a for pair,a in zip(M,P) for v in pair}) for P in permutations('ABCD')}
            seen.update(variants)
            # Each distinct naming has the same number of placement orbits.
            weight=len(variants)
            cnt['types']+=1
            cnt['colored']+=weight
            E=edges(g)
            singleton={e:key(mark(g,e),c|{8:'X'}) for e in E}
            signatures={}
            for e,f in product(E,repeat=2):
                h=mark(g,e)
                # On a shared edge, insert Y on either side of the X vertex.
                choices = [f] if f != e else [(e[0], 30), (30, e[1])]
                for d in choices:
                    t=copy(h)
                    put(t,*d,31,9)
                    C=c|{8:'X',9:'Y'}
                    full=key(t,C)
                    if full in signatures:continue
                    cards = tuple(remove(t, C, a) for a in 'ABCD')
                    signatures[full] = (singleton[e], singleton[f], cards)
            S=list(signatures.values())
            cnt['orbits']+=weight*len(S)
            cnt['extra']+=weight*(len(S)-len(set(s[:2] for s in S)))
            cnt['no singles']+=weight*(len(S)-len(set(s[2] for s in S)))
            cnt['collisions']+=weight*(len(S)-len(set(S)))
            for s in S:cnt['clean',4-s[2].count('-')]+=weight
    print('uncoloured shapes', len(L))
    print('types up to colour permutation', cnt['types'])
    print('cores', cnt['colored'])
    print('placement orbits', cnt['orbits'])
    for j in range(5):
        print('clean deletions', j, cnt['clean', j])
    print('excess with both singletons and all deletion entries', cnt['collisions'])
    print('excess without singletons', cnt['no singles'])
    print('excess without deletions', cnt['extra'])
    assert cnt['collisions'] == 0
main()
