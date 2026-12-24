"""The recurrence z(n) = 1 iff z(n-4) = z(n-5) = z(n-c) = 0 (n >= c), c = 9q, started with
z(n) = 1 iff 3 | n on 0 <= n < c.  Claim: for every q >= 1 the sequence is V_q^oo with

  V_q = (100)^{3q} (000011010)^q 0 (000001011)^q 000000,   |V_q| = 27q+7 = 3c+7,

and 27q+7 is the least period.  Python 3, standard library only."""
H = 9
V = [('100100100', 1, 0), ('000011010', 1, 0), ('0', 0, 1), ('000001011', 1, 0), ('000000', 0, 1)]
def expand(P, q): return ''.join(w*(x*q+y) for w, x, y in P)

def certificate(V, r=0):
    """Endpoint certificate for V V on [c, 2|V|).  Positions are pairs (coefficient of q, constant)."""
    seg = []; s = k = 0
    for w, x, y in V + V:
        if x == 0:
            for ch in w*y: seg.append(((s, k), (s, k+1), ch)); k += 1
        else: seg.append(((s, k), (s+H*x, k+H*y), w)); s += H*x; k += H*y
    end = (s, k); c = (H, r)
    pts = {(e[0]+d[0], e[1]+d[1]) for lo, hi, _ in seg for e in (lo, hi) for d in ((0, 0), (0, 4), (0, 5), c)}
    Q = 1
    while any(A < C and (C-A)*Q + L - K < H for A, K in pts for C, L in pts): Q += 1
    def letter(p):
        for lo, hi, w in seg:
            if lo <= p < hi: return w[(p[1]-lo[1] + (p[0]-lo[0])*Q) % len(w)]
        raise AssertionError
    order = sorted(p for p in pts if c <= p <= end); tests = 0
    for lo, hi in zip(order, order[1:]):
        for i in range(H if lo[0] < hi[0] else min(H, hi[1]-lo[1])):
            p = (lo[0], lo[1]+i)
            old = [letter((p[0]-d[0], p[1]-d[1])) for d in ((0, 4), (0, 5), c)]
            if (letter(p) == '1') != (old == ['0']*3): return None
            tests += 1
    for q in range(1, Q+1):                      # direct check of the small parameters
        v = expand(V, q)*2; m = H*q + r
        assert v[:m] == ('100'*(3*q+1))[:m]
        if any((v[n] == '1') != (v[n-4] == v[n-5] == v[n-m] == '0') for n in range(m, len(v))): return None
    return Q, len(order)-1, tests

def simulate(q):
    """exact (preperiod, period) by detecting the first repeated state"""
    c = H*q; mask = (1 << c) - 1; st = 0; z = []
    for i in range(c): z.append(int(i % 3 == 0)); st = (st << 1 | z[-1]) & mask
    seen = {st: c}
    while True:
        v = int(not ((st >> 3) & 1 or (st >> 4) & 1 or (st >> (c-1)) & 1))
        z.append(v); st = (st << 1 | v) & mask; n = len(z)
        if st in seen:
            p = n - seen[st]; l = seen[st]
            while l and z[l-1] == z[l-1+p]: l -= 1
            return l, p, ''.join(map(str, z[:p]))
        seen[st] = n

if __name__ == '__main__':
    print('certificate (Q, intervals, tests):', certificate(V))
    bad = tot = 0
    for i, (w, x, y) in enumerate(V):
        for j in range(len(w)):
            W = V[:i] + [(w[:j] + str(1-int(w[j])) + w[j+1:], x, y)] + V[i+1:]
            tot += 1
            try: bad += certificate(W) is None
            except AssertionError: bad += 1
    print('control: words with one letter changed', tot, ' rejected', bad)
    for q in (1, 2, 3):                          # the marker 0^7 occurs once on the circle
        v = expand(V, q); assert sum((v+v)[i:i+7] == '0'*7 for i in range(len(v))) == 1
    for w, x, y in V:
        if x: assert '0'*7 not in w*3
    print('marker 0000000 occurs once on the circle for q = 1, 2, 3, and not inside a repeated block')
    ok = [simulate(q) == (0, 27*q+7, expand(V, q)) for q in range(1, 41)]
    print('simulation, q = 1..40: agree', sum(ok), 'of', len(ok))
