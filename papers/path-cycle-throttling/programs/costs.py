"""Check the integer optimization by enumerating radii at selected orders."""
from math import isqrt


def up(x, y):
    return -(-x // y)


def twice_root(x):
    return 1 + isqrt(4 * x - 1)


def answer(n, cycle, kind, s):
    if n == 1 or (not cycle and kind == 'E' and n == 2):
        return s
    if kind == 'M':
        if not cycle:
            return max(2 + s, twice_root(n - 1))
        return 3 + s if n == 3 else max(4, twice_root(n) - 1)
    N = n - int(not cycle and kind == 'E')
    c = int(kind == 'V')
    a = (isqrt(6 * N + 3) - 3) // 6
    if 6 * a * (a + 1) < N - 1:
        a += 1
    even = 2 * a + max(s, up(N - 1 + c * a, 3 * a) - 1)
    return even if cycle else min(even, 1 + max(s, N - 2))


def minimum_marks(n, cycle, kind, r):
    if n == 1:
        return 0
    b = r + 1
    if kind == 'M':
        return max(3, up(n, b)) if cycle else 1 + up(n - 1, b)
    # Each pair adds a full period, followed by a possible single landmark.
    excess = max(0, n - int(not cycle and kind == 'E') - 1)
    pairs, rem = divmod(excess, 3 * b - int(kind == 'V'))
    count = 2 * pairs + int(rem > 0) + int(rem > b)
    return max(2, count) if cycle else count


def by_radius(n, cycle, kind, s):
    r = s
    best = n + s
    while r < best:
        best = min(best, r + minimum_marks(n, cycle, kind, r))
        r += 1
    return best


def check():
    orders = set(range(1, 5001))
    for j in range(1, 251):
        for center in (6 * j * (j + 1) + 1, j * j, j * (j + 1)):
            orders.update(range(max(1, center - 2), center + 4))
    count = 0
    for n in sorted(orders):
        for cycle in (False, True):
            if cycle and n < 3:
                continue
            for kind in 'VEM':
                for s in (0, 1):
                    actual = by_radius(n, cycle, kind, s)
                    predicted = answer(n, cycle, kind, s)
                    if actual != predicted:
                        raise ValueError((n, cycle, kind, s, actual, predicted))
                    count += 1
    print('Orders 1..5000 plus transition samples:', len(orders), 'orders, max', max(orders))
    print('Closed costs compared with radius enumeration:', count)
    for n, cycle, kind, s, false in [(4, True, 'M', 0, 3), (8, True, 'E', 1, 3),
                                       (2, False, 'V', 1, 1), (2, False, 'E', 0, 1)]:
        value = by_radius(n, cycle, kind, s)
        if value == false:
            raise ValueError('false cost accepted')
        print('Rejected', ('C' if cycle else 'P') + str(n), kind, 's', s, 'false', false, 'actual', value)


if __name__ == '__main__':
    check()
