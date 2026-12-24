#!/usr/bin/env python3
"""Exact checks (rational numbers) of the statements about minima.

  python3 verify_minimum.py [N]        default N = 400

1. Theorem A: values, sets of optimal root splits, numbers of optimal trees, for 3 <= n <= N,
   compared with the recursion over all splits; for n <= 17 also with a list of all tree shapes.
2. Theorem B for single parameters theta <= 1, n <= min(N, 300).
3. The rule of Theorem D for three values 1 < theta < 2.
4. The weight max(1/n, 1/6), for which the GFB tree with 13 leaves is not optimal.
5. Controls: wrong statements that must be rejected."""
import sys
from fractions import Fraction as F


def lg(n):
    return n.bit_length() - 1


def gfb(n):
    """root split (larger part, smaller part) of the GFB tree"""
    k = lg(n)
    r = n - 2**k
    if r == 0:
        return (n // 2, n // 2)
    return (2**k, r) if 2 * r >= 2**k else (n - 2**(k - 1), 2**(k - 1))


def splits_A(n):
    """root splits of Theorem A"""
    k = lg(n)
    if k >= 2 and n == 2**k + 1:
        return {(2**k, 1)}
    if k >= 3 and n == 2**k + 2:
        return {(2**k, 2), gfb(n)}
    return {gfb(n)}


def value_A(n):
    """m(n) from the formula of Theorem A"""
    s = F(0)
    while True:
        k = lg(n)
        r = n - 2**k
        if r == 0:
            return s
        if r == 1:
            return s + 1 if n > 2 else s
        j = lg(r) + 1
        s += F(2**j - r, 2**j + r - 2) + sum(F(r, 2**i + r - 2) for i in range(j + 1, k + 1))
        n = r


def count_A(n):
    """number of optimal shapes from Theorem A"""
    if n % 4 != 2 or n == 2:
        return 1
    q = n - 2
    k = lg(q & -q)
    return k - 1 if k >= 3 else 1


def minima(weight, N):
    """least cost, optimal splits, number of optimal shapes, by the recursion over all splits"""
    m, sp, c = [None, F(0), F(0)], [None, set(), {(1, 1)}], [0, 1, 1]
    for n in range(3, N + 1):
        w = weight(n)
        v = [(m[n - b] + m[b] + (n - 2 * b) * w, b) for b in range(1, n // 2 + 1)]
        lo = min(v)[0]
        s = {(n - b, b) for x, b in v if x == lo}
        m.append(lo)
        sp.append(s)
        c.append(sum(c[a] * c[b] if a != b else c[a] * (c[a] + 1) // 2 for a, b in s))
    return m, sp, c


def compare(m, sp, c, N, value, splits, count):
    return [n for n in range(3, N + 1)
            if m[n] != value(n) or sp[n] != splits(n) or (count and c[n] != count(n))]


def all_shapes(M, weight):
    """costs of all unordered tree shapes with at most M leaves"""
    T = [None, [F(0)]]
    for n in range(2, M + 1):
        L = []
        for b in range(1, n // 2 + 1):
            a = n - b
            h = F(0) if a == b else (a - b) * weight(n)
            for i, x in enumerate(T[a]):
                for j, y in enumerate(T[b]):
                    if a != b or j <= i:
                        L.append(x + y + h)
        T.append(L)
    return T


def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 400
    ok = True

    def report(text, good):
        nonlocal ok
        ok &= good
        print(("ok    " if good else "FAIL  ") + text)

    w2 = lambda n: F(1, n - 2)
    m, sp, c = minima(w2, N)
    report(f"Theorem A, values, splits and counts, 3 <= n <= {N}",
           not compare(m, sp, c, N, value_A, splits_A, count_A))
    T = all_shapes(17, w2)
    report(f"Theorem A, all tree shapes, 3 <= n <= 17 ({len(T[17])} shapes for n = 17)",
           all(min(T[n]) == value_A(n) and T[n].count(min(T[n])) == count_A(n) for n in range(3, 18)))

    NB = min(N, 300)
    for t in (F(1), F(9, 10), F(1, 2), F(0), F(-1), F(-7), F(-100), F(-100000)):
        w = lambda n: 1 / (n - t)
        mt, st, ct = minima(w, NB)

        def splits(n):
            k = lg(n)
            return {gfb(n), (2**k, 1)} if t == 1 and k >= 2 and n == 2**k + 1 else {gfb(n)}
        report(f"Theorem B, theta = {t}, 3 <= n <= {NB}",
               all(st[n] == splits(n) for n in range(3, NB + 1)))

    for t in (F(101, 100), F(3, 2), F(19, 10)):
        mt, st, ct = minima(lambda n: 1 / (n - t), NB)
        rule = lambda n: {(2**lg(n), 1)} if lg(n) >= 2 and n == 2**lg(n) + 1 else {gfb(n)}
        report(f"Theorem D, theta = {t}, 3 <= n <= {NB}",
               all(st[n] == rule(n) for n in range(3, NB + 1)))

    wx = lambda n: max(F(1, n), F(1, 6))
    mx, sx, cx = minima(wx, 13)
    g = 3 * wx(13) + wx(5) + wx(3)                       # (8,5), (3,2), (2,1)
    report(f"weight max(1/n, 1/6): GFB cost {g}, least cost {mx[13]} for n = 13, split {sorted(sx[13])}",
           g == F(31, 30) and mx[13] == 1 and sx[13] == {(7, 6)}
           and all(sx[n] >= {gfb(n)} for n in range(3, 13)))

    # controls
    no82 = lambda n: {gfb(n)} if n == 10 else splits_A(n)
    report("control rejected: split (8,2) left out at n = 10",
           compare(m, sp, c, 40, value_A, no82, None) == [10])
    allg = [n for n in range(3, 41) if gfb(n) not in sp[n]]
    report(f"control rejected: GFB split for every n; it fails at n = {allg}", allg == [5, 9, 17, 33])
    m21, s21, _ = minima(lambda n: 1 / (n - F(21, 10)), 40)
    report("control rejected: the rule of Theorem D with theta = 21/10",
           any(s21[n] != {gfb(n)} for n in range(6, 41) if n - 1 not in (8, 16, 32)))
    print("ALL OK" if ok else "SOMETHING FAILED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
