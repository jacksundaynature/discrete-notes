"""Enumerate two levels of the binary game and all four frontier bits."""
from itertools import product
from math import prod

states = list(product((1, 2), repeat=2))
scale = 100000
low = (32298, 89701, 889, 33477)
high = (36298, 89720, 899, 33487)


def loses(vertex, i, j, edges, bits):
    if vertex >= 3:
        return bits[vertex-3]
    for child in (2*vertex+1, 2*vertex+2):
        capital = i + edges[child-1]
        if capital == 3:
            return False
        if capital and loses(child, j, capital, edges, bits):
            return False
    return True


def probabilities(edges, i, j, values):
    # Each grandchild has a unique path. Unreachable leaves may use any law.
    weights = []
    for v in range(4):
        a, b = i + edges[v//2], j + edges[2+v]
        weights.append(values.get((a, b), 0))
    return weights


def verify(masses):
    data = [dict(zip(states, row)) for row in (low, high)]
    totals = [[0]*4 for _ in data]
    for edges in product((-1, 0, 1), repeat=6):
        weight = prod(masses[s] for s in edges)
        if not weight:
            continue
        for k, (i, j) in enumerate(states):
            choices = [probabilities(edges, i, j, row) for row in data]
            for bits in product((False, True), repeat=4):
                if loses(0, i, j, edges, bits):
                    for t, probs in enumerate(choices):
                        totals[t][k] += weight * prod(
                            p if flag else scale-p for p, flag in zip(probs, bits))
    unit = sum(masses.values())**6 * scale**3
    return [x*unit-y for x,y in zip(low,totals[0])], [
        y-x*unit for x,y in zip(high,totals[1])]


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    assert loses(0, 1, 2, [-1]*6, [False]*4)
    assert not loses(0, 2, 1, [1]*6, [True]*4)
    for weights, expected in [({-1:2, 0:171, 1:27}, True),
                              ({-1:0, 0:173, 1:27}, False)]:
        margins = verify(weights)
        print("Masses (-,0,+):", weights[-1], weights[0], weights[1])
        for row in margins:
            print("Integer margins:", *row)
        assert all(x > 0 for row in margins for x in row) == expected
    print("Binary certificate accepted and boundary control rejected")
