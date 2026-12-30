"""Small independent enumerations for the labels and converse."""
from itertools import product
from math import comb


def families(available):
    # Branch on the least remaining mask. Include it only with incomparables.
    if not available:
        yield ()
        return
    x, rest = available[0], available[1:]
    yield from families(rest)
    others = [y for y in rest if (x & y) not in (x, y)]
    for tail in families(others):
        yield (x,) + tail


for t in range(1, 6):
    count = maximum = 0
    for family in families(list(range(1 << t))):
        count += 1
        maximum = max(maximum, len(family))
    if maximum != comb(t, t//2):
        raise AssertionError(t)
    print("t=%d antichains=%d maximum=%d" % (t, count, maximum))


def signature(left, right):
    # 0 and 1 are endpoints, 2 means strictly inside.
    if any(x == 2 and y != 2 for x, y in zip(left, right)):
        return None
    return tuple(None if y == 2 else (x, y) for x, y in zip(left, right))


for t in range(1, 7):
    words = list(product(range(3), repeat=t))
    records = set()
    for left in words:
        for right in words:
            key = signature(left, right)
            if key is not None:
                records.add(key)
    capacity = sum(1 + key.count(None) for key in records)
    if len(records) != 5**t or capacity != (5+t)*5**(t-1):
        raise AssertionError(t)
    print("t=%d signatures=%d capacity per ordered pair=%d" %
          (t, len(records), capacity))


# Distinct endpoints in block i must be recorded even when j stays fixed.
if signature((0,), (0,)) == signature((1,), (0,)):
    raise AssertionError("endpoint information lost")
print("Omitting the left endpoint merges transfers with distinct changes.")


def signed_counts(dimension, radius):
    totals = {0: 1}
    for _ in range(dimension):
        new = {}
        for s, count in totals.items():
            for a in range(-radius, radius+1):
                new[s+a] = new.get(s+a, 0) + count
        totals = new
    return totals[1]


for dimension, radius in [(6,2), (10,1), (12,1), (6,3)]:
    print("coordinates=%d radius=%d total=%d" %
          (dimension, radius, signed_counts(dimension, radius)))
