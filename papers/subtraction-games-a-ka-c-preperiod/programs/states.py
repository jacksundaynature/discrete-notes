"""The state machine of AMR-2026-035 (Lemma 6 there), and the direct computation of one Grundy sequence.
States: ('0',), ('O',i), ('S',i,u). Columns x=0..a-1; the particle in column x moves to column x+s in the next turn."""
from math import gcd
from rowcheck import init_state, nxt

def run(k, a, j, s):
    """(survivor 'S', 'O' or '0', D, E): D = last turn in which a life changes, E = last turn in which a state changes"""
    m = k//2; K = k+1; types = [(k - j - (x < s)) % K for x in range(a)]
    cur = [init_state(P, m) for P in types]; sign = [1 if P % 2 == 0 else -1 for P in types]
    D = E = t = quiet = 0; N = a//gcd(a, s) if s else 1
    while quiet < N + m + 1:                       # after this many turns without a change nothing can change any more
        new = [None]*a; ns = list(sign); change = hit = False
        for x in range(a):
            X = cur[(x - s) % a]; Y = new[x] = nxt(X, sign[x], m)
            if X[0] != '0': ns[x] = 1 if X[0] == 'S' else -1
            change |= Y != X; hit |= Y[:2] != X[:2]
        t += 1
        if change: E = t; quiet = 0
        else: quiet += 1
        if hit: D = t
        cur, sign = new, ns
    return ''.join(sorted({X[0] for X in cur} - {'0'})) or '0', D, E

def direct(a, b, c, N):
    """g(0), ..., g(N-1) for the moves a, b, c"""
    g = bytearray(N)
    for n in range(N):
        o = {g[n-d] for d in (a, b, c) if d <= n}; v = 0
        while v in o: v += 1
        g[n] = v
    return g

def onset(g, p):
    """least L with g[n]=g[n+p] for all n>=L in the computed range"""
    n = len(g) - p - 1
    while n >= 0 and g[n] == g[n+p]: n -= 1
    return n + 1
