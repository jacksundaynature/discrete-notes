"""Checks the certificate for all bars of m >= 5 cells (Sections 4 and 5).

Usage: python3 check_all_m.py ../data/certificate_all_m.txt

Standard library only, integers only. M = m - 1.
Types of cells (the same for all m): . empty, < = > first, inner and last cell of a
horizontal bar, ^ | v top, inner and bottom cell of a vertical bar.

Three consecutive rows are read from left to right. In each row the state consists of
the type p of the previous cell, the type c of the present cell and a clock x:
  empty cell: x = M - (number of consecutive empty cells that end here),
  j-th cell of a horizontal bar: x = m - j,
  vertical bar: no clock (None).
Certificate: a line "P pattern alpha beta" gives phi = alpha M + beta on a 3 x 3 pattern;
a line "S previous present classes c0 cM c1 c2 c3" gives
Phi = c0 + cM M + (sum of c_r times the clock of row r, over the free clocks).
Inequality for every step:  f = D cost + phi + Phi(state) - Phi(next state) >= 0.
"""
import itertools
import sys
from fractions import Fraction

TYPES = ".<=>^|v"
LR = dict(zip(TYPES, ".>=<^|v"))
UD = dict(zip(TYPES, ".<=>v|^"))
TR = dict(zip(TYPES, ".^|v<=>"))


def lr(p):
    return "".join(LR[p[3 * r + 2 - c]] for r in range(3) for c in range(3))


def ud(p):
    return "".join(UD[p[3 * (2 - r) + c]] for r in range(3) for c in range(3))


def tr(p):
    return "".join(TR[p[3 * c + r]] for r in range(3) for c in range(3))


def load(name):
    """Returns D, phi (extended by the symmetries) and Phi."""
    D, phi, Phi = None, {}, {}
    with open(name) as f:
        for line in f:
            t = line.split()
            if t[0] == "#":
                D = int(t[1][2:])
            elif t[0] == "P":
                value = int(t[2]), int(t[3])
                for q, sign in ((t[1], 1), (tr(t[1]), -1)):
                    for x in (q, lr(q), ud(q), lr(ud(q))):
                        w = sign * value[0], sign * value[1]
                        if phi.setdefault(x, w) != w:
                            raise SystemExit("phi is not consistent with the symmetries: " + x)
            else:
                classes = () if t[3] == "-" else tuple(sorted(((int(a[0]), int(a[1])), int(a[3:])) for a in t[3].split(",")))
                k = t[1], t[2], classes
                if k in Phi:
                    raise SystemExit("state listed twice")
                Phi[k] = tuple(map(int, t[4:]))
    return D, phi, Phi


def column_ok(c):
    """Do three cells below each other fit? A vertical bar of length 3 is excluded (m >= 4)."""
    return all((a in "^|") == (b in "|v") for a, b in zip(c, c[1:])) and c != "^|v"


COLUMNS = [c for c in map("".join, itertools.product(TYPES, repeat=3)) if column_ok(c)]


def row_states(M):
    """All states (p, c, x) of one row."""
    m, out = M + 1, []
    for p in TYPES:
        for c in TYPES:
            if c == "." and p == ".":
                out += [(p, c, M - k) for k in range(2, M + 1)]
            elif c == "." and p in ">^|v":
                out.append((p, c, M - 1))
            elif c == "<" and p in ".>^|v":
                out.append((p, c, M))
            elif c == "=" and p == "<":
                out.append((p, c, M - 1))
            elif c == "=" and p == "=":
                out += [(p, c, m - j) for j in range(3, m)]
            elif c == ">" and p == "=":
                out.append((p, c, 0))
            elif c in "^|v" and p in ".>^|v":
                out.append((p, c, None))
    return out


def row_next(state, M):
    """All possible (type, clock, cost) of the next cell in a row."""
    p, c, x = state
    if c in "<=":
        return [("=" if x >= 2 else ">", x - 1, 0)]
    if c == ".":
        out = [(".", x - 1, 0)] if x >= 1 else []
        pay = 2 * x
    else:
        out = [(".", M - 1, 0)]
        pay = 2 * M
    return out + [("<", M, pay - 2 * M), ("^", None, pay - M), ("|", None, pay), ("v", None, pay - M)]


def key(p, c, x):
    rows = [r for r in range(3) if x[r] is not None]
    return p, c, tuple(((i, j), max(-2, min(2, x[i] - x[j]))) for i, j in itertools.combinations(rows, 2))


def free(p, c):
    return p == c == "." or p == c == "="


class Check:
    def __init__(self, certificate):
        self.D, self.phi, self.Phi = certificate

    def potential(self, p, c, x, M):
        v = self.Phi[key(p, c, x)]  # a missing state stops the program
        return v[0] + v[1] * M + sum(v[2 + r] * x[r] for r in range(3) if free(p[r], c[r]))

    def f(self, p, c, x, n, y, cost, M):
        a, b = self.phi.get("".join(p[r] + c[r] + n[r] for r in range(3)), (0, 0))
        return self.D * cost + a * M + b + self.potential(p, c, x, M) - self.potential(c, n, y, M)

    def steps(self, M):
        """All steps (p, c, x, n, y, cost) from a state to a next state."""
        states = {}
        for t in row_states(M):
            states.setdefault(t[:2], []).append(t)
        following = {t: row_next(t, M) for v in states.values() for t in v}
        good = set(COLUMNS)
        for p in COLUMNS:
            for c in COLUMNS:
                for rows in itertools.product(*(states.get((p[r], c[r]), []) for r in range(3))):
                    x = tuple(t[2] for t in rows)
                    for nx in itertools.product(*(following[t] for t in rows)):
                        n = nx[0][0] + nx[1][0] + nx[2][0]
                        if n in good:
                            yield p, c, x, n, tuple(t[1] for t in nx), sum(t[2] for t in nx)

    def enumerate(self, M):
        number = equal = negative = 0
        smallest = None
        for e in self.steps(M):
            v = self.f(*e, M)
            number += 1
            equal += v == 0
            negative += v < 0
            smallest = v if smallest is None else min(smallest, v)
        return number, smallest, equal, negative

    def compare(self, M):
        """Shrink every gap >= 3 between the clocks by 1 and compare f at M and at M - 1."""
        allowed = set(row_states(M - 1))
        number = negative = without_gap = 0
        smallest = None
        for p, c, x, n, y, cost in self.steps(M):
            points = sorted({0, M - 1} | {x[r] for r in range(3) if free(p[r], c[r])})
            tops = [b for a, b in zip(points, points[1:]) if b - a >= 3]
            without_gap += not tops
            for b in tops:
                x2 = tuple(None if v is None else v - (v >= b) for v in x)
                assert all((p[r], c[r], x2[r]) in allowed for r in range(3))
                nx = [[t for t in row_next((p[r], c[r], x2[r]), M - 1) if t[0] == n[r]] for r in range(3)]
                assert all(len(t) == 1 for t in nx)
                y2, cost2 = tuple(t[0][1] for t in nx), sum(t[0][2] for t in nx)
                assert key(p, c, x) == key(p, c, x2) and key(c, n, y) == key(c, n, y2)
                d = self.f(p, c, x, n, y, cost, M) - self.f(p, c, x2, n, y2, cost2, M - 1)
                number += 1
                negative += d < 0
                smallest = d if smallest is None else min(smallest, d)
        return number, smallest, negative, without_gap

    def bounds(self):
        """a, b with |phi| <= a M and |Phi| <= b M for all M >= 4 (the clocks are between 0 and M)."""
        a = max(abs(u) + Fraction(abs(v), 4) for u, v in self.phi.values())
        b = max(abs(v[1]) + Fraction(abs(v[0]), 4) + sum(map(abs, v[2:])) for v in self.Phi.values())
        return a, b


def main():
    check = Check(load(sys.argv[1]))
    print("D = %d, phi: %d patterns (with images), Phi: %d state types" % (check.D, len(check.phi), len(check.Phi)))
    ok = True
    for M in range(4, 10):
        number, smallest, equal, negative = check.enumerate(M)
        ok = ok and negative == 0
        print("m = %2d: %6d steps, minimum of f %d, f = 0: %d, f < 0: %d" % (M + 1, number, smallest, equal, negative), flush=True)
    number, smallest, negative, without_gap = check.compare(10)
    ok = ok and negative == 0 and without_gap == 0
    print("m = 11 against m = 10: %d comparisons, smallest difference %d, negative %d, steps without a gap %d" % (number, smallest, negative, without_gap))
    a, b = check.bounds()
    K = 11 + Fraction(2, 3) * (a + b) / check.D
    print("bounds for all m >= 5: |phi| <= %s M, |Phi| <= %s M; error term K = 11 + 2(a+b)/(3D) = %.3f" % (a, b, K))
    print("RESULT:", "accepted for all m >= 5" if ok else "REJECTED")
    sys.exit(not ok)


if __name__ == "__main__":
    main()
