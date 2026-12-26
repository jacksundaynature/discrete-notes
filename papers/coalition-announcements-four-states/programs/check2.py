"""Second, independent check of Conjecture 1: no canonical forms and no partition refinement.
Definable sets = closure of the atom extensions under complement, intersection, K_a, K_b.
All models with at most 4 states (every pair of partitions, every valuation type, every state).
python3 check2.py N [all]"""
import sys
from functools import lru_cache
def partitions(n):
    def rec(p,m):
        if len(p)==n: yield tuple(p); return
        for v in range(m+1): yield from rec(p+[v], m+(v==m))
    yield from rec([],0)
def K(M,S,ag,X):
    r=M[1+ag]; return frozenset(s for s in S if all(t in X for t in S if r[t]==r[s]))
@lru_cache(maxsize=None)
def definable(M,S):
    col=M[0]
    D={frozenset(S),frozenset()}|{frozenset(s for s in S if col[s]==c) for c in set(col)}
    while True:
        new=set()
        for X in D:
            new.add(S-X); new.add(K(M,S,0,X)); new.add(K(M,S,1,X))
            for Y in D: new.add(X&Y)
        if new<=D: return frozenset(D)
        D|=new
@lru_cache(maxsize=None)
def moves(M,S,w,ag):
    return tuple({K(M,S,ag,X) for X in definable(M,S) if w in K(M,S,ag,X)})
@lru_cache(maxsize=None)
def bisimilar(M,S,w,T,v):
    col,ra,rb=M
    Z={(s,t) for s in S for t in T if col[s]==col[t]}
    while True:
        def ok(s,t,r):
            L=[x for x in S if r[x]==r[s]]; R=[y for y in T if r[y]==r[t]]
            return all(any((x,y) in Z for y in R) for x in L) and all(any((x,y) in Z for x in L) for y in R)
        Z2={(s,t) for s,t in Z if ok(s,t,ra) and ok(s,t,rb)}
        if Z2==Z: return (w,v) in Z
        Z=Z2
def counterexample(M,w,n):
    S=frozenset(range(n))
    reps=[]                                   # representatives of pointed-model types met for (M,w)
    def typ(T):
        for i,R in enumerate(reps):
            if bisimilar(M,T,w,R,w): return i
        reps.append(T); return len(reps)-1
    def outs(N): return [frozenset(typ(U&V) for V in moves(M,N,w,1)) for U in moves(M,N,w,0)]
    one=outs(S)
    for U in moves(M,S,w,0):
        opts=[set(outs(U&V)) for V in moves(M,S,w,1)]
        seen=set()
        def rec(i,Phi):
            if any(o<=Phi for o in one): return False
            if i==len(opts): return True
            if (i,Phi) in seen: return False
            seen.add((i,Phi))
            return any(rec(i+1,Phi|o) for o in opts[i])
        if rec(0,frozenset()): return True
    return False
def main(n,stop):
    P=list(partitions(n)); total=found=0
    for ra in P:
        for rb in P:
            for col in P:
                M=(col,ra,rb)
                for w in range(n):
                    total+=1
                    if counterexample(M,w,n):
                        found+=1
                        if stop: print("first counterexample:",M,w); return total,found
                definable.cache_clear(); moves.cache_clear(); bisimilar.cache_clear()
    return total,found
if __name__=="__main__":
    for n in range(1,int(sys.argv[1])+1):
        print("n=%d (models,state) pairs=%d counterexamples=%d"%((n,)+main(n,False)),flush=True)
    # controls: the five-state model of the source and the seven-state model posted by He
    M=((0,1,0,1,1),(0,0,1,1,2),(0,1,1,0,0))
    print("control: model of arXiv:2612.30854, Definition 1:",counterexample(M,0,5))
    M=((0,1,1,0,1,0,0),(0,0,1,0,2,1,1),(0,1,0,1,1,0,1))
    print("control: seven-state model of zenodo 24914757:",counterexample(M,0,7))
