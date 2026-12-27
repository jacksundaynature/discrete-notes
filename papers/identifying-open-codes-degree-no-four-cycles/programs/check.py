"""Finite checks of the omission guarantees, root closure and examples."""

from itertools import combinations_with_replacement, product


# None denotes an unavailable guarantee. Entries use the order of Section 3.
COL = {'N': (0, -1, -1), 'P': (0, -1, 0),
       'F': (None, 0, 0), 'S': (None, None, 0)}
ROW = {'L': (None, None, 0), 'G': (0, 0, 1),
       'J': (None, 0, None), 'Q': (0, 0, None)}


def combine(options):
    if None in options:
        return None
    return sum(options)


def maximum(scores):
    return max((s for s in scores if s is not None), default=None)


def column_modes(rows):
    # The column itself scores one when omitted. Try each possible claimant.
    omit = combine([1] + [ROW[y][0] for y in rows])
    ordinary = [ROW[y][1] for y in rows]
    free = combine(ordinary)
    scores = [free]
    for i, y in enumerate(rows):
        choices = ordinary.copy()
        choices[i] = ROW[y][2]
        scores.append(combine(choices))
    return omit, free, maximum(scores)


def row_modes(cols):
    # Enumerate kept subsets once per multiset of first letters.
    out, inside, alone = [], [], []
    for keep in product((0, 1), repeat=len(cols)):
        count = sum(keep)
        score = combine([COL[x][2 * bit] for x, bit in zip(cols, keep)])
        if count == 0:
            alone.append(score)
        else:
            inside.append(score)
            if count == 1:
                score = combine([COL[x][bit] for x, bit in zip(cols, keep)])
            out.append(score)
    return maximum(out), maximum(inside), maximum(alone)


def check_modes(actual, promises, base):
    for score, delta in zip(actual, promises):
        if delta is not None:
            assert score is not None and score >= base + delta


def transition(children):
    cols, rows = zip(*children)
    if 'L' in rows:
        x, gain = 'S', 0
    elif 'G' in rows:
        x, gain = ('S' if 'J' in rows else 'P'), 1
    elif 'J' in rows:
        x, gain = 'F', 0
    else:
        x, gain = 'N', 1

    if all(c == 'N' for c in cols):
        y = 'G'
    elif cols.count('N') == len(cols) - 1 and 'F' not in cols:
        y = 'J'
    else:
        y = 'Q'
    return x + y, gain, -int(y == 'G')


def certificate(d):
    q = 2 * d - 1
    weight = {'NL': q-1, 'NG': q-2, 'NJ': q-1, 'NQ': q-1,
              'SG': -2, 'SJ': q-4, 'SQ': 1, 'FG': -2, 'FJ': q-5,
              'FQ': q-6, 'PG': q-3, 'PJ': q-3, 'PQ': 0}
    transitions = roots = g_roots = 0
    modes_a, modes_b = {}, {}
    for k in range(1, d):
        for children in combinations_with_replacement(weight, k):
            if children.count('NL') > 1:
                continue
            transitions += 1
            state, gain, cost = transition(children)
            x, y = state
            cols, rows = zip(*children)
            cols, rows = tuple(sorted(cols)), tuple(sorted(rows))
            if cols not in modes_b:
                modes_b[cols] = row_modes(cols)
            if rows not in modes_a:
                modes_a[rows] = column_modes(rows)
            a, b = modes_a[rows], modes_b[cols]
            check_modes(a, COL[x], gain)
            check_modes(b, ROW[y], cost)
            value = sum(weight[t] for t in children) + q * (gain + cost) - 1
            assert value >= weight[state]
            if state == 'SG' and children != ('NL',):
                assert value >= q - 4
            if value == weight[state] and state in ('PQ', 'SG', 'FG', 'NJ'):
                if state == 'PQ':
                    assert k == d - 1 and set(children) <= {'SG', 'FG'}
                else:
                    assert children == {'SG': ('NL',), 'FG': ('NJ',),
                                        'NJ': ('PQ',)}[state]

            if 'L' in rows:
                continue
            roots += 1
            g_roots += y == 'G'
            # Score relative to the sum of child scores, including the root.
            assert a[1] == 0
            root_gain = a[1] + maximum([None if b[0] is None else b[0]+1,
                                        b[1], b[2]])
            assert root_gain == int(y == 'Q')
            # A sole SG coming from just NL gives P4, outside the theorem.
            total = sum(weight[t] for t in children)
            if children == ('SG',):
                total = q - 4
            margin = total - 2 + q * root_gain
            assert margin >= -2
            assert (margin == -2) == (children == ('PQ',))
    print(d, transitions, roots, g_roots)


def construction(d, n):
    q = 2*d - 1
    h = (n-3)//q + 1
    remove, short = divmod(q*h + 2 - n, 2)
    graph = [set() for _ in range(h)]

    def attach(u):
        v = len(graph)
        graph.append({u})
        graph[u].add(v)
        return v

    for i in range(h-1):
        y = attach(attach(i))
        graph[y].add(i+1)
        graph[i+1].add(y)
    arms = [d-len(graph[i]) for i in range(h)]
    if h == 1:
        arms[0] -= remove
    else:
        first = min(remove, d-2-short)
        arms[0] -= first
        arms[-1] -= remove-first
    omitted = set(range(h))
    for i, count in enumerate(arms):
        for j in range(count):
            support = attach(i)
            if short and i == j == 0:
                omitted.remove(i)
                omitted.add(support)
            else:
                attach(support)
    assert len(graph) == n and len(omitted) == h
    assert max(map(len, graph)) <= d
    traces = {frozenset(row - omitted) for row in graph}
    assert len(traces) == n and frozenset() not in traces


def path_control(n):
    graph = [{j for j in (i-1, i+1) if 0 <= j < n} for i in range(n)]
    best = -1
    for mask in range(1 << n):
        kept = {i for i in range(n) if mask & (1 << i)}
        traces = {frozenset(row & kept) for row in graph}
        if len(traces) == n and frozenset() not in traces:
            best = max(best, n-len(kept))
    state, score = 'NL', 1
    for _ in range(n-3):
        state, gain, cost = transition([state])
        score += gain + cost
    root_row = transition([state])[0][1]
    print('P%d' % n, state, score, root_row, best)
    return state, score, root_row, best


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable Python assertions')
    print('D transitions root_lists G_lists')
    for degree in range(4, 10):
        certificate(degree)
        for order in range(5, 251):
            construction(degree, order)
    print('Construction checks:', 6 * 246)
    print('path child score root_row max_omissions')
    assert path_control(4) == ('SG', 0, 'J', 0)
    assert path_control(8) == ('NQ', 2, 'G', 2)
