"""Expand the two products on shifted exponents, with exact integer coefficients."""
from collections import Counter
from itertools import combinations_with_replacement, product


def partitions(size, slots, bound):
    if slots == 0:
        if size == 0:
            yield ()
        return
    for a in range(min(size, bound), -1, -1):
        if a * slots < size:
            break
        for tail in partitions(size - a, slots - 1, a):
            yield (a,) + tail


def expand(label, edges, raising):
    n = len(label)
    start = tuple(x + n - i - 1 for i, x in enumerate(label))
    terms = {(start, 0): 1}
    for i in reversed(range(n)) if raising else range(n):
        neighbors = [a for a, b in edges if b == i]
        if not neighbors:
            continue
        new = Counter()
        if not raising:
            cut = 0
            while cut < n and all((cut, j) in edges for j in range(i+1, n)):
                cut += 1
        subsets = [tuple(j for bit, j in zip(bits, neighbors) if bit)
                   for bits in product((0, 1), repeat=len(neighbors))]
        for (v, d), c in terms.items():
            if raising:
                choices = (t for r in range(v[i] + 1)
                           for t in combinations_with_replacement(neighbors, r))
            else:
                choices = subsets
            for t in choices:
                u = list(v)
                sign = 1 if raising else (-1)**len(t)
                u[i] += -len(t) if raising else len(t)
                for j in t:
                    u[j] += 1 if raising else -1
                if raising:
                    if u[i] in v[i+1:]:
                        continue
                else:
                    # Later columns are symmetric on this enlarged prefix.
                    # Alternate now to combine equal terms before proceeding.
                    prefix = u[:cut]
                    if len(set(prefix)) < cut:
                        continue
                    sign *= (-1)**sum(a < b for h, a in enumerate(prefix)
                                      for b in prefix[h+1:])
                    u[:cut] = sorted(prefix, reverse=True)
                new[tuple(u), d + len(t)] += c * sign
        terms = {key: c for key, c in new.items() if c}
    result = Counter()
    for (v, d), c in terms.items():
        if min(v) < 0 or len(set(v)) != n:
            continue
        inversions = sum(a < b for i, a in enumerate(v) for b in v[i+1:])
        shape = tuple(a - n + i + 1 for i, a in enumerate(sorted(v, reverse=True)))
        result[shape, d] += (-1)**inversions * c
    return {key: c for key, c in result.items() if c}


def dot(left, right):
    coeff = Counter()
    for (a, i), x in left.items():
        for (b, j), y in right.items():
            if a == b:
                coeff[i+j] += x*y
    return {d: c for d, c in coeff.items() if c}


def short(p):
    return tuple(a for a in p if a)


def check(n, k, degree):
    labels = list(partitions(degree, n, degree))
    base = [(i, j) for i in range(n) for j in range(i+k, n)]
    lower = {a: expand(a, base, False) for a in labels}
    errors = []
    count = 0
    for b in labels:
        extra = [(i, i+k-1) for i in range(1, n-k+1) if b[i-1] == b[i]]
        full = expand(b, base + extra, True)
        bare = expand(b, base, True)
        count += len(full)
        for a in labels:
            expected = {0: 1} if a == b else {}
            assert dot(lower[a], full) == expected, (n, k, a, b)
            actual = dot(lower[a], bare)
            if actual != expected:
                errors.append((short(a), short(b), actual))
            if n <= 2*k:
                if n == 2*k and b[k-1] == b[k] and b[-1]:
                    shifted = (b[0]+1,) + b[1:-1] + (b[-1]-1,)
                    if a == shifted:
                        expected = {2: -1}
                assert actual == expected, (n, k, a, b, actual)
        if (n, k, degree) == (10, 3, 7) and short(b) in [(2,1,1,1,1,1), (1,)*7]:
            a = ((3,1,1,1,1) if b[0] == 2 else (2,2,1,1,1)) + (0,)*5
            for name, expansion in [('N', lower[a]), ('H', full), ('bare', bare)]:
                print(name, sorted((short(shape), d, c) for (shape, d), c in expansion.items()))
    print(n, degree, k, len(labels)**2, sum(map(len, lower.values())), count, len(errors))
    for row in errors:
        print('  bare discrepancy', *row)
    return errors


if __name__ == '__main__':
    irregular = [(0, 2), (0, 3), (0, 4), (1, 3), (1, 4)]
    left = expand((5, 2, 2, 0, 0), irregular, False)
    right = expand((4, 2, 1, 1, 1), irregular, True)
    assert dot(left, right) == {3: 1}
    print('Irregular ideal control', dot(left, right))
    print('n degree k pairs N-triples H-triples bare-errors')
    for k in range(3, 10):
        failures = check(10, k, 7)
        if k == 3:
            assert failures == [((3,1,1,1,1), (2,1,1,1,1,1), {2:-1}),
                                ((2,2,1,1,1), (1,)*7, {4:-1})]
    for k in (3, 4):
        check(10, k, 8)
    for k in range(2, 6):
        for n in (2*k-1, 2*k):
            for degree in sorted({2*k, 2*k+2, min(4*k, 12)}):
                failures = check(n, k, degree)
                if n == 2*k:
                    assert failures
    print('All prescribed pairings and all tested defect predictions agree.')
