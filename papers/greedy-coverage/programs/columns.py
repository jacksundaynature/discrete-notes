"""Check the optimum increment comparison by direct, weighted enumeration."""
from fractions import Fraction as F
from itertools import product

# Blocks of sizes 1 and 2, budget one per block, d = 6 log 2.
# Feasible masks include sets not using the full budget.
choices = [mask for mask in range(8) if mask & 6 != 6]


def score(columns, choice):
    return sum(bool(column & choice) for column in columns)


def optimum(columns):
    return max(score(columns, choice) for choice in choices)


def distribution(block, miss):
    weights = {}
    for mask in range(8):
        if mask & block == mask:
            size = bin(mask).count("1")
            weights[mask] = (1-miss)**size * miss**(bin(block).count("1")-size)
    assert sum(weights.values()) == 1
    return weights


laws = [distribution(7, F(1, 4)), distribution(1, F(1, 64)), distribution(6, F(1, 8))]
strict = failures = 0
for base in product(range(8), repeat=2):
    best = optimum(base)
    union = 0
    for choice in choices:
        if score(base, choice) == best:
            union |= choice
    means = []
    for law in laws:
        increase = F(0)
        for column, weight in law.items():
            change = optimum((*base, column)) - best
            assert change == int(bool(column & union))
            increase += weight * change
        means.append(increase)
    global_gain, small, large = means
    mixed = (small + 2*large)/3
    assert global_gain >= mixed
    strict += global_gain > mixed
    failures += global_gain < small
assert failures > 0 and strict > 0
print("64 two-column backgrounds, strict mixture comparisons", strict)
print("predetermined singleton block rejected on", failures, "backgrounds")
