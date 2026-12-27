"""Enumerate embeddings by branching on the sorted child sizes at each vertex."""
from functools import lru_cache
from itertools import permutations, product


def neighbours(p):
    i, j = p
    for r in range(max(0, i-1), min(5, i+2)):
        for c in range(j-1, j+2):
            if max(abs(r-i), abs(c-j), abs(r+c-i-j)) == 1:
                yield (r, c)


a, b = (2, 0), (2, 1)
A, B = set(neighbours(a)), set(neighbours(b))
core = A | B


def profiles(total, slots, low=1, weight=1):
    """Partition total - weight among at most slots more children."""
    if weight == total:
        yield ()
        return
    if weight * 2**slots < total:
        return
    for d in range(low, min(weight, total-weight)+1):
        for tail in profiles(total, slots-1, d, weight+d):
            yield (d,) + tail


def attach(p, sites, sizes):
    for roots in permutations(sites, len(sizes)):
        options = [branch(q, d) for q, d in zip(roots, sizes)]
        for parts in product(*options):
            cells = frozenset([p]).union(*parts)
            if len(cells) == 1 + sum(sizes):
                yield cells


@lru_cache(None)
def branch(p, size):
    sites = set(neighbours(p)) - core
    return {s for sizes in profiles(size, len(sites))
            for s in attach(p, sites, sizes)}


def halves(p, sites, minimum):
    return {s for n in range(minimum, 17) for sizes in profiles(n, 4)
            for s in attach(p, sites, sizes)}


def enumerate_sets(limit):
    found = set()
    for h, k in permutations(A & B):
        left = halves(a, (A - B - {b}) | {h}, limit-16)
        right = halves(b, (B - A - {a}) | {k}, limit-16)
        for x in left:
            for y in right:
                if len(x)+len(y) >= limit and x.isdisjoint(y):
                    found.add(x | y)
    return found


def check(s):
    assert core <= s
    top = s.isdisjoint({(0, 0), (0, 1)})
    bottom = s.isdisjoint({(4, 0), (4, 1)})
    assert not top or (0, 2) in s
    assert not bottom or (4, -1) in s
    last = (int(top), 0, 0, 0, -int(bottom))
    # Test every edge from left to right, including both boundary shifts.
    for i in range(5):
        for j in range(-1, last[i]+1):
            for r, c in neighbours((i, j)):
                if c > last[r]:
                    assert (i, j) in s or (r, c) in s
    alpha = sum(j <= last[i] for i, j in s) + sum(last)
    beta = len(s) - alpha
    assert max(alpha, beta) <= 17
    return alpha, beta, top, bottom


def report(limit):
    found = enumerate_sets(limit)
    print('size sets minLeft maxLeft maxRight leftOver16 topShift bottomShift')
    for n in range(limit, 33):
        values = [check(s) for s in found if len(s) == n]
        x, y, top, bottom = zip(*values)
        assert min(x) == n-17 and max(x) == max(y) == 17
        assert any(top) and any(bottom)
        print(n, len(x), min(x), max(x), max(y), sum(t > 16 for t in x),
              sum(top), sum(bottom))


if __name__ == '__main__':
    report(31)
