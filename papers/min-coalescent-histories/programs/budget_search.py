"""Independent exact recomputation; n denotes the number of internal nodes."""
from collections import Counter

STATS = Counter()


def lower_table(max_n, diagonal):
    """L[n][m] <= B_T(m), with n+m <= diagonal, for every n-node T."""
    lower = [[1] * (diagonal + 1)]
    for n in range(1, max_n + 1):
        row = [None] * (diagonal - n + 1)
        for a in range((n - 1) // 2 + 1):
            b = n - 1 - a
            total = 0
            for m in range(1, len(row)):
                total += lower[a][m + 1] * lower[b][m + 1]
                if row[m] is None or total < row[m]:
                    row[m] = total
        lower.append(row)
    return lower


def enumerate_budget(n, weights, budget, lower):
    """Yield all shapes with sum(weights[i]*B_T(i+2)) <= budget.

    Equal-sized child interchanges can occur twice; no shape is omitted.
    All pruning compares proved integer lower bounds with the budget.
    """
    assert weights and all(w >= 0 for w in weights)
    yield from (tree for tree, values in _enumerate(n, tuple(weights), budget, lower))


def _enumerate(n, weights, budget, lower):
    STATS["calls"] += 1
    if sum(w * lower[n][i + 2] for i, w in enumerate(weights)) > budget:
        STATS["node_prunes"] += 1
        return
    if n == 0:
        STATS["leaf_yields"] += 1
        yield None, (1,) * len(weights)
        return
    suffix = [0] * len(weights)
    running = 0
    for i in range(len(weights) - 1, -1, -1):
        running += weights[i]
        suffix[i] = running
    coefficients = (running, *suffix)
    for a in range((n - 1) // 2 + 1):
        b = n - 1 - a
        STATS["splits"] += 1
        left_weights = tuple(c * lower[b][i + 2] for i, c in enumerate(coefficients))
        if sum(w * lower[a][i + 2] for i, w in enumerate(left_weights)) > budget:
            STATS["split_prunes"] += 1
            continue
        for left, lv in _enumerate(a, left_weights, budget, lower):
            right_weights = tuple(c * v for c, v in zip(coefficients, lv))
            for right, rv in _enumerate(b, right_weights, budget, lower):
                running = 0
                values = []
                for x, y in zip(lv, rv):
                    running += x * y
                    values.append(running)
                STATS["internal_yields"] += 1
                yield (left, right), tuple(values[1:])
