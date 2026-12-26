"""Independent check for ANS-766 (no code of Codex used).  W = first k of m candidates, all profiles of n voters.
Part A: the COARSEST notion with the ordinary axioms, computed as a greatest fixed point: start from all committees, delete those violating
  lower quota on party-list instances, and propagate backwards through single axiom steps.  Compare with PJR+ / EJR+ for the quota.
Part B: the LARGEST cohesive witness function (types = ballots of the group S) compatible with the witness axioms and with the lower quota
  extension, by the same method.  Compare with the natural witnesses of EJR+ / PJR+.
Quota function d(s): Droop (defined by thresholds), Hare, all other nondecreasing d with 0<=d<=k; control: the wrong Droop floor((k+1)s/n)."""
import sys
from itertools import product,combinations_with_replacement
pc=lambda x:bin(x).count('1')
def subs(x):
    y=x
    while True:
        yield y
        if y==0: return
        y=(y-1)&x
def droop(n,k): return tuple(max([l for l in range(1,k+1) if s*(k+1)>l*n],default=0) for s in range(n+1))
def hare(n,k): return tuple(max([l for l in range(1,k+1) if s*k>=l*n],default=0) for s in range(n+1))
def parties(C,P):
    B=set(P)
    if 0 in B: return None
    u=0
    for b in B:
        if u&b: return None
        u|=b
    return B
def lq(P,B,W,d): return all(pc(b&W)>=min(pc(b),d[P.count(b)]) for b in B)   # candidates outside the ballots form unsupported parties, quota 0
def plus(P,C,W,d,ind):
    n=len(P)
    for c in range(C.bit_length()):
        if not (C&~W)>>c&1: continue
        sup=[i for i in range(n) if P[i]>>c&1]
        for g in range(1,1<<len(sup)):
            G=[sup[j] for j in range(len(sup)) if g>>j&1]; T=[P[i]&W for i in G]
            u=0
            for x in T: u|=x
            r=max(map(pc,T)) if ind else pc(u)
            if r<d[len(G)]: return False
    return True
def partA(n,k,m,d,swaps):
    W=(1<<k)-1; full=(1<<m)-1; Cs=[W|(l<<k) for l in range(1<<(m-k))]
    bad=set(); st=[]
    for C in Cs:
        for P in product(list(subs(C)),repeat=n):
            B=parties(C,P)
            if B is not None and not lq(P,B,W,d): bad.add((C,P)); st.append((C,P))
    def push(x):
        if x not in bad: bad.add(x); st.append(x)
    while st:
        C,P=st.pop()
        for c in range(k,m):                       # undo the deletion of a loser
            if not C>>c&1:
                for v in range(1<<n): push((C|1<<c,tuple(P[i]|((v>>i&1)<<c) for i in range(n))))
        for i in range(n):
            a=P[i]; put=lambda b:push((C,P[:i]+(b,)+P[i+1:]))
            for j in range(k):                     # undo an added winner approval
                if a>>j&1: put(a^(1<<j))
            if a&~W==0:                            # undo robustness
                for b in subs(C):
                    if a&~(b&W)==0: put(b)
            if swaps:
                for w in subs(W):
                    if pc(w)==pc(a&W): put((a&~W)|w)
    cnt=0
    for C in Cs:
        for P in product(list(subs(C)),repeat=n):
            cnt+=1
            if ((C,P) not in bad)!=plus(P,C,W,d,swaps): return cnt,(C,P)
    return cnt,None
def partB(n,k,m,d,ind):
    W=(1<<k)-1; full=(1<<m)-1; tot=0
    for s in range(1,n+1):
        T=list(product(range(1<<m),repeat=s)); forb=set()
        for t in T:
            c=full
            for a in t: c&=a
            if not c&~W: forb.add(t)               # cohesiveness
        for C in (W|(l<<k) for l in range(1<<(m-k))):  # witnesses embedded in party-list instances where W has lower quota are impossible
            for P in product(list(subs(C)),repeat=n):
                B=parties(C,P)
                if B is None or not lq(P,B,W,d): continue
                for D in subs(C&~W): forb.add(tuple(a&(W|D) for a in P[:s]))
        ch=True
        while ch:
            ch=False
            for t in T:
                if t in forb: continue
                u=0
                for a in t: u|=a
                if ind: nxt=[(a,)*s for a in t]
                else: nxt=[t[:i]+(t[i]|1<<c,)+t[i+1:] for i in range(s) for c in range(m) if u>>c&1]
                if any(x in forb for x in nxt): forb.add(t); ch=True
        for t in T:
            tot+=1; u=0; c=full
            for a in t: u|=a; c&=a
            nat=bool(c&~W) and ((max(pc(a&W) for a in t) if ind else pc(u&W))<d[s])
            if nat!=(t not in forb): return tot,(s,t)
    return tot,None
def run(name,n,k,m,d,quiet=False):
    r=[partA(n,k,m,d,False),partA(n,k,m,d,True),partB(n,k,m,d,False),partB(n,k,m,d,True)]
    if not quiet: print(f"{name:9s} n={n} k={k} m={m} d={d}  coarsest=PJR+: {r[0][1] is None}, =EJR+: {r[1][1] is None} ({r[0][0]} profiles); largest witnesses=PJR+: {r[2][1] is None}, =EJR+: {r[3][1] is None} ({r[2][0]} types)",flush=True)
    return all(x[1] is None for x in r)
ok=True
for n,k,m in [(1,1,2),(2,1,3),(2,2,3),(3,1,3),(3,2,3),(3,2,4),(3,3,4),(4,1,3),(4,2,3),(4,3,4),(5,2,3),(5,1,2),(6,2,3)]:
    ok&=run('Droop',n,k,m,droop(n,k)); ok&=run('Hare',n,k,m,hare(n,k),True)
cnt=0
for n,k,m in [(2,1,3),(2,2,3),(3,1,3),(3,2,3),(3,2,4),(4,2,3)]:
    for v in combinations_with_replacement(range(k+1),n): cnt+=1; ok&=run('any d',n,k,m,(0,)+v,True)
print('Hare on the same sizes and',cnt,'nondecreasing quota functions: all four statements hold:',ok)
print('Control, non-monotone d:')
run('control',3,2,3,(0,1,0,2))
