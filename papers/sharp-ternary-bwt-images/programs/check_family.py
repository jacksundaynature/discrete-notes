"""Finite checks for the two theorems.  Letters are 0, 1, 2; positions are 1-based in the text."""
from itertools import combinations
from math import comb


def H(v):
    while v % 2 == 0:
        v //= 2
    return (v + 1) // 2


def acyclic(T, t):
    f = {a: H(2 * t - j) for j, a in enumerate(T)}          # f(a_j) = H(2t+1-j), here j from 0
    for a in T:
        x, seen = a, set()
        while x in f:
            if x in seen:
                return False
            seen.add(x)
            x = f[x]
    return True


def word(A, z):
    b = len(z) // 2
    L = []
    for a in A:
        L += [a, 0]
    for k, c in enumerate(z):
        L += [1, c] if k < b else [c, 1]
    for a in reversed(A):
        L += [2, 0 if a == 2 else 1]
    return L


def std(L):
    c = [0, L.count(0), L.count(0) + L.count(1)]
    p = []
    for a in L:
        p.append(c[a])
        c[a] += 1
    return p


def one_cycle(p):
    x, k = p[0], 1
    while x:
        x, k = p[x], k + 1
    return k == len(p)


def sharp(L):
    mism = sum(u != v for u, v in zip(L, sorted(L)))
    return all(u != v for u, v in zip(L, L[1:])) and mism == (len(L) + 1) // 2 and one_cycle(std(L))


def shuffle(D, lo, hi):
    """Lemma 3.1 of the source: D and its reflected reverse, shuffled into one cycle on [lo, hi]."""
    ref = lambda v: lo + hi - v
    D2 = [ref(v) for v in reversed(D)]
    if len(D) == 1:
        return {lo: hi, hi: lo}
    if D[0] not in (lo, hi):
        v, rest = D[0], D[1:]
    else:
        v, rest = D2[0], D[:-1]
        assert v not in (lo, hi)
    ren = {lo: v, hi: ref(v)}
    sub = shuffle([ren.get(u, u) for u in rest], lo + 1, hi - 1)
    out = {p: (lo if x == v else hi if x == ref(v) else x) for p, x in sub.items()}
    out[lo], out[hi] = v, ref(v)
    return out


def image(A, b):
    t = len(A)
    p = std(word(A, [0] * b + [2] * b))
    slots = [2 * t + (2 * k + 1 if k < b else 2 * k) for k in range(2 * b)]      # 0-based
    num = {s: i + 1 for i, s in enumerate(slots)}

    def follow(q):
        seen = set()
        while q not in num:
            assert q not in seen
            seen.add(q)
            q = p[q]
        return num[q]

    D = [follow(p[s]) for s in slots[:b]]
    D2 = [follow(p[s]) for s in slots[b:]]
    assert D2 == [2 * b + 1 - d for d in reversed(D)]
    sigma = shuffle(D, 1, 2 * b)
    i, z = 0, []
    for pos in range(1, 2 * b + 1):
        if i < b and sigma[pos] == D[i]:
            z.append(0)
            i += 1
        else:
            z.append(2)
    return word(A, z)


P = [1, 0, 1]
while len(P) < 40:
    P.append(P[-2] + P[-3])

controls = 0
for m in range(2, 17):
    even, odd = set(), set()
    assert P[m] == sum(comb(b, m - 2 * b) for b in range(1, m // 2 + 1))
    for b in range(1, m // 2 + 1):
        t, N = m - b, m - 2 * b
        good = 0
        for T in combinations(range(1, t + 1), N):
            A = [2 if a in T else 1 for a in range(1, t + 1)]
            if not acyclic(T, t):
                if b <= 4 and t <= 12:      # control: a cycle of f excludes every filling
                    for Z in combinations(range(2 * b), b):
                        assert not one_cycle(std(word(A, [0 if k in Z else 2 for k in range(2 * b)])))
                        controls += 1
                continue
            good += 1
            L = image(A, b)
            assert len(L) == 4 * m and sharp(L)
            even.add(tuple(L))
            if t >= 2 and A[0] != A[1]:
                M = L[:1] + L[2:]
                assert sharp(M)
                odd.add(tuple(M))
        assert good >= comb(t - N, N)
    assert len(even) >= P[m] and len(odd) >= (P[m - 3] if m >= 3 else 0)
    print(f"m={m:2d}: length {4*m:2d}: built {len(even):4d}, bound {P[m]:3d};"
          f" length {4*m-1:2d}: built {len(odd):4d}, bound {P[m-3] if m >= 3 else 0:3d}", flush=True)
print("control words with a cycle of f, none a single cycle:", controls)
