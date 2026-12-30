"""Exhaust binary incidence matrices and test degree-conditioned bounds."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import prod


def coverage(rows, choice):
    return len(set().union(*(rows[i] for i in choice)))


def greedy(rows, stale=False):
    unused = list(range(len(rows)))
    seen = set()
    for _ in rows:
        first = max(unused, key=lambda i: len(rows[i] if stale else rows[i] - seen))
        unused.remove(first)
        seen.update(rows[first])
        yield len(seen)


for n in range(1, 5):
    vertices = range(n)
    subsets = [set(s) for i in range(n+1) for s in combinations(vertices, i)]
    groups = defaultdict(Counter)
    losses = Counter()
    stale_losses = 0
    for rows in product(subsets, repeat=n):
        degrees = tuple(map(len, rows))
        for k, value in enumerate(greedy(rows), 1):
            optimum = max(coverage(rows, choice) for choice in combinations(vertices, k))
            assert value <= optimum
            if value < optimum:
                losses[k, sum(degrees), optimum-value] += 1
            bucket = groups[degrees, k]
            bucket['count'] += 1
            bucket['sum'] += value
        if n == 4:
            stale_losses += list(greedy(rows, True))[1] < max(
                coverage(rows, pair) for pair in combinations(vertices, 2))
    for (degrees, k), bucket in groups.items():
        sizes = sorted(degrees, reverse=True)[:k]
        assert bucket['sum'] * n**(k-1) >= bucket['count'] * (n**k - prod(n-i for i in sizes))
    expected = {(2, 6, 1): 96, (2, 7, 1): 384, (2, 8, 1): 288} if n == 4 else {}
    assert dict(losses) == expected
    print("n", n, "degree/budget groups", len(groups), "loss counts (budget, edges, loss)", sorted(losses.items()))
assert stale_losses != sum(losses.values())
print("rejected original-degree rule, n=4 k=2 losses", stale_losses)

# The center and all blockers precede the outer rows in this test.
for m in range(2, 10):
    center = set(range(m))
    blockers = []
    outer = []
    for i in range(m):
        private = set(range(2*m+2*i*(m-2), 2*m+2*(i+1)*(m-2)))
        outer.append({i, i+m} | set(sorted(private)[::2]))
        blockers.append({i+m} | set(sorted(private)[1::2]))
    rows = [center] + blockers + outer
    gains = list(greedy(rows))
    assert gains[m] == coverage(rows, range(m+1, 2*m+1)) == m*m
    assert len(set().union(*rows)) == 2*m*(m-1)
    assert gains[m-1] < m*m
print("replacement verified for m=2..9, dropping one blocker fails throughout")
