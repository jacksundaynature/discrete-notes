#!/usr/bin/env python3
"""Checks the final comparison margins of the cases of Sections 3 and 4 of the paper (not every
intermediate identity or estimate), at every integer point (a, b) with 1 <= b <= a <= N, in the form in which the paper states it (rational numbers).

  python3 verify_cases.py [N]          default N = 200

For each parameter theta and each case it prints the number of points and the number of points where the
difference is <= 0.  Such points are allowed only where the paper states equality."""
import sys
from collections import defaultdict
from fractions import Fraction as F


def lg(n):
    return n.bit_length() - 1


def ispow(n):
    return n & (n - 1) == 0


def rep(n, two):
    """type and representative split (A, P) of a number that is not a power of two"""
    k = lg(n)
    r = n - 2**k
    if two and r == 1:
        return "U", 1, 2**k
    if 2 * r >= 2**k:
        return "H", r, 2**k
    return "L", n - 2**(k - 1), 2**(k - 1)


def run(t, N):
    two = t == 2

    def h(a, b):
        return F(0) if a == b else F(abs(a - b)) / (a + b - t)

    f = [None, F(0)]
    for n in range(2, 2 * N + 3):
        if ispow(n):
            f.append(F(0))
        else:
            _, A, P = rep(n, two)
            f.append(f[A] + h(A, P))
    R = defaultdict(lambda: [0, []])

    def rec(case, value, a, b):
        R[case][0] += 1
        if value <= 0:
            R[case][1].append((a, b, value))

    for a in range(1, N + 1):
        for b in range(1, a + 1):
            if ispow(a):
                if a != b:
                    rec("S", f[a] + f[b] + h(a, b) - f[a + b], a, b)
                continue
            T, A, P = rep(a, two)
            if two and b == 1:
                rec("G", 1 + f[a] - f[a + 1] - F(2, a + 2**lg(a) - 1), a, b)
            elif T == "L" and two and b == 2:
                rec("G2", f[a] + h(a, 2) - f[a + 2], a, b)
            elif T == "L" and 0 < t <= 1 and b == 1:
                rec("G1", f[a] + h(a, 1) - f[a + 1], a, b)
            elif b < P:
                case = "X(i)" if A <= b else "X(ii)" if A < P else "X(iii)"
                rec(case, h(A, P) + h(a, b) - h(A, b) - h(A + b, P), a, b)
            elif ispow(b):
                if T == "L" and b == P:
                    rec("4.1 b=P", h(A, P) + h(a, P) - h(A, 2 * P), a, b)
                elif T == "U":
                    rec("4.1 b=P", f[a] + h(a, b) - f[a + b], a, b)
                else:
                    rec("4.1 representative", -abs(f[a] + h(a, b) - f[a + b]), a, b)
            else:
                S, B, Q = rep(b, two)
                if T == "U":
                    rec("U,U", 2 - f[a + b], a, b)
                elif S == "U" and lg(a) == lg(b):
                    rec("C5", 1 + f[a] - f[a + 1] - F(2, a + 2**lg(a) - 1), a, b)
                elif S == "U":
                    rec("C6", h(A, P) + h(a, b) - h(A + 1, 2 * P), a, b)
                elif P == Q:
                    rec("C2", h(A, P) + h(B, P) + h(a, b) - h(A, B) - h(A + B, 2 * P), a, b)
                elif T == "H":
                    base = h(A, 2 * Q) + h(B, Q) + h(a, b) - h(A, B)
                    if A + B <= 3 * Q:
                        C = A + B - Q
                        rec("C3", base + h(C, Q) - h(C, 2 * Q) - h(C + 2 * Q, 2 * Q), a, b)
                    if A + B >= 3 * Q:
                        C = A + B - 2 * Q
                        rec("C3", base + h(C, 2 * Q) - h(C, Q) - h(C + Q, 4 * Q), a, b)
                else:
                    r = a - 4 * Q
                    if r >= Q:
                        rec("C4", h(r, 2 * Q) + h(A, 2 * Q) + h(a, b) - h(r, b) - h(r + b, 4 * Q), a, b)
                    else:
                        x, y = Q + r, B
                        rec("C4", h(x, Q) + h(y, Q) + h(A, 2 * Q) + h(a, b) - h(x, y) - h(x + y, 4 * Q), a, b)

    bad = 0
    out = []
    for case in sorted(R):
        cnt, zero = R[case]
        if case == "S":
            allowed = lambda a, b: a <= 2 * b or b == t or (two and b == 1)
        elif case == "4.1 representative":
            allowed = lambda a, b: True
        elif case == "X(iii)":
            allowed = lambda a, b: two and b == 3 and rep(a, two)[1] == 2 * rep(a, two)[2] - 1
        else:
            allowed = lambda a, b: False
        wrong = [z for z in zero if z[2] < 0 or not allowed(z[0], z[1])]
        bad += len(wrong)
        out.append(f"{case} {cnt}/{len(zero)}" + (f" WRONG {len(wrong)}, first {wrong[0][:2]}" if wrong else ""))
    print(f"theta = {t}: " + "; ".join(out))
    return bad


def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 200
    print("case, number of points / number of points with difference <= 0")
    bad = sum(run(t, N) for t in (F(2), F(1), F(9, 10), F(1, 2), F(0), F(-1), F(-7), F(-100), F(-100000)))
    print("control, theta = 3/2 (outside the range of the proof; must fail):")
    control = run(F(3, 2), N)
    good = bad == 0 and control > 0
    print("ALL OK" if good else "SOMETHING FAILED")
    return 0 if good else 1


if __name__ == "__main__":
    sys.exit(main())
