import itertools, sys, time
from functools import lru_cache
def partitions(n):                       # set partitions as restricted growth strings
    def rec(p,m):
        if len(p)==n: yield tuple(p); return
        for v in range(m+1): yield from rec(p+[v], m+(v==m))
    yield from rec([],0)
def bisim(M,S):                          # S: tuple of states of a submodel; returns state -> class
    col,ra,rb=M
    cls={s:col[s] for s in S}
    while True:
        sig={}
        for s in S:
            sig[s]=(cls[s], frozenset(cls[t] for t in S if ra[t]==ra[s]), frozenset(cls[t] for t in S if rb[t]==rb[s]))
        ids={}
        new={s:ids.setdefault(sig[s],len(ids)) for s in S}
        if len(ids)==len(set(cls.values())): return new
        cls=new
def component(M,S,w):
    col,ra,rb=M; C={w}; st=[w]
    while st:
        s=st.pop()
        for t in S:
            if t not in C and (ra[t]==ra[s] or rb[t]==rb[s]): C.add(t); st.append(t)
    return tuple(sorted(C))
@lru_cache(maxsize=None)
def ptype(M,S,w):                        # canonical form of the contraction of the generated submodel at w
    col,ra,rb=M
    C=component(M,S,w); c=bisim(M,C)
    reps={}
    for s in C: reps.setdefault(c[s],s)
    R=list(reps.values()); k=len(R)
    colr=[col[s] for s in R]
    Ea=[[any(ra[x]==ra[y] for x in C if c[x]==c[R[i]] for y in C if c[y]==c[R[j]]) for j in range(k)] for i in range(k)]
    Eb=[[any(rb[x]==rb[y] for x in C if c[x]==c[R[i]] for y in C if c[y]==c[R[j]]) for j in range(k)] for i in range(k)]
    p=list(c[s] for s in R).index(c[w])
    best=None
    for perm in itertools.permutations(range(k)):
        inv=perm
        if inv[0]!=p: continue
        key=(tuple(colr[i] for i in inv), tuple(Ea[i][j] for i in inv for j in inv), tuple(Eb[i][j] for i in inv for j in inv))
        if best is None or key<best: best=key
    return best
@lru_cache(maxsize=None)
def moves(M,S,w,ag):                     # truthful announcements of agent ag at (M|S,w), as state sets
    r=M[1+ag]; c=bisim(M,S)
    parent={s:s for s in S}
    def f(x):
        while parent[x]!=x: x=parent[x]
        return x
    for s in S:
        for t in S:
            if c[s]==c[t] or r[s]==r[t]: parent[f(s)]=f(t)
    blocks={}
    for s in S: blocks.setdefault(f(s),set()).add(s)
    mine=blocks.pop(f(w)); others=list(blocks.values())
    res=[]
    for k in range(len(others)+1):
        for comb in itertools.combinations(others,k):
            res.append(frozenset(mine.union(*comb)))
    return res
def inter(U,V): return tuple(sorted(U&V))
@lru_cache(maxsize=None)
def outcomes(M,S,w):                     # for each a-move U: set of types reachable over b-moves V
    return [frozenset(ptype(M,inter(U,V),w) for V in moves(M,S,w,1)) for U in moves(M,S,w,0)]
def minimal(sets):
    out=[]
    for s in sorted(set(sets),key=len):
        if not any(t<=s for t in out): out.append(s)
    return out
def counterexample(M,w):
    S=tuple(range(len(M[0])))
    one=minimal(outcomes(M,S,w))
    for U in moves(M,S,w,0):
        opts=[minimal(outcomes(M,inter(U,V),w)) for V in moves(M,S,w,1)]
        opts.sort(key=len)
        seen=set()
        def rec(i,Phi):
            if any(o<=Phi for o in one): return None
            if i==len(opts): return Phi
            if any(o<=Phi for o in opts[i]): return rec(i+1,Phi)   # already answered: adding nothing is best
            for o in opts[i]:
                r=rec(i+1,Phi|o)
                if r is not None: return r
            return None
        Phi=rec(0,frozenset())
        if Phi is not None: return (U,Phi)
    return None
def shapes(n):                            # one a-partition per block-size type
    seen=set()
    for p in partitions(n):
        key=tuple(sorted(p.count(i) for i in set(p)))
        if key not in seen:
            seen.add(key); yield p
def run(n,stop=False):
    P=list(partitions(n)); total=found=0; ex=None; seen=set(); t0=time.time()
    for ra in shapes(n):
        for rb in P:
            for col in P:
                M=(col,ra,rb); S=tuple(range(n))
                if len(component(M,S,0))<0: continue
                for w in range(n):
                    if len(component(M,S,w))<n or len(set(bisim(M,S).values()))<n: break
                    key=ptype(M,S,w)
                    if key in seen: continue
                    seen.add(key); total+=1
                    r=counterexample(M,w)
                    if r:
                        found+=1
                        if ex is None: ex=(M,w,sorted(r[0]))
                        if stop: return total,found,ex
            ptype.cache_clear(); moves.cache_clear(); outcomes.cache_clear()
    return total,found,ex
if __name__=="__main__":
    for n in range(1,int(sys.argv[1])+1):
        t=time.time(); total,found,ex=run(n)
        print("n=%d pointed models (connected, contracted)=%d counterexamples=%d first=%s  %.0fs"%(n,total,found,ex,time.time()-t),flush=True)
