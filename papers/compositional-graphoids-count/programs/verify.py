#!/usr/bin/env python3
"""Exact checks for the constructions (integer arithmetic only, standard library).
Variables: 0 = X, 1 = Y, 2..n-1 = the set R."""
import itertools, random, sys

def factor(n, T, flip=(1, 3)):
    """Factor for the set T. flip = integer weights (noise bit is 1, noise bit is 0).
    Returns {tuple of n symbols: integer weight}; here every symbol is a bit."""
    T = sorted(T); J = [j for j in range(2, n) if j not in T]; r = len(J)
    law = {}
    for x in (0, 1):
        for zt in itertools.product((0, 1), repeat=len(T)):
            for e in itertools.product((0, 1), repeat=r + 1):
                w = 1
                for b in e: w *= flip[0] if b else flip[1]
                v = [0] * n; v[0] = x; m = x
                for i, z in zip(T, zt): v[i] = z
                for j, b in zip(J, e[:r]): m ^= b; v[j] = m
                v[1] = m ^ e[r] ^ (sum(zt) & 1)
                law[tuple(v)] = law.get(tuple(v), 0) + w
    return law

def private(n, a, b):
    law = {}
    for x, e, w in ((0,0,3),(0,1,1),(1,0,3),(1,1,1)):
        v = [0]*n; v[a] = x; v[b] = x ^ e; law[tuple(v)] = w
    return law

def product(n, laws):
    out = {tuple(() for _ in range(n)): 1}
    for f in laws:
        out = {tuple(k[i] + (v[i],) for i in range(n)): w * g
               for k, w in out.items() for v, g in f.items()}
    return out

def marg(law, S):
    m = {}
    for k, w in law.items():
        key = tuple(k[i] for i in S); m[key] = m.get(key, 0) + w
    return m

def indep(law, I, J, K, cache):
    """exact test of I _||_ J | K (disjoint tuples of indices)."""
    def M(S):
        S = tuple(sorted(S))
        if S not in cache: cache[S] = marg(law, S)
        return cache[S], S
    (pK, sK), (pIK, sIK), (pJK, sJK), (pA, sA) = M(K), M(I+K), M(J+K), M(I+J+K)
    gI, gJ = {}, {}
    for key, w in pIK.items():
        d = dict(zip(sIK, key)); gI.setdefault(tuple(d[i] for i in sK), []).append(d)
    for key, w in pJK.items():
        d = dict(zip(sJK, key)); gJ.setdefault(tuple(d[i] for i in sK), []).append(d)
    for c, wc in pK.items():
        for a in gI[c]:
            for b in gJ[c]:
                d = {**a, **b}
                lhs = pA.get(tuple(d[i] for i in sA), 0) * wc
                rhs = pIK[tuple(a[i] for i in sIK)] * pJK[tuple(b[i] for i in sJK)]
                if lhs != rhs: return False
    return True

def subsets(S):
    S = list(S)
    for k in range(len(S)+1):
        yield from itertools.combinations(S, k)

def elementary(n):
    return [(i, j, L) for i, j in itertools.combinations(range(n), 2)
            for L in subsets([v for v in range(n) if v not in (i, j)])]

def structure(law, n):
    c = {}
    return frozenset(s for s in elementary(n) if indep(law, (s[0],), (s[1],), s[2], c))

def setwise_triples(n):
    for lab in itertools.product(range(4), repeat=n):
        yield tuple(tuple(i for i in range(n) if lab[i] == k) for k in (1, 2, 3))

def cg_violations(n, ci):
    """ci(I,J,K) -> bool; all instances of the graphoid axioms and composition."""
    bad = 0
    for lab in itertools.product(range(5), repeat=n):
        I, J, K, L = (tuple(i for i in range(n) if lab[i] == k) for k in (1,2,3,4))
        U = lambda a, b: tuple(sorted(a+b))
        whole = ci(I, U(J,K), L)
        a, b, c, d = ci(I,J,L), ci(I,K,U(J,L)), ci(I,K,L), ci(I,J,U(K,L))
        if whole and not (a and b and c and d): bad += 1   # decomposition, weak union
        if a and b and not whole: bad += 1                 # contraction
        if d and b and not whole: bad += 1                 # intersection
        if a and c and not whole: bad += 1                 # composition
        if ci(I,J,L) != ci(J,I,L): bad += 1
    return bad

def from_elementary(E):
    def ci(I, J, K):
        for i in I:
            for j in J:
                rest = [v for v in I+J if v not in (i, j)]
                for S in subsets(rest):
                    if (min(i,j), max(i,j), tuple(sorted(K+S))) not in E: return False
        return True
    return ci

def expected(n, F):
    return frozenset((0, 1, S) for S in subsets(range(2, n)) if frozenset(S) not in F)

def check_factor(n, T, flip=(1,3)):
    f = factor(n, T, flip)
    positive = len(f) == 2**n and min(f.values()) > 0
    E = structure(f, n)
    dep = {s[2] for s in elementary(n) if s[:2] == (0,1) and s not in E}
    return positive, dep == {tuple(sorted(T))}

def main():
    rng = random.Random(1)
    # A. every single factor, n = 2..7
    for n in range(2, 8):
        res = [check_factor(n, T) for T in subsets(range(2, n))]
        print(f"A n={n}: factors {len(res)}, strictly positive {sum(p for p,_ in res)}, XY dependent exactly at T {sum(q for _,q in res)}")
    for n in range(2, 7):
        ok = 0
        for a, b in itertools.combinations(range(n), 2):
            if (a, b) == (0, 1): continue
            E = structure(private(n, a, b), n)
            ok += not any(s[:2] == (a, b) for s in E)
        print(f"A n={n}: private pair factors dependent at every L: {ok}/{n*(n-1)//2-1}")
    # B. full product laws (XY factors and private factors all materialised), n = 3
    n = 3; pairs = [p for p in itertools.combinations(range(n), 2) if p != (0,1)]
    seen = set()
    for F in subsets([frozenset(S) for S in subsets(range(2, n))]):
        law = product(n, [factor(n, T) for T in F] + [private(n,*p) for p in pairs])
        E = structure(law, n); c = {}
        direct = lambda I,J,K: True if not I or not J else indep(law, I, J, K, c)
        print(f"B n=3 F={[sorted(T) for T in F]}: states {len(law)}, matches {E == expected(n, set(F))}, axiom violations (setwise, from the law) {cg_violations(n, direct)}")
        seen.add(E)
    print("B distinct:", len(seen))
    # C. n = 4: XY factors of the whole family materialised for all 16 families
    n = 4; allS = [frozenset(S) for S in subsets(range(2, n))]
    seen = set(); good = 0; viol = 0
    for F in subsets(allS):
        law = product(n, [factor(n, T) for T in F])
        c = {}
        E01 = {S for S in subsets(range(2,n)) if indep(law, (0,), (1,), S, c)}
        good += E01 == {S for S in subsets(range(2,n)) if frozenset(S) not in F}
        E = frozenset((0,1,S) for S in E01); seen.add(E)
        viol += cg_violations(n, from_elementary(E))
    print(f"C n=4: families 16, XY pattern correct {good}, distinct {len(seen)}, axiom violations {viol}")
    # D. full product laws with private factors: spot checks of the product step
    for n, F in ((4, [frozenset(), frozenset({2,3})]), (4, [frozenset({2})])):
        pairs = [p for p in itertools.combinations(range(n), 2) if p != (0,1)]
        law = product(n, [factor(n, T) for T in F] + [private(n,*p) for p in pairs])
        print(f"D n={n} F={[sorted(T) for T in F]}: states {len(law)}, matches {structure(law, n) == expected(n, set(F))}")
    # E. n = 5, 6: sampled families, XY factors materialised (factor level covered by A)
    for n, trials in ((5, 40), (6, 15)):
        allS = [frozenset(S) for S in subsets(range(2, n))]; good = 0
        for _ in range(trials):
            F = rng.sample(allS, rng.randint(1, 3 if n == 5 else 2))
            law = product(n, [factor(n, T) for T in F]); c = {}
            good += all(indep(law,(0,),(1,),S,c) == (frozenset(S) not in F) for S in subsets(range(2,n)))
        print(f"E n={n}: sampled families correct {good}/{trials}")
    # F. packings of elementary statements (no two inside one 3-face)
    for n in (4, 5, 6):
        order = elementary(n); rng.shuffle(order); used = []; P = []
        for s in order:
            face = frozenset(s[2]); top = face | {s[0], s[1]}
            if all(len(top | t) - len(face & f) > 3 for f, t in used):
                used.append((face, top)); P.append(s)
        viol = sum(cg_violations(n, from_elementary(frozenset(rng.sample(P, rng.randint(0, len(P)))))) for _ in range(20))
        M = len(order)
        print(f"F n={n}: statements {M}, greedy packing {len(P)} (bound {-(-M//(5*n-9))}), axiom violations over 20 random subsets {viol}")
    # controls (must fail)
    print("control noise 1/2, n=4, T={2}:", check_factor(4, (2,), (1,1)))
    print("control no noise, n=4, T={}:", check_factor(4, (), (0,1)))
    xor = {(a,b,a^b): 1 for a in (0,1) for b in (0,1)}; c = {}
    print("control XOR, violations (must be > 0):", cg_violations(3, lambda I,J,K: True if not I or not J else indep(xor,I,J,K,c)))
    bad = frozenset({(0,1,()), (0,2,())})
    print("control non-packing {01|0, 02|0}, violations (must be > 0):", cg_violations(3, from_elementary(bad)))

main()
