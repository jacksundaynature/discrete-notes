"""Two memory states for Adam, k=3, acyclic: builds the states of the proof in AMR-2026-205 and checks them.
The case label is recorded only when a_r is early: I or II says whether pq is winnable at a_q, q and p whether
pr and qr are winnable at a_r.  The label is not used by the construction (which computes its own flags).
usage: construct.py seed games [nmax].  Standard library only.
For every vertex v two families of color sets F[v][0], F[v][1] are fixed, by the rules of the proof.  The
program asserts that (1) each family is jointly winnable, (2) for every reachable pair (vertex, state), with one
selected Adam move and every Eve move, the pushed family is covered by a family at the target, and (3) on every
reachable triple (vertex, state, colors really visited) the visited set is never all three colors.  A game whose
start set is already decided is skipped after the case count."""
import random, sys
from functools import lru_cache
from collections import Counter
ALL=7
def analyse(n,own,col,succ):
    des=[set() for _ in range(n)]
    for v in range(n-2,-1,-1):
        for w in succ[v]: des[v]|={w}|des[w]
    red=lambda F: frozenset(S for S in F if not any(S!=T and S&T==S for T in F))
    @lru_cache(None)
    def jw(v,F):                       # Adam wins from v against all visited sets in F at once
        if ALL in F: return False
        if succ[v]==[v] or not F: return True
        r=(jw(w,red({S|col[w] for S in F})) for w in succ[v])
        return any(r) if own[v] else all(r)
    return des,red,jw
def run(n,own,col,succ,stat):
    des,red,jw=analyse(n,own,col,succ); one=lambda v,S: jw(v,frozenset([S]))
    if not one(0,col[0]): return None
    V=[[v for v in range(n) if col[v]==1<<c] for c in range(3)]
    Z=lambda v,c: one(v,ALL&~(1<<c))   # Adam can avoid color c after v
    two=all(len(x)==2 for x in V); case='a_r not early or a color with fewer than two vertices'
    if two:
        a=[x[0] for x in V]; b=[x[1] for x in V]
        p,q,r=sorted(range(3),key=lambda c:a[c]); P,Q,R=1<<p,1<<q,1<<r
        m=sorted(range(3),key=lambda c:b[c])[1]; M=1<<m
    early=lambda v: two and all(x in des[v] for x in b)
    if two and any(early(v) and a[r] in [u for u in range(n) if v==u or v in des[u]] for v in range(n)):
        case='I' if Z(a[q],r) else 'II'
        case+=(' q' if Z(a[r],q) else '')+(' p' if Z(a[r],p) else '')
    stat[case]+=1
    caseI=two and early(a[q]) and Z(a[q],r)
    rq=two and early(a[r]) and Z(a[r],q); rp=two and early(a[r]) and Z(a[r],p)
    def undecided(v,S): return all(S>>c&1 or any(x in des[v] for x in V[c]) for c in range(3))
    def push(F,w):
        A=sum(1<<c for c in range(3) if any(x==w or w in des[x] for x in V[c]))
        G=red({(S|col[w])&A for S in F})   # colors really visited at w are colors of ancestors of w
        if early(w):
            if w==a[q] and caseI: G=frozenset([P|Q])
            if w==a[r] and G==frozenset([R]):
                if rq: G=frozenset([P|R])
                elif rp and not caseI: G=frozenset([Q|R])
        return red({S for S in G if undecided(w,S)})
    def first(v,L):
        for S in L:
            if S&col[v]==col[v] and one(v,S): return [frozenset([S])]
        return []
    F=[]
    for v in range(n):
        if early(v):
            isR=v==a[r] or v in des[a[r]]
            if caseI:
                g=first(v,[P|Q])+first(v,[P|R] if rq else [R]) if rq else first(v,[P|Q,P,0])+first(v,[R])
                if rq and not g: g=first(v,[P,0])
            elif rq or rp:
                g=first(v,([P|R] if rq else [])+[P])+first(v,([Q|R] if rp else [])+[Q])
                if not g: g=first(v,[0])
            elif isR:
                L=[S for S in (P,Q,R) if S!=M and S&col[v]==col[v] and one(v,S)]
                g=([frozenset(L)] if L else [])+first(v,[M])
                if not g: g=first(v,[0])
            else:
                g=first(v,[P])+first(v,[Q])
                if not g: g=first(v,[0])
        else:
            anc=[c for c in range(3) if any(x==v or v in des[x] for x in V[c])]
            T=[S for S in range(ALL) if all(c in anc for c in range(3) if S>>c&1) and S&col[v]==col[v] and undecided(v,S) and one(v,S)]
            A=red(T); assert len(A)<=2,('late',v,A)
            g=[A] if not A or jw(v,A) else [frozenset([S]) for S in sorted(A)]
        assert len(g)<=2 and all(jw(v,x) for x in g),('family',case,v,g)
        F.append(g or [frozenset()])
    cover=lambda G,H: all(any(S&T==S for T in H) for S in G)
    def state(G,w):
        for i,H in enumerate(F[w]):
            if cover(G,H): return i
        raise AssertionError(('push',case,w,G,F[w]))
    mu={};nu={}
    start=push(frozenset([0]),0) ; q0=state(start,0) if start else -1
    if q0<0: return case
    todo=[(0,q0)];seen=set(todo)
    while todo:
        v,i=todo.pop()
        if succ[v]==[v]: continue
        ws=succ[v]
        if own[v]:
            ws=[next(w for w in ws if jw(w,red({S|col[w] for S in F[v][i]})))]; nu[v,i]=ws[0]
        for w in ws:
            G=push(F[v][i],w); j=state(G,w); mu[v,i,w]=j
            if (w,j) not in seen: seen.add((w,j)); todo.append((w,j))
    todo=[(0,q0,col[0])];S3=set(todo)
    while todo:
        v,i,S=todo.pop(); assert S!=ALL,('lost',case)
        if succ[v]==[v]: continue
        for w in ([nu[v,i]] if own[v] else succ[v]):
            t=(w,mu[v,i,w],S|col[w])
            if t not in S3: S3.add(t); todo.append(t)
    return case
def game(rng,nmax):
    n=rng.randint(9,nmax); own=[int(rng.random()<rng.choice((.3,.5))) for _ in range(n)]; own[-1]=0; col=[0]*n
    if rng.random()<.6:                # the a's before the b's
        c=rng.randint(4,n-5); X=rng.sample(range(0,c),3); Y=rng.sample(range(c,n-1),3)
    else: X=rng.sample(range(n-1),6); X,Y=X[:3],X[3:]
    for i in range(3): col[X[i]]=col[Y[i]]=1<<i
    pr=rng.choice((.15,.25,.4))
    succ=[[j for j in range(i+1,n) if rng.random()<pr*(2 if j-i<4 else .6)] or [rng.randrange(i+1,min(n,i+4))] for i in range(n-1)]+[[n-1]]
    return n,own,col,succ
if __name__=='__main__':
    rng=random.Random(int(sys.argv[1])); N=int(sys.argv[2]); nm=int(sys.argv[3]) if len(sys.argv)>3 else 15
    stat=Counter(); won=0
    for t in range(N):
        g=game(rng,nm)
        try: won+=run(*g,stat) is not None
        except AssertionError as e: print('FAIL',e,g); sys.exit(1)
    print('games',N,'Adam wins',won,'cases',dict(sorted(stat.items()))); print('ALL OK')
