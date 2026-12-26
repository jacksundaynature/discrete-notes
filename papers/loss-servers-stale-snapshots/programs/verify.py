"""Two loss servers and a stale snapshot: exact checks from the definition. Standard library only, rational arithmetic.
State (x1, x2, y1, y2): actual and stored occupancy. A policy gives the probability of server 1 for each stored vector."""
from fractions import Fraction as F
from itertools import product
import random
S = list(product((0, 1), repeat=4)); IX = {s: i for i, s in enumerate(S)}

def chain(lam, mu, nu, policy):
    """loss probability from the generator, and P(both busy)/P(none busy)"""
    n = 16; A = [[F(0)] * (n + 1) for _ in range(n)]          # A[j][i]: rate i -> j
    for s in S:
        i = IX[s]; q1 = policy[s[2:]]; q = (q1, 1 - q1)
        moves = [((s[0], s[1]) * 2, nu)]
        for k in (0, 1):
            t = list(s); t[k] = 1 - s[k]; moves.append((tuple(t), mu if s[k] else lam * q[k]))
        for t, rate in moves:
            A[IX[t]][i] += rate; A[i][i] -= rate
    A[-1] = [F(1)] * (n + 1)
    piv = []; row = 0
    for c in range(n):
        p = next((k for k in range(row, n) if A[k][c] != 0), None)
        assert p is not None, "stationary distribution not unique"
        A[row], A[p] = A[p], A[row]; iv = 1 / A[row][c]; A[row] = [z * iv for z in A[row]]
        for k in range(n):
            if k != row and A[k][c] != 0:
                f = A[k][c]; A[k] = [u - f * w for u, w in zip(A[k], A[row])]
        row += 1
    pi = [A[k][n] for k in range(n)]; assert min(pi) >= 0 and sum(pi) == 1
    loss = sum(pi[IX[s]] * (policy[s[2:]] * s[0] + (1 - policy[s[2:]]) * s[1]) for s in S)
    both = sum(pi[IX[s]] for s in S if s[0] + s[1] == 2); none = sum(pi[IX[s]] for s in S if s[0] + s[1] == 0)
    return loss, both / none

def biased(th): return {(0, 0): F(1, 2), (1, 1): F(1, 2), (0, 1): th, (1, 0): 1 - th}
def loss(a, u): return (a * a + (a - 2) * u) / (a * (1 + a + u))
def u_formula(a, r, th):
    h = th - F(1, 2); M = a + 2 * r + 2
    return a * a / 4 + a * a * h * (r * M - 2 * a * (r + 2) * h) / (M * M - 4 * a * a * h * h)
def sgn(z): return (z > 0) - (z < 0)

rnd = random.Random(20261226); R = lambda: F(rnd.randint(1, 40), rnd.randint(1, 12)); bad = 0
worse = 0
for _ in range(200):                                        # Theorem 1 and the formula for all theta
    lam, mu, nu = R(), R(), R(); a, r = lam / mu, nu / mu; q = rnd.randint(1, 9); th = F(rnd.randint(0, q), q)
    for t in (F(1), F(1, 2), th):
        B, u = chain(lam, mu, nu, biased(t))
        bad += u != u_formula(a, r, t) or B != loss(a, u)
        if t == 1: bad += sgn(B - a / (a + 2)) != sgn(lam * mu - nu * (nu + mu)); worse += B > a / (a + 2)
        if t == 1:
            D = 4 * (a + 1) * (r + 1) * (a + r + 1) + a * a * (a * r + 2 * r * r + 3 * r + 1)
            bad += B - a / (a + 2) != 4 * a * (a - r * (r + 1)) / ((a + 2) * D)
        if t == F(1, 2): bad += B != a / (a + 2)
        if t > F(1, 2): bad += (B < a / (a + 2)) != (t - F(1, 2) < r * (a + 2 * r + 2) / (2 * a * (r + 2)))
print("200 random triples, three values of theta each: errors", bad, "; full bias worse than random in", worse)
e = inner = 0
for _ in range(100):                                        # Theorem 2: r + 1 = w^2 with rational w
    w = 1 + F(rnd.randint(1, 24), rnd.randint(1, 12)); a = R(); r = w * w - 1
    th = min(F(1), F(1, 2) + (a + 2 * w * w) * (w - 1) / (2 * a * (w + 1))); B, u = chain(a, F(1), r, biased(th))
    if th < 1: inner += 1; e += u != a * (a + (w - 1) ** 2) / 4
    e += (th == 1) != (a <= w * w * (w - 1))
    for _ in range(6):                                      # any policy that uses only the snapshot
        p = {y: F(rnd.randint(0, 8), 8) for y in product((0, 1), repeat=2)}
        if rnd.random() < .5: p = {**biased(min(F(1), max(F(0), th + F(rnd.randint(-5, 5), 100))))}
        e += chain(a, F(1), r, p)[0] < B
print("optimal bias, 100 parameter pairs with 6 other policies each: errors", e, "; interior optimum in", inner)
B, _ = chain(F(2), F(1), F(1), biased(F(1))); c1 = B == F(1, 2); c2 = u_formula(F(2), F(2), F(1)) != chain(F(2), F(1), F(1), biased(F(1)))[1]
c3 = chain(F(2), F(1), F(3), biased(F(1)))[0] < chain(F(2), F(1), F(3), biased(F(1, 2)))[0]
print("controls: value 1/2 at the threshold", c1, "; wrong r detected", c2, "; a worse policy is recognised", c3)
print("lam=2, mu=1:   nu, full bias, best bias theta*, its loss (rounded)")
for nu in (F(1, 4), F(1, 2), F(1), F(2), F(4), F(8)):
    w = (1 + float(nu)) ** .5; th = min(1., .5 + (2 + 2 * w * w) * (w - 1) / (4 * (w + 1)))
    print("  %-4s %.5f  %.4f  %.5f" % (nu, float(loss(F(2), u_formula(F(2), nu, F(1)))), th, loss(2., float(u_formula(F(2), nu, F(th))))))
raise SystemExit(1 if bad or e or not (c1 and c2 and c3) else 0)
