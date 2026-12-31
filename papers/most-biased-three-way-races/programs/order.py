"""Compare the finite scores by exact integer powers."""
from math import isqrt

groups = {}
for a in range(2, isqrt(2000)+1):
    p = next(t for t in range(2, a+1) if a % t == 0)
    n, j = a, 0
    while n % p == 0:
        n //= p
        j += 1
    if n == 1:
        for k in range(1, 201):
            groups.setdefault((p, k*a*a), []).append((k, j))


def ahead(x, y):
    p, d = x
    r, e = y
    if p == r:
        return d < e
    return p**e > r**d


order = []
for key in groups:
    if not ahead(key, (2, 144)):
        continue
    index = next((i for i, old in enumerate(order) if ahead(key, old)), len(order))
    order.insert(index, key)
ranked = [(p, j, k) for p, d in order for k, j in sorted(groups[p, d])]
assert len(ranked) >= 102
assert 11**144 > 2**484
assert ranked[99:102] == [(11, 1, 4), (5, 1, 13), (2, 1, 35)]
assert ranked[6:8] == [(2, 2, 1), (2, 1, 4)]
assert not ahead((11, 605), (5, 325))
assert not (ranked[7][2] < ranked[6][2])
for rank, entry in enumerate(ranked[:102], 1):
    print(rank, *entry)
print("Wrong exponent of the modulus and reversed tie rejected")
