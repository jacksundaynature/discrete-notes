"""Build actual products. Compute shortest paths, static optima and timed games."""
from collections import deque
from functools import lru_cache
from itertools import combinations, product


def distances(m, n):
    # Both factors are paths. Index (g,h) by g*n+h, starting at zero.
    size = m * n
    adj = [[] for _ in range(size)]
    for u, v in combinations(range(size), 2):
        g, i = divmod(u, n)
        h, j = divmod(v, n)
        if abs(g - h) == 1 or (g == h and abs(i - j) == 1):
            adj[u].append(v)
            adj[v].append(u)

    rows = []
    for start in range(size):
        row = [-1] * size
        row[start] = 0
        queue = deque([start])
        while queue:
            u = queue.popleft()
            for v in adj[u]:
                if row[v] == -1:
                    row[v] = row[u] + 1
                    queue.append(v)
        assert min(row) == 0
        rows.append(row)
    return rows


def requirements(rows):
    # Each pair of vertices must have a witness among the claimed bits.
    return sorted({sum(1 << k for k, (x, y) in enumerate(zip(a, b)) if x != y)
                   for a, b in combinations(rows, 2)}, key=lambda mask: bin(mask).count("1"))


def covers(mask, needs):
    return all(mask & witnesses for witnesses in needs)


def static(m):
    rows = distances(m, 8)
    needs = requirements(rows)
    local = requirements([r[:8] for r in rows[:8]])
    choices = {}
    for k in range(5):
        choices[k] = [sum(1 << i for i in c) for c in combinations(range(8), k)
                      if covers(sum(1 << i for i in c), local)]
    assert not any(choices[k] for k in range(3)) and len(choices[3]) == 6

    def resolves(layers):
        return covers(sum(bits << (8 * i) for i, bits in enumerate(layers)), needs)

    count = sum(resolves(layers) for layers in product(choices[3], repeat=m))
    optimum = 3 * m
    if count == 0:
        assert any(resolves((a, b, c)) for a, b, c in
                   product(choices[4], choices[3], choices[3]))
        optimum += 1
    x = 0b00101001
    y = 0b01100110
    assert resolves((y, x, x) if m == 3 else (x,) * m)
    if m == 3:
        assert not resolves((x, y, x))
        assert all(rows[7][i] == rows[23][i] for i in (0, 3, 5, 9, 10, 13, 14, 16, 19, 21))
    print(m, count, optimum)
    assert (count, optimum) == {2: (36, 6), 3: (0, 10), 4: (1296, 12)}[m]


def timed(n):
    needs = requirements(distances(2, n))
    board = (1 << (2 * n)) - 1

    @lru_cache(maxsize=None)
    def won(red):
        return covers(red, needs)

    @lru_cache(maxsize=300000)
    def force(red, blue, resolver_turn, left):
        if won(red):
            return True
        if left == 0 or not covers(board ^ blue, needs):
            return False
        free = board ^ (red | blue)
        if not free:
            return False
        while free:
            move = free & -free
            free ^= move
            if resolver_turn:
                if force(red | move, blue, False, left - 1):
                    return True
            elif not force(red, blue | move, True, left):
                return False
        return not resolver_turn

    for first in (True, False):
        early = force(0, 0, first, n - 1)
        on_time = force(0, 0, first, n)
        print(n, "R" if first else "S", early, on_time)
        assert not early and on_time
        force.cache_clear()
    won.cache_clear()


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print("base_order resolving_triple_assignments metric_dimension")
    for order in (2, 3, 4):
        static(order)
    print("K2 lexicographic path: n starter win_by_n_minus_1 win_by_n")
    for order in (6, 8):
        timed(order)
