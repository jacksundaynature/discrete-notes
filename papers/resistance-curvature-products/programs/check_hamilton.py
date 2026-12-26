"""tree x cycle: Hamiltonian iff Delta<=n on small cases (Batagelj-Pisanski, as cited later)"""
from rc import *
def ham(N, ed):
    nb = [[] for _ in range(N)]
    for a, b in ed: nb[a].append(b); nb[b].append(a)
    def go(v, S):
        if S == (1 << N)-1: return 0 in nb[v]
        for w in nb[v]:
            if not S >> w & 1:
                T = S | 1 << w
                if all(T >> u & 1 or sum(not T >> t & 1 or t in (w, 0) for t in nb[u]) >= 2 for u in range(N)) and go(w, T): return True
        return False
    return go(0, 1)
c = 0
for t in range(2, 7):
    for T in graphs(t):
        if len(T) != t-1: continue
        D = max(sum(v in e for e in T) for v in range(t))
        for n in (3, 4, 5):
            if t*n > 20: continue
            C = [(i, (i+1) % n) for i in range(n)]; x = ham(t*n, product(t, T, n, C)); c += 1
            if D >= n: print('order', t, 'Delta', D, 'n', n, 'Hamiltonian', x)
            assert x == (D <= n)
print('pairs', c, 'agree with Delta<=n')
K24 = [(i, 2+j) for i in range(2) for j in range(4)]
print('K24 x K2 Hamiltonian:', ham(12, product(6, K24, 2, [(0, 1)])), '| class', classify(12, product(6, K24, 2, [(0, 1)]))[:2])
