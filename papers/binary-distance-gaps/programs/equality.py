"""Enumerate small integer character sums from their truth tables."""
from collections import Counter
from itertools import product


def sign(x, y):
    return 1 - 2 * (bin(x & y).count("1") % 2)


def image(support, messages):
    values = set()
    for x in messages:
        value = 0
        for y in support:
            if sign(x, y) < 0:
                value ^= y
        values.add(value)
    return values


def check(k, bound):
    messages = range(1 << k)
    frequencies = range(1, 1 << k)
    budget = k // 2
    counts = Counter()
    tested = 0
    # Even nonzero coefficients have no effect on the rank.
    for mask in range(1 << len(frequencies)):
        odd = [v for v in frequencies if mask >> (v - 1) & 1]
        if len(image(odd, messages)) != len(messages):
            continue
        choices = [range(-bound, bound + 1) for v in frequencies]
        for j, v in enumerate(frequencies):
            choices[j] = [c for c in choices[j] if c % 2 == (v in odd)]
        rows = [[sign(x, v) for v in frequencies if len(choices[v-1]) > 1]
                for x in messages]
        for coeff in product(*choices):
            tested += 1
            terms = [c for c, opts in zip(coeff, choices) if len(opts) > 1]
            # With bound one the forced entries are all zero.
            values = []
            for row in rows:
                y = budget + sum(a*b for a, b in zip(row, terms))
                if y < 0:
                    break
                values.append(y)
            else:
                assert k == 4 and values[0] in (0, 4, 8, 12)
                counts[len(odd), values[0]] += 1
    print('dimension', k, 'coefficient bound', bound, 'full rank trials', tested)
    print('nonnegative (odd support size, value at zero) counts', sorted(counts.items()))
    if k == 4:
        assert {s for s, y in counts} == {6, 10}
        assert {y for s, y in counts} == {0, 4, 8, 12}
    else:
        assert not counts


if __name__ == '__main__':
    check(3, 2)
    check(4, 1)
