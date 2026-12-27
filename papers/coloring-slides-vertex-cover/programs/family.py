"""Optimal search on the pendant-leaf examples, retaining every leaf type."""
from heapq import heappop, heappush
from itertools import count

HUBS = (2, 0, 1, 2)
SIDES = ((0, 1), (1, 2), (2, 3), (0,), (1,), (2,), (3,))


def initial(m):
    leaf_size = 4*m + 2
    private = tuple(0 if a == c else leaf_size for a in HUBS for c in range(3))
    return HUBS + (0, 0, m, m, 0, 0, 0, m, 0) + private


def exchange(x, hub, bag, color):
    offset = 4 + 3*bag
    assert hub in SIDES[bag] and x[offset + color] > 0
    y = list(x)
    y[offset + color] -= 1
    y[offset + x[hub]] += 1
    y[hub] = color
    return tuple(y)


def goal(x):
    return all(x[4 + 3*i + x[h]] == 0 for i, side in enumerate(SIDES) for h in side)


def bound(x, m):
    # Wrong bulk positions plus necessary extra sources of ones for U.
    wrong = 3*m - x[5] - x[9] - x[10]
    shortage = m - x[5] - x[8] - (x[0] == 1) - (x[1] == 1)
    return wrong + max(0, shortage)


def solve(m):
    cap = 4*m + 1
    start = initial(m)
    serial = count()
    queue = [(bound(start, m), 0, next(serial), start)]
    best = {start: 0}
    while queue:
        _, neg, _, x = heappop(queue)
        d = -neg
        if best[x] != d:
            continue
        if goal(x):
            return d, len(best)
        for i, side in enumerate(SIDES):
            for h in side:
                for c in range(3):
                    if c == x[h] or not x[4 + 3*i + c]:
                        continue
                    y = exchange(x, h, i, c)
                    f = d + 1 + bound(y, m)
                    if f <= cap and d + 1 < best.get(y, cap + 1):
                        best[y] = d + 1
                        heappush(queue, (f, -d-1, next(serial), y))
    raise AssertionError("No solution under the witness bound")


def witness(m):
    # Track named bulk positions, including the second use of the first U.
    hubs = list(HUBS)
    bags = [[c]*m for c in (2, 0, 1)]
    moves = [(1, 0, 0)]
    for j in range(m):
        moves.extend([(2, 1, j), (1, 1, j), (1, 0, (j+1) % m), (2, 2, j)])
    for h, i, j in moves:
        assert h in SIDES[i]
        hubs[h], bags[i][j] = bags[i][j], hubs[h]
    assert tuple(hubs) == HUBS
    assert bags == [[c]*m for c in (1, 2, 0)]
    return len(moves)


for m in range(1, 6):
    distance, visited = solve(m)
    assert distance == witness(m) == 4*m + 1
    print("m", m, "optimum", distance, "rejected budget", 4*m, "states discovered", visited)
