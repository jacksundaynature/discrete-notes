"""Count circuits by Hall deficiency and minimize their signed weight."""
from collections import defaultdict
from itertools import product

slots = (1, 2, 4, 6, 5, 3)
blocks = [24] + [8, 16, 32] * 3


def subsets(mask):
    part = mask
    while part:
        yield part
        part = (part - 1) & mask
    yield 0


def size(mask):
    return bin(mask).count("1")


def weight(mask, chosen):
    return size(mask) - 2 * size(mask & chosen)


def neighbors(mask):
    result = 0
    for i, support in enumerate(slots):
        if mask & (1 << i):
            result |= support
    return result


def slack(mask, roots):
    return size(neighbors(mask) | roots) - size(mask)


independent = [m for m in range(64) if all(slack(y, 0) >= 0 for y in subsets(m))]
local = [m for m in range(64) if m not in independent and
         all(y in independent for y in subsets(m) if y != m)]


def count(roots, choices):
    # For each subfamily of global elements, record the minimum Hall
    # slack before charging for the globals. Only values up to 3 matter.
    tests = list(subsets(roots))
    options = []
    for m in independent:
        if any(slack(y, roots) <= slack(m, roots) for y in subsets(m) if y != m):
            continue
        profile = tuple(min(slack(y, t) for y in subsets(m)) for t in tests)
        options.append((m, profile))
    states = {(0,) * len(tests): (1, 0)}
    for chosen in choices:
        following = {}
        for state, (ways, low) in states.items():
            for m, profile in options:
                key = tuple(min(3, x + y) for x, y in zip(state, profile))
                if key[0] >= size(roots):
                    continue
                n, best = following.get(key, (0, 1000))
                following[key] = n + ways, min(best, low + weight(m, chosen))
        states = following
    total = 0
    minimum = 1000
    for state, (ways, low) in states.items():
        if state[0] == size(roots) - 1 and all(
                x >= size(t) for x, t in zip(state[1:], tests[1:])):
            total += ways
            minimum = min(minimum, low - size(roots))
    return total, minimum


def verify(choices, verbose=False):
    low = min(weight(c, j) for j in choices for c in local)
    if verbose:
        print("local circuits and minimum weight", len(choices) * len(local), low)
    for g in range(1, 8):
        total, value = count(g, choices)
        if verbose:
            print("global mask, circuits, minimum weight", g, total, value)
        if total:
            low = min(low, value)
    return low


assert len(local) == 9
assert verify(blocks, True) == 0
bad = blocks.copy()
bad[1] |= 16
bad_weight = verify(bad)
assert bad_weight < 0
print("extra pair rejected, minimum weight", bad_weight)

# Direct Hall enumeration on a single block including its three globals.
for g in range(1, 8):
    actual = []
    for m in range(64):
        deficient = [(y, t) for y, t in product(subsets(m), subsets(g))
                     if slack(y, t) < size(t)]
        if deficient == [(m, g)]:
            actual.append(m)
    ways, low = count(g, [24])
    assert ways == len(actual)
    if ways:
        assert low == min(weight(m, 24) - size(g) for m in actual)
print("one-block comparison passed for all seven nonempty masks")
