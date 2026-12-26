"""Tests of Theorems 3 to 5 of AMR-2026-168 on random profiles (standard library only)."""
import itertools, random
R = random.Random(168)

def turn(A, m, W, w, i):
    """one step of Theorem 3: voter i has the turn; changes W and w"""
    score = lambda c: sum(w[j] for j in range(len(A)) if c in A[j])
    out = [c for c in range(m) if c not in W]; own = [c for c in out if c in A[i]]
    theta = max(map(score, out))
    if own:
        c = max(own, key=score); w[i] += theta - score(c)
        assert c in A[i]
    else: c = max(out, key=score)
    W.append(c); out.remove(c)
    assert all(score(c) >= score(d) for c in W for d in out)             # w supports the new prefix

def pareto(A, W, m):
    u = [len(a & set(W)) for a in A]
    for T in itertools.combinations(range(m), len(W)):
        t = [len(a & set(T)) for a in A]
        if t != u and all(x >= y for x, y in zip(t, u)): return False
    return True

def pjr(A, W):
    """all groups of voters, directly from the definition"""
    n, k = len(A), len(W); W = set(W)
    for r in range(1, n + 1):
        for S in itertools.combinations(A, r):
            l = min(r * k // n, len(set.intersection(*S)))
            if len(W & set.union(*S)) < l: return False
    return True

def ballot(m): return set(R.sample(range(m), R.randint(1, m)))

pre = mult = near = other = fail = 0
for _ in range(2000):
    n = R.randint(2, 5); m = R.randint(n, 9); A = [ballot(m) for _ in range(n)]; W = []; w = [1] * n
    for k in range(1, m + 1):
        turn(A, m, W, w, (k - 1) % n); pre += 1
        assert pareto(A, W, m) and all(1 <= x <= n for x in w)
        if k % n == 0: assert pjr(A, W); mult += 1
        elif k % n in (1, n - 1): assert pjr(A, W); near += 1
        else: other += 1; fail += not pjr(A, W)
print(f"cyclic turns: {pre} prefixes, all Pareto optimal and supported by weights from 1 to n; PJR holds at all {mult} sizes tn and all {near} sizes tn+1, tn-1; "
      f"it fails at {fail} of {other} other sizes")

cnt = 0
for _ in range(1500):
    p = R.randint(1, 3); m = R.randint(2, 8); B = [ballot(m) for _ in range(p)]; mu = [R.randint(1, 4) for _ in B]; n = sum(mu)
    A = [b for b, x in zip(B, mu) for _ in range(x)]; first = [sum(mu[:a]) for a in range(p)]; W = []; w = [1] * n; s = [0] * p
    for k in range(1, m + 1):
        a = max((a for a in range(p) if s[a] * n < k * mu[a]), key=lambda a: mu[a] / (s[a] + 1)); s[a] += 1
        assert all(k * x // n <= y <= -(-k * x // n) for x, y in zip(mu, s))
        turn(A, m, W, w, first[a]); cnt += 1
        assert pareto(A, W, m) and pjr(A, W) and all(1 <= x <= n for x in w)
print(f"at most three ballots, quota method: {cnt} prefixes, all Pareto optimal with PJR and supported by weights from 1 to n")
