"""Exact tests for signed interlacing, including invisible eigenspaces."""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import prod


def recover(beta, lam):
    multiplicity = Counter(beta)
    free = list(lam)
    for a, count in multiplicity.items():
        for _ in range(count - 1):
            free.remove(a)
    weights = {}
    for a in multiplicity:
        numerator = prod(a - u for u in free)
        denominator = prod(a - b for b in multiplicity if a != b)
        weights[a] = Fraction(-numerator, denominator)
    return sum(lam) - sum(beta), weights


def check(beta, lam, t, weights):
    # Expand the determinant by permutations. Only the identity and
    # transpositions involving the border survive for a diagonal core.
    # Put each squared length on just one copy of its eigenvalue.
    if any(w < 0 for w in weights.values()):
        return False
    for u in range(len(lam) + 1):
        diagonal = [u - b for b in beta]
        value = (u - t) * prod(diagonal)
        for a, w in weights.items():
            j = beta.index(a)
            value -= w * prod(diagonal[:j] + diagonal[j+1:])
        if value != prod(u - z for z in lam):
            return False
    return True


count = ties = shared = 0
for n in range(1, 7):
    for seq in combinations_with_replacement(range(-2, 3), 2*n - 1):
        beta, lam = seq[1::2], seq[::2]  # ascending
        t, weights = recover(beta, lam)
        if not check(beta, lam, t, weights):
            raise ArithmeticError((beta, lam))
        count += 1
        ties += len(set(beta)) < len(beta)
        shared += any(w == 0 for w in weights.values())
    print("n up to", n, "pairs", count)
print("repeated core", ties, "at least one zero weight", shared)

core, target = (-2, -2, 1), (-3, -2, 0, 3)
t, weights = recover(core, target)
for label, trial_t, trial_w in [
    ("wrong trace", t + 1, weights),
    ("wrong residue magnitude", t, {-2: 2*weights[-2], 1: weights[1]}),
    ("wrong residue sign", t, {1: -weights[1], -2: weights[-2]}),
]:
    if check(core, target, trial_t, trial_w):
        raise ArithmeticError(label)
    print("rejected", label)
