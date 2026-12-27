"""Direct arrivals, with no reverse recursion or symmetry reductions."""
from collections import Counter
from itertools import product
from math import factorial
from pathlib import Path


def park(choices, n, wrong=False):
    state = [0]*n
    for car, spot in enumerate(choices, 1):
        if state[spot]:
            vacancy = n-1-state[::-1].index(0) if wrong else state.index(0)
            state[vacancy] = state[spot]
        state[spot] = car
    return tuple(state)


def targeted(goal):
    counts = {(0,)*len(goal): 1}
    for car in range(1, len(goal)+1):
        new = Counter()
        for state, weight in counts.items():
            free = state.index(0)
            for j, old in enumerate(state):
                # A spot occupied now can only change to a larger label.
                if goal[j] < car or (old and goal[free] < car and goal[free] != old):
                    continue
                row = list(state)
                if old:
                    row[free] = old
                row[j] = car
                new[tuple(row)] += weight
        counts = new
    return counts[goal]


def rows():
    for line in Path('output/search.txt').read_text().splitlines():
        n, low, total, leaves, skipped, *words = line.split()
        yield int(n), int(low), [tuple(map(int,x.split(','))) for x in words]


assert park([0,3,3,2,1,1],6) == (1,6,4,3,2,5)
for n, low, words in rows():
    if n <= 7:
        hist = Counter(park(p,n) for p in product(range(n),repeat=n))
        assert len(hist) == factorial(n) and sum(hist.values()) == n**n
        assert min(hist.values()) == low
        assert sorted(w for w in hist if hist[w] == low) == words
        single = {w: count for w, count in hist.items() if tuple(sorted(w[:-1])) == w[:-1]}
        expected = [tuple(range(2, n+1)) + (1,)]
        if n == 2:
            expected.append((1, 2))
        assert sorted(w for w in single if single[w] == min(single.values())) == sorted(expected)
        if n == 3:
            assert single[(2, 3, 1)] == 4 and single[(1, 3, 2)] == 5
            print('one-letter tail: 231 gives 4, 132 gives 5')
        if n == 6:
            restricted = {w: count for w, count in hist.items() if w[0] < w[1] < w[2]}
            assert min(restricted.values()) == 41
            assert sorted(w for w in restricted if restricted[w] == 41) == [
                (3, 4, 5, 2, 1, 6), (3, 4, 5, 2, 6, 1), (4, 5, 6, 3, 2, 1)]
            print('three-letter tail: 345216, 345261, 456321 each give 41')
    if n > 12:
        break
    assert all(targeted(w) == low for w in words)
    print('forward', n, low, len(words))
    if n == 12:
        w, = words
        moved = tuple(x for x in w if x != n) + (n,)
        assert targeted(moved) == targeted(moved[:-2]+moved[-2:][::-1]) == 3396
        assert targeted(w[:-2]+w[-2:][::-1]) == 3421
        print('last pair swapped 3421, largest moved 3396')

bad = sum(park(p,3,True) == (2,1,3) for p in product(range(3),repeat=3))
assert bad == 5
print('wrong vacancy rule at 213', bad)
