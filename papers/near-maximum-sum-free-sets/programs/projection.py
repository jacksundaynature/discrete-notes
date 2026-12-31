"""Finite checks of the projected equations and the rank partition."""
from itertools import combinations


def require(condition):
    if not condition:
        raise ValueError("unexpected result")


def heavy_counts(p, k, ell, support, light):
    # Track all attainable numbers of heavy positions for each signed sum.
    states = {(0, 0)}
    for sign in [1]*k + [-1]*ell:
        states = {((a + sign*x) % p, h + (x != light))
                  for a, h in states for x in support}
    return {h for a, h in states if a == 0}


for p, k, ell in [(13, 3, 1), (11, 3, 2), (19, 4, 2), (17, 5, 3)]:
    t = (p - 1)//(k + ell)
    total = survivors = 0
    for support in combinations(range(p), t + 1):
        for light in support:
            total += 1
            counts = heavy_counts(p, k, ell, support, light)
            require(counts)
            if max(counts) <= 1:
                require(ell == 1 and counts == {1})
                require(k*light % p in support and k*light % p != light)
                survivors += 1
    require(bool(survivors) == (ell == 1))
    print("p k ell labelled-supports survivors:", p, k, ell, total, survivors)

# A control against extending the cancellation conclusion to ell = 1.
require(heavy_counts(13, 3, 1, (8, 9, 10, 11), 8) == {1})

cases = 0
for s in range(3, 17):
    for t in range(10*s, 10*s + 25):
        p = s*t + 1  # Rank arithmetic does not require primality.
        R = s*(t - 1)
        blocks = []
        for i in range(1, t - 5):
            start = R - (s - 1)*i + 1
            blocks.append([i] + list(range(start, start + s - 1)))
        for j in range(5):
            blocks.append([t - 5 + j, t + j, t + 9 - j] +
                          [t + 10 + 5*h + j for h in range(s - 3)])
        require(sorted(x for block in blocks for x in block) == list(range(1, R + 1)))
        for block in blocks:
            # Test at the smallest support where the tail meets the support.
            w = max(2*t, block[1])
            require(sum(min(w, x) for x in block) >= p + s - 1)
        # Consecutive ranks in the final block fail the criterion for s=4.
        if s == 4:
            require(sum(range(t - 1, t - 1 + s)) < p + s - 1)
        cases += 1
print("Rank partitions:", cases, "  Failed naive partitions for s=4:", 25)
