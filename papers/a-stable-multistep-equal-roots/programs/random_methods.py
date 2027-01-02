"""Random A-stable methods of order 2, built in exact rational arithmetic from random sigma and random T >= 0.
Checks: order 2 and the error constant from the definition; the quadrature formula of Lemma 3;
|C| >= 1/12 + y*^2/4 (Theorem 2) and y* >= a tan(pi/(2k)) (Lemma 4)."""
import random
import sys
from mpmath import mp, mpf, mpc, atan2, tan, pi, polyroots, findroot, cos
from common import Q, mul, add, val, to_zeta, order_and_constant

mp.dps = 30
K = int(sys.argv[1])                                     # number of steps, 2..7
random.seed(20270102 + K)


def solve(M, b):
    n = len(M)
    A = [row[:] + [b[i]] for i, row in enumerate(M)]
    for c in range(n):
        p = next(i for i in range(c, n) if A[i][c] != 0)
        A[c], A[p] = A[p], A[c]
        A[c] = [x / A[c][c] for x in A[c]]
        for i in range(n):
            if i != c and A[i][c] != 0:
                f = A[i][c]
                A[i] = [x - f * y for x, y in zip(A[i], A[c])]
    return [A[i][n] for i in range(n)]


def random_sigma(k, kappa):
    """s(z) monic with rational coefficients, and the numbers z_j."""
    s, zs, n = [Q(1)], [], k
    while n:
        if n > 1 and random.random() < 0.6:
            while True:
                x, y = (Q(random.randint(-20, 20), 20) * kappa for _ in range(2))
                if y and x * x + y * y <= kappa * kappa:
                    break
            d = (1 - x) ** 2 + y * y                      # (1+w)/(1-w) for w = x+iy
            u, v = (1 - x * x - y * y) / d, 2 * y / d
            s = mul(s, [u * u + v * v, 2 * u, Q(1)])
            zs += [mpc(mpf(u.numerator) / u.denominator, sg * mpf(v.numerator) / v.denominator) for sg in (1, -1)]
            n -= 2
        else:
            x = Q(random.randint(-20, 20), 20) * kappa
            t = (1 + x) / (1 - x)
            s = mul(s, [t, Q(1)])
            zs.append(mpc(mpf(t.numerator) / t.denominator))
            n -= 1
    return s, zs


def method(s, T, k):
    """r with r(z)s(-z)+r(-z)s(z) = 2 That(z), That(iy) = T(y), deg r < k; scaled so that z r/s -> 2."""
    sm = [c * (-1) ** i for i, c in enumerate(s)]
    rows = [[Q(0)] * k for _ in range(k)]
    for j in range(k):
        p = mul([Q(0)] * j + [Q(1)], sm)
        for i in range(k):
            rows[i][j] = 2 * p[2 * i] if 2 * i < len(p) else Q(0)
    That = [c * (-1) ** (i // 2) if i % 2 == 0 else Q(0) for i, c in enumerate(T)]
    rhs = [2 * That[2 * i] if 2 * i < len(That) else Q(0) for i in range(k)]
    r = solve(rows, rhs)
    f = 2 / r[k - 1]
    return [c * f for c in r]


def phase(zs, y):
    return sum(atan2(y + z.imag, z.real) for z in zs)


def nodes(zs, k):
    out = []
    for m in range(-k + 1 - k % 2, k + 1, 2):
        target = m * pi / 2
        if abs(m) >= k:
            continue
        lo, hi = mpf(-1), mpf(1)
        while phase(zs, lo) > target:
            lo *= 2
        while phase(zs, hi) < target:
            hi *= 2
        for _ in range(110):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if phase(zs, mid) < target else (lo, mid)
        out.append((m, (lo + hi) / 2))
    return out


def integral(P, zs, N=1200):
    """int P(y)/|s(iy)|^2 dy with y = tan(x): trapezoidal rule for a smooth periodic function."""
    t = mpf(0)
    for i in range(N):
        y = tan(pi * (i + mpf(1) / 2) / N - pi / 2)
        w = 1 + y * y
        for z in zs:
            w /= abs(z + 1j * y) ** 2
        t += val(P, y) * w
    return t * pi / N


cases, tight = 0, mpf(10)
worst = mpf(0)
for k in [K]:
    for trial in range(25):
        kappa = Q(random.randint(1, 9), 10)
        s, zs = random_sigma(k, kappa)
        a = (1 - kappa) / (1 + kappa)
        d = k - 2
        p = [Q(random.randint(-9, 9)) if (i - d) % 2 == 0 else Q(0) for i in range(d + 1)]
        q = [Q(random.randint(-9, 9)) if (i - d) % 2 else Q(0) for i in range(d + 1)]
        T = add(mul(p, p), mul(q, q))
        if not any(T):
            T = [Q(1)]
        r = method(s, T, k)
        al, be = to_zeta(r, k), to_zeta(s, k)
        res, C = order_and_constant(al, be)
        assert res == [0, 0, 0] and al[k] != 0 and be[k] != 0
        assert C < Q(-1, 12)
        quot = -4 * (C + Q(1, 12))                          # exact
        quot = mpf(quot.numerator) / quot.denominator
        nd = nodes(zs, k)
        ys = min(y for m, y in nd if y > 0)
        af = mpf(a.numerator) / a.denominator
        assert quot >= ys ** 2 - mpf(10) ** -20
        assert ys >= af * tan(pi / (2 * k)) - mpf(10) ** -20
        tight = min(tight, quot / (af * tan(pi / (2 * k))) ** 2)
        if trial < 3:                                       # Lemma 3 and formula (8), numerically
            Tf = [mpf(c.numerator) / c.denominator for c in T]
            y2T = [mpf(0), mpf(0)] + Tf
            lam = []
            for m, yj in nd:
                l = [mpf(1)]
                for m2, yi in nd:
                    if m2 != m:
                        l = [x / (yj - yi) for x in mul(l, [-yi, mpf(1)])]
                lam.append(integral(mul(l, l), zs))
            lead = y2T[2 * k - 2] if len(y2T) > 2 * k - 2 else 0
            inf = pi / sum(z.real for z in zs) * lead if k % 2 else 0
            I2 = sum(c * y ** 2 * val(Tf, y) for c, (m, y) in zip(lam, nd)) + inf
            I0 = sum(c * val(Tf, y) for c, (m, y) in zip(lam, nd))
            e = max(abs(I2 / integral(y2T, zs) - 1), abs(I0 / integral(Tf, zs) - 1), abs(I2 / I0 - quot))
            worst = max(worst, e)
            assert e < mpf(10) ** -8, (k, trial, e)
        if trial < 12:                                      # equality in Theorem 2: T = T_sigma up to rounding
            T = [Q(1)]
            for m, y in nd:
                if m > 1:
                    e = Q(int(mp.nint(y * 10 ** 24)), 10 ** 24)
                    T = mul(T, mul([-e * e, Q(0), Q(1)], [-e * e, Q(0), Q(1)]))
            r = method(s, T, k)
            res, C = order_and_constant(to_zeta(r, k), to_zeta(s, k))
            quot = -4 * (C + Q(1, 12))
            quot = mpf(quot.numerator) / quot.denominator
            assert res == [0, 0, 0] and abs(quot / ys ** 2 - 1) < mpf(10) ** -18
            ev = [s[2 * i] * (-1) ** i for i in range(k // 2 + 1)]      # even part of s, in t = y^2
            assert abs(val(ev, mpf(ys) ** 2)) < mpf(10) ** -18 * sum(abs(x) for x in ev)
        cases += 1
    print(f"k={k}: {cases} random methods have order 2 exactly and |C| >= 1/12 + y*^2/4, y* >= a tan(pi/2k); "
          f"smallest (|C|-1/12)/(minimum-1/12) = {mp.nstr(tight, 5)}")
    print("     quadrature formula = integrals = exact C up to 1e-8 (3 methods); equality for T_sigma up to 1e-18 (12 methods)")
