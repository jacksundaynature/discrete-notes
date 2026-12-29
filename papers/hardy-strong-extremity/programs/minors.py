"""Exact leading determinants of a diagonally scaled Pick matrix."""
from fractions import Fraction as F
from math import lcm, prod


def strictly_feasible(nodes, values, radius):
    # Congruence by diag(D/q_i), with s_i=p_i/q_i and D clearing values.
    scale = lcm(radius.denominator, *(v.denominator for v in values))
    bound = int(radius * scale)
    data = [int(v * scale) for v in values]
    rows = []
    for s, v in zip(nodes, data):
        row = [F(bound**2 - v*w, s.denominator*t.denominator - s.numerator*t.numerator)
               for t, w in zip(nodes, data)]
        # Positive row scaling preserves the sign of every leading minor.
        multiple = lcm(*(x.denominator for x in row))
        rows.append([int(x * multiple) for x in row])

    previous = 1
    for k, row in enumerate(rows):
        minor = row[k]
        if minor == 0:
            raise ValueError("singular leading block")
        if minor < 0:
            return False
        for i in range(k + 1, len(rows)):
            for j in range(k + 1, len(rows)):
                value = rows[i][j] * minor - rows[i][k] * row[j]
                rows[i][j], remainder = divmod(value, previous)
                assert remainder == 0
        previous = minor
    return True


def run(m):
    nodes = [F(2**j - 1, 2**j) for j in range(m + 1)]
    center = [prod(nodes[1:])] + [F(0)] * m
    radius = 1 + F(1, 2**(m+1))
    r = nodes[-1]
    step = [F(1, 8) * ((1-r)*(1+s)/(1-r*s))**2 for s in nodes]
    assert step[-1] == F(1, 8)

    def pair(direction, cap):
        return ''.join('Y' if strictly_feasible(nodes, [b + sign*d for b, d in
                       zip(center, direction)], cap) else 'N' for sign in (-1, 1))

    tests = (pair(step, radius), pair(step, F(1)), pair([1]*len(nodes), radius))
    assert tests[0] == 'YY' and tests[1] != 'YY' and tests[2] == 'NN'
    print(m, radius - 1, step[-1], *tests)


print("m excess last_step allowed unit constant")
for size in range(2, 19):
    run(size)
