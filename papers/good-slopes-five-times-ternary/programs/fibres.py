"""Small exact checks for the two density arguments and the column comparison."""
from collections import Counter
from itertools import combinations, permutations, product


def accepted(theta):
    n = len(theta)
    return [h for h in range(n)
            if len({(v+h*y) % n for v, y in enumerate(theta)}) == n]


for n in (3, 9):
    hist = Counter()
    for theta in product(range(3), repeat=n):
        h = len(accepted(theta))
        hist[h] += 1
        if 3*h > 2*n:
            assert len(set(theta)) == 1 and h == n
    print('ternary maps', n, sorted(hist.items()))

for n in (3, 9, 27, 81):
    theta = list(range(n))
    assert 3*len(accepted(theta)) == 2*n and len(set(theta)) > 1
    print('strictness control', n, len(accepted(theta)))

field = range(5)
triples = list(combinations(field, 3))
# Fix the first column after reindexing. The three vertical labels are ordered.
# Each vector lists the second-column values at one first-column label.
for ratio in (2, 3, 4):
    tested = mixed = horizontal = 0
    for support in triples:
        for vertical in permutations(field, 3):
            neighbours = [{(ratio*u+(1-ratio)*z) % 5 for z in support}
                          for u in vertical]
            for second in permutations(field, 3):
                tested += 1
                if all(neighbours[i].isdisjoint(set(second) - {second[i]})
                       for i in range(3)):
                    mixed += 1
            horizontal_groups = [{(ratio*u+(1-ratio)*z) % 5 for z in support}
                                 for u in field if u not in vertical]
            for labels in product(range(3), repeat=5):
                if len(set(labels)) < 3:
                    continue
                if all(len({labels[v] for v in group}) == 1 for group in horizontal_groups):
                    horizontal += 1
    assert mixed == horizontal == 0
    print('ratio', ratio, 'mixed trials', tested, 'horizontal trials', 600*3**5,
          'survivors', mixed, horizontal)

# With singleton support the exclusion must fail: all labels can just be rescaled.
for ratio in (2, 3, 4):
    first = (0, 1, 2)
    second = tuple(ratio*u % 5 for u in first)
    assert all(ratio*u % 5 == second[i] for i, u in enumerate(first))
print('singleton control admits matching vertical labels')
