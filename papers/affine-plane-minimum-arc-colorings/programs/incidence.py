"""Enumerate the lines and recover each missing point from incidence alone."""
from itertools import product


def check(q, modulus, e):
    def mul(a, b):
        result = 0
        while b:
            if b & 1:
                result ^= a
            b >>= 1
            a <<= 1
            if a & q:
                a ^= modulus
        return result

    field = range(q)
    nonzero = range(1, q)
    for a in nonzero:
        assert {mul(a, b) for b in field} == set(field)
    points = set(product(field, repeat=2))
    lines = [{(k, y) for y in field} for k in field]
    lines.extend({(x, mul(m, x) ^ k) for x in field} for m, k in points)

    def norm(x, y):
        return mul(x, x) ^ mul(y, x ^ mul(e, y))

    def dilate(p, b, h):
        u, v = p
        return {(u ^ mul(b, x ^ u), v ^ mul(b, y ^ v))
                for x, y in h if (x, y) != p}

    def valid(classes):
        seen = set()
        for arc in classes:
            if seen.intersection(arc) or any(len(arc & line) > 2 for line in lines):
                return False
            seen.update(arc)
        return seen == points

    def completions(arc):
        forbidden = set()
        for line in lines:
            if len(arc & line) == 2:
                forbidden.update(line)
        return points - arc - forbidden

    origin = (0, 0)
    h = {p for p in points if norm(*p) == 1} | {origin}
    assert len(h) == q + 2
    for p in sorted(h):
        classes = [h] + [dilate(p, b, h) for b in range(2, q)]
        assert valid(classes)
        assert all(len(a) == q + 1 and completions(a) == {p} for a in classes[1:])

    # For every external center the dilation family must miss points.
    for p in points - h:
        assert not valid([h] + [dilate(p, b, h) for b in range(2, q)])

    if q == 8:
        # Proposition 4.1, transcribed by horizontal rows in increasing y.
        rows = ["11664223", "11357573", "37263276", "43354151",
                "46572724", "25217561", "24672746", "35513144"]
        other = [{(x, y) for x, y in points if rows[y][x] == c} for c in "1234567"]
        assert valid(other)
        assert sorted(map(len, other)) == [8, 9, 9, 9, 9, 10, 10]
        print("q=8 Proposition 4.1 sizes:", sorted(map(len, other)))

    # Check the coordinate example and two corruptions using complete line counts.
    if q == 16:
        squares = [e]
        for _ in range(3):
            squares.append(mul(squares[-1], squares[-1]))
        assert squares == [8, 12, 15, 10]
        print("q=16 successive squares starting at e:", squares)
        p = (1, 0)
        shifted = [{(x ^ 1, y) for x, y in dilate(p, b, h)} for b in nonzero]
        shifted[0].add(origin)
        assert valid(shifted)
        print("q=16 shifted class 1:", sorted(shifted[0]))
        for b, arc in enumerate(shifted, 1):
            for x, y in arc - {origin}:
                assert (x == b if y == 0 else norm(x, y) == mul(b, y))
        shifted[0].remove(origin)
        assert not valid(shifted)
        shifted[0].add(origin)
        shifted[0].remove((1, 0))
        shifted[1].remove((2, 0))
        shifted[0].add((2, 0))
        shifted[1].add((1, 0))
        assert not valid(shifted)
        worst = max(len(a & line) for a in shifted for line in lines)
        assert worst == 3
        print("q=16 deletion and size-preserving swap rejected, swap maximum:", worst)
    print(f"q={q} lines={len(lines)} centers={len(h)} "
          f"small classes completed={len(h)*(q-2)} external centers rejected={q*q-len(h)}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for case in [(4, 7, 2), (8, 11, 1), (16, 19, 8), (32, 37, 1)]:
        check(*case)
