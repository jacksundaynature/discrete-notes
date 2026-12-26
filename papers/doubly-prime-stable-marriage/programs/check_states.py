# Independent check for Ishida Problems A and C (arXiv:2610.05617). Standard library only.
import itertools, random
def states(P, R, cap=None):
    # all reachable proposal-count vectors; rank[r][p] smaller = better
    n=len(P); rank=[{p:i for i,p in enumerate(R[r])} for r in range(n)]
    start=(0,)*n; seen={start}; st=[start]
    while st:
        q=st.pop(); hold=[None]*n
        for p in range(n):
            for r in P[p][:q[p]]:
                if hold[r] is None or rank[r][p]<rank[r][hold[r]]: hold[r]=p
        held=set(hold)
        for p in range(n):
            if p not in held and q[p]<n:
                s=q[:p]+(q[p]+1,)+q[p+1:]
                if s not in seen:
                    seen.add(s); st.append(s)
                    if cap and len(seen)>cap: return None
    return seen
def beh_prime(F, n):
    for m in range(1, 1<<(n-1)):        # proposer n-1 is never in A: each cut once
        A=[i for i in range(n) if m>>i&1]; B=[i for i in range(n) if not m>>i&1]
        a={tuple(q[i] for i in A) for q in F}; b={tuple(q[i] for i in B) for q in F}
        if len(a)*len(b)==len(F): return False
    return True
def input_prime(P,R):
    n=len(P)
    for k in range(1,n):
        for A in itertools.combinations(range(n),k):
            B=set(P[A[0]][:k]); rest=[p for p in range(n) if p not in A]; Bc=[r for r in range(n) if r not in B]
            if all(set(P[p][:k])==B for p in A) and all(set(R[r][:k])==set(A) for r in B) \
               and all(set(P[p][:n-k])==set(Bc) for p in rest) and all(set(R[r][:n-k])==set(rest) for r in Bc):
                return False
    return True
def total(F): return max(sum(q) for q in F)

def cyclic(n,k):
    offers=[(i,i) for i in range(n-1)]+[((t-1)%n, t%(n-1)) for t in range(k)]+[((k-1)%n, n-1)]
    P=[[r for p,r in offers if p==i] for i in range(n)]
    R=[[p for p,r in offers if r==j][::-1] for j in range(n)]
    for L in P+R:
        assert len(L)==len(set(L)); L+= [x for x in range(n) if x not in L]
    return P,R
def minimiser(n):
    P=[[i]+[j for j in range(n) if j!=i] for i in range(n-1)]+[list(range(n))]
    R=[[j]+[i for i in range(n) if i!=j] for j in range(n-1)]+[list(range(n))]
    return P,R

def exhaustive(n):
    perms=[list(p) for p in itertools.permutations(range(n))]
    best=None; spec=set(); bad=0; cnt=0; eqbad=0
    for P in itertools.product(perms, repeat=n):
        for R in itertools.product(perms, repeat=n):
            F=states(P,R)
            if not beh_prime(F,n): continue
            cnt+=1; N=len(F); Q=total(F); spec.add(Q)
            assert input_prime(P,R)
            single=len({p[0] for p in P})==n-1
            bound=3*2**(n-1)-1
            if N<bound: bad+=1
            if (N==bound)!=(single and Q==2*n-1): eqbad+=1
            best=N if best is None else min(best,N)
    print(f"exhaustive n={n}: prime profiles {cnt}, min N {best}, totals {sorted(spec)}, bound violations {bad}, equality-criterion violations {eqbad}")

def sample(n, trials, seed):
    rng=random.Random(seed); cnt=bad=eqbad=eq=0
    base=list(range(n))
    for it in range(trials):
        if it%2:   # perturbation of a minimiser, to reach small N
            P,R=minimiser(n); 
            for _ in range(rng.randint(1,4)):
                L=rng.choice(P+R); i,j=rng.sample(range(n),2); L[i],L[j]=L[j],L[i]
        else:
            P=[rng.sample(base,n) for _ in base]; R=[rng.sample(base,n) for _ in base]
        F=states(P,R)
        if not beh_prime(F,n): continue
        cnt+=1; N=len(F); Q=total(F); single=len({p[0] for p in P})==n-1
        bound=3*2**(n-1)-1
        strong = bound+(Q-(2*n-1)) if single else 3*2**(n-1)
        if N<bound or N<strong: bad+=1
        eq+= N==bound
        if (N==bound)!=(single and Q==2*n-1): eqbad+=1
    print(f"sample n={n}: prime {cnt}/{trials}, equality cases {eq}, bound violations {bad}, criterion violations {eqbad}")

exhaustive(2); exhaustive(3)
for n,t in ((4,60000),(5,20000),(6,6000),(7,2000)): sample(n,t,935+n)
for n in range(2,10):
    F=states(*minimiser(n)); ok=beh_prime(F,n)
    print(f"minimiser n={n}: N={len(F)} expected {3*2**(n-1)-1}, total {total(F)}, prime {ok}")
for n in range(2,10):
    tot=[]; allok=True
    for k in range(n-1,(n-1)**2+1):
        if n>=8 and k not in (n-1,n,2*n,(n-1)**2//2,(n-1)**2): continue
        P,R=cyclic(n,k); F=states(P,R,cap=600000)
        if F is None: print("cap",n,k); continue
        allok&= beh_prime(F,n) and input_prime(P,R) and total(F)==n+k
        tot.append(n+k)
    print(f"cyclic n={n}: {len(tot)} totals checked {tot[0]}..{tot[-1]}, all prime with total n+k: {allok}")
# controls, expected to fail
for n in range(3,8):
    F=states(*cyclic(n,n-2)); print(f"control k=n-2 n={n}: prime {beh_prime(F,n)} (expected False)")
    P,R=minimiser(n); P[-1]=[n-1]+list(range(n-1)); F=states(P,R)
    print(f"control reserved receiver first n={n}: N={len(F)} prime {beh_prime(F,n)} (expected 2^n, False)")
# the converse of the joint-minimum statement fails: Q* = 2n-1 does not force the least state count
for n in range(3,9):
    P=[[0]+[j for j in range(1,n)]]+[[0,i]+[j for j in range(1,n) if j!=i] for i in range(1,n)]
    R=[list(range(n)) for _ in range(n)]
    F=states(P,R)
    print(f"converse n={n}: total {total(F)} (2n-1={2*n-1}), prime {beh_prime(F,n)}, N={len(F)} > {3*2**(n-1)-1}: {len(F)>3*2**(n-1)-1}")
