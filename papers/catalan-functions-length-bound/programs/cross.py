"""Direct subset and multiset enumeration at n = 2k, with no early sorting."""
from itertools import combinations, combinations_with_replacement


def shapes(n, d):
    # A partition is determined by the multiplicities of its columns.
    if d == 0:
        yield (0,) * n
    for width in range(1, d+1):
        for columns in combinations_with_replacement(range(1, n+1), width):
            if sum(columns) == d:
                yield tuple(sum(h > i for h in columns) for i in range(n))


def terms(label, k, lower):
    edges = [(i, k+j) for j in range(k) for i in range(j+1)]
    cap = len(edges) if lower else sum(label[k:])
    choose = combinations if lower else combinations_with_replacement
    for degree in range(cap+1):
        for selection in choose(edges, degree):
            v = [part + len(label) - i - 1 for i, part in enumerate(label)]
            for i, j in selection:
                v[i] += -1 if lower else 1
                v[j] += 1 if lower else -1
            if min(v) < 0 or len(set(v)) != len(v):
                continue
            sign = (-1)**degree if lower else 1
            crossing = max(v[k:]) > min(v[:k])
            # Insertion sort records the parity by individual exchanges.
            for i in range(1, len(v)):
                while i and v[i-1] < v[i]:
                    v[i-1], v[i] = v[i], v[i-1]
                    sign = -sign
                    i -= 1
            yield tuple(v), degree, sign, crossing


def check(k, d):
    labels = list(shapes(2*k, d))
    index = {}
    for a in labels:
        for v, i, sign, cross in terms(a, k, True):
            index.setdefault(v, []).append((a, i, sign, cross))
    count = 0
    for b in labels:
        total = {}
        for v, j, sign, cross in terms(b, k, False):
            assert not cross
            for a, i, c, moved in index.get(v, []):
                key = (a, i+j, moved)
                total[key] = total.get(key, 0) + c*sign
        expected = {(b, 0, False): 1}
        if b[-1] and b[k-1] == b[k]:
            shifted = list(b)
            shifted[0] += 1
            shifted[-1] -= 1
            expected[tuple(shifted), 2, True] = -1
            count += 1
        assert {t: c for t, c in total.items() if c} == expected, (k, b)
    assert count > 0  # Suppressing crossings must change this matrix.
    print(k, d, len(labels)**2, count)


if __name__ == '__main__':
    print('k degree pairs nonzero-crossing-pairings')
    for k in range(2, 5):
        for d in range(2*k, 2*k+3):
            check(k, d)
    print('Separate within-block and crossing predictions agree.')
