"""Exact small-network checks. Wires in the implementation start at zero."""
from collections import Counter
from itertools import combinations, permutations, product
from math import gcd


def require(value, message):
    if not value:
        raise ValueError(message)


def primitive(row):
    divisor = gcd(*row)
    if divisor > 1:
        return tuple(x // divisor for x in row)
    return tuple(row)


def rank(rows):
    pivots = {}
    for row in rows:
        while any(row):
            i = next(k for k, x in enumerate(row) if x)
            if i not in pivots:
                pivots[i] = primitive(row)
                break
            base = pivots[i]
            row = primitive([base[i]*x - row[i]*y for x, y in zip(row, base)])
    return len(pivots)


def feasible(rows):
    # Strict affine inequalities, constant first. Opposite bounds give a
    # strict inequality after eliminating their common variable.
    rows = set(rows)
    while rows:
        if any(row[0] <= 0 and not any(row[1:]) for row in rows):
            return False
        rows = {row for row in rows if any(row[1:])}
        if not rows:
            return True
        def cost(column):
            return (sum(x > 0 for x in column) * sum(x < 0 for x in column))
        k = min(range(1, len(next(iter(rows)))), key=lambda i: cost([r[i] for r in rows]))
        pos, neg, keep = [], [], set()
        for row in rows:
            part = row[:k] + row[k+1:]
            if row[k] > 0:
                pos.append((row[k], part))
            elif row[k] < 0:
                neg.append((-row[k], part))
            else:
                keep.add(part)
        for a, u in pos:
            for b, v in neg:
                keep.add(primitive([b*x + a*y for x, y in zip(u, v)]))
        rows = keep
    return True


def facets(rows):
    require(feasible(rows), 'no strict point')
    return [feasible(rows[:k] + [tuple(-x for x in row)] + rows[k+1:])
            for k, row in enumerate(rows)]


def difference(x, y):
    return tuple(a-b for a, b in zip(x, y))


def goemans(n, word):
    # Rebuild each wire as an affine form, starting at the fixed output.
    q = len(word)
    y = [(i+1,) + (0,)*q for i in range(n)]
    rows = []
    for k in reversed(range(q)):
        i, j = word[k]
        high = y[j]
        t = tuple(int(h == k+1) for h in range(q+1))
        y[j] = difference(high, t)
        y[i] = tuple(a+b for a, b in zip(y[i], t))
        rows.extend([difference(high, y[i]), difference(high, y[j])])
    return y, rows[::-1]


def protocol(n, word):
    # Each row is (constant, x coefficients, interleaved minus/plus coefficients).
    rows = []
    for bits in product((0, 1), repeat=n):
        weight = sum(bits)
        if weight in (0, n):
            continue
        state = list(bits)
        row = [-weight*(weight+1)//2, *bits]
        for i, j in word:
            row.extend((-int(state[i] > state[j]), -int(state[i] < state[j])))
            state[i], state[j] = max(state[i], state[j]), min(state[i], state[j])
        rows.append(row)
    rows.append([-n*(n+1)//2] + [1]*n + [0]*(2*len(word)))
    return rows


def section(equations, forms):
    for row in equations:
        coeff = [row[0]] + [0]*(len(forms[0])-1)
        for a, form in zip(row[1:], forms):
            if a:
                coeff = [c + a*b for c, b in zip(coeff, form)]
        require(not any(coeff), 'failed affine section')


def trace(n, word):
    inputs = list(permutations(range(n)))
    states = inputs[:]
    dead = []
    for k, (i, j) in enumerate(word):
        if all(p[i] < p[j] for p in states):
            dead.append(k)
        for h, p in enumerate(states):
            if p[i] > p[j]:
                a = list(p)
                a[i], a[j] = a[j], a[i]
                states[h] = tuple(a)
    return states == [inputs[0]]*len(inputs), dead


def check(n, word, dead):
    q = len(word)
    wires, rows = goemans(n, word)
    eq = protocol(n, word)
    section(eq, wires + rows)
    dimension = n+2*q-rank([row[1:] for row in eq])
    require(dimension == q+len(dead), 'dimension')
    zero = [k for k in range(2*q) if all(row[1+n+k] == 0 for row in eq)]
    require(zero == [2*k+1 for k in dead], 'zero columns')
    flags = facets(rows)
    reduced = [row for h, row in enumerate(rows) if h not in zero]
    require(all(facets(reduced)), 'a retained inequality is implied')
    require(all(flag or h in zero for h, flag in enumerate(flags)), 'lost active facet')
    return dimension, sum(flags), len(reduced)+len(zero)


def exhaustive(n, limit):
    pairs = list(combinations(range(n), 2))
    totals = Counter()
    for q in range(1, limit+1):
        for word in product(pairs, repeat=q):
            sorts, dead = trace(n, word)
            if not sorts:
                continue
            dim, size, full = check(n, word, dead)
            totals[q, dim > q, size < full] += 1
            if n <= 3:
                require(not dead or size < 2*q, 'small wire exception')
    print('n =', n, 'max q =', limit, 'sorters =', sum(totals.values()))
    for (q, d, f), count in sorted(totals.items()):
        print(' q =', q, 'strict dimension =', d, 'strict size =', f, 'count =', count)


def reject(label, test):
    try:
        test()
    except ValueError as error:
        print('rejected', label, '-', error)
        return
    raise RuntimeError('accepted ' + label)


def controls():
    a, b, c = (0, 1), (0, 2), (1, 2)
    word = (a, c, a)
    eq = protocol(3, word)
    x, s = goemans(3, word)
    section(eq, x+s)
    eq[0][4] = 1 + eq[0][4]
    reject('perturbed protocol coefficient', lambda: section(eq, x+s))
    x, s = goemans(3, (a, c))
    reject('unsorted output', lambda: section(protocol(3, (a, c)), x+s))
    reject('empty strict interval', lambda: require(feasible([(0,1),(0,-1)]), 'infeasible'))
    reject('duplicate upper bound defines a facet on two wires',
           lambda: require(facets(goemans(2, (a,a))[1])[-1], 'implied'))
    test = ((1,3),(0,2),(2,3),c,a,c)
    require(trace(4, test) == (True, []) and trace(4, test[:3]+test[4:])[0], 'deletion example')
    reject('deletable implies inactive', lambda: require(3 in trace(4, test)[1], 'active'))
    require(trace(3, (b,a,c))[0], 'three-wire positive control')
    require(check(3, (a,b,c,a,a), [3,4]) == (7,9,10), 'inactive facet example')
    reject('all inactive upper bounds disappear on three wires',
           lambda: require(not facets(goemans(3, (a,b,c,a,a))[1])[7], 'fourth upper facet survives'))


if __name__ == '__main__':
    controls()
    for width in range(2, 5):
        exhaustive(width, 6)
