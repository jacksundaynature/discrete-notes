"""Exhaustive small positions and labelled plays. Python 3.9 or later."""
from collections import Counter
from functools import lru_cache


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def reject(name, check):
    try:
        check()
    except ValueError as error:
        print("Rejected", name, "-", error)
        return
    raise RuntimeError("undetected false control: " + name)


def weights(n, c, r):
    g = [1]
    while g[-1] <= n:
        g.append(c * sum(g[-r:]) + int(len(g) < r))
    return g[:-1]


def partitions(g, n):
    """Unrestricted representations, in increasing high-end lexicographic order."""
    if not g:
        if n == 0:
            yield ()
        return
    for copies in range(n // g[-1] + 1):
        for tail in partitions(g[:-1], n - copies * g[-1]):
            yield tail + (copies,)


def moves(g, c, r):
    # Zero-based boxes. Store inputs and outputs separately.
    for i in range(len(g) - 1):
        take = Counter({i: c + 1})
        give = Counter({i + 1: 1})
        if i == r - 1:
            give[0] += 1
        if i >= r:
            give[i - r] += c
        yield ("D", i + 1), take, give
        if i:
            take = Counter({j: c for j in range(max(0, i-r+1), i+1)})
            if i < r - 1:
                take[0] += 1
            yield ("B", i + 1), take, Counter({i + 1: 1})


def check_value(g, take, give):
    def value(coins):
        return sum(g[i] * k for i, k in coins.items())
    require(value(take) == value(give), "value changed")


def general(n, c, r):
    g = weights(n, c, r)
    rules = list(moves(g, c, r))
    for _, take, give in rules:
        check_value(g, take, give)
    states = list(partitions(g, n))
    bounded = [x for x in states if max(x) <= c]
    best = {}
    lazy = {}
    for x in reversed(states):
        choices = []
        for move, take, give in rules:
            if any(x[i] < k for i, k in take.items()):
                continue
            y = tuple(v - take[i] + give[i] for i, v in enumerate(x))
            length, counts = best[y]
            choices.append((length + 1, tuple(sorted(counts + (move,))), move, y))
        if not choices:
            best[x] = (0, ())
        else:
            top = max(row[0] for row in choices)
            winners = {row[1] for row in choices if row[0] == top}
            require(len(winners) == 1, "different optimal move multisets")
            best[x] = (top, winners.pop())
        duplicates = [row for row in choices if row[2][0] == "D"]
        if duplicates:
            ends = {(lazy[y][0], tuple(sorted(lazy[y][1] + (move,))))
                    for length, counts, move, y in duplicates}
            require(len(ends) == 1, "different stabilizations")
            lazy[x] = ends.pop()
            require(all(row[:2] == best[x] for row in duplicates), "bad D priority")
        else:
            lazy[x] = (x, ())
            if choices:
                first = min(choices, key=lambda row: row[2][1])
                require(first[:2] == best[x], "bad window priority")
    root = states[0]
    require(root == (n,) + (0,) * (len(g)-1), "root")
    require(lazy[root][0] == bounded[0], "wrong minimum")
    require(sum(length == 0 for length, _ in best.values()) == 1, "terminal count")
    return len(states), best[root], lazy[root][0]


# The branch search works with individual Fibonacci indices and colors.
# A token is (index, branch), with branch zero reserved for the shared root.
def token(i, b):
    return (i, 0 if i == 1 else b)


def step(x, move):
    kind, i, b = move
    if kind == "C":
        inputs = [token(max(1, i-1), b), token(i, b)]
        out = [token(i+1, b)]
    else:
        require(kind == "S" and i >= 2, "invalid split")
        inputs = [token(i, b)] * 2
        out = [token(max(1, i-2), b), token(i+1, b)]
    coins = list(x)
    for coin in inputs:
        require(coin in coins, "missing input")
        coins.remove(coin)
    return tuple(sorted(coins + out))


def children(x, m):
    bag = Counter(x)
    for b in range(1, m+1):
        if bag[1, 0] >= 2:
            yield ("C", 1, b)
    for (i, b), copies in bag.items():
        if i >= 2:
            if bag[token(i-1, b)]:
                yield ("C", i, b)
            if copies >= 2:
                yield ("S", i, b)


def project(x):
    return tuple(sorted(i for i, b in x))


def branch_tests(m, limit):
    @lru_cache(None)
    def solve(x):
        length = 0
        vectors = {()}
        for move in children(x, m):
            tail, ways = solve(step(x, move))
            if tail + 1 > length:
                length = tail + 1
                vectors.clear()
            if tail + 1 == length:
                vectors.update(tuple(sorted(v + (move,))) for v in ways)
        return length, vectors

    @lru_cache(None)
    def inspect(x):
        # Follow every maximizing edge, even if two paths have the same counts.
        length, _ = solve(x)
        choices = list(children(x, m))
        if len(set(x)) == len(x):
            require(len(set(project(x))) == len(x), "stranded duplicate")
        for move in choices:
            y = step(x, move)
            if solve(y)[0] + 1 == length:
                inspect(y)

    for n in range(1, limit+1):
        start = ((1, 0),) * n
        length, vectors = solve(start)
        inspect(start)
        _, (target, bag), _ = general(n, 1, 2)
        expected = tuple(sorted(("C" if i == 1 or t == "B" else "S", i)
                                for t, i in bag))
        require(length == target, "different length")
        for v in vectors:
            require(tuple(sorted((t, i) for t, i, b in v)) == expected, "projection")
            require(len({b for t, i, b in v if t == "C" and i >= 2}) <= 1, "rigidity")
        if m == 2 and n in (7, 15):
            classes = {tuple(sorted(tuple((t, i) for t, i, a in v if a == b)
                                    for b in (1, 2))) for v in vectors}
            roots = {tuple(sorted(v.count(("C", 1, b)) for b in (1, 2)))
                     for v in vectors}
            print("n =", n, "m = 2, maximum", length, "move classes", len(classes),
                  "root profiles", sorted(roots))
            require(len(classes) == 2, "unexpected class count")
            require(roots == ({(0, 5), (1, 4)} if n == 7 else {(0, 12), (1, 11)}),
                    "root classes")
    print("m =", m, "n = 1..%d, reachable states" % limit, solve.cache_info().currsize)
    print("States on maximizing paths", inspect.cache_info().currsize)
    inspect.cache_clear()
    solve.cache_clear()


def replay(n, word, target, avoid=()):
    state = ((1, 0),) * n
    for move in word:
        state = step(state, move)
        require(project(state) != avoid, "visited lazy state")
    require(state == target, "wrong endpoint")
    require(not list(children(state, 2)), "extendible")
    require(len(word) == general(n, 1, 2)[1][0], "suboptimal")


def examples():
    a = ("C", 1, 1)
    b = ("C", 1, 2)
    split = ("S", 2, 1)
    high = ("S", 3, 1)
    seven = [a]*3 + [split, a, split, high]
    fifteen = [a]*7 + [split, a, split, split, a, split, high, a, split,
                        high, a, ("S", 4, 1), split, high]
    last = ("C", 5, 1)
    for root in (a, b):
        label = root[2]
        replay(7, seven + [root], ((2, label), (4, 1)))
        end = ((2, label), (6, 1))
        replay(15, fifteen + [root, last], end)
        replay(15, fifteen + [last, root], end, (2, 4, 5))
    print("Replayed both endings at 7 and both orders for each ending at 15.")
    reject("cross-branch split", lambda: step(((2, 1), (2, 2)), split))
    reject("wrong high branch", lambda: step(((4, 1), (5, 1)), ("C", 5, 2)))
    reject("wrong root label", lambda: replay(7, seven + [b], ((2, 1), (4, 1))))
    reject("canonical order avoids lazy",
           lambda: replay(15, fifteen + [a, last], ((2, 1), (6, 1)), (2, 4, 5)))
    reject("two inputs for c=2 at index 2", lambda: check_value([1, 3, 9], {1: 2}, {2: 1}))


    reject("rightmost window is optimal",
           lambda: replay(6, [a]*3 + [split, ("C", 3, 1)], ((1, 0), (4, 1))))


if __name__ == "__main__":
    for c, r, last_n in [(1, 2, 40), (1, 3, 60), (1, 4, 64), (1, 5, 65),
                         (2, 2, 75), (2, 3, 90), (2, 4, 100), (3, 2, 100),
                         (3, 3, 120), (4, 2, 135)]:
        size = sum(general(n, c, r)[0] for n in range(1, last_n+1))
        print("c =", c, "r =", r, "n = 1..%d, all states" % last_n, size)
    for m, limit in [(2, 16), (3, 12)]:
        branch_tests(m, limit)
    examples()
