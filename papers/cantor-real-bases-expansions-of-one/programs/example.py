"""Checks of Theorems 1 and 2 (exact rational arithmetic, except for the last table)."""
from fractions import Fraction as F

def coeffs(L):                       # s_0=s_1=1, s_{k+2}=s_k/L_k, c_k=s_{k+1}/s_k
    s = [F(1), F(1)]
    for v in L: s.append(s[-2] / v)
    return [s[k + 1] / s[k] for k in range(len(L) + 1)]

def positions(L):
    N = [0]
    for v in L: N.append(N[-1] + v)
    return N

def backward(L, end):                # y_k = y_{k+1} + L_k y_{k+2} from (y_n, y_{n+1}) = end, y_0 = 1
    y = [None] * len(L) + [F(end[0]), F(end[1])]
    for k in range(len(L) - 1, -1, -1): y[k] = y[k + 1] + L[k] * y[k + 2]
    return [v / y[0] for v in y]

def fill(L, y, blocks):              # x_l for 0 <= l <= N_blocks
    N = positions(L); x = [None] * (N[blocks] + 1)
    for k in range(blocks):
        for l in range(N[k], N[k + 1] + 1): x[l] = y[k + 1] + (N[k + 1] - l) * y[k + 2]
    return x

def greedy(b, l, steps):             # greedy expansion of 1 in the base b_l, b_{l+1}, ...
    r, out = F(1), []
    for i in range(l, l + steps):
        r *= b[i]; d = r.numerator // r.denominator; r -= d; out.append(d)
    return out, r

L = [4 ** k for k in range(120)]
c = coeffs(L)
assert all(c[2 * j] == F(1, 4 ** j) == c[2 * j + 1] for j in range(29))
print("L_k = 4^k: c_{2j} = c_{2j+1} = 4^-j for j < 29")
# b_0 = y_0/y_1 for the two extreme solutions: brackets from the two possible ends at two depths
for par, name in ((0, "end (1,0) at even index"), (1, "end (1,0) at odd index ")):
    v = [1 / backward(L[:n], (1, 0))[1] for n in (100 + par, 102 + par)]
    a, b = v
    print(name, "b_0 = %.15f, change from 100 to 102 blocks below 1e-20:" % float(a), abs(a - b) < F(1, 10 ** 20))
hi, lo = (1 / backward(L[:n], (1, 0))[1] for n in (100, 101))
assert hi - lo > F(1, 2)
blocks = 6
N = positions(L)
s = [F(1), F(1)]
for v in L[:40]: s.append(s[-2] / v)
for end in ((1, 0), (0, 1), (1, 1), (1, 2)):      # (alpha, beta) of Section 3, placed at k = 40, 41
    y = backward(L[:40], (s[40] * end[0], s[41] * end[1])); x = fill(L, y, blocks)
    b = [x[i] / x[i + 1] for i in range(N[blocks])]
    assert all(1 < v < 2 for v in b)
    for k in range(blocks - 1):
        for l in range(N[k], N[k + 1]):
            m = N[k + 2]; d, r = greedy(b, l, m - l)
            assert r == 0 and d == [1] + [0] * (m - l - 2) + [1]
    print("(alpha,beta) =", end, "b_0..b_5 =", " ".join("%.6f" % float(v) for v in b[:6]), "| greedy expansions of 1 as prescribed at", N[blocks - 1], "positions")
# Theorem 2: partial sums of c_k and the remaining width of the set of values y_1/y_0
def width(L):                        # floating-point numbers
    r = []
    for e in ((1.0, 0.0), (0.0, 1.0)):
        p, q = e
        for v in reversed(L):
            p, q = p + v * q, p
            t = p + q; p /= t; q /= t
        r.append(q / p)
    return abs(r[0] - r[1])
print("width of the range of x_{N_1}/x_0 after n blocks, and sum of c_k")
for name, f in (("1", lambda k: 1), ("k+1", lambda k: k + 1), ("(k+1)^2", lambda k: (k + 1) ** 2), ("(k+1)^3", lambda k: (k + 1) ** 3), ("4^k", lambda k: 4 ** k)):
    row = []
    for n in (20, 200, 2000) if name != "4^k" else (20, 100, 400):
        Ln = [f(k) for k in range(n)]
        s0 = s1 = 1.0; tot = 0.0
        for v in Ln: tot += s1 / s0; s0, s1 = s1, s0 / v; t = max(s0, s1); s0 /= t; s1 /= t
        row.append("n=%d: %.2e, %.2f" % (n, width([float(v) for v in Ln]), tot))
    print("L_k = %-8s" % name, " | ".join(row))
