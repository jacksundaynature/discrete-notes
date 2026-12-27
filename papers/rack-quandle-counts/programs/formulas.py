"""Exact formulas and finite tests of the recovery statements."""
from itertools import combinations_with_replacement
from math import factorial


def counts(p, t, weights):
    total = sum(weights)
    u = t + total
    slots = [p*p*t + p*total + p*(p-1)*m for m in weights]

    def rank_two(k):
        return (p**k - 1) * (p**k - p)

    rack = 1 + sum(p**(p*d) - 1 for d in slots) + rank_two(p*p*u)
    rack += p * sum(p**d * (p**d - 1) for d in slots)
    rack += (p+1) * p**(p*u) * rank_two(p*u) + p**(2*u) * rank_two(u)
    base = p**(p*p)
    qnd = base**total + sum(base**(p*m) - base**m for m in weights)
    return rack, qnd


def projective_sizes(p):
    # Act on slopes by all invertible matrices up to scalars.
    vectors = [(1, k) for k in range(p)] + [(0, 1)]
    actions = set()
    for x, y in vectors:
        for u in range(p):
            for v in range(p):
                if (x*v-y*u) % p == 0:
                    continue
                image = []
                for a, b in vectors:
                    c, d = (a*x+b*u) % p, (a*y+b*v) % p
                    image.append(d * pow(c, -1, p) % p if c else p)
                actions.add(tuple(image))
    return len(actions), sum(s[0] == 0 for s in actions)


for p in (3, 5, 7):
    rack_profiles = {}
    qnd_profiles = {}
    for t in (1, 2, 6, 7, 8):
        for m in combinations_with_replacement(range(9), p+1):
            if sum(m) > 8:
                continue
            r, q = counts(p, t, m)
            assert rack_profiles.setdefault(r, (t, m)) == (t, m)
            assert qnd_profiles.setdefault(q, m) == m
    a, b = projective_sizes(p)
    assert (a, b) == (p*(p*p-1), p*(p-1))
    classes = factorial(p+1)//a + factorial(p+1)//b
    assert classes == (p+2)*factorial(p-2)
    print(p, 'rack profiles', len(rack_profiles), 'quandle profiles', len(qnd_profiles),
          'projective orders', a, b, 'classes', classes)

for m in [(1, 0, 0, 0), (1, 2, 3, 4), (1, 2, 2, 5)]:
    print(m, *counts(3, 6, m))
