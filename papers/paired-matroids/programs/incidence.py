"""Exact support by solving the unsigned equations, without polynomial lifts."""
from itertools import combinations
from fractions import Fraction
from math import gcd
from collections import defaultdict


def kernel(columns):
    rows = defaultdict(dict)
    for j, basis in enumerate(columns):
        for e in basis:
            rows[basis - {e}][j] = 1

    # Integer echelon form. Divide each new row by the content.
    pivots = {}
    for row in sorted(rows.values(), key=len):
        while row:
            i = min(row)
            if i not in pivots:
                pivots[i] = row
                break
            prev = pivots[i]
            a, b = prev[i], row[i]
            row = {k: a * row.get(k, 0) - b * prev.get(k, 0)
                   for k in row.keys() | prev.keys()}
            divisor = gcd(*row.values()) or 1
            row = {k: v // divisor for k, v in row.items() if v}

    # Each coordinate as a rational linear form in the free variables.
    forms = {}
    for i in reversed(range(len(columns))):
        if i not in pivots:
            forms[i] = {i: Fraction(1)}
            continue
        row = pivots[i]
        form = defaultdict(Fraction)
        for j, value in row.items():
            if j != i:
                for k, coeff in forms[j].items():
                    form[k] -= Fraction(value, row[i]) * coeff
        forms[i] = {k: v for k, v in form.items() if v}
    return len(columns) - len(pivots), {s for i, s in enumerate(columns) if not forms[i]}


def check(r, d, rule, expected):
    ground = frozenset(range(2*r))
    subsets = list(map(frozenset, combinations(ground, r)))
    plus = frozenset(range(0, 2*r, 2))

    def doubles(s):
        return r - len({e // 2 for e in s})

    def basis(s):
        h = doubles(s)
        if h:
            return h <= d
        weight = len(s - plus)
        if rule == 'parity':
            return weight % 2 == 1
        if rule == 'layers':
            return weight not in (2, r-2)
        if rule == 'asym':
            return s != plus
        return True

    bases = {s for s in subsets if basis(s)}
    support = {s for s in bases if ground-s in bases}
    if rule == 'two':
        support = {plus, ground-plus}
    if rule == 'missing':
        support.remove(plus)
    nullity, forced = kernel(sorted(support, key=lambda s: tuple(sorted(s))))
    result = len(support), nullity, len(forced)
    print(r, d, rule, *result)
    assert result == expected
    if rule == 'missing':
        assert forced == {ground-plus}
    elif forced:
        assert forced == {s for s in support if doubles(s) == 0}


print("r d rule columns nullity forced")
for case in [
    (3, 1, 'parity', (12, 1, 0)),
    (4, 1, 'parity', (56, 7, 0)),
    (5, 1, 'parity', (160, 10, 0)),
    (6, 1, 'parity', (512, 20, 32)),
    (6, 1, 'layers', (514, 21, 0)),
    (5, 1, 'asym', (190, 20, 0)),
    (5, 1, 'none', (192, 21, 0)),
    (4, 2, 'parity', (62, 10, 0)),
    (5, 2, 'parity', (220, 26, 0)),
    (5, 1, 'two', (2, 0, 2)),
    (5, 1, 'missing', (191, 20, 1)),
]:
    check(*case)
