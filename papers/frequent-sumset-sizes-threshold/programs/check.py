"""Exact checks for the frequency-threshold note. Standard library only, integers throughout.
Independent of the proofs: sumsets are built directly, relations are found by brute force."""
import random
import sys
from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd

def M(j, k):
    return comb(j + k - 1, k - 1) if j >= 0 else 0

def sumsize(A, h):
    S = {0}
    for _ in range(h):
        S = {s + a for s in S for a in A}
    return len(S)

def relations(h, k):
    out = []
    for head in product(range(-h, h + 1), repeat=k - 1):
        d = head + (-sum(head),)
        if not any(d) or sum(x for x in d if x > 0) > h:
            continue
        if next(x for x in d if x) < 0 or gcd(*d) != 1:
            continue
        out.append(d)
    return out

def frequencies(h, k, q):
    """size -> number of k-subsets of [1,q], by translating shapes {0,...,D}."""
    f = {}
    for D in range(k - 1, q):
        for mid in combinations(range(1, D), k - 2):
            n = sumsize((0,) + mid + (D,), h)
            f[n] = f.get(n, 0) + q - D
    return f

def holds(h, k, f):
    listed = [M(h, k) - M(l - 1, k) for l in range(h)]
    low = min(f.get(v, 0) for v in listed)
    high = max([c for v, c in f.items() if v not in listed], default=0)
    return low > high

def check_one_relation(h, k, q):
    R = relations(h, k)
    n = 0
    for A in combinations(range(1, q + 1), k):
        hit = [d for d in R if sum(x * a for x, a in zip(d, A)) == 0]
        if len(hit) <= 1:
            s = sum(x for x in hit[0] if x > 0) if hit else h + 1
            assert sumsize(A, h) == M(h, k) - M(h - s, k), (h, k, A)
            n += 1
    return n

print("A. |hA| = M_h - M_{h-s} for sets with at most one relation")
for h, k, q in [(2, 3, 14), (4, 3, 16), (2, 4, 14), (3, 4, 16), (5, 4, 18), (2, 5, 16)]:
    print("  h", h, "k", k, "q", q, "sets", check_one_relation(h, k, q))

print("B. k=3: holds(q) is false at q=h+1 and true for h+2<=q<=45")
for h in range(2, 11):
    assert not holds(h, 3, frequencies(h, 3, h + 1))
    assert all(holds(h, 3, frequencies(h, 3, q)) for q in range(h + 2, 46))
    print("  h", h, "ok")

print("C. k=4,5: last failing q up to the tested bound (observation only; says nothing beyond it)")
for h, k, top in [(2, 4, 60), (3, 4, 60), (4, 4, 60), (5, 4, 60), (2, 5, 30), (3, 5, 30)]:
    bad = [q for q in range(k, top + 1) if not holds(h, k, frequencies(h, k, q))]
    print("  h", h, "k", k, "tested to", top, "last failure", max(bad))

print("D. relations (s,-i,-j,i+j-s): count >= s^2/36")
for s in range(2, 601):
    b = s // 2
    c = sum(1 for i in range(1, b + 1) for j in range(1, b + 1) if gcd(i, j, s) == 1)
    assert 36 * c >= s * s, s
print("  s=2..600 ok")

print("E. multiple-relation sum, exact, against h^(2k-4) q^(k-2)")
for h, k, q in [(2, 4, 40), (3, 4, 40), (4, 4, 40), (5, 4, 40)]:
    R = relations(h, k)
    total = 0
    for a in product(range(q), repeat=k):
        r = sum(1 for d in R if sum(x * y for x, y in zip(d, a)) == 0)
        if r >= 2:
            total += r
    print("  h", h, "k", k, "q", q, "sum", total, "ratio", round(total / (h ** (2 * k - 4) * q ** (k - 2)), 3),
          "B_k", 50 * 72 ** (k - 1))

print("F. control: a wrong size formula (s replaced by s+1) must fail")
bad = 0
for A in combinations(range(1, 12), 4):
    hit = [d for d in relations(3, 4) if sum(x * a for x, a in zip(d, A)) == 0]
    if len(hit) == 1:
        s = sum(x for x in hit[0] if x > 0)
        bad += sumsize(A, 3) != M(3, 4) - M(3 - s - 1, 4)
assert bad > 0
print("  rejected on", bad, "sets")
