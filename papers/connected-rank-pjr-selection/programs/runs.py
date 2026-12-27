"""Exact checks from all voter subsets. A bit denotes one candidate."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter


pop = [bin(i).count('1') for i in range(64)]


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def inspect(profile, k, symmetry=None):
    m, n = len(profile[0]), len(profile)
    full = (1 << m) - 1
    coalitions = []
    for size in range(1, n + 1):
        for group in combinations(range(n), size):
            if k * size >= n:
                coalitions.append((group, k * size // n))

    top = [0] * n
    demands = []
    for rank in range(m):
        for i, row in enumerate(profile):
            top[i] |= 1 << row[rank]
        for group, quota in coalitions:
            common, union = full, 0
            for i in group:
                common &= top[i]
                union |= top[i]
            if common:
                demands.append((rank, group, common, union, quota))

    def failures(winners):
        for rank, group, common, union, quota in demands:
            missing = common & ~winners
            if missing and pop[union & winners] < quota:
                yield rank, group, missing, union

    fair = {sum(w) for w in combinations(list(bits(full)), k)
            if next(failures(sum(w)), None) is None}

    # Keep voter budgets in units of 1/n. The first purchase is at
    # the earliest demand. Treat tied first choices on equal terms.
    def options(x):
        rank = next(failures(x))[0]
        return rank, {c: {i for i, row in enumerate(profile)
                          if c.bit_length()-1 in row[:rank+1]}
                      for c in bits(full ^ x)}

    _, support = options(0)
    heads = [a for a in support if k * len(support[a]) >= n]
    branches = {}
    for a in heads:
        if k == 2:
            branches[a] = {w for w in fair if w & a}
            continue
        # Proportional payment, scaled by the support size.
        h = len(support[a])
        left = [k*h - n*(i in support[a]) for i in range(n)]
        _, second = options(a)
        choices = [c for c in second if sum(left[i] for i in second[c]) >= n*h]
        assert choices
        if k == 3:
            branches[a] = {w for w in fair if w & a and any(w & c for c in choices)}
            for b in bits(full ^ a):
                if sum(left[i] for i in support[b]) > 0:
                    containing = {w for w in fair if w & a and w & b}
                    assert containing and containing & branches[a]
        else:
            # The four-seat census checks the full graph only.
            branches[a] = {w for w in fair if w & a}
        assert branches[a]
    outcomes = set.union(*branches.values())
    assert outcomes
    unseen = fair.copy()
    components = []
    while unseen:
        todo = [unseen.pop()]
        for w in todo:
            for v in list(unseen):
                if pop[w ^ v] == 2:
                    unseen.remove(v)
                    todo.append(v)
        components.append(set(todo))
    if symmetry:
        def move(w):
            return sum(1 << symmetry[c] for c in range(m) if w >> c & 1)
        assert {move(w) for w in outcomes} == outcomes
        assert any({move(w) for w in part} == part for part in components)
    if k <= 3:
        if symmetry:
            assert any({move(w) for w in part} == part and part & outcomes
                       for part in components)
        for a in heads:
            assert sum(bool(branches[a] & part) for part in components) == 1
            for b in heads:
                if a != b and k * len(support[a] | support[b]) > n:
                    assert any(branches[a] <= part and branches[b] <= part for part in components)
        if symmetry:
            assert any(any(branches[a] <= part and branches[1 << symmetry[a.bit_length()-1]] <= part
                           for part in components) for a in heads)
    return len(components), len(outcomes), len(fair)


def census(m, n, k, g):
    orders = list(permutations(range(m)))
    if g:
        def move(v):
            return tuple(g[c] for c in v)
        reps = [v for v in orders if v < move(v)]
        profiles = (p + tuple(map(move, p))
                    for p in combinations_with_replacement(reps, n // 2))
    else:
        profiles = combinations_with_replacement(orders, n)
    counts = Counter(inspect(p, k, g) for p in profiles)
    print(m, n, k, 'paired' if g else 'all', sum(counts.values()),
          sum(f for (parts, _, _), f in counts.items() if parts > 1),
          max(t[1] for t in counts), max(t[2] for t in counts), flush=True)


if __name__ == '__main__':
    print('m n k domain profiles disconnected max_union max_fair')
    census(4, 4, 2, None)
    census(5, 3, 3, None)
    census(6, 2, 3, None)
    for m, n, k in [(4, 4, 2), (5, 6, 3), (6, 4, 3), (6, 4, 4)]:
        census(m, n, k, tuple(i ^ 1 if i ^ 1 < m else i for i in range(m)))
