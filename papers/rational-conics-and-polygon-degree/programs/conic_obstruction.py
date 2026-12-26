"""Claim 1, exact arithmetic.  Rational polynomials F(X,Y) of degree <= 2 vanishing at g and t.

For t on a rational line through g, with a quadratic coordinate, every such F vanishes on the whole line
(so an absolutely irreducible F is the line itself).  Control: a target off every rational line through g.
usage: python3 conic_obstruction.py
"""
from fractions import Fraction as Fr
from itertools import product
from math import gcd

MON = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]


class Q2:
    """a + b*sqrt(D), a, b rational."""
    def __init__(s, a, b, D): s.a, s.b, s.D = Fr(a), Fr(b), D
    def __add__(s, o): o = o if isinstance(o, Q2) else Q2(o, 0, s.D); return Q2(s.a + o.a, s.b + o.b, s.D)
    __radd__ = __add__
    def __mul__(s, o):
        o = o if isinstance(o, Q2) else Q2(o, 0, s.D)
        return Q2(s.a * o.a + s.D * s.b * o.b, s.a * o.b + s.b * o.a, s.D)
    __rmul__ = __mul__
    def __sub__(s, o): o = o if isinstance(o, Q2) else Q2(o, 0, s.D); return Q2(s.a - o.a, s.b - o.b, s.D)
    def __pow__(s, n):
        r = Q2(1, 0, s.D)
        for _ in range(n): r = r * s
        return r
    def sign(s):
        """exact sign of a + b sqrt(D)"""
        if s.b == 0: return (s.a > 0) - (s.a < 0)
        if s.a == 0: return (s.b > 0) - (s.b < 0)
        if s.a > 0 and s.b > 0: return 1
        if s.a < 0 and s.b < 0: return -1
        lhs, rhs = s.a * s.a, s.b * s.b * s.D          # compare |a| and |b| sqrt D
        if lhs == rhs: return 0
        return (1 if s.a > 0 else -1) if lhs > rhs else (1 if s.b > 0 else -1)


def nullspace(rows, n):
    rows = [r[:] for r in rows]; piv = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, len(rows)) if rows[i][c] != 0), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]
        rows[r] = [x / rows[r][c] for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] != 0:
                f = rows[i][c]; rows[i] = [x - f * y for x, y in zip(rows[i], rows[r])]
        piv.append(c); r += 1
    basis = []
    for c in range(n):
        if c in piv: continue
        v = [Fr(0)] * n; v[c] = Fr(1)
        for i, pc in enumerate(piv): v[pc] = -rows[i][c]
        basis.append(v)
    return basis


def conditions(pt):
    """rational linear conditions on the 6 coefficients from F(pt)=0, pt in Q(sqrt D)^2"""
    x, y = pt
    vals = [(x ** i) * (y ** j) for i, j in MON]
    return [[v.a for v in vals], [v.b for v in vals]]


def on_line(F, g, d):
    """is F(g + s d) identically zero in s ?  (d rational, g rational)"""
    # F(g+s d) has degree <= 2 in s; evaluate at 3 rational s values
    for s in (Fr(0), Fr(1), Fr(-1)):
        x, y = g[0] + s * d[0], g[1] + s * d[1]
        if sum(c * x ** i * y ** j for c, (i, j) in zip(F, MON)) != 0: return False
    return True


def inside_L(x, y):
    """closed L = [0,2]x[0,1] U [0,1]x[0,2], x,y in Q2"""
    z = lambda e: e.sign()
    def between(v, lo, hi): return z(v - lo) >= 0 and z(v - hi) <= 0
    return (between(x, 0, 2) and between(y, 0, 1)) or (between(x, 0, 1) and between(y, 0, 2))


g = (Fr(3, 2), Fr(1, 2))
total = 0; fails = 0
for D, h, a, b in product((2, 3, 5, 6, 7), range(1, 5), range(-6, 7), range(-4, 5)):
    if b == 0 or gcd(gcd(abs(a), abs(b)), h) != 1: continue
    s = Q2(Fr(a, h), Fr(b, h), D)
    for dx, dy in ((-2, 3), (-1, 1), (-1, 2), (-3, 2), (-2, 1), (-1, 3), (-3, 1)):   # rational direction
        t = (Q2(g[0], 0, D) + s * Fr(dx, 1), Q2(g[1], 0, D) + s * Fr(dy, 1))
        # restrict to targets in the upper arm 0<=x<=1, 1<y<=2
        if not (t[0].sign() >= 0 and (t[0] - 1).sign() <= 0 and (t[1] - 1).sign() > 0 and (t[1] - 2).sign() <= 0): continue
        # segment g..t must leave L (otherwise the line itself is a legal carrier)
        sam = [Fr(k, 40) for k in range(1, 40)]
        leaves = any(not inside_L(Q2(g[0], 0, D) + (t[0] - g[0]) * w, Q2(g[1], 0, D) + (t[1] - g[1]) * w) for w in sam)
        if not leaves: continue
        rows = conditions((Q2(g[0], 0, D), Q2(g[1], 0, D))) + conditions(t)
        rows = [r for r in rows if any(r)]
        N = nullspace(rows, 6)
        # the three conditions are independent for these targets, so dim 3 = {L0 * (linear)}
        assert len(N) == 3, (D, a, b, h, dx, dy, len(N))
        assert all(on_line(F, g, (Fr(dx), Fr(dy))) for F in N), ("conic off the line", D, a, b, h, dx, dy)
        total += 1
print("targets on a rational line through g, quadratic, upper arm, segment leaves L:", total,
      "- every degree<=2 rational polynomial vanishing at g and t vanishes on the whole line")

# the displayed example
D = 2; s = Q2(0, 1, 2)
t = (Q2(Fr(3, 2), 0, 2) + s * Fr(-2, 3), Q2(Fr(1, 2), 0, 2) + s)
N = nullspace([r for r in conditions((Q2(Fr(3, 2), 0, 2), Q2(Fr(1, 2), 0, 2))) + conditions(t) if any(r)], 6)
print("example t = (3/2 - 2 sqrt2/3, 1/2 + sqrt2): nullspace dim", len(N), "; all on line 6X+4Y=11:",
      all(on_line(F, g, (Fr(-2, 3), Fr(1))) for F in N))
print("  x(t) in (0,1):", t[0].sign() > 0 and (t[0] - 1).sign() < 0, " y(t) in (1,2):", (t[1] - 1).sign() > 0 and (t[1] - 2).sign() < 0)
mid = (Fr(19, 18), Fr(7, 6)); print("  point g + (2/3)(direction) =", mid, "inside L:", inside_L(Q2(mid[0], 0, 2), Q2(mid[1], 0, 2)))

# controls
# 1. a target of the paper's family, t=(1/2, 1+sqrt(1/2)) = (1/2, 1+sqrt2/2): a rational conic through g and t exists
t2 = (Q2(Fr(1, 2), 0, 2), Q2(1, Fr(1, 2), 2))
gq = (Q2(Fr(3, 2), 0, 2), Q2(Fr(1, 2), 0, 2))
paper = [Fr(7), Fr(-6), Fr(-24), Fr(0), Fr(16), Fr(8)]          # 7 - 6X - 24Y + 16XY + 8Y^2 (monomial order 1,X,Y,X^2,XY,Y^2)
def value(F, pt):
    r = Q2(0, 0, 2)
    for c, (i, j) in zip(F, MON): r = r + (pt[0] ** i) * (pt[1] ** j) * c
    return r
v1, v2 = value(paper, gq), value(paper, t2)
print("control: the paper's conic vanishes at g and at t(1/2):", (v1.a, v1.b, v2.a, v2.b) == (0, 0, 0, 0))
N2 = nullspace([r for r in conditions(gq) + conditions(t2) if any(r)], 6)
print("  nullspace dim", len(N2), "; the conic is not zero on the line through g and the rational part of t (which is not the carrier of the sight arc):",
      not on_line(paper, g, (t2[0].a - g[0], t2[1].a - g[1])))
print("  so the check 'every F vanishes on the line' really fails where a conic exists:",
      not all(on_line(F, g, (t2[0].a - g[0], t2[1].a - g[1])) for F in N2))
