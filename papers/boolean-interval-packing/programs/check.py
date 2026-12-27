"""Verify interval certificates from their endpoints. Python 3.9+."""
from math import comb
import gzip


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def weight(x):
    return bin(x).count("1")


def verify(m, length, rank, holes, reserved, rows, slack):
    # High bits are the characteristic vector of a chain prefix.
    prefixes = {(1 << j) - 1 for j in range(length + 1)}
    unused = {s | ((1 << j) - 1) << m for s in range(1 << m)
              for j in [rank - weight(s)] if 0 <= j <= length}
    size = len(unused)
    require(holes <= unused, "bad prescription")
    unused.difference_update(holes)
    bottoms, tops = set(), set()
    for b, t in rows:
        require(0 <= b <= t and b & t == b and weight(b) == rank - 1
                and weight(t) == rank + 1, "shape")
        require(b not in bottoms, "bottom")
        require(t not in tops, "top")
        bottoms.add(b)
        tops.add(t)
        require(b not in reserved and t not in reserved, "reserved")
        # Enumerate the whole Boolean interval, including both endpoints.
        delta = t ^ b
        sub = delta
        while True:
            x = b | sub
            require((x >> m) in prefixes, "chain")
            if x != b and x != t:
                require(x not in holes, "hole")
                require(x in unused, "middle")
                unused.remove(x)
            if sub == 0:
                break
            sub = (sub - 1) & delta
    require(len(unused) == slack, "short")
    return size, len(bottoms)


def local(m, r, h, p, q):
    lower = ((1 << h) - 1) << m
    upper = lower | (1 << (m + h))
    holes, reserved = set(), set()
    for i in range(p + q):
        a = (1 << (r - 1)) - 1 + (1 << (r - 1 + i))
        b = a - 1
        reserved.update([lower | b, upper | a])
        holes.add((lower | a) if i < p else (upper | b))
    return m, 2*h + 1, r + h, holes, reserved


def read_cases():
    with gzip.open("certs/intervals.txt.gz", "rt", encoding="ascii") as stream:
        header = None
        for line in stream:
            if line.startswith(("L ", "D ")):
                if header is not None:
                    yield header, rows
                header = line.split()
                rows = []
            else:
                b, t = line.split()
                rows.append((int(b, 16), int(t, 16)))
        yield header, rows


def main():
    controls()
    cases = read_cases()
    for d, r in enumerate([4, 4, 5, 6], start=1):
        m = 2*r + d - 1
        count = total = 0
        for h in range(m-r+1):
            size = sum(comb(m, i) for i in range(max(0, r-h-1), min(m, r+h)+1))
            for p in range(3):
                for q in range(3):
                    if (size-p-q) % 2:
                        continue
                    header, rows = next(cases)
                    require(header == ["L", *map(str, (m, r, h, p, q))], "local header")
                    actual, used = verify(*local(m, r, h, p, q), rows, 0)
                    require(actual == size and 2*used == size-p-q, "local count")
                    count += 1
                    total += used
        print(f"d={d} m={m} r={r} cases={count} intervals={total}")
    for n, k in [(7, 3), (10, 4), (19, 7)]:
        header, rows = next(cases)
        require(header == ["D", str(n), str(k)], "direct header")
        size, used = verify(n, 0, k, set(), set(), rows, comb(n, k) % 2)
        require(size == comb(n, k) and used == size//2, "direct count")
        print(f"n={n} k={k} middle={size} intervals={used}")
    require(next(cases, None) is None, "extra case")
    print("PASS")


def controls():
    # In the 4-cube at rank two these three diamonds partition the middle.
    base = [(1, 7), (8, 13), (2, 14)]
    # Middles 3,5 / 9,12 / 6,10.
    verify(4, 0, 2, set(), set(), base, 0)
    # Each collision test shares just the specified rank with the first row.
    bad = [
        ("short", base[:-1]),
        ("bottom", [(1, 7), (1, 25)]),
        ("middle", [(1, 7), (2, 11)]),
        ("shape", [(1, 14)]),
    ]
    for reason, rows in bad:
        reject(reason, 5 if reason == "bottom" else 4, 0, 2, set(), set(), rows, 0)
    reject("top", 4, 0, 3, set(), set(), [(3, 15), (12, 15)], 0)
    # Chain indices 0 and 2 span a missing middle vertex.
    reject("chain", 2, 2, 1, set(), set(), [(0, 12)], 0)
    reject("reserved", 4, 0, 2, set(), {7}, base, 0)
    reject("reserved", 4, 0, 2, set(), {1}, base, 0)
    reject("hole", 4, 0, 2, {3}, set(), base, 0)
    print("controls: valid cube accepted, 9 corruptions rejected")


def reject(reason, *args):
    try:
        verify(*args)
    except ValueError as error:
        if str(error) == reason:
            return
        raise
    raise RuntimeError("accepted corruption: " + reason)


if __name__ == "__main__":
    main()
