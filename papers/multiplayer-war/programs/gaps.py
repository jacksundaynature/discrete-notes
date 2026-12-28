"""Integer expansion in successive hand gaps. No symbolic algebra package."""
from collections import defaultdict


def times_linear(poly, form):
    # A form is (constant, slope_1, ..., slope_d).
    result = defaultdict(int)
    for powers, value in poly.items():
        result[powers] += form[0] * value
        for j, slope in enumerate(form[1:]):
            if slope:
                raised = list(powers)
                raised[j] += 1
                result[tuple(raised)] += slope * value
    return result


def times_k(poly, state):
    # K = 1 + e1(x-1) + e2(x-1).
    result = defaultdict(int, poly)
    for i, hand in enumerate(state):
        term = times_linear(poly, (hand[0]-1, *hand[1:]))
        for key, value in term.items():
            result[key] += value
        for other in state[:i]:
            pair = times_linear(term, (other[0]-1, *other[1:]))
            for key, value in pair.items():
                result[key] += value
    return result


def expand(d, ordered):
    zero = (0,) * d
    x = [(2, *(int(j <= i if ordered else j == i) for j in range(d)))
         for i in range(d)]
    if d == 3:
        x.insert(0, (1, *zero))
    states = [x]
    for i in range(1 if d == 3 else 4):
        states.append([(h[0] + 4*(i == j) - 1, *h[1:]) for j, h in enumerate(x)])

    def product(skip):
        p = {zero: 1}
        for i, state in enumerate(states):
            if i == skip:
                for hand in state:
                    p = times_linear(p, hand)
            else:
                p = times_k(p, state)
        return p

    h = product(None)
    n = defaultdict(int)
    for i in range(len(states)):
        for power, value in product(i).items():
            n[power] += (4 if i == 0 else -1) * value
    for label, a, b in [('L', 11, -20), ('U', -3, 16)]:
        p = {k: a*n[k] + b*h.get(k, 0) for k in set(h) | set(n)}
        negative = {k: v for k, v in p.items() if v < 0}
        print(d, ordered, label, sum(v > 0 for v in p.values()), len(negative),
              max(sum(k) for k, v in p.items() if v), p[zero], sum(p.values()))
        if ordered:
            if negative or (label == 'U' and p[zero] <= 0):
                raise ValueError("gap certificate failed")
        else:
            for key in sorted(p):
                if key == tuple(sorted(key)) and (p[key] < 0 or
                        (key[0] == 0 and sum(key) == (4 if d == 3 else 10))):
                    print(key, p[key])


print("variables ordered polynomial positive negative degree constant sum")
for dim in (3, 4):
    for gaps in (False, True):
        expand(dim, gaps)
