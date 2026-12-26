"""Finite checks for the lower-bound family."""

def L(V):
    """suffix-maximal right-maximal factors of V"""
    n = len(V)
    prev = [0] * (n + 1)
    ctx = set()
    for p in range(n):
        cur = [0] * (n + 1)
        for q in range(n):
            # cur[q+1] = length of the longest common suffix of V[:p+1], V[:q+1]
            cur[q + 1] = prev[q] + 1 if V[p] == V[q] else 0
        for q in range(n):
            if V[p] != V[q]:
                ctx.add(V[p - prev[q]:p])
        prev = cur
    R = sorted(x[::-1] for x in ctx)
    return {x[::-1] for x, y in zip(R, R[1:] + [None]) if y is None or not y.startswith(x)}

def sre(V):
    foll = {}
    for x in L(V):
        foll[x] = {V[i + len(x)] for i in range(len(V) - len(x)) if V.startswith(x, i)}
    return sum(len(s) for s in foll.values())

def A(j):
    return 'a' + 'b' * j

def words(m, t):
    U = ''.join((A(i) + A(2 * m - i)) * 2 for i in range(1, m))
    P, Q = A(2 * m), A(2 * m + 2 + t)
    W = P + Q + U
    V = dict(ins=A(4 * m + 2 + t) + U, sub=A(4 * m + 3 + t) + U,
             dele=P + 'a' + Q + U, rot=Q + U + P)
    return W, V

worst = 0
cases = 0
for m in range(3, 17):
    for t in sorted({0, 1, 2, 3, 2 * m, 4 * m, 8 * m + 7, 8 * m + 11}):
        W, V = words(m, t)
        assert len(W) == 4 * m * (m + 1) + t
        # the four operations really give W
        v = V['ins']; assert any(v[:k] + 'a' + v[k:] == W for k in range(len(v) + 1))
        v = V['sub']; assert sum(x != y for x, y in zip(v, W)) == 1 and len(v) == len(W)
        v = V['dele']; assert any(v[:k] + v[k + 1:] == W for k in range(len(v)))
        v = V['rot']; assert W in v + v and len(v) == len(W)
        LW = L(W)
        for i in range(1, m - 1):
            h = 2 * m - i
            for x in ('b' * i + A(h), 'b' * (h + 1) + A(i), 'b' * h + A(i) + A(h) + A(i)):
                assert x in LW, (m, t, i, x)
        sw, swd = sre(W), sre(W + '$')
        assert sw == 2 * len(LW) >= 6 * m - 12
        for name, v in V.items():
            l = len(L(v))
            assert l <= 2 * m + 2, (m, t, name, l)
            worst = max(worst, l - 2 * m)
            assert swd - sre(v + '$') >= 2 * m - 18
            cases += 1
    W0, V0 = words(m, 0)
    print('m=%2d  sre(W_m)=%d (6m-4=%d)  chi(W_m)=%d ' % (m, sre(W0), 6 * m - 4, sre(W0 + '$')),
          ' '.join('%s:%d' % (k, sre(v + '$')) for k, v in V0.items()), flush=True)
print('operation cases:', cases, '; largest |L(V)|-2m:', worst)
assert worst > 0
print('control: the bound |L(V)| <= 2m fails')
