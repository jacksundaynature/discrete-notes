"""Period and preperiod from Theorem 1 and Propositions 2, 3 of paper.md.
  python3 formula.py a b c      prints the case, T, the preperiod and the period, or says that no theorem applies."""
import sys
from words import abhr, kind, theorem, turns


def locate(a, b, r):
    """All (N, s, D, I, e) of Theorem 1 with this a, b and residue r of c mod a+b."""
    out = []
    for s in (1, -1):
        for N in range(2, b // a + 3):
            D = s * (b - (2 * N - 1) * a)
            if not 1 <= D < a:
                continue
            h = a + b
            if r in (a, b):
                continue
            for I in range(N):
                e = s * (r - (2 * I + 1) * a)
                if D <= e <= a:
                    out.append((a, N, s, D, I, e))
            if s > 0 and r == 0:
                out.append((a, N, s, D, N - 1, a + D))
    return out


def predict(a, b, c):
    """(case, T, l, p) or None."""
    h = a + b
    r = c % h
    for s in (1, -1):
        for N in range(2, b // a + 3):
            D = s * (b - (2 * N - 1) * a)
            if 1 <= D < a:
                if r in (a, b) and c > b:
                    return 'Proposition 2', 0, 0, h
                for x in locate(a, b, r):
                    if x[2] == s and c >= (turns(x) + 6) * h:
                        return 'Theorem 1 ' + kind(x), turns(x), *theorem(x, c)
                y = r - 2 * a * (r // (2 * a)) - (a if s < 0 else 0)      # zero letter of the base sequence
                if D == 1 and c >= b + 2 * h and (1 <= y <= a if s > 0 else 0 <= y < a):
                    return 'Proposition 3', 0, 0, b + c
    return None


if __name__ == '__main__':
    print(predict(*map(int, sys.argv[1:4])) or 'no theorem of the paper applies')
