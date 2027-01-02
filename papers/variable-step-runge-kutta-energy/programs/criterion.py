"""Exact rational check of the energy expansion for products of Taylor polynomials.

For a list of step sizes h the program multiplies the polynomials sum_{k<=p} (h z)^k/k!, rewrites
||R(L)u||^2 as sum_k beta_k ||L^k u||^2 + sum_ij gamma_ij [L^i u, L^j u]  by repeated use of
<L v, w> = -[v, w] - <v, L w>, and compares the result with the formulas of the paper.  The code
knows nothing about the formulas until the comparison.  Standard library only."""
import random, sys
from fractions import Fraction as F
from math import comb, factorial as f

def product(p, hs):
    r = [F(1)]
    for h in hs:
        a = [F(h)**k / f(k) for k in range(p + 1)]
        q = [F(0)] * (len(r) + p)
        for i, x in enumerate(r):
            for j, y in enumerate(a):
                q[i + j] += x * y
        r = q
    return r

def expansion(r, size):
    """beta_0..beta_size and the block gamma_ij, i, j < size."""
    n = len(r)
    beta = [F(0)] * (n + 1)
    g = [[F(0)] * size for _ in range(size)]
    for i in range(n):
        for j in range(n):
            c, lo, hi = r[i] * r[j], min(i, j), max(i, j)
            while hi - lo >= 2:                       # <x^hi, x^lo> = -[x^(hi-1), x^lo] - <x^(hi-1), x^(lo+1)>
                if hi - 1 < size:
                    g[hi - 1][lo] -= c / 2
                    g[lo][hi - 1] -= c / 2
                c, hi, lo = -c, hi - 1, lo + 1
            if hi == lo:
                beta[lo] += c
            elif lo < size:                           # <x^(l+1), x^l> = -[x^l, x^l]/2
                g[lo][lo] -= c / 2
    return beta, g

def positive_definite(M):
    M = [row[:] for row in M]
    n = len(M)
    for i in range(n):
        if M[i][i] <= 0:
            return False
        for a in range(i + 1, n):
            q = M[a][i] / M[i][i]
            for b in range(i, n):
                M[a][b] -= q * M[i][b]
    return True

def check(p, hs):
    m, T = p // 2, sum(map(F, hs))
    S1, S2 = sum(F(h)**(p + 1) for h in hs), sum(F(h)**(p + 2) for h in hs)
    beta, g = expansion(product(p, hs), m + 1)
    assert beta[0] == 1 and all(b == 0 for b in beta[1:m + 1])
    assert beta[m + 1] == -2 * (p + 1) * S2 / f(p + 2)
    for i in range(m + 1):
        for j in range(m + 1):
            want = -T**(i + j + 1) / (f(i) * f(j) * (i + j + 1))
            if i == j == m:
                want += S1 / f(p + 1)
            assert g[i][j] == want, (p, hs, i, j)
    inside = comb(p, m) * S1 < T**(p + 1)
    assert positive_definite([[-x for x in row] for row in g]) == inside
    return inside

def identity(n):
    """1/(i+j+1) = sum_k (2k+1) al(k,i) al(k,j) and the last pivot."""
    def al(k, i):
        a = F(1)
        for l in range(k):
            a *= i - l
        for l in range(k + 1):
            a /= i + l + 1
        return a
    for i in range(n):
        for j in range(n):
            assert sum((2 * k + 1) * al(k, i) * al(k, j) for k in range(min(i, j) + 1)) == F(1, i + j + 1)
    for m in range(1, n):
        assert (2 * m + 1) * (al(m, m) / f(m))**2 == F(1, comb(2 * m, m) * f(2 * m + 1))

def bracket(p, bits=40):
    """alpha_p in (1/2, 1): binom(p,p/2)(t^(p+1) + (1-t)^(p+1)) = 1, as a certified rational bracket."""
    lo, hi = F(1, 2), F(1)
    g = lambda t: comb(p, p // 2) * (t**(p + 1) + (1 - t)**(p + 1))
    assert g(lo) < 1 < g(hi)
    for _ in range(bits):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if g(mid) < 1 else (lo, mid)
    return lo, hi

if __name__ == "__main__":
    random.seed(20270102)
    identity(25)
    print("sum-of-squares identity of the Hilbert matrix and the pivots: ok for indices < 25")
    for p in (4, 8, 12, 16, 20, 24, 28):
        row = [check(p, [1] * N) for N in (1, 2, 3, 4)]
        assert row == [False, True, True, True]
    print("equal steps, p = 4, 8, ..., 28, N = 1, 2, 3, 4: condition fails only for N = 1")
    tot = ins = 0
    for p, reps in ((4, 300), (8, 150), (12, 60), (16, 24), (20, 12), (24, 6)):
        for _ in range(reps):
            N = random.randint(2, 6 if p <= 12 else 4)
            hs = [F(random.randint(1, 30), random.randint(1, 6)) for _ in range(N)]
            ins += check(p, hs); tot += 1
    print(f"random step sizes: {tot} lists, {ins} with the condition, {tot - ins} without; "
          "all entries and the definiteness agree with the paper")
    print("\n  p   alpha_p   ratio rho_p   waiting time kappa_p")
    for p in (4, 8, 12, 16, 20, 24, 28, 40, 60, 100):
        lo, hi = bracket(p)
        assert hi - lo < F(1, 10**11)
        t = float(lo)
        print(f"{p:4d}  {t:.5f}   {t / (1 - t):.5f}       {1 / t:.5f}")
