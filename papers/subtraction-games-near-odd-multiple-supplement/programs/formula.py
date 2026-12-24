"""Theorem A and Proposition B of paper.md.
  python3 formula.py a b c      prints N, D, f, T, the preperiod and the period, or says that they do not apply."""
import sys


def predict(a, b, c):
    """(N, D, f, T, l, p) or None. T is None for N = 1."""
    h = a + b
    N, D = (b // a + 1) // 2, b % (2 * a) - a
    f = -c % h
    if not (0 < f < D < a and c > b):
        return None
    if N == 1:
        return N, D, f, None, 0, a + c
    e = a + D - f
    Q = -(-e // D) - 1
    T, rho = N * Q - 1, (Q + 1) * D - e
    if c < (T + 6) * h:
        return None
    r = h - f
    return N, D, f, T, c + a + h if T == 1 else T * (b + c) - r + b - a - rho, a + c


if __name__ == '__main__':
    print(predict(*map(int, sys.argv[1:4])) or 'no statement of the paper applies')
