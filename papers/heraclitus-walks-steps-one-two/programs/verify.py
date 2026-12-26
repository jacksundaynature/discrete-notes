"""Checks of paper.md, computed directly from the greedy definition. Standard library only.
Usage: python3 verify.py M R   (exit status 0 only if every check succeeds and both controls behave as stated;
exhaustive over S with {1,2} <= S <= [1,M]; R random larger sets)"""
import random, sys
from fractions import Fraction as F
rk = lambda y: 2*y-1 if y > 0 else -2*y
unrk = lambda r: (r+1)//2 if r % 2 else -(r//2)

def walk(S, T):
    S = sorted(S); x = 0; used = {0}; out = [0]
    for _ in range(T):
        c = [y for t in S for y in (x-t, x+t) if y not in used]
        x = min(c, key=rk); used.add(x); out.append(x)
    return out

def blocks_ok(S, a):            # Theorem 1(a): {a(0..s)} = integers of rank <= s
    m = 0; ok = True
    for n, y in enumerate(a):
        m = max(m, rk(y))
        if n in S and m != n: ok = False   # terms are distinct, so max rank = n iff the set is R_n
    return ok

def full_check(S):
    S = set(S); L = sorted(S); M = L[-1]; a = walk(S, 2*M+5)
    assert len(set(a)) == len(a)
    if not blocks_ok(S, a[:M+1]): return 'blocks'
    for s in L:                  # Theorem 1(b): a(s) is an end of R_s or its inner neighbour
        lo, hi = -(s//2), (s+1)//2
        if a[s] not in (lo, lo+1, hi-1, hi): return 'position'
    for s, t in zip(L, L[1:]):   # Theorem 2: deviation bounds for s < n <= s+
        g = t-s; d = [abs(a[n])-F(n, 2) for n in range(s+1, t+1)]
        if max(d) > F(g, 4)+F(1, 2) or min(d) < -F(3*g, 8)-F(1, 4): return 'deviation'
        if max(d) < F(g, 4)-F(1, 2): return 'deviation-lower'
    tail = a[M+1:]               # Corollary: after max S the walk moves by a constant +-1
    e = 1 if tail[0] > 0 else -1
    if any(tail[j] != tail[0]+e*j for j in range(len(tail))): return 'tail'
    if tail[0] not in ((M+1)//2+1, -(M//2)-1): return 'tail-start'
    return None

def main():
    M, R = int(sys.argv[1]), int(sys.argv[2]); cnt = 0; bad = []; err = 0
    for m in range(1 << (M-2)):
        S = {1, 2} | {i+3 for i in range(M-2) if m >> i & 1}
        cnt += 1; r = full_check(S)
        if r: bad.append((sorted(S), r))
    err += len(bad)
    print('exhaustive M=%d: sets %d, failures %d %s' % (M, cnt, len(bad), bad[:3]))
    random.seed(20261226); bad = []
    for _ in range(R):
        N = random.choice([40, 120, 400])
        S = {1, 2} | {random.randint(3, N) for _ in range(random.randint(1, 40))}
        r = full_check(S)
        if r: bad.append((sorted(S), r))
    err += len(bad)
    print('random: sets %d, failures %d %s' % (R, len(bad), bad[:3]))
    # Remark after Theorem 2: S = {1,2,4k}, explicit walk and extreme deviations
    w = 0
    for k in range(2, 101):
        a = walk({1, 2, 4*k}, 4*k)
        e = [0, 1, -1] + [-i for i in range(2, 2*k+1)] + list(range(2*k, 1, -2)) + list(range(3, 2*k, 2))
        d = [abs(a[n])-F(n, 2) for n in range(3, 4*k+1)]
        w += a != e or min(d) != F(3-3*k, 2) or max(d) != k-F(1, 2)
    err += w; print('S={1,2,4k}, k=2..100: walks or extreme values that differ from the formulas: %d' % w)
    # Proposition 3: for t>=3 the number 2 cannot be replaced by t
    fails = []
    for t in range(3, 61):
        S = {3: {1, 3, 8, 9}}.get(t, {1, t, t+1})
        if t == 4:
            S = next({1, 4, u, v} for v in range(6, 40) for u in range(5, v)
                     if not blocks_ok({1, 4, u, v}, walk({1, 4, u, v}, v)))
            print('t=4 witness', sorted(S))
        if blocks_ok(S, walk(S, max(S))): fails.append(t)
    err += len(fails)
    print('Prop 3, t=3..60: sets that unexpectedly keep the block property:', fails)
    # controls: the checker must reject sets without 2, and a damaged walk
    c = n = 0
    for m in range(1 << 10):
        S = {1} | {i+3 for i in range(10) if m >> i & 1}
        n += 1; c += not blocks_ok(S, walk(S, max(S)))
    err += c != 264
    print('control A (2 not in S, max<=12): rejected %d of %d' % (c, n))
    c = 0
    for _ in range(200):
        S = {1, 2} | {random.randint(3, 60) for _ in range(6)}; a = walk(S, max(S))
        s = random.choice(sorted(S)[2:]); a[s-1] = 10**6
        c += not blocks_ok(S, a)
    err += c != 200
    print('control B (one term damaged): rejected %d of 200' % c)
    print('ERRORS: %d' % err)
    return 1 if err else 0
sys.exit(main())
