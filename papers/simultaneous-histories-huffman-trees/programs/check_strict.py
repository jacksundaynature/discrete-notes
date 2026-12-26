"""Strict forms of the exchange inequalities (Section 7).  Exact integers, standard library only.
Proposition 14: strict for max(l,h(m)) <= z <= a+b.  Lemma 13: strict for k+2 <= z <= a+b.  Lemma 12: the same for pairs of sets."""
import random
from itertools import combinations
from check import mul, balanced

def perfect_sizes(r, W):
    q = [0]
    while q[-1] <= W: q.append(1 + r * q[-1])
    return q

def pairs(r, W):
    F = [(1,)]; q = perfect_sizes(r, W); height = lambda x: next(k for k in range(len(q)) if q[k] >= x)
    for w in range(1, W + 1):
        p = (1,)
        for c in balanced(w - 1, r, r): p = mul(p, F[c])
        F.append((0,) + p)
    cross = same = ties = 0
    for a in range(W + 1):
        for b in range(min(a, W - a) + 1):
            L = mul(F[a], F[b]); levels = [l for l in range(1, len(q)) if b < q[l] < a]
            for l in levels:
                m = a + b - q[l]; R = mul(F[q[l]], F[m]); H = max(l, height(m)); cross += 1
                assert len(R) == len(L) == a + b + 1 and all(R[z] >= L[z] for z in range(a + b + 1))
                assert all(R[z] > L[z] for z in range(H, a + b + 1))
            if levels: continue
            k = max(i for i in range(len(q)) if q[i] <= b)
            if b == q[k] or a == q[k + 1]: continue
            c, d = balanced(a + b, 2, r); R = mul(F[c], F[d]); same += 1
            assert all(R[z] >= L[z] for z in range(a + b + 1)) and all(R[z] > L[z] for z in range(k + 2, a + b + 1))
            ties += R[k + 1] == L[k + 1]
    # control: the lower end k+2 in Lemma 13 cannot be replaced by k+1
    assert ties > 0
    print(f'r={r}, a+b<={W}: Proposition 14 in {cross} cases, Lemma 13 in {same}; equality at z=k+1 in {ties} of these')

def vector(r, k, X, off=0, depth=0):
    """all vertices of depth < k and the set X of vertices of depth k"""
    if depth == k: return (0, 1) if off in X else (1,)
    p = (1,)
    for i in range(r): p = mul(p, vector(r, k, X, off * r + i, depth + 1))
    return (0,) + p

if __name__ == '__main__':
    for r, W in ((2, 45), (3, 55), (4, 60), (5, 70)): pairs(r, W)
    rng = random.Random(1)
    for r, k in ((2, 1), (3, 1), (4, 1), (2, 2), (2, 3), (3, 2)):
        N = r ** k; S = [frozenset(c) for n in range(1, N) for c in combinations(range(N), n)]
        V = {X: vector(r, k, X) for X in S + [frozenset(), frozenset(range(N))]}
        P = [(A, B) for A, B in combinations(S, 2) if not A <= B and not B <= A]; total = len(P)
        if total > 6000: P = rng.sample(P, 6000)
        for A, B in P:
            L, R = mul(V[A], V[B]), mul(V[A & B], V[A | B])
            assert len(L) == len(R) and all(x <= y for x, y in zip(L, R)) and all(R[z] > L[z] for z in range(k + 2, len(L)))
        print(f'Lemma 12: r={r}, k={k}: {len(P)} of {total} pairs of sets')
    print('ALL ASSERTIONS HOLD')
