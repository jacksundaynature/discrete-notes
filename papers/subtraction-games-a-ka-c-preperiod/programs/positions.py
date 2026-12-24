"""Lemmas 5 and 6: the last place where the output of one visit differs from the shifted input (or from itself moved by K).
The output is made with the mex rule from the rows of the states; the closed forms are compared with it."""
from rowcheck import T, state

def measure(X, eps, m, q):
    """last y with G(y) != u(y-q) (q=1 or k), or G(y) != G(y-K) (q='K'), as distance from the anchor; None if there is none"""
    k = 2*m; K = k+1; R = m+8; H = 4; st = state(X, m, R)
    u = [int(z) for r in range(-H, R) for z in (T(0, m) if r <= 0 else st[r])]; own = T(eps % K, m); g = []
    for y in range(len(u)):
        if y < H*K: g.append(int(own[y % K])); continue
        S = {g[y-1], g[y-k], u[y]}; v = 0
        while v in S: v += 1
        g.append(v)
    src, d = (g, K) if q == 'K' else (u, q)
    z = [y for y in range(d+K, len(g)) if g[y] != src[y-d]]
    return z[-1] - 5*K if z else None

def lemma5(X, eps, m, q):
    k = 2*m; K = k+1
    if X[0] == 'O':
        if q == k: return K if eps == 1 else None                       # (2)
        return None if X[1] == 1 and eps == 1 else 2*K + 2*(X[1]-1)      # (3), also for the states that the paper does not need
    _, i, u = X; g = m-i-u
    if q == 1:                                                          # (1)
        if g == 0: return 1 if eps == -1 else None
        if g == 1: return k+3 if (m, i, u) == (2, 1, 0) else (u+1)*(k-1)
        return 2*k-1 + u*(k-1)
    if i == m: return k+2 if eps == 1 else None
    return 2*k+1 if i == m-1 else 3*k + (k-1)*min(u, m-i-2)

def measure0(P, m):
    """turn 0, own type P, the input starts at y=0 with type k: last y with G(y) != G(y-K)"""
    k = 2*m; K = k+1; n = (m+9)*K; g = [int(z) for z in T(P, m)]; t = T(k, m)
    for y in range(n):
        S = {g[-1], g[-k], int(t[y % K])}; v = 0
        while v in S: v += 1
        g.append(v)
    z = [y for y in range(n) if g[y+K] != g[y]]
    return z[-1] if z else None

if __name__ == '__main__':
    n1 = b1 = c1 = n3 = b3 = c3 = 0
    for m in range(2, 13):
        k = 2*m
        for X in [('O', i) for i in range(1, m)] + [('S', i, u) for i in range(1, m+1) for u in range(m-i+1)]:
            for eps in (1, -1):
                q = 1 if X[0] == 'S' else k; v = measure(X, eps, m, q); f = lemma5(X, eps, m, q)
                n1 += 1; b1 += v != f; c1 += v != (f+1 if f is not None else 0)
                v = measure(X, eps, m, 'K'); f = lemma5(X, eps, m, 'K')
                n3 += 1; b3 += v != f; c3 += v != (f+1 if f is not None else 0)
    print('Lemma 5 (1), (2): states and signs', n1, 'differences', b1, 'control', c1)
    print('Lemma 5 (3), general form: states and signs', n3, 'differences', b3, 'control', c3)
    print('Lemma 6: m = 2..12, differences', sum((measure0(2*m-3, m), measure0(2, m)) != (4*m-1, 2) for m in range(2, 13)))
