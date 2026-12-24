"""Lemma 3.1 on states, with the weight u, at one point (p,q,u). (ii) the coefficients c_nj from the recursion of Lemma 4.1, n<=3,
all stacks up to the given size. Control: c_nj with u=1. (i) for the stacks with at most 3 units and seven sequences of outputs: is the result in the
span of M_cc^j Z_c, for sizes <= 3, by the rank of a linear system. needs sympy"""
import itertools
from collections import Counter
import sympy as sp
import check_recursion as rec
from stack import F, M, add, cut, Z, outputs, p, q, u, h

E = 20
point = {rec.p: sp.Rational(2, 7), rec.q: sp.Rational(3, 5)}
for n in range(4):
    S = E - (n + 2) * (n + 3) // 2
    left = cut(outputs(Z(1, E), 1, (1,) * n + (-1,), E), S)
    res = []
    for uu in (sp.Rational(16, 9), sp.Integer(1)):
        pol = sp.Poly(rec.UW(n)[0].subs(rec.r, rec.p).subs(point).subs(rec.u, uu), rec.z)
        right = cut(add(*[(F(int(c.p), int(c.q)), outputs(Z(-1, E), -1, (-1,) * j, E)) for (j,), c in pol.terms()]), S)
        res.append(left == right)
    print('(ii) n =', n, 'size <=', S, 'states', len(left), res[0], 'control u=1', res[1])

E = 14


def in_span(f, j, c, S):
    B = [outputs(Z(c, E), c, (c,) * i, E) for i in range(j + 1)]
    keys = sorted({k for b in B + [f] for k in b if len(k[0]) <= S})
    val = lambda b, k: sp.Rational(b.get(k, F(0)).numerator, b.get(k, F(0)).denominator)
    A = sp.Matrix([[val(b, k) for b in B + [f]] for k in keys])
    return A[:, :-1].rank() == A.rank()


R = Counter()
for n in range(4):
    for v in itertools.product((1, -1), repeat=n):
        runs = sum(v[i] != v[i + 1] for i in range(n - 1)) + (n > 0)
        for outs in ((-1,), (-1, 1), (1, -1), (-1, -1, 1), (1, -1, -1), (-1, 1, -1), (-1, 1, 1)):
            f = outputs({(v, 1): F(1)}, 1, outs, E)
            if not f:
                continue
            ch = sum(a != b for a, b in zip(outs, outs[1:]))
            R['condition holds' if ch >= max(runs, 1) else 'condition fails', in_span(f, len(outs) - 1, outs[-1], 3)] += 1
print('(i) (condition, in the span):', dict(sorted(R.items())))
