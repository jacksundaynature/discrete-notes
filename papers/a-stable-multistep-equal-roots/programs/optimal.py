"""The optimal methods of Theorem 1, from formula (4), with 40 digits."""
from mpmath import mp, mpf, mpc, cos, tan, pi, sqrt, polyroots
from common import mul, add, order_and_constant

mp.dps = 40
EPS = mpf(10) ** -25


def optimal(k, kappa):
    """(alpha, beta), lowest degree first, alpha_k = 1."""
    a = (1 - kappa) / (1 + kappa)
    # P(v) = (1+v)^2 (1+v^k)/(1-2cos(pi/k)v+v^2)
    den = [mpf(1), -2 * cos(pi / k), mpf(1)]
    num = [mpf(1)] + [mpf(0)] * (k - 1) + [mpf(1)]
    q, rem = [mpf(0)] * (k - 1), num[:]
    for i in range(k - 2, -1, -1):
        q[i] = rem[i + 2]
        for j in range(3):
            rem[i + j] -= q[i] * den[j]
    assert max(abs(x) for x in rem) < EPS
    P = mul([1, 2, 1], q)
    c = [sum(P[i] * P[i + n] for i in range(k + 1 - n)) for n in range(k + 1)]
    g = [c[0]] + [2 * x for x in c[1:]]                    # F is a multiple of sum g_n v^n
    d = sum(n * g[n] * (-1) ** (n - 1) for n in range(1, k + 1))
    g = [x / (a * d) for x in g]                           # F'(-1) = 1/a
    # v = -(1+kappa zeta)/(zeta+kappa), sigma = (zeta+kappa)^k
    al = [mpf(0)]
    for n in range(k + 1):
        t = [g[n] * (-1) ** n]
        for _ in range(n):
            t = mul(t, [1, kappa])
        for _ in range(k - n):
            t = mul(t, [kappa, 1])
        al = add(al, t)
    be = [mpf(1)]
    for _ in range(k):
        be = mul(be, [kappa, 1])
    return [x / al[k] for x in al], [x / al[k] for x in be]


def close(x, y):
    assert abs(x - y) < mpf(10) ** -25, (x, y)


print("  k " + "".join(f"  kappa={x:<12}" for x in ("0", "1/4", "1/2", "9/10")))
for k in range(2, 13):
    line = []
    for kappa in (mpf(0), mpf(1) / 4, mpf(1) / 2, mpf(9) / 10):
        al, be = optimal(k, kappa)
        res, C = order_and_constant(al, be)
        for x in res:
            close(x, 0)
        a = (1 - kappa) / (1 + kappa)
        close(-C, mpf(1) / 12 + (a * tan(pi / (2 * k))) ** 2 / 4)
        line.append(mp.nstr(-C, 12))
    print(f"{k:3d} " + "".join(f"  {x:<18}" for x in line))
print("order 2 and |C| = 1/12 + a^2 tan^2(pi/2k)/4, from the definition, for all entries")

for i in range(20):                                        # k = 2, 3: closed forms of the source
    kp = mpf(i) / 20
    al, be = optimal(2, kp)
    for x, y in zip(al, [(3 * kp - 1) / (kp - 3), 4 * (1 - kp) / (kp - 3), 1]):
        close(x, y)
    D = -kp ** 2 + 2 * kp + 3
    for x, y in zip(be, [2 * kp ** 2 / D, 4 * kp / D, 2 / D]):
        close(x, y)
    close(-order_and_constant(al, be)[1], (kp ** 2 - kp + 1) / (3 * (kp + 1) ** 2))
    al, be = optimal(3, kp)
    close(-order_and_constant(al, be)[1], (1 + kp ** 2) / (6 * (1 + kp) ** 2))
    close(be[3], 6 / ((kp + 1) * (kp ** 2 - 5 * kp + 10)))      # Zhang, Zhang, Masarati, after their (27)
al, be = optimal(3, mpf(0))
for x, y in zip(al + be, [-mpf(1) / 10, mpf(3) / 5, -mpf(3) / 2, 1, 0, 0, 0, mpf(3) / 5]):
    close(x, y)
al, be = optimal(4, mpf(0))
close(-order_and_constant(al, be)[1], mpf(5) / 6 - 1 / sqrt(mpf(2)))
print("agrees with the source: k=2 (20 values of kappa), k=3 (error constant; kappa=0 all coefficients; beta_3 of LMS3), k=4, kappa=0")
print("k=4, kappa=0: alpha =", [mp.nstr(x, 12) for x in al], " beta_4 =", mp.nstr(be[4], 12))

mp.dps = 30
n = 0
for k in range(2, 8):                                      # root condition, directly
    for kappa in (mpf(0), mpf(1) / 2):
        al, be = optimal(k, kappa)
        for lam in [mpc(0, mpf(j) / 7) for j in range(0, 30)] + [mpc(0, 50), mpc(-1, 2), mpc(-mpf(1) / 10, mpf(1) / 3), mpc(-7, 1)]:
            p = [x - lam * y for x, y in zip(al, be)]
            rt = polyroots(p[::-1], maxsteps=500, extraprec=200)
            m = [abs(x) for x in rt]
            assert max(m) < 1 + mpf(10) ** -12, (k, kappa, lam, max(m))
            u = [x for x in rt if abs(x) > 1 - mpf(10) ** -12]
            assert all(abs(x - y) > mpf(10) ** -6 for i, x in enumerate(u) for y in u[:i])
            n += 1
print("root condition for rho - lambda sigma at", n, "sample points with Re lambda <= 0")
