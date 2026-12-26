"""Which axioms are needed?  Standard library only.  Committee W = the first k candidates; l further candidates (losers).

Part 1 (Theorem 2).  For every nondecreasing d with d(0)=0, d(n)<=k, and every axiom X: compute the COARSEST notion that satisfies the
  other axioms (start from all profiles, delete those that violate the lower quota, propagate backwards), compare it with PJR+_d / EJR+_d,
  and compare the outcome with the condition stated in Theorem 2.
Part 2 (Theorem 3).  For the notions used in the proof: test every axiom that the proof claims, by enumeration of all profiles, and test that
  the notion differs from PJR+_d / EJR+_d exactly when the condition of Theorem 3 holds.
The redundancy half of Theorem 3 is NOT tested here; it is proved by hand only."""
from itertools import product, combinations_with_replacement
pc = [bin(x).count('1') for x in range(1 << 10)]

def subs(x):
    y = x
    while True:
        yield y
        if y == 0: return
        y = (y - 1) & x

def quotas(n, k):
    return [(0,) + v for v in combinations_with_replacement(range(k + 1), n)]

def lower_quota(C, P, W, d):
    """None if (C,P) is not a party-list election, else whether W meets the lower quota.  Unsupported parties have quota 0."""
    B = set(P); u = 0
    if 0 in B: return None
    for b in B:
        if u & b: return None
        u |= b
    return all(pc[b & W] >= min(pc[b], d[P.count(b)]) for b in B)

# ---------- witness predicates: ballots t of a group, committee W, quota d ----------
def cap(t, W):
    c = -1
    for a in t: c &= a
    return c & ~W
def cup(t):
    u = 0
    for a in t: u |= a
    return u
def natE(t, W, d): return cap(t, W) > 0 and max(pc[a & W] for a in t) < d[len(t)]
def natP(t, W, d): return cap(t, W) > 0 and pc[cup(t) & W] < d[len(t)]
def equalE(t, W, d): return natE(t, W, d) and len({pc[a & W] for a in t}) == 1
def overlapP(t, W, d): return natP(t, W, d) and len({a & W for a in t}) == 1
def two(t, W):
    L = cup(t) & ~W; b = [1 << i for i in range(10) if L >> i & 1]
    return any(all(a & (x | y) for a in t) and any(a & x and a & y for a in t) for x in b for y in b if x < y)
def twoE(t, W, d): return natE(t, W, d) or (max(pc[a & W] for a in t) < d[len(t)] and two(t, W))
def twoP(t, W, d): return natP(t, W, d) or (pc[cup(t) & W] < d[len(t)] and two(t, W))
def zeroE(t, W, d): return natE(t, W, d) or (len(t) == 1 and t[0] & W == 0 and d[1] >= 1)
def zeroP(t, W, d): return natP(t, W, d) or (len(t) == 1 and t[0] & W == 0 and d[1] >= 1)
def diffE(t, W, d): return natE(t, W, d) or (cap(t, W) > 0 and len({a & ~W for a in t}) > 1)
def diffP(t, W, d): return natP(t, W, d) or (cap(t, W) > 0 and len({a & ~W for a in t}) > 1)
def never(t, W, d): return False
def topE(t, W, d): return cap(t, W) > 0 and max(pc[a & W] for a in t) < pc[W]
def topP(t, W, d): return cap(t, W) > 0 and pc[cup(t) & W] < pc[W]

def accepted(P, W, d, w):
    n = len(P)
    return not any(w(tuple(P[i] for i in range(n) if g >> i & 1), W, d) for g in range(1, 1 << n))

# ---------- Part 1 ----------
def coarsest(n, k, l, d, drop, ejr):
    W = (1 << k) - 1; m = k + l
    Cs = [W | (x << k) for x in range(1 << l)]
    if drop == 'LQ': return set(), Cs
    bad = {(C, P) for C in Cs for P in product(list(subs(C)), repeat=n) if lower_quota(C, P, W, d) is False}
    st = list(bad)
    while st:
        C, P = st.pop(); new = []
        if drop != 'IL':
            for c in range(k, m):
                if not C >> c & 1:
                    for v in range(1 << n): new.append((C | 1 << c, tuple(P[i] | ((v >> i & 1) << c) for i in range(n))))
        for i in range(n):
            a = P[i]
            def put(b): new.append((C, P[:i] + (b,) + P[i + 1:]))
            if drop != 'M':
                for j in range(k):
                    if a >> j & 1: put(a ^ (1 << j))
            if drop != 'R' and a & ~W == 0:
                for b in subs(C):
                    if a & ~(b & W) == 0: put(b)
            if ejr and drop != 'S':
                for x in subs(W):
                    if pc[x] == pc[a & W]: put((a & ~W) | x)
        for x in new:
            if x not in bad: bad.add(x); st.append(x)
    return bad, Cs

def cond2(X, n, d):
    return {'LQ': d[n] >= 1, 'IL': d[n] > d[1], 'R': d[n - 1] >= 1, 'M': n >= 2 and (d[n - 1] >= 1 or d[n] >= 2), 'S': d[n] >= 2 and d[n] > d[1]}[X]

def part1():
    cases = yes = 0; ok = True
    for n, k, l in [(1, 1, 2), (1, 2, 2), (2, 1, 2), (2, 2, 2), (2, 3, 2), (3, 1, 3), (3, 2, 1), (3, 3, 1), (4, 1, 1), (4, 2, 1)]:
        W = (1 << k) - 1
        for d in quotas(n, k):
            for ejr in (False, True):
                w = natE if ejr else natP
                for X in ('LQ', 'IL', 'R', 'M') + (('S',) if ejr else ()):
                    if X == 'IL' and l < 2: continue      # the example for IL needs several losers
                    if X == 'IL' and n == 3 and l < 3: continue
                    bad, Cs = coarsest(n, k, l, d, X, ejr)
                    needed = False
                    for C in Cs:
                        for P in product(list(subs(C)), repeat=n):
                            rej = not accepted(P, W, d, w)
                            if (C, P) in bad and not rej: ok = False; print('NOT A REFINEMENT RESULT', n, k, d, X, C, P)
                            if rej and (C, P) not in bad: needed = True; break
                        if needed: break
                    cases += 1; yes += needed
                    if needed != cond2(X, n, d): ok = False; print('MISMATCH', n, k, l, d, 'EJR+' if ejr else 'PJR+', X, needed)
    print(f"Part 1: {cases} cases (n,k,l,d,notion,axiom), needed in {yes}, not needed in {cases - yes}; Theorem 2 agrees: {ok}", flush=True)
    return ok

# ---------- Part 2 ----------
def violations(n, k, l, d, w):
    """the set of axioms violated by (f,w), with f given by w; checked on all profiles with l losers"""
    W = (1 << k) - 1; C = (1 << (k + l)) - 1; m = k + l; bad = set()
    F = {P: accepted(P, W, d, w) for P in product(range(C + 1), repeat=n)}
    for P, acc in F.items():
        for x in range(1 << l):
            D = W | x << k
            if cup(P) & ~D == 0:
                q = lower_quota(D, P, W, d)
                if q is not None and q != acc: bad.add('LQ')
        if acc:
            for i in range(n):
                a = P[i]
                for j in range(k):
                    if not a >> j & 1:
                        if not F[P[:i] + (a | 1 << j,) + P[i + 1:]]: bad.add('M')
                        for h in range(k):
                            if a >> h & 1 and not F[P[:i] + (a ^ (1 << j) ^ (1 << h),) + P[i + 1:]]: bad.add('S')
    for s in range(1, n + 1):
        for t in product(range(C + 1), repeat=s):
            if not w(t, W, d): continue
            if cap(t, W) <= 0: bad.add('COH')
            if any(not w((a,) * s, W, d) for a in t): bad.add('ID')
            u = cup(t)
            for i in range(s):
                for c in range(m):
                    if u >> c & 1 and not w(t[:i] + (t[i] | 1 << c,) + t[i + 1:], W, d): bad.add('MP')
            for v in range(1 << s):          # locality: approvals of a new loser do not matter
                if not w(tuple(t[i] | ((v >> i & 1) << m) for i in range(s)), W, d): bad.add('LOCAL')
    return bad, F

def part2():
    ok = True; cases = 0
    for n, k, l in [(1, 1, 2), (1, 2, 2), (2, 1, 2), (2, 2, 2), (2, 3, 2), (3, 1, 2), (3, 2, 2), (3, 3, 1), (4, 2, 1)]:
        W = (1 << k) - 1
        for d in quotas(n, k):
            two_c = n >= 3 and d[n] > d[2]
            base = {'E': violations(n, k, l, d, natE), 'P': violations(n, k, l, d, natP)}
            if base['E'][0] - {'MP'} or base['P'][0] - {'S'}: ok = False; print('CANONICAL', n, k, d, base['E'][0], base['P'][0])
            tests = [('E', equalE, {'M'}, d[n] >= d[1] + 2), ('P', overlapP, {'M'}, d[n] >= d[1] + 2),
                     ('E', natP, {'S'}, d[n] >= 2 and d[n] > d[1]),
                     ('E', zeroE, {'COH'}, d[1] >= 1), ('P', zeroP, {'COH'}, d[1] >= 1),
                     ('E', never, {'LQ'}, d[n] >= 1), ('P', never, {'LQ'}, d[n] >= 1),
                     ('E', topE, {'LQ'}, d[1] < k), ('P', topP, {'LQ'}, d[1] < k)]
            if l >= 2: tests += [('E', diffE, {'ID'}, n >= 2), ('P', diffP, {'MP'}, n >= 2),
                                 ('E', twoE, {'COH'}, two_c), ('P', twoP, {'COH'}, two_c)]
            for kind, w, allowed, cond in tests:
                v, F = violations(n, k, l, d, w)
                v -= {'MP'} if kind == 'E' else {'S', 'ID'}
                differs = F != base[kind][1]
                cases += 1
                if not v <= allowed: ok = False; print('AXIOM FAILS', n, k, d, w.__name__, v)
                if cond != differs: ok = False; print('DIFFERENCE NOT AS CLAIMED', n, k, l, d, w.__name__, differs)
                if differs and not v: ok = False; print('CONTRADICTS THEOREM 1', n, k, d, w.__name__)
    print(f"Part 2: {cases} cases (n,k,l,d,notion): all claimed axioms hold and the notions differ exactly where claimed: {ok}", flush=True)
    return ok

def controls():
    # the union in place of the maximum breaks independence of approval swaps for the 'difference' notion (Section 5)
    def diff_union(t, W, d): return natP(t, W, d) and len({a & ~W for a in t}) == 1
    def diff_max(t, W, d): return natE(t, W, d) and len({a & ~W for a in t}) == 1
    a = 'S' in violations(2, 2, 1, (0, 1, 2), diff_union)[0]; b = 'S' in violations(2, 2, 1, (0, 1, 2), diff_max)[0]
    print(f"Control: difference notion, n=k=2, d=(0,1,2): swap axiom violated with the union: {a}, with the maximum: {b}")
    # a decreasing step in d
    v = violations(3, 2, 1, (0, 1, 0, 2), natE)[0]
    print(f"Control: d=(0,1,0,2): lower quota extension fails for EJR+_d: {'LQ' in v}")
    return a and not b and 'LQ' in v

def corollary():
    ok = True
    for n in range(1, 41):
        for k in range(1, 41):
            for d in ([k * s // n for s in range(n + 1)], [0] + [-(-(k + 1) * s // n) - 1 for s in range(1, n + 1)]):
                l2 = [cond2(X, n, d) for X in ('LQ', 'IL', 'R', 'M', 'S')]
                m = d[n] >= d[1] + 2
                rest = [cond2('S', n, d), d[1] >= 1 or (n >= 3 and d[n] > d[2]), n >= 2]
                big = n >= 2 and k >= 2
                ok &= all(l2) == big and (m and all(rest)) == (big and (n, k) != (2, 2))
                if (n, k) == (2, 2): ok &= all(rest) and not m
    print(f"Corollary: conditions evaluated for Hare and Droop, n,k <= 40: {ok}")
    return ok

r = [part1(), part2(), corollary(), controls()]
print('ALL OK' if all(r) else 'FAILED')
raise SystemExit(0 if all(r) else 1)
