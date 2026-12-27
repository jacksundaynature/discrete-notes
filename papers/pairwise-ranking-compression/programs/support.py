"""Enumerate signed comparisons up to voter relabeling, using exact integers."""
from collections import Counter
from itertools import accumulate
from math import comb, factorial


def profiles(left, least=(0, 1)):
    # List nonzero (forward, reverse) counts in lexicographic order.
    if left == 0:
        yield ()
        return
    for forward in range(least[0], left + 1):
        for reverse in range(left - forward + 1):
            item = (forward, reverse)
            if item >= least:
                for tail in profiles(left - forward - reverse, item):
                    yield (item,) + tail


def guarantee(rows):
    # Extend each actual (input support, output support) by both orientations.
    attainable = {(0, 0)}
    for forward, reverse in rows:
        attainable = {(a + x, b + y) for a, b in attainable
                      for x, y in ((1, forward), (0, reverse))}
    exact = [sum(p + m for p, m in rows)] * (len(rows) + 1)
    for a, b in attainable:
        exact[a] = min(exact[a], b)
    return tuple(accumulate(reversed(exact), min))[::-1]


def multiplicities(rows, k):
    unordered = factorial(len(rows))
    for count in Counter(rows).values():
        unordered //= factorial(count)
    ordered = unordered * factorial(k)
    for p, m in rows:
        ordered //= factorial(p) * factorial(m)
    return unordered, ordered


def check(n, k):
    curves = set()
    histogram = Counter()
    for active in profiles(k):
        rows = active + ((0, 0),) * (n - len(active))
        g = guarantee(rows)
        curves.add(g)
        loss = max(k * a // n - g[a] for a in range(n + 1))
        for index, count in enumerate(multiplicities(rows, k)):
            histogram[loss, index] += count

    maximal = {g for g in curves if not any(
        g != f and all(x <= y for x, y in zip(g, f)) for f in curves)}
    expected = {tuple(b + max(0, a - n + k - 2*b) for a in range(n + 1))
                for b in range(k // 2 + 1)}
    assert maximal == expected
    best = min(loss for loss, index in histogram)
    assert best == min(k // 2, k * (n - k) // n)
    totals = [sum(v for (loss, j), v in histogram.items() if j == i) for i in (0, 1)]
    assert totals == [comb(2*n + k - 1, k), (2*n)**k]
    if (n, k) == (8, 4):
        assert histogram[1, 0] == 0 and histogram[2, 0] > 0
        assert all(g[4] < 1 or g[6] < 2 or g[8] < 3 for g in curves)
    print(n, k, *totals, best, histogram[best, 0], histogram[best, 1])


if __name__ == "__main__":
    print("n k multisets lists loss best_multisets best_lists")
    for voters in range(1, 11):
        for size in range(1, voters + 1):
            check(voters, size)
    print("control: no curve meets the one-unit demands at (8,4)")
    print("control: a reverse pair at (2,2) fails the unanimous quota 2")
    assert guarantee(((1, 1), (0, 0)))[2] < 2
    assert guarantee(((1, 0), (1, 0)))[2] == 2
