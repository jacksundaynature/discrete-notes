"""Cover the positive entries of the two-subset slack matrix, orders 5 and 6."""
from itertools import combinations, product


def check(n, budget):
    labels = set(range(n))
    columns = list(map(set, combinations(range(n), 2)))

    def cells(edge, rows):
        return sum(1 << (n * columns.index(edge) + i) for i in rows)

    # Only the entries for rows 1-x_i remain to be tested.
    target = sum(cells(edge, labels - edge) for edge in columns)
    pure = []
    for size in range(1, n - 1):
        for rows in combinations(range(n), size):
            pure.append(sum(cells(edge, rows) for edge in columns
                            if edge.isdisjoint(rows)))
    capacity = max(bin(mask).count('1') for mask in pure)

    def cover(missing, left):
        if not missing:
            return True
        if bin(missing).count('1') > left * capacity:
            return False
        first = missing & -missing
        for mask in pure:
            if mask & first and cover(missing & ~mask, left - 1):
                return True
        return False

    # Two exclusive groups and a possible intersection. Exchanging
    # the groups does not change the mask of covered negative entries.
    splits = []
    stars = []
    for i in range(n):
        others = sorted(labels - {i})
        stars.append(sum(cells({i, j}, labels - {i, j}) for j in others))
        choices = set()
        for flags in product((0, 1, 2), repeat=n - 1):
            if 0 not in flags or 1 not in flags:
                continue
            mask = 0
            for side in (0, 1):
                group = {j for j, flag in zip(others, flags) if flag in (side, 2)}
                for j in group:
                    mask |= cells({i, j}, labels - group - {i})
            choices.add(mask)
        splits.append(sorted(choices))

    def search(i, stop, missing, left):
        # Unassigned stars may still contribute on any incident column.
        forced = missing
        for j in range(i, stop):
            forced &= ~stars[j]
        if not cover(forced, left):
            return False
        if i == stop:
            return True
        return any(search(i + 1, stop, missing & ~mask, left)
                   for mask in splits[i])

    cases = 0
    for pairs in range(n // 2 + 1):
        fixed = 0
        for i in range(0, 2 * pairs, 2):
            edge = {i, i + 1}
            fixed |= cells(edge, labels - edge)
            for j in labels - edge:
                fixed |= cells({i, j}, {i + 1}) | cells({i + 1, j}, {i})
        for count in range(n - 2 * pairs + 1):
            left = budget - n - pairs - count
            if left < 0:
                continue
            cases += 1
            if search(2 * pairs, 2 * pairs + count, target & ~fixed, left):
                raise AssertionError((n, pairs, count))
    print(f'n={n}: {cases} matching/split counts, no cover with {budget} rectangles')


check(5, 8)
check(6, 11)
