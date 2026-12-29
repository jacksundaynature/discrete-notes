"""Rational checks in the scaled variable u, with M L = d."""
from fractions import Fraction as F
from math import comb, factorial


def mul(a, b):
    result = [F(0)] * (len(a) + len(b) - 1)
    for j, x in enumerate(a):
        for k, y in enumerate(b):
            result[j+k] += x*y
    return result


def diff(p):
    return [j*p[j] for j in range(1, len(p))]


def sub(a, b):
    return [x-y for x, y in zip(a, b)]


def solve(rows):
    size = len(rows)
    for j in range(size):
        pivot = next(i for i in range(j, size) if rows[i][j])
        rows[j], rows[pivot] = rows[pivot], rows[j]
        rows[j] = [x / rows[j][j] for x in rows[j]]
        for i in range(size):
            if i != j and rows[i][j]:
                rows[i] = sub(rows[i], [rows[i][j]*x for x in rows[j]])
    return [row[-1] for row in rows]


def test(d):
    # Leading principal determinants, independently of the closed formula.
    previous, current = [], [1]
    for r in range(d):
        following = mul(current, [2*d-2*r, 1])
        for k, x in enumerate(previous):
            following[k] += r*(2*d+1-r)*x
        previous, current = current, following
        assert current == [factorial(r+1)*comb(2*d-k, r+1-k)//factorial(k)
                           for k in range(r+2)]
    # Real and imaginary parts of q_d(2idu)/(2id)^d.
    a, b = [], []
    for k in range(d+1):
        coefficient = F(factorial(d)*comb(2*d-k, d), factorial(k)*(2*d)**(d-k))
        phase = (k-d) % 4
        a.append(coefficient * (1, 0, -1, 0)[phase])
        b.append(coefficient * (0, 1, 0, -1)[phase])
    t = [x+y for x, y in zip(mul(a, a), mul(b, b))]
    wr = sub(mul(diff(b), a), mul(diff(a), b)) + [F(0)]
    assert sub(wr, [d*x for x in t]) == [0]*(2*d) + [-d]
    assert wr[0] != 2*d*t[0]  # Deliberately doubled phase slope.
    # L = 1/16. One extra zero at 5+2i gives G = 4/(29-10u+u^2).
    exterior = []
    h = [F(0)]
    for k in range(2*d):
        value = F(4 if k == 0 else 0)
        if k >= 1:
            value += 10*exterior[k-1]
        if k >= 2:
            value -= exterior[k-2]
        exterior.append(value/29)
        change = 2*d*F(-1, 256)**(k//2) if k % 2 == 0 and k > 0 else F(0)
        h.append((change - exterior[k])/(k+1))
    ht = mul(h, t)
    # Solve 2(A dot B - B dot A) = trunc((h + offset) T) directly.
    offset = -ht[2*d]
    rows = []
    for k in range(2*d):
        row = [2*a[k-j] if 0 <= k-j <= d else F(0) for j in range(d)]
        row.extend(-2*b[k-j] if 0 <= k-j <= d else F(0) for j in range(d))
        rows.append(row + [ht[k] + offset*t[k]])
    velocity = solve(rows)
    db, da = velocity[:d], velocity[d:]
    variation = [2*x for x in sub(mul(a, db), mul(b, da))] + [F(0)]
    assert offset and sub(variation, ht[:2*d+1]) == [offset*x for x in t]
    assert variation != ht[:2*d+1]  # Omitting the phase offset must fail.
    # The predicted velocity V must satisfy dot P + V P' = 0 modulo P.
    v = [F(0)] + [-x/(2*d) for x in ht[2*d+1:]]
    re = mul(v, diff(a))
    im = mul(v, diff(b))
    for j in range(d):
        re[j] += da[j]
        im[j] += db[j]
    for k in reversed(range(d, len(re))):
        x, y = re[k], im[k]
        for j in range(d+1):
            re[k-d+j] -= x*a[j] - y*b[j]
            im[k-d+j] -= x*b[j] + y*a[j]
    assert not any(re + im)


for degree in range(1, 25):
    test(degree)
print("Exact determinants, contact, variation and root velocity: degrees 1 through 24 passed")
print("Doubled slope and omitted offset rejected in every degree")
