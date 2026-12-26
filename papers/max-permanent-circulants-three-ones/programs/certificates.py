"""Exact certificates for Lemma 4, Section 5 and the table of Section 6."""
import itertools
from math import gcd
from common import *
LR = log_bounds(RHO)[0]
print("1. Lemma 4")
ok = all(p[m]**(m + 1) > p[m + 1]**m for m in range(7, 400)); assert ok
SIG = (F(13247179572447, 10**13), F(13247179572448, 10**13)); assert SIG[0]**3 - SIG[0] - 1 < 0 < SIG[1]**3 - SIG[1] - 1
RUP = RHO + F(1, 10**15); assert RUP**3 - RUP**2 - 1 > 0
# |beta|^2=1/rho, |gamma|^2=1/sigma; bounds for m>=11
assert (RHO - SIG[1]) * SIG[0]**11 > 3 and 2 * (RHO - 1) > F(93, 100)
assert F(83, 100)**2 > 1 / RHO and F(87, 100)**2 > 1 / SIG[0]
assert RUP + F(83, 100) < F(230, 100) and RUP + F(87, 100) < F(234, 100)
assert (F(46, 10) / F(6, 10))**2 < RHO**11 and (F(468, 100) / F(11, 10))**2 < SIG[0]**11
print("   ok (integers for 7<=m<400, scalar bounds for m>=11)")

print("2. the majorant g (method of ANS-722: stationary points and rational logarithms)")
c = [F(-39, 50), F(100003, 10000), F(-324777, 10000), F(148561, 2500), F(-268559, 5000), F(93629, 5000)]
def ev(co, x):
    s = F(0)
    for q in reversed(co): s = s*x + q
    return s
P = [2 * k * q for k, q in enumerate(c)]; P[0] -= 1        # 2t g'(t)-1, of degree 5
iv = [(F(k, 10**12), F(k + 1, 10**12)) for k in (95068317552, 219249991346, 436932752840, 675975143720, 867438908982)]
for l, r in iv: assert ev(P, l) * ev(P, r) < 0              # five disjoint intervals with a root each: these are all roots
lip = sum(k * abs(q) for k, q in enumerate(c))
def margin(co):
    m = [ev(co, l) - lip * (r - l) - log_bounds(9 * r)[1] / 2 for l, r in iv]
    return min(m + [ev(co, F(1)) - log_bounds(9)[1] / 2])
low = margin(c); assert low > F(19, 10000)
bad = [c[0] - F(3, 1000)] + c[1:]
l, r = iv[0]; assert ev(bad, l) < log_bounds(9 * l)[0] / 2  # control: the lowered polynomial is not a majorant
mom = [sum((comb(k, i) * comb(k - i, j))**2 for i in range(k + 1) for j in range(k - i + 1)) for k in range(6)]
assert mom == [1, 3, 15, 93, 639, 4653]
mean = sum(q * mom[k] / F(9)**k for k, q in enumerate(c)); assert mean == F(11951459, 32805000) < F(36432, 100000)
assert LR > F(38224, 100000) and LOG2[1] < 39 * (F(38224, 100000) - F(36432, 100000))
print("   g(t)-log(9t)/2 > 19/10000 on (0,1]; mean %s; enough for n >= 39; control fails as it should" % mean)

print("3. Mahler measures: R=product of the Q_a, integer coefficients; M(R)^(2^J) <= 2-norm of the J-th Graeffe iterate")
def pmul(f, g):
    h = [0] * (len(f) + len(g) - 1)
    for i, x in enumerate(f):
        if x:
            for j, y in enumerate(g): h[i + j] += x*y
    return h
def padd(f, g, s=1):
    h = [0] * max(len(f), len(g))
    for i, x in enumerate(f): h[i] += x
    for i, x in enumerate(g): h[i] += s*x
    return h
def norm_poly(X, Y, sg):
    """product over a^k=sg of Q_a(y): determinant of multiplication by Q_a on Z[y][a]/(a^k-sg)"""
    k = gcd(X, Y); x0, y0 = X // k, Y // k
    s, t = next((s, t) for s in range(-6, 7) for t in range(-6, 7) if x0*t - y0*s == 1)
    lo = min(0, -y0, x0); M = [[[0] for _ in range(k)] for _ in range(k)]
    for ea, ey in ((0, 0), (t, -y0), (-s, x0)):
        for col in range(k):
            q, row = divmod(ea + col, k)
            M[row][col] = padd(M[row][col], [0] * (ey - lo) + [sg if q % 2 else 1])
    D = [0]
    for pi in itertools.permutations(range(k)):
        sign = 1
        for i in range(k):
            for j in range(i): sign *= -1 if pi[j] > pi[i] else 1
        T = [1]
        for i in range(k): T = pmul(T, M[i][pi[i]])
        D = padd(D, T, sign)
    while D[-1] == 0: D.pop()
    return k, D
J = 16
def log_mahler(R):
    """upper bound of log M(R) by Landau's inequality"""
    f = R
    for _ in range(J):                                      # f(x)f(-x)=g(x^2) up to sign
        g = pmul(f, [(-1)**i * x for i, x in enumerate(f)]); assert not any(g[1::2]); f = g[0::2]
    return log_bounds(sum(x*x for x in f))[1] / 2**(J + 1)
want = {9: 173, 12: 220, 13: 78, 16: 98, 19: 107, 21: 108, 25: 82}
for X, Y in ((3, 0), (2, 2), (3, 1), (4, 0), (3, 2), (4, 1), (5, 0)):
    cut = 0; row = []
    for sg in (1, -1):
        k, R = norm_poly(X, Y, sg); deg = len(R) - 1; assert abs(R[-1]) == 1 and deg <= 5
        gap = LR - log_mahler(R) / k; assert gap > 0
        n0 = (deg + 1) * LOG2[1] / gap; n0 = n0.numerator // n0.denominator + 1
        cut = max(cut, n0); row.append("R=%s n>=%d" % (R, n0))
    N = norm(X, Y); assert cut == want[N] <= 301
    print("   norm %2d v=(%d,%d): eps(v)=1: %s; eps(v)=-1: %s; both: n>=%d" % (N, X, Y, row[0], row[1], cut))
print("certificates ok")
