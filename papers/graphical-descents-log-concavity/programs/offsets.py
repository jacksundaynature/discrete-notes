"""Check the two lists and the first-gap counts by exhaustive subsets."""
from collections import Counter
from itertools import combinations
from math import comb, factorial


def test(n, levels, d):
    cutoff = levels[d-1]
    count = levels.count(cutoff)
    needed = d - sum(a < cutoff for a in levels)
    down = levels.count(cutoff - 1)
    up = levels.count(cutoff + 1)
    minimum = sum(levels[:d])
    group = Counter()
    all_counts = Counter()
    gaps = Counter()
    for chosen in combinations(range(len(levels)), d):
        offset = sum(levels[i] for i in chosen) - minimum
        all_counts[offset] += 1
        largest = max(levels[i] for i in chosen)
        smallest = min((a for i, a in enumerate(levels) if i not in chosen),
                       default=largest)
        if largest - smallest <= 1:
            group[offset] += 1
            if cutoff == 1 and chosen[0] < count:
                gaps[chosen[0], offset] += 1

    bins = [(down, count - needed), (up, needed)]
    lists = [[comb(m, i) * comb(count, l - i) for i in range(min(m, l) + 1)]
             for m, l in bins]
    keep = max(lists, key=lambda a: a[1] if len(a) > 1 else 0)
    assert group[0] == comb(count, needed)
    if cutoff == 1:
        for h in range(count):
            for i in range(d):
                assert gaps[h, i] == comb(count - h - 1, d - 1 - i) * comb(up, i)
    for i in range(1, max(all_counts) + 1):
        assert group[i] == sum(a[i] for a in lists if i < len(a))
        retained = keep[i] if i < len(keep) else 0
        loss = all_counts[i] - retained
        earlier = sum(all_counts[j] for j in range(i - 1))
        assert loss >= 0
        small = loss - d*n*earlier
        if small > 0:
            assert (small * factorial(i))**2 <= all_counts[0]**2 * (d*n)**i
    return sum(all_counts.values()), sum(group.values()), sum(gaps.values())


def main():
    cases = subsets = retained_both = fixed = 0
    for n in range(2, 13):
        for k in range(1, n):
            for thresholds in combinations(range(2, n + 1), k):
                levels = tuple(s - i for i, s in enumerate(thresholds, 1))
                for d in range(1, k + 1):
                    a, b, c = test(n, levels, d)
                    cases += 1
                    subsets += a
                    retained_both += b
                    fixed += c
        print(n, cases, subsets, retained_both, fixed)
    # Omitting the possibility of exchanges in the lower group must fail.
    observed = test(5, (1, 2, 2), 2)[1]
    assert observed == 3
    if observed != 2:
        print("rejected omission of the lower exchange")
    else:
        raise RuntimeError("negative control accepted")


if __name__ == "__main__":
    main()
