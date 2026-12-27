"""Check the construction and negative controls using two slope counts."""
from math import gcd


def images(f):
    n = len(f)
    return {a for a in range(n)
            if len({(y + a*x) % n for x, y in enumerate(f)}) == n}


def forbidden(f):
    # Tabulate all slopes killed by a given input and output difference.
    n = len(f)
    all_bits = (1 << n) - 1
    masks = {}
    good = all_bits
    for d in range(1, n):
        for x in range(n-d):
            delta = (f[x+d] - f[x]) % n
            key = d, delta
            if key not in masks:
                masks[key] = sum(1 << m for m in range(n) if (delta+m*d) % n == 0)
            good &= ~masks[key]
        if not good:
            break
    return {m for m in range(n) if (good >> m) & 1}


def check(f, expected):
    assert sorted(f) == list(range(len(f)))
    slopes = images(f)
    assert slopes == forbidden(f)
    assert len(slopes) == expected
    return slopes


def double(n, divisor):
    return [(2*x if x % divisor == 0 else x) % n for x in range(n)]


for m, q in [(3, 5), (9, 5), (27, 5), (25, 7), (27, 7), (81, 5),
             (49, 11), (121, 13)]:
    n = m*q
    units = sum(gcd(a, m) == 1 for a in range(m))
    slopes = check(double(n, m), units*(q-2))
    assert slopes == {u for u in range(n) if gcd(1+u, m) == 1
                      and (u+1) % q and (u+2) % q}
    print(n, len(slopes))
    if n == 135:
        assert slopes == {15*j+r for j in range(9) for r in (0, 1, 6, 7, 10, 12)}

for name, f, count in [('identity', list(range(135)), 72),
                       ('double multiples of 5', double(135, 5), 36),
                       ('swap 0 and 1', [1, 0] + list(range(2, 135)), 1)]:
    assert len(check(f, count)) != 54
    print(name, count, 'fails equality at 54')
