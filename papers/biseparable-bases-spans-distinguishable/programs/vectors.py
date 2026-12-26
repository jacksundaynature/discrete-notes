"""The vectors of arXiv:2508.17154v1, written from its definitions.  Tensor order A,B,C."""
from fractions import Fraction
from itertools import product

def ket(d, *terms):
    """terms: (coefficient, "abc")"""
    v = [0] * d ** 3
    for c, s in terms:
        v[int(s, d)] += c
    return v

def stopper(d):
    return [1] * d ** 3

def qubit_ubb():
    U = [ket(2, (1, "%d00" % i), (-1, "%d10" % i)) for i in (0, 1)]                      # phi_i^-
    U += [ket(2, (2, "%d%d1" % (i, i)), (-1, "%d00" % i), (-1, "%d10" % i)) for i in (0, 1)]  # 2 psi_i^-
    U += [ket(2, (1, "011"), (-1, "101"))]                                               # eta^-
    return U + [stopper(2)]

def rot(s, g):
    """rotation (g) of the parties: |abc> -> |cab> -> |bca>"""
    return s[-g:] + s[:-g] if g else s

def k3(a, pairs, g):
    return ket(3, *[(c, rot(a + bc, g)) for c, bc in pairs])

def qutrit_ubb(h, q, m):
    U = []
    for g in range(3):
        U.append(k3("0", [(1, "01"), (-1, "12")], g))                  # phi_0
        U.append(k3("1", [(1, "10"), (-1, "21")], g))                  # phi_1
        U.append(k3("2", [(1, "10"), (-1, "21")], g))                  # phi_2
        U.append(k3("0", [(1, "01"), (1, "12"), (-2, "20")], g))       # psi_0
        U.append(k3("2", [(1, "10"), (1, "21"), (-2, "02")], g))       # psi_2
    U.append(k3("1", [(1, "10"), (1, "21"), (-2, "11")], h))           # psi_1
    U.append(k3("0", [(1, "01"), (1, "12"), (1, "20"), (-3, "00")], q))  # eta_0
    U.append(k3("2", [(1, "10"), (1, "21"), (1, "02"), (-3, "22")], m))  # eta_2
    return U + [stopper(3)]

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

def nullspace(rows, n):
    piv = {}
    for r in rows:
        r = [Fraction(x) for x in r]
        for j, p in piv.items():
            if r[j]:
                r = [a - r[j] * b for a, b in zip(r, p)]
        j = next((i for i, x in enumerate(r) if x), None)
        if j is None:
            continue
        r = [x / r[j] for x in r]
        for i, p in piv.items():
            if p[j]:
                piv[i] = [a - p[j] * b for a, b in zip(p, r)]
        piv[j] = r
    out = []
    for f in (i for i in range(n) if i not in piv):
        v = [Fraction(0)] * n
        v[f] = Fraction(1)
        for j, p in piv.items():
            v[j] = -p[f]
        out.append(v)
    return out
