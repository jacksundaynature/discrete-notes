"""Enumerate legal resets directly, without classifying the large pairs."""
from itertools import combinations, combinations_with_replacement


def check(d, k):
    # Distribute k tokens among d counters and one unused bin.
    additions = [tuple(bins.count(i) for i in range(d))
                 for bins in combinations_with_replacement(range(d + 1), k)]

    def good(v):
        return (sum(v) <= 4*k - 1 and max(v) <= 2*k - 1
                and all(s + t <= 3*k - 1 for s, t in combinations(v, 2)))

    def successors(x, a):
        for index in range(d):
            v = list(x)
            v[index] = 0
            yield tuple(map(int.__add__, v, a))

    single = double = 0
    for x in combinations_with_replacement(range(2*k), d):
        if not good(x):
            continue
        for a in additions:
            options = [v for v in successors(x, a) if max(v) < 2*k]
            if any(good(v) for v in options):
                single += 1
                continue
            for b in additions:
                if not any(good(w) for v in options for w in successors(v, b)):
                    raise ValueError((d, k, x, a, b))
                double += 1
    print(d, k, single, double)


print("d k single double")
for budget in range(1, 9):
    check(4, budget)
check(5, 3)
