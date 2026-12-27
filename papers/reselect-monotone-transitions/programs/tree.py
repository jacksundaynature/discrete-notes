"""Direct perfect-information-at-the-leaves calculation with integer masses."""
from itertools import permutations
from fractions import Fraction
from math import comb, factorial
import sys

grid = [Fraction(s) for s in "0 1/5 2/5 3/7 1/2 3/5 4/5 1".split()]


def games(n, cut):
    # Each order lists interview labels from worst to best. Build every
    # prefix by removing the latest label and remembering its insertion rank.
    levels = [{} for _ in range(n + 1)]
    for order in permutations(range(1, n + 1)):
        eligible = 0
        for label in order:
            if label > cut:
                break
            eligible += 1
        levels[n][order] = eligible
        q = order
        for k in range(n, 1, -1):
            rank = q.index(k) + 1
            parent = q[:rank-1] + q[rank:]
            if parent in levels[k-1]:
                break
            levels[k-1][parent] = None
            q = parent
    for k in range(1, n):
        for q in levels[k]:
            levels[k][q] = [q[:r] + (k+1,) + q[r:] for r in range(k+1)]
    for x in grid:
        a, b = x.numerator, x.denominator
        # Multiply the conditional probability by n! b^cut. The falling
        # factorial counts injections of the low ranks into early slots.
        weights = []
        total = 0
        for h in range(cut+1):
            ways = factorial(cut) // factorial(cut-h) * factorial(n-h)
            mass = comb(cut, h) * a**h * (b-a)**(cut-h) * factorial(n)
            assert mass % ways == 0
            total += mass // ways
            weights.append(total)
        below = {q: (weights[h], 0, 0) for q, h in levels[n].items()}
        assert sum(t[0] for t in below.values()) == factorial(n)*b**cut
        for k in range(n, 0, -1):
            if k < n:
                current = {}
                for q, children in levels[k].items():
                    best = following = optimal = 0
                    for child in children:
                        strike, future, value = below[child]
                        if child[-1] == k+1:
                            following += strike
                            optimal += max(strike, value)
                        else:
                            best += strike
                            following += future
                            optimal += value
                    current[q] = (best, following, optimal)
                below = current
            seen = {}
            for q, triple in below.items():
                if q[-1] == k:
                    j = next((r for r, label in enumerate(q, 1) if label > cut), 0)
                    assert seen.setdefault(j, triple) == triple
            yield x, k, seen


def sign(t):
    return (t > 0) - (t < 0)


def main(path):
    count = ties = distinct = records = 0
    with open(path, "w") as out:
        for n in range(2, 9):
            for cut in range(n):
                previous = {}
                for x, k, group in games(n, cut):
                    records += factorial(k-1)
                    for j in sorted(group):
                        a, t, c = group[j]
                        print(n, cut, x, k, j, a, t, c, file=out)
                        count += 1
                        ties += a == c and a > 0
                        distinct += t != c
                        assert c >= t and sign(a-c) == sign(a-t)
                        if a:
                            ratio = Fraction(c, a)
                            assert ratio >= previous.get((k, j), 0)
                            previous[k, j] = ratio
                        if (n, cut, k, j) == (5, 2, 3, 3) and x in grid[2:6]:
                            print("N=5 I=2 k=3 j=3", x, a, t, c)
                        if (n, cut, k, x) == (5, 3, 3, Fraction(3, 7)):
                            print("N=5 I=3 k=3", x, a, t, c)
                        if (n, cut, k, x) == (5, 0, 1, 0):
                            assert (a, t, c) == (24, 50, 52)
    print("record prefixes with multiplicity", records)
    print("states, positive-mass ties, distinct continuation payoffs", count, ties, distinct)


if __name__ == "__main__":
    main(sys.argv[1])
