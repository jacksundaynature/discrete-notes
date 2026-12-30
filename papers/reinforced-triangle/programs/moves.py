"""Exact one-generation tests from the six directed moves."""
from fractions import Fraction as F
from itertools import product


def step(edges, parents, mix, extra=0):
    # Redirect mass from 2 -> 1 to 2 -> 3 (one-based vertex names).
    arrivals = [0, 0, 0]
    weights = [(1 - mix) * p for p in edges]
    for source in range(3):
        for target in range(3):
            if target == source:
                continue
            edge = 3 - source - target
            share = parents[source] * edges[edge] / (1 - edges[source])
            if source == 1:
                share += extra if target == 2 else -extra
            assert share >= 0
            arrivals[target] += share
            weights[edge] += mix * share
    assert sum(arrivals) == sum(weights) == 1
    return weights, arrivals


def coordinates(edges, population):
    x, y, z = edges
    t = y / (y + z)
    a = population[0] - (1 - x) / 2
    b = population[1] - (1 - y) / 2 + (1 - t) * a
    return x, a, b, t


def verify(edges, pop, rho):
    x, y, z = edges
    s = y + z
    _, a, b, t = coordinates(edges, pop)
    H, B, C = [u / (1 - p) for u, p in zip(pop, edges)]
    w = B + C - 1
    u = t * C + (1 - t) * B
    g = 1 + rho * (H + u - 1)
    c = 1 - rho / 2
    weights, arrivals = step(edges, pop, rho)
    X, A, D, T = coordinates(weights, arrivals)
    assert X == x * (1 + rho * w)
    assert A == -a - c * x * w
    assert T == t + rho * t * (1 - t) * (C - B) * s / (1 - X)
    assert D == -rho*b/2 + c*x*(C-F(1,2)) + (T-t)*a + (1-T)*(A+a)
    assert s * g == 1 - X
    assert arrivals[0] == s * u
    assert x * w == -s * (H + u - 1)
    for i, j, small in [(1, C, z), (2, B, y)]:
        d = small * (H - j) / (x + small)
        assert arrivals[i] / (1 - weights[i]) == (j+d) / (1+rho*(w+d))
    assert T*B + (1-T)*C == B+C-u - rho*t*(1-t)*(C-B)**2/g
    change = pop[1] * x / (2 * (x + z))
    X2, A2, _, _ = coordinates(*step(edges, pop, rho, -change))
    assert X - X2 == rho * change and A - A2 == -c * change
    # Both false formulas must be detected whenever their correction is nonzero.
    return A - A2 != -change, T*B + (1-T)*C != B+C-u, B != C


cases = 0
caught = 0
for nums in product(range(1, 6), repeat=3):
    p = [F(i, sum(nums)) for i in nums]
    for counts in product(range(1, 4), repeat=3):
        pi = [F(i, sum(counts)) for i in counts]
        for mix in [F(1, 7), F(1, 2), F(9, 10)]:
            split, square, distinct = verify(p, pi, mix)
            assert split and square == distinct
            cases += 1
            caught += square
assert 0 < caught < cases
print("Directed flow and split identities:", cases, "passed")
print("Wrong arrival correction rejected:", cases)
print("Missing square rejected on all unequal-density cases:", caught)
