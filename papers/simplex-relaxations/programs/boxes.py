"""Integer-only interval decisions on signed barycentric coordinates."""
from itertools import combinations
from functools import lru_cache


@lru_cache(None)
def powers(degree, bits):
    # Enclose each power separately by taking an integer nth root.
    scale = 1 << bits
    intervals = []
    for a in range(degree):
        target = 1 << (bits * degree + a)
        floor = 0
        for j in reversed(range(bits + 1)):
            candidate = floor + (1 << j)
            if candidate ** degree <= target:
                floor = candidate
        ceil = floor + int(floor ** degree != target)
        intervals.append((floor, ceil))
    return intervals


def fits(values, height, mode):
    if mode == "repeat":
        values = [sum(values)]
    for bits in (32, 64, 128, 256):
        low = high = 0
        for x, (a, b) in zip(values, powers(len(values), bits)):
            low += x * (a if x >= 0 else b)
            high += x * (b if x >= 0 else a)
        limit = height * (2 << bits)
        if high < -limit or (mode != "lower" and low > limit):
            return False
        if low >= -limit and (mode == "lower" or high <= limit):
            return True
    raise ArithmeticError("inconclusive enclosure")


def system(columns, n, mode="full"):
    rows = []
    for row in zip(*columns):
        incident = [i for i, weight in enumerate(row) if weight]
        indices = [i*n+p for i in incident for p in range(n)]
        rows.append((row, indices))

    def accepts(z):
        if sum(z) != 1:
            return False
        if mode != "no aggregate" and any(sum(z[p::n]) < 0 for p in range(n)):
            return False
        masses = [sum(z[i:i+n]) for i in range(0, len(z), n)]
        for row, indices in rows:
            h = sum(a*b for a, b in zip(row, masses))
            if not fits([z[i] for i in indices], h, mode):
                return False
        return True
    return accepts


def box(length, radius, target=1):
    if length == 0:
        if target == 0:
            yield ()
        return
    tail = (length-1)*radius
    for x in range(max(-radius, target-tail), min(radius, target+tail)+1):
        for rest in box(length-1, radius, target-x):
            yield (x,) + rest


def layer(t, w):
    return [tuple(int(j in label) for j in range(t))
            for label in combinations(range(t), w)]


for t, w, n, radius in [(4,2,1,2), (5,2,1,1), (3,2,2,2), (4,2,2,1), (2,1,3,3)]:
    columns = layer(t, w)
    test = system(columns, n)
    length = n*len(columns)
    hits = set()
    count = 0
    for z in box(length, radius):
        count += 1
        if test(z):
            hits.add(z)
    units = {tuple(int(p == q) for p in range(length)) for q in range(length)}
    if hits != units:
        raise AssertionError((hits - units, units - hits))
    print("t=%d w=%d n=%d radius=%d total=%d accepted=%d" %
          (t, w, n, radius, count, len(hits)))


def control(label, columns, n, mode, z):
    if system(columns, n, mode)(z) is False or z.count(0) == len(z)-1:
        raise AssertionError("missed extra point: " + label)
    print(label, z, "admitted")


control("repeat", layer(4, 2), 1, "repeat", (1, 0, 0, -1, 0, 1))
control("nested", [(2,0), (0,2), (1,1)], 1, "full", (1, 1, -1))
control("lower only", layer(2, 1), 2, "lower", (-1, 1, 1, 0))
control("duplicate", [(1,0), (1,0)], 2, "full", (1, -1, 0, 1))
control("no aggregate", layer(2, 1), 2, "no aggregate", (2, -1, 0, 0))
