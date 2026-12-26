#!/usr/bin/env python3
"""Exact check of the four-chore example, written from the definitions. Standard library only.

Definitions used (arXiv:2607.10232v1, Def. 2.2 for EF1; expected bundle utility for ex-ante EF):
  u_i = -c_i.  EF1: for all i,j: u_i(A_i) >= u_i(A_j), or some h in A_i | A_j has
  u_i(A_i - h) >= u_i(A_j - h).  Ex-ante EF: E u_i(A_i) >= E u_i(A_j) for all i,j.
"""
from fractions import Fraction as F
from itertools import product, combinations

N, ITEMS = range(3), range(4)          # items 0,1,2 and 3 (= d)
PAIRS = [(i, j) for i in N for j in N if i != j]
SUBSETS = [frozenset(c) for r in range(5) for c in combinations(ITEMS, r)]

def costs(base=20, pen=6, w_next=3, w_prev=5, w_d=4, own=-1):
    out = []
    for i in N:
        w = {(i + 1) % 3: w_next, (i - 1) % 3: w_prev, 3: w_d}
        out.append({S: base * len(S) - pen * len(S) * (len(S) - 1) // 2
                    + ((own + sum(w[x] for x in S if x != i)) if i in S else 0) for S in SUBSETS})
    return out

def allocations():
    for o in product(N, repeat=len(ITEMS)):
        yield tuple(frozenset(x for x in ITEMS if o[x] == i) for i in N)

def ef1(c, A, k=1):
    """EF-k in the sense of Def. 2.2 (k = 1); k = 2 allows two removals (used as a control)."""
    for i, j in PAIRS:
        union = A[i] | A[j]
        if not any(c[i][A[i] - set(R)] <= c[i][A[j] - set(R)]
                   for r in range(k + 1) for R in combinations(union, r)):
            return False
    return True

def game(M):
    """Value of the zero-sum game min_q max_rows (M q) over probability vectors q, exactly.
    M[r][a]. Returns (value, q, row weights lam). Simplex with Bland's rule."""
    R, K = len(M), len(M[0])
    shift = 1 - min(min(row) for row in M)
    T = [[F(M[r][a] + shift) for a in range(K)] + [F(int(s == r)) for s in range(R)] + [F(1)] for r in range(R)]
    obj = [F(-1)] * K + [F(0)] * (R + 1)
    basis = [K + r for r in range(R)]
    while True:
        col = next((a for a in range(K + R) if obj[a] < 0), None)
        if col is None:
            break
        _, _, row = min((T[r][-1] / T[r][col], basis[r], r) for r in range(R) if T[r][col] > 0)
        p = T[row][col]
        T[row] = [x / p for x in T[row]]
        for r in range(R):
            if r != row and T[r][col]:
                f = T[r][col]
                T[r] = [x - f * y for x, y in zip(T[r], T[row])]
        f = obj[col]
        obj = [x - f * y for x, y in zip(obj, T[row])]
        basis[row] = col
    total = obj[-1]
    q = [F(0)] * K
    for r in range(R):
        if basis[r] < K:
            q[basis[r]] = T[r][-1] / total
    lam = [obj[K + r] / total for r in range(R)]
    val = 1 / total - shift
    # primal and dual certificates, checked independently of the pivoting
    assert sum(q) == 1 and min(q) >= 0 and sum(lam) == 1 and min(lam) >= 0
    assert max(sum(M[r][a] * q[a] for a in range(K)) for r in range(R)) == val
    assert min(sum(lam[r] * M[r][a] for r in range(R)) for a in range(K)) == val
    return val, q, lam

def min_envy(c, allocs):
    return game([[c[i][A[i]] - c[i][A[j]] for A in allocs] for i, j in PAIRS])

def coverage_ok(c, base=20):
    """Features: one per item pair (weight 6 - b) and one private feature per item; all weights > 0."""
    for i in N:
        w = {(i + 1) % 3: 3, (i - 1) % 3: 5, 3: 4}
        feats = {}
        for x, y in combinations(ITEMS, 2):
            b = w[y] if x == i else w[x] if y == i else 0
            feats[(x, y)] = 6 - b
        for x in ITEMS:
            feats[(x,)] = base - (x == i) - sum(feats[tuple(sorted((x, y)))] for y in ITEMS if y != x)
        assert min(feats.values()) > 0, feats
        for S in SUBSETS:
            assert c[i][S] == sum(v for k, v in feats.items() if S & set(k))
    return True

def monotone_strict(c):
    return all(c[i][S] < c[i][S | {x}] for i in N for S in SUBSETS for x in ITEMS if x not in S)

def D(c, A):
    return sum(c[i][A[i]] - c[i][A[(i + 1) % 3]] for i in N)

def main():
    for name, c in [("coverage (pen=6)", costs()), ("supermodular (pen=0)", costs(pen=0))]:
        E = [A for A in allocations() if ef1(c, A)]
        val, q, lam = min_envy(c, E)
        assert monotone_strict(c)
        print(f"[{name}] allocations 81, EF1 {len(E)}, min over EF1 lotteries of max expected excess = {val}")
        print("   dual weights on pairs:", {p: str(x) for p, x in zip(PAIRS, lam) if x})
        print("   min D on EF1 =", min(D(c, A) for A in E), " support size of optimal lottery =", sum(x > 0 for x in q))
        assert val == F(1, 3) and len(E) == 18 and min(D(c, A) for A in E) == 1
    c = costs()
    print("coverage representation, positive weights:", coverage_ok(c))
    E = [A for A in allocations() if ef1(c, A)]
    print("Lemma (EF1 iff sizes 2,1,1 and pair holder owns its chore):",
          set(E) == {A for A in allocations()
                     if sorted(map(len, A)) == [1, 1, 2] and all(len(A[i]) == 1 or i in A[i] for i in N)})
    print("controls (each must give value <= 0, i.e. a lottery exists):")
    ctl = {
        "all costs = |S|": [{S: len(S) for S in SUBSETS}] * 3,
        "w_d = 0 instead of 4": costs(w_d=0),
        "no own-chore discount (own = +1)": costs(own=1),
    }
    for name, cc in ctl.items():
        EE = [A for A in allocations() if ef1(cc, A)]
        print(f"   {name}: EF1 {len(EE)}, value {min_envy(cc, EE)[0]}")
    for name, EE in [("same costs, EF2 instead of EF1", [A for A in allocations() if ef1(c, A, 2)]),
                     ("same costs, no ex-post condition", list(allocations()))]:
        print(f"   {name}: allocations {len(EE)}, value {min_envy(c, EE)[0]}")
    cv = costs(w_next=4, w_prev=4)
    print("variant w_next = w_prev = 4 (not a control), value:", min_envy(cv, [A for A in allocations() if ef1(cv, A)])[0])
    # the three-outcome lottery of the paper
    L = [tuple({t: frozenset({t, (t + 1) % 3}), (t + 1) % 3: frozenset({3}), (t + 2) % 3: frozenset({(t + 2) % 3})}[i]
               for i in N) for t in N]
    assert all(ef1(c, A) for A in L)
    print("lottery of Section 3, 3 * expected excess (row = evaluator, column = owner):",
          [[sum(c[i][A[i]] - c[i][A[j]] for A in L) for j in N] for i in N])
    # marginal reading: is there an EF1 lottery with every marginal exactly 1/3?
    M = [[s * (3 * (h in A[i]) - 1) for A in E] for i in N for h in ITEMS for s in (1, -1)]
    val, q, _ = game(M)
    print("EF1 lottery with all marginals 1/3 (value <= 0 means yes):", val)
    if val <= 0:
        for A, p in zip(E, q):
            if p:
                print("     ", p, [sorted(a) for a in A])

if __name__ == "__main__":
    main()
