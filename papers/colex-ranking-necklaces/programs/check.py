"""Checks the algorithm of paper.md (Sections 2-5) against exhaustive enumeration.
Lyndon counts L_n(s), necklace counts N_n(s), colex ranking and unranking.  Run: python3 -B check.py"""
import random, time
from functools import lru_cache
from itertools import product

def lyndon(w):
    return all(w < w[i:] + w[:i] for i in range(1, len(w)))

def brute(n, k, s):
    return sum(1 for w in product(range(k), repeat=n) if lyndon(w) and w[n - len(s):] == s)

def markers(n, k, h):
    if h == 1:
        yield from ((c,) for c in range(k))
        return
    for p in range(1, h):
        for A in product(range(k), repeat=p):
            if not lyndon(A):
                continue
            for b in range(h, n + 1):
                pre = (A * (b // p + 1))
                for c in range(pre[b - 1] + 1, k):
                    yield pre[:b - 1] + (c,)

def gap_count(n, k, l, r, cons, check_end=True):
    """number of Lyndon r-tuples of gaps with total length n - r|l|; cons[i] = None or ('eq'|'tail', word)"""
    b, B = len(l), n - r * len(l)
    req = [c[1] for c in cons if c]
    pref = {x[:i] for x in req for i in range(len(x) + 1)} | {()}
    def upd(u, c):
        v = u + (c,)
        while v not in pref:
            v = v[1:]
        return v
    def ok(i, d, u):
        if cons[i] is None:
            return True
        kind, w = cons[i]
        if kind == "eq":
            return d == len(w) and u == w
        return d >= len(w) and u[len(u) - len(w):] == w if len(u) >= len(w) else False
    total = 0
    for resets in product((False, True), repeat=r - 1):
        R = (True,) + resets
        edges, p = [], 0                      # (a, b, strict): G_a <= G_b or <
        for i in range(1, r):
            per = p + 1
            a = i - per
            if R[i]:
                edges.append((a, i, True)); p = i
            else:
                edges.append((a, i, False)); edges.append((i, a, False))
        if r > 1 and p != r - 1:
            continue

        @lru_cache(maxsize=None)
        def V(S, d, j, u):
            size = bin(S).count("1")
            if size == 0:
                return (1,) + (0,) * B
            zero = (0,) * (B + 1)
            if d * size > B:
                return zero
            inner = [(x, y, st) for x, y, st in edges if S >> x & 1 and S >> y & 1]
            cur = {0: (1,) + (0,) * B}
            for sym in range(-1, k):
                if sym >= 0:
                    if sym < l[j]:
                        continue
                    nj = 0 if sym > l[j] else j + 1
                    if nj == b:
                        continue
                    nu = upd(u, sym)
                nxt = dict(cur)                       # T empty
                for P, poly in cur.items():
                    rest = S & ~P
                    T = rest
                    while T:
                        U = P | T
                        if all(not (U >> y & 1) or (U >> x & 1) for x, y, st in inner):
                            if sym < 0:
                                good = (j == 0 or not check_end) and all(ok(i, d, u) for i in range(r) if T >> i & 1) and \
                                    not any(st and T >> x & 1 and T >> y & 1 for x, y, st in inner)
                                e = d * bin(T).count("1")
                                child = tuple(1 if t == e else 0 for t in range(B + 1)) if good else zero
                            else:
                                child = V(T, d + 1, nj, nu)
                            if any(child):
                                acc = list(nxt.get(U, zero))
                                for x, cx in enumerate(poly):
                                    if cx:
                                        for y in range(B + 1 - x):
                                            acc[x + y] += cx * child[y]
                                nxt[U] = tuple(acc)
                        T = (T - 1) & rest
                cur = nxt
            return cur.get(S, zero)

        total += V((1 << r) - 1, 0, 0, ())[B]
    return total

def count(n, k, s, h, check_end=True):
    m, total = len(s), 0
    for l in markers(n, k, h):
        b = len(l)
        occ = [i for i in range(m - b + 1) if s[i:i + b] == l]
        t = s if not occ else s[:occ[0]]
        H = [s[i + b:(occ[x + 1] if x + 1 < len(occ) else m)] for x, i in enumerate(occ)]
        q = len(H)
        # exact gaps must themselves be legal gap strings; the DP state checks that
        for r in range(max(1, q), n // b + 1):
            base = [None] * (r - q) + [("eq", w) for w in H]
            if not t:
                total += gap_count(n, k, l, r, base, check_end)
                continue
            if q >= r:
                continue
            i = r - q - 1
            cases = [("tail", t)]
            for a in range(1, min(b - 1, len(t)) + 1):
                if t[:a] == l[-a:]:
                    cases.append(("eq", t[a:]))
            for c in cases:
                cons = list(base); cons[i] = c
                total += gap_count(n, k, l, r, cons, check_end)
    return total


def necklaces(n, k, s, h, check_end=True):
    m, total = len(s), 0
    for d in range(1, n + 1):
        if n % d:
            continue
        if d >= m:
            total += count(d, k, s, h if h <= d else d, check_end)
        else:
            u = s[m - d:]
            total += lyndon(u) and (u * (n // d))[n - m:] == s
    return total

def rank(w, k, h):
    n = len(w)
    return sum(necklaces(n, k, (c,) + w[i + 1:], h) for i in range(n) for c in range(w[i]))

def unrank(idx, n, k, h):
    s = ()
    for _ in range(n):
        for c in range(k):
            size = necklaces(n, k, (c,) + s, h)
            if idx < size:
                s = (c,) + s
                break
            idx -= size
    return s

def brute_neck(n, k):
    return [w for w in product(range(k), repeat=n) if all(w <= w[i:] + w[:i] for i in range(1, n))]

if __name__ == "__main__":
    t0 = time.time()
    for k, N in ((2, 10), (3, 6), (4, 5)):
        done = bad = 0
        for n in range(1, N + 1):
            all_suf = [s for m in range(n + 1) for s in product(range(k), repeat=m)]
            neck = brute_neck(n, k)
            for h in (1, 2, 3, 4):
                if h > n:
                    continue
                random.seed(n * 100 + k * 10 + h)
                suf = random.sample(all_suf, min(60, len(all_suf)))
                for s in suf:
                    done += 2
                    bad += count(n, k, s, h) != brute(n, k, s)
                    bad += necklaces(n, k, s, h) != sum(w[n - len(s):] == s for w in neck)
        print(f"k={k} n<={N}: {done} counts compared, {bad} mismatches ({time.time()-t0:.0f}s)", flush=True)
    for k, n in ((2, 9), (3, 6), (4, 4)):
        order = sorted(brute_neck(n, k), key=lambda w: w[::-1])
        bad = sum(rank(w, k, 3) != i or unrank(i, n, k, 3) != w for i, w in enumerate(order))
        print(f"colex rank/unrank, k={k} n={n}: {len(order)} necklaces, {bad} failures ({time.time()-t0:.0f}s)", flush=True)
    mism = sum(count(n, 2, s, 2, check_end=False) != brute(n, 2, s)
               for n in range(2, 8) for m in range(n + 1) for s in product(range(2), repeat=m))
    print(f"control (a gap may end inside a comparison block): {mism} mismatches, expected > 0")
