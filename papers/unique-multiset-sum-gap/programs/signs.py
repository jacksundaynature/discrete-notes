"""Enumerate unordered families of signed rows on labelled positions."""
from itertools import combinations, product


def cores(b, count, forbid_swap=True):
    universe = frozenset(range(b))
    pairs = list(map(frozenset, combinations(universe, 2)))
    rows = [(p, q) for p in pairs for q in pairs if not p & q]
    best = -1
    cases = 0
    for family in combinations(rows, count):
        if any(not (p & v and q & u) or
               (forbid_swap and p | q == u | v and len(p & u) == 1)
               for (p, q), (u, v) in combinations(family, 2)):
            continue
        if frozenset.union(*(p | q for p, q in family)) != universe:
            continue
        cases += 1
        allowed = [mask for mask in product((0, 1), repeat=b)
                   if all(sum(mask[i] for i in p) < 2 and
                          sum(mask[i] for i in q) > 0 for p, q in family)]
        if b == 6 and count == 2:
            for t in allowed:
                if sum(t) == 3:
                    assert any(sum(s) == 2 and all(i <= j for i, j in zip(s, t))
                               for s in allowed)
        best = max(best, len(allowed))
    return cases, best


for b, expected in [(4, (4, -1)), (5, (10, 5)), (6, (16, 7))]:
    for count in (2, 3):
        number, maximum = cores(b, count)
        print("positions", b, "rows", count, "families", number, "maximum", maximum)
        assert maximum == expected[count-2]
bad, _ = cores(4, 3, False)
assert bad > 0
print("Control: allowing swaps admits", bad, "forbidden triples")

# Check the payment intervals directly.
pay = {0}
for length in range(1, 6):
    pay = {v + coin for v in pay for coin in (0, 1, 3, 7)}
    if length == 4:
        assert set(range(11)) <= pay
assert set(range(12, 23)) <= pay
print("Both payment intervals covered")

# The analytic difference at the largest rate, scaled by 2048.
for n in (17, 18, 19):
    v = (n-1)*23**2 - 2048 - 64*(n-1)*9 + 2*n*81
    assert v == 115*n - 2001
    print("analytic numerator", n, v)
