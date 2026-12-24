"""Lemma 4 and the table of survivors.
(1) The recursion (2) of the paper against a direct simulation of the rules, for cyclic words of (class, life); control: without the +1 in (2)
(2) survivor, D and E from the recursion against the state machine"""
import itertools, random
from math import gcd
from states import run

def simulate(w, turns):
    """remaining lives after turns 0..turns. In turn t the particle n is in column t-n mod N."""
    N = len(w); life = [l for _, l in w]; sign = [w[(-c) % N][0] for c in range(N)]; H = [list(life)]
    for t in range(1, turns+1):
        ns = list(sign)
        for n in range(N):
            c = (t - n) % N
            if life[n] > 0:
                if sign[c] != w[n][0]: life[n] -= 1
                ns[c] = w[n][0]
        sign = ns; H.append(list(life))
    return H

def recursion(w, turns, one=1):
    N = len(w); B = [[0]*N]
    for t in range(turns+1):
        p = B[-1]; B.append([max(0, p[n-1] - w[n][1]) if w[n][0] == 'O' else min(t+1, p[n-1] + w[n][1] + one) for n in range(N)])
    return [[max(0, w[n][1] - (B[t][n-1] if w[n][0] == 'O' else t - B[t][n-1])) for n in range(N)] for t in range(turns+1)]

def class_life(P, m): return ('S', P//2) if P % 2 == 0 else ('O', m-1-P//2)

if __name__ == '__main__':
    A = [(X, l) for X in 'OS' for l in range(4)]; random.seed(2)
    W = [(w, 14) for N in range(1, 5) for w in itertools.product(A, repeat=N)]
    W += [([(random.choice('OS'), random.randint(0, 8)) for _ in range(random.randint(5, 14))], 40) for _ in range(4000)]
    H = [simulate(w, T) for w, T in W]
    print('(1) words', len(W), 'differences', sum(h != recursion(w, T) for h, (w, T) in zip(H, W)),
          'control, differences', sum(h != recursion(w, T, 0) for h, (w, T) in zip(H, W)))
    n = bad = 0; count = {}; top = {}
    for k in range(4, 21, 2):
        m = k//2; K = k+1
        for a in range(1, 24 if k <= 12 else 14):
            for j in range(K):
                for s in range(a):
                    c, D, E = run(k, a, j, s); N = a//gcd(a, s) if s else 1
                    w = [class_life((k - j - (((-i*s) % a) < s)) % K, m) for i in range(N)]
                    T = D + N + 2*m + 4; L = recursion(w, T); d = max([t for t in range(1, T+1) if L[t] != L[t-1]], default=0)
                    alive = {X for (X, _), z in zip(w, L[-1]) if z}; c2 = '0' if not alive else alive.pop() if len(alive) == 1 else 'both'
                    e = max([d] + [l-1 for (X, l), z in zip(w, L[-1]) if X == 'S' and z])
                    n += 1; bad += (c, D, E) != (c2, d, e); count[c] = count.get(c, 0) + 1
                    top[k, j % 2] = max(top.get((k, j % 2), 0), E)
    print('(2) residues', n, count, 'differences', bad)
    print('    largest E for (k, parity of j):', top)
