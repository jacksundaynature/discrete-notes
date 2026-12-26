"""Proposition 2.3 with rational arithmetic: the 3d inequalities, and the construction of the product measure."""
from fractions import Fraction as Fr
import random

def ineqs(d):
    """(a, b, c, i, j): (1+beta) x_c <= x_a/beta^i + x_b/beta^j"""
    return [(a, b, c, i, d - 1 - i) for a, b, c in ((0, 1, 2), (0, 2, 1), (1, 2, 0)) for i in range(d)]

def good(x, d, b0):
    return min(x) > 0 and all((1 + b0) * x[c] <= x[a] / b0**i + x[b] / b0**j for a, b, c, i, j in ineqs(d))

def construct(x, d, b0):
    """factors u_1,...,u_d with G proportional to x, by the steps of the proof; the stated facts are asserted"""
    s = 1 - b0
    us = []
    while True:
        assert good(x, d, b0)
        c = max(range(3), key=lambda y: x[y]); a, b = [y for y in range(3) if y != c]
        p, r, z = x[a], x[b], x[c]
        if (1 + b0) * z <= p + r:
            lam = (2 + b0) / sum(x)
            us.append([(1 - lam * y) / s for y in x]); us += [[Fr(1, 3)] * 3] * (d - 1)
            return us
        assert d >= 2
        I = next(I for I in range(d) if b0**(I + 1) * z <= p <= b0**I * z)
        w = p / (b0**I * z)
        if r > (1 + b0 - w) * z:
            w, I = 1 + b0 - r / z, d - 1
        J = d - 1 - I
        assert b0 <= w <= 1 and b0**I * w * z <= p <= w * z and b0**J * (1 + b0 - w) * z <= r <= (1 + b0 - w) * z
        u = [Fr(0)] * 3; u[a] = (1 - w) / s; u[b] = (w - b0) / s
        us.append(u); x = [y / (1 - s * t) for y, t in zip(x, u)]; d -= 1

def G(us, b0):
    g = [Fr(1)] * 3
    for u in us:
        g = [h * (1 - (1 - b0) * t) for h, t in zip(g, u)]
    return g

random.seed(20261226)
betas = [Fr(1, 100), Fr(1, 10), Fr(1, 2), Fr(9, 10)]
words = points = edges = out = steps = 0
for d in range(1, 9):
    cs = [(i, j, d - i - j) for i in range(d + 1) for j in range(d + 1 - i)]
    for b0 in betas:
        P = [[b0**k for k in n] for n in cs]
        for x in P:                                  # necessity, for the vectors of all words
            assert good(x, d, b0); words += 1
        for a, b, c, i, j in ineqs(d):               # equality exactly at the two ends of an edge
            eq = {n for n, x in zip(cs, P) if (1 + b0) * x[c] == x[a] / b0**i + x[b] / b0**j}
            ends = set()
            for da, db in ((0, 1), (1, 0)):
                n = [0] * 3; n[a] = i + da; n[b] = j + db; ends.add(tuple(n))
            assert eq == ends; edges += 1
        tests = []
        for _ in range(60):                          # random points of the polygon, its vertices and its edges
            wt = [Fr(random.randint(0, 9)**4) for _ in P]
            if sum(wt):
                tests.append([sum(w * x[y] for w, x in zip(wt, P)) for y in range(3)])
        tests += P
        for a, b, c, i, j in ineqs(d):
            n = [0] * 3; n[a] = i + 1; n[b] = j; m = [0] * 3; m[a] = i; m[b] = j + 1; t = Fr(random.randint(1, 9), 10)
            tests.append([t * b0**k + (1 - t) * b0**l for k, l in zip(n, m)])
        for x in tests:
            us = construct(x, d, b0)
            assert len(us) == d and all(sum(u) == 1 and min(u) >= 0 for u in us)
            g = G(us, b0); assert g[0] * x[1] == g[1] * x[0] and g[0] * x[2] == g[2] * x[0]
            points += 1; steps += sum(u != [Fr(1, 3)] * 3 for u in us)
        for _ in range(60):                          # control: points of the simplex outside violate an inequality
            x = [Fr(random.randint(1, 10**4)) for _ in range(3)]
            x[random.randrange(3)] *= Fr(1, 100)
            if not good(x, d, b0):
                try: construct(x, d, b0); raise SystemExit("control failed")
                except AssertionError: out += 1
print("vectors of words satisfying all inequalities:", words)
print("inequalities with equality exactly at the ends of an edge:", edges)
print("points of the polygon with a product measure constructed:", points, "- constructed factors:", steps)
print("control, points outside refused:", out)
