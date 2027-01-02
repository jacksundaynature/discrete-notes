"""Exact rational check on concrete dissipative matrices: is ||R u|| <= ||u|| for all u?

R is the product of the steps, computed with Fractions; R^T R - I is tested for negative
semidefiniteness by exact symmetric elimination.  For step sizes beyond the limit the program builds
the vector of the sharpness proof and compares its energy gain with the predicted first-order term."""
import random
from fractions import Fraction as F
from math import comb, factorial as f

def mul(A, B):
    Bt = list(zip(*B))
    return [[sum((x * y for x, y in zip(r, c) if x and y), F(0)) for c in Bt] for r in A]

def jacobi(n):
    """-1/2 in the corner, 1 above and -1 below the diagonal."""
    L = [[F(0)] * n for _ in range(n)]
    L[0][0] = F(-1, 2)
    for i in range(n - 1):
        L[i][i + 1], L[i + 1][i] = F(1), F(-1)
    return L

def random_dissipative(n, rank, rng):
    """skew part minus G G^T with G of the given rank; entries divided so that the norm is about 1."""
    A = [[F(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            A[i][j] = F(rng.randint(-3, 3), 3 * n); A[j][i] = -A[i][j]
    G = [[F(rng.randint(-2, 2), 2 * n) for _ in range(rank)] for _ in range(n)]
    return [[A[i][j] - sum(x * y for x, y in zip(G[i], G[j])) for j in range(n)] for i in range(n)]

def step(L, p, h):
    n = len(L)
    X = [[h * x for x in r] for r in L]
    S = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    T = [r[:] for r in S]
    for k in range(1, p + 1):
        T = [[x / k for x in r] for r in mul(T, X)]
        S = [[a + b for a, b in zip(r, q)] for r, q in zip(S, T)]
    return S

def run(L, p, hs):
    n = len(L)
    R = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    for h in hs:
        R = mul(step(L, p, h), R)
    return R

def no_growth(R):
    """I - R^T R positive semidefinite, decided exactly."""
    n = len(R)
    Rt = [list(c) for c in zip(*R)]
    G = mul(Rt, R)
    M = [[F(int(i == j)) - G[i][j] for j in range(n)] for i in range(n)]
    assert all(type(x) is F for r in M for x in r)    # no floating point anywhere
    for i in range(n):
        if M[i][i] < 0:
            return False
        if M[i][i] == 0:
            if any(M[i][j] for j in range(i + 1, n)):
                return False
            continue
        for a in range(i + 1, n):
            q = M[a][i] / M[i][i]
            if q:
                for b in range(i, n):
                    M[a][b] -= q * M[i][b]
    return True

def inside(p, hs):
    return comb(p, p // 2) * sum(F(h)**(p + 1) for h in hs) < sum(map(F, hs))**(p + 1)

def l_beta(n, b):
    """-1 in the corner, b above and -b below the diagonal."""
    L = [[F(0)] * n for _ in range(n)]
    L[0][0] = F(-1)
    for i in range(n - 1):
        L[i][i + 1], L[i + 1][i] = F(b), F(-b)
    return L

def energy_gain(p, hs, t, L):
    """||u^N||^2 - ||u||^2 for the vector u of the sharpness proof (size p/2 + 1)"""
    m = p // 2
    T = sum(map(F, hs)); th = [F(h) / T for h in hs]
    n = m + 1
    # minimiser y of the exponential form: sum_i al(k,i)/i! y_i = 0 for k < m, y_m = 1
    def al(k, i):
        a = F(1)
        for l in range(k): a *= i - l
        for l in range(k + 1): a /= i + l + 1
        return a
    y = [F(0)] * n; y[m] = F(1)
    for k in range(m - 1, -1, -1):
        y[k] = -sum(al(k, i) / f(i) * y[i] for i in range(k + 1, n)) * f(k) / al(k, k)
    # u with (L^j u)_0 t^j = y_j: rows e_0^T L^j
    rows, r = [], [F(int(i == 0)) for i in range(n)]
    for j in range(n):
        rows.append(r)
        r = [sum(r[a] * L[a][b] for a in range(n)) for b in range(n)]
    u = [F(0)] * n
    for j in range(n):                                # lower triangular with unit diagonal
        u[j] = (y[j] / t**j - sum(rows[j][i] * u[i] for i in range(j))) / rows[j][j]
    v = u
    for h in th:
        S = step(L, p, h * t)
        v = [sum(a * b for a, b in zip(r, v)) for r in S]
    return sum(x * x for x in v) - sum(x * x for x in u)

def gain(p, hs, t):
    """gain / t for the section of J of size p/2 + 1, and the limit predicted in the paper"""
    T = sum(map(F, hs))
    eta = sum((F(h) / T)**(p + 1) for h in hs) / f(p + 1)
    return energy_gain(p, hs, t, jacobi(p // 2 + 1)) / t, eta - F(1, comb(p, p // 2) * f(p + 1))

def at_limit(p, rest, bits=400):
    """a step a such that [a] + rest satisfies C_p sum h^(p+1) = T^(p+1) up to 2^-bits, a the largest"""
    lo = max(map(F, rest)); hi = 4 * sum(map(F, rest))
    assert inside(p, [lo] + rest) and not inside(p, [hi] + rest)
    for _ in range(bits):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if inside(p, [mid] + rest) else (lo, mid)
    return [hi] + rest

if __name__ == "__main__":
    rng = random.Random(5)
    cases = {4: [[1, 1], [1, 2], [2, 1], [1, 1, 1], [3, 1, 2], [1, F(1, 4), F(1, 4), F(1, 4)], [1], [1, 3], [3, 1], [5, 1, 1]],
             8: [[1, 1], [2, 3], [3, 2], [1, 2, 1], [1], [1, 2], [2, 1], [5, 1, 1]],
             12: [[1, 1], [3, 4], [1, 2, 1], [1], [1, 2], [3, 1]]}
    for p, lists in cases.items():
        t = F(1, 20) if p == 4 else F(1, 200) if p == 8 else F(1, 2000)
        for hs in lists:
            T = sum(map(F, hs)); th = [F(h) / T * t for h in hs]
            ok = no_growth(run(jacobi(p // 2 + 3), p, th))
            assert ok == inside(p, hs), (p, hs, ok)
        print(f"p = {p}: matrix J of size {p // 2 + 3}, elapsed time {t}: growth exactly for the "
              f"{sum(not inside(p, h) for h in lists)} of {len(lists)} lists beyond the limit")
    cnt = 0
    for p, reps in ((4, 30), (8, 8)):
        for _ in range(reps):
            n = rng.randint(3, 6)
            L = random_dissipative(n, rng.randint(1, 3), rng)
            while True:
                hs = [F(rng.randint(1, 9)) for _ in range(rng.randint(2, 5))]
                if 2 * max(hs) <= sum(hs): break
            s = F(1, 4) / max(hs)
            assert no_growth(run(L, p, [h * s for h in hs])), (p, L, hs)
            cnt += 1
    print(f"random dissipative matrices, elapsed time >= 2 * largest step: {cnt} cases, no growth")
    for p, hs in ((4, [1]), (4, [5, 2]), (8, [2, 1]), (12, [3, 2]), (16, [3, 2]), (20, [1])):
        a, b = gain(p, hs, F(1, 10**9))
        assert a > 0 and b > 0 and abs(a / b - 1) < F(1, 1000), (p, hs, float(a), float(b))
        print(f"p = {p}, steps {hs}: gain/t at t = 1e-9 is {float(a):.4e}, predicted limit {float(b):.4e}")
    for p, rest, b in ((4, [1], F(1, 10)), (4, [1, 2, 2], F(1, 10)), (8, [1], F(1, 100)), (8, [3, 2], F(1, 100)), (12, [1], F(1, 200))):
        hs = at_limit(p, rest); T = sum(hs)
        sg = (p + 1) * sum((h / T)**(p + 2) for h in hs) / f(p + 2)
        t = F(1, 10**14)
        q = energy_gain(p, hs, t, l_beta(p // 2 + 1, b)) / (2 * sg * t * t)
        assert F(1, 2) < q < 1
        print(f"p = {p}, {len(hs)} steps exactly at the limit (to 2^-400), L_beta with beta = {b}: "
              f"gain/(2 sigma t^2) = {float(q):.5f}")
