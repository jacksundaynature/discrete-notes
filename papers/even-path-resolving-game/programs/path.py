"""Check all small locating sets, including the intermediate implications."""
from itertools import combinations


def check(n, swap=False):
    vertices = set(range(1, n + 1))
    neighbors = {v: vertices & {v - 1, v + 1} for v in vertices}
    consecutive = [(j, j + 1) for j in range(1, n, 2)]
    blocking = [(2, 4), (n - 3, n - 1)] + [(i, i + 5) for i in range(1, n - 4, 2)]
    for matching in (consecutive, blocking):
        assert sorted(v for edge in matching for v in edge) == sorted(vertices)
    if swap:
        blocking, consecutive = consecutive, blocking

    half = n // 2
    small = full = lower = upper = 0
    triples = []
    for k in range(half + 1):
        for subset in combinations(range(1, n + 1), k):
            chosen = set(subset)
            traces = {frozenset(neighbors[v] & chosen) for v in vertices - chosen}
            locating = len(traces) == n - k
            if k == half and all(a in chosen or b in chosen for a, b in consecutive):
                if not locating or frozenset() in traces:
                    upper += 1
            if not locating:
                continue
            small += int(k == half - 1)
            if n == 8 and k == 3:
                triples.append(subset)
            if any(a in chosen and b in chosen for a, b in blocking):
                continue
            if k < half:
                lower += 1
            else:
                full += 1
            if not swap:
                for oriented in (chosen, {n + 1 - v for v in chosen}):
                    check_implications(n, oriented, neighbors)
    if swap:
        assert (lower, upper) == (2, 6)
        print("Swapped pairs rejected at n=6:", lower, upper)
    else:
        assert lower == upper == 0
        print(n, small, full, lower, upper)
        if triples:
            print("P8 locating triples:", triples)


def check_implications(n, chosen, neighbors):
    dominated = chosen.union(*(neighbors[v] for v in chosen))
    for i in range(1, n - 2, 2):
        if i not in chosen and set(range(1, i + 1)) <= dominated:
            assert i + 2 in chosen and i + 3 not in chosen
        if i in chosen:
            assert i + 1 in chosen or i + 3 in chosen


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print("n locating_half_minus_one locating_blocking_transversals lower_errors upper_errors")
    for order in range(6, 21, 2):
        check(order)
    check(6, swap=True)
