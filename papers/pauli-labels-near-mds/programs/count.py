"""Count signs by pivot elimination and separately by character sums."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path

blocks = [list(map(lambda s: tuple(map(int, s)), line.split()))
          for line in Path(__file__).with_name('planes.txt').read_text().splitlines()]
matrix = [[(a[i]*b[j]-a[j]*b[i]) % 3 for a,b in blocks]
          for i,j in combinations(range(5), 2)]


def eliminate(rows):
    r = [line[:] for line in rows]
    pivots = []
    for j in range(24):
        k = len(pivots)
        i = next((i for i in range(k, len(r)) if r[i][j]), None)
        if i is None:
            continue
        r[k], r[i] = r[i], r[k]
        r[k] = [x*r[k][j] % 3 for x in r[k]]
        for h in range(len(r)):
            if h != k:
                a = r[h][j]
                r[h] = [(x-a*y) % 3 for x,y in zip(r[h], r[k])]
        pivots.append(j)
    return pivots, r


pivots, reduced = eliminate(matrix)
free = [j for j in range(24) if j not in pivots]
assert len(free) == 14
print('rank', len(pivots), 'free sign assignments', 2**len(free))
solutions = Counter()
minimal = []
for signs in product((1, -1), repeat=len(free)):
    a = dict(zip(free, signs))
    for j, row in zip(pivots, reduced):
        value = -sum(row[h]*a[h] for h in free) % 3
        if value == 0:
            break
        a[j] = 1 if value == 1 else -1
    else:
        assert all(sum(x*a[i] for i,x in enumerate(row)) % 3 == 0 for row in matrix)
        flips = tuple(i+1 for i in range(24) if a[i] < 0)
        solutions[len(flips)] += 1
        if len(flips) <= 7:
            minimal.append(flips)
print('swap counts', sorted(solutions.items()))
for f in sorted(minimal):
    print('minimum', *f)
assert sum(solutions.values()) == 288 and min(solutions) == solutions[7] == 7
assert (2,4,5,6,7,12,13) in minimal
assert all(solutions[j] == solutions[24-j] for j in range(25))

# Average over all characters of the ten pairing constraints.
# For a nonzero local dot product the two character values sum to -1.
dual = Counter()
columns = list(zip(*matrix))
for y in product(range(3), repeat=10):
    zeros = sum(sum(a*b for a,b in zip(y,col)) % 3 == 0 for col in columns)
    dual[zeros] += 1
print('dual zero counts', sorted(dual.items()))
total = sum(freq * 2**z * (-1)**(24-z) for z,freq in dual.items())
assert total == 3**10 * sum(solutions.values())
print('character average', total // 3**10)
