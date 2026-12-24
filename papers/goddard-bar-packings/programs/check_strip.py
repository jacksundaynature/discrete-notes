"""Checks a certificate for bars of m cells on windows of a x b cells (Section 7).

Usage: python3 check_strip.py ../data/certificate_5_13.txt
       python3 check_strip.py ../data/certificate_8_17.txt

Standard library only, integers only. For a legal window w let

  s(w) = D (q cov(w) - p a b)
         - sum over g in {id, LR, UD, LR UD} of
             H(first b-1 columns of gw) - H(last b-1 columns of gw)
           + V(first a-1 rows of gw)    - V(last a-1 rows of gw)
           + T(S(gw)) - T(TR S(gw)),       S(u) = first a columns of u.

The program lists all legal windows and checks s(w) >= 0. The first line of the
file gives m, a, b, D, p, q. Every other line has a table name, a pattern (row
after row) and a value. Tables are 0 for all patterns that are not listed.
"""
import random
import sys
from fractions import Fraction


def load(name):
    head, tables = None, {"H": {}, "V": {}, "T": {}}
    with open(name) as f:
        for line in f:
            if line.startswith("#"):
                head = {k: int(v) for k, v in (t.split("=") for t in line[1:].split())}
                continue
            table, pattern, value = line.split()
            assert pattern not in tables[table], "pattern listed twice"
            tables[table][pattern] = int(value)
    size = {"H": head["a"] * (head["b"] - 1), "V": (head["a"] - 1) * head["b"], "T": head["a"] ** 2}
    for name, table in tables.items():
        assert all(len(k) == size[name] for k in table), "pattern of wrong size"
    return head, tables


class Strip:
    def __init__(self, head):
        self.m, self.a, self.b, self.D, self.p, self.q = (head[k] for k in "mabDpq")
        assert self.a < self.m <= self.b  # so no column of a window can hold m empty cells
        self.hor = "abcdefgh"[: self.m]  # labels of a horizontal bar, left to right
        self.ver = self.hor.upper()      # labels of a vertical bar, top to bottom
        self.labels = "." + self.hor + self.ver
        self.lr = str.maketrans(self.hor, self.hor[::-1])
        self.ud = str.maketrans(self.ver, self.ver[::-1])
        self.tr = str.maketrans(self.hor + self.ver, self.ver + self.hor)

    @staticmethod
    def fits(x, y, bar):
        """May y follow x in the direction of the bar with these labels?"""
        if x in bar[:-1]:
            return y == bar[bar.index(x) + 1]
        return y not in bar[1:]

    def windows(self):
        gap = "." * self.m
        right = {x: [y for y in self.labels if self.fits(x, y, self.hor)] for x in self.labels}
        down = {x: [y for y in self.labels if self.fits(x, y, self.ver)] for x in self.labels}
        rows = list(self.labels)
        for _ in range(self.b - 1):
            rows = [r + x for r in rows for x in right[r[-1]]]
        rows = [r for r in rows if gap not in r]
        below = {}
        for r in rows:
            out = list(down[r[0]])
            for k in range(1, self.b):
                out = [o + x for o in out for x in down[r[k]] if x in right[o[-1]]]
            below[r] = [o for o in out if gap not in o]

        def extend(w):
            if len(w) == self.a:
                yield w
                return
            for x in below[w[-1]]:
                yield from extend(w + (x,))

        for r in rows:
            yield from extend((r,))

    def s(self, tables, w):
        H, V, T = tables["H"], tables["V"], tables["T"]
        a, b = self.a, self.b
        x = tuple(r[::-1].translate(self.lr) for r in w)
        images = (w, x, tuple(r.translate(self.ud) for r in w[::-1]), tuple(r.translate(self.ud) for r in x[::-1]))
        t = 0
        for g in images:
            t += H.get("".join([r[:-1] for r in g]), 0) - H.get("".join([r[1:] for r in g]), 0)
            if V:
                t += V.get("".join(g[:-1]), 0) - V.get("".join(g[1:]), 0)
            S = [r[:a] for r in g]
            t += T.get("".join(S), 0) - T.get("".join(map("".join, zip(*S))).translate(self.tr), 0)
        return self.D * (self.q * (a * b - "".join(w).count(".")) - self.p * a * b) - t


def standard_packing(m):
    """The packing by residues (c + m r) mod (m^2 + 1), as an N x N torus, N = m^2 + 1."""
    N = m * m + 1
    label = {t: chr(97 + t) for t in range(m)}
    label.update({m + m * t: chr(65 + t) for t in range(m)})
    assert len(label) == 2 * m  # the residues are different, so the bars are disjoint
    word = [label.get(n, ".") for n in range(N)]
    for step in (1, m):  # rows and columns have no m consecutive empty cells
        for n in range(N):
            assert any(word[(n + step * t) % N] != "." for t in range(m))
    return ["".join(word[(c + m * r) % N] for c in range(N)) for r in range(N)]


def random_packing(m, height, width, rng):
    grid = [["."] * width for _ in range(height)]
    places = [(first, [((r + (first == "A") * t) % height, (c + (first == "a") * t) % width) for t in range(m)])
              for first in "aA" for r in range(height) for c in range(width)]
    rng.shuffle(places)
    for first, cells in places:
        if all(grid[r][c] == "." for r, c in cells):
            for t, (r, c) in enumerate(cells):
                grid[r][c] = chr(ord(first) + t)
    return ["".join(r) for r in grid]


def mean_is_exact(strip, tables, grid):
    """Mean of s over all positions of the packing and of its transpose = D a b (q d - p)?"""
    total = number = 0
    smallest = None
    for G in (grid, ["".join(c).translate(strip.tr) for c in zip(*grid)]):
        h, w = len(G), len(G[0])
        for r in range(h):
            for c in range(w):
                v = strip.s(tables, tuple("".join(G[(r + i) % h][(c + j) % w] for j in range(strip.b)) for i in range(strip.a)))
                total += v
                number += 1
                smallest = v if smallest is None else min(smallest, v)
    d = Fraction(sum(x != "." for r in grid for x in r), len(grid) * len(grid[0]))
    return d, Fraction(total, number) == strip.D * strip.a * strip.b * (strip.q * d - strip.p), smallest


def main():
    head, tables = load(sys.argv[1])
    strip = Strip(head)
    p, q = strip.p, strip.q
    assert Fraction(p, q) == Fraction(2 * strip.m, strip.m ** 2 + 1)
    print("m = %d, windows %d x %d, bound %d/%d" % (strip.m, strip.a, strip.b, p, q))
    for name, table in tables.items():
        print("table %s: %d patterns, largest absolute value %d" % (name, len(table), max(map(abs, table.values()), default=0)))
    number = negative = 0
    smallest, tight = None, []
    for w in strip.windows():
        v = strip.s(tables, w)
        number += 1
        negative += v < 0
        smallest = v if smallest is None else min(smallest, v)
        if v == 0:
            tight.append(w)
    print("legal windows %d, minimum of s %d, windows with s = 0: %d, with s < 0: %d" % (number, smallest, len(tight), negative))

    d, exact, low = mean_is_exact(strip, tables, standard_packing(strip.m))
    print("packing of density %s: mean of s exact: %s, minimum %d" % (d, exact, low))
    ok = not negative and exact and d == Fraction(p, q)
    rng = random.Random(5)
    for _ in range(6):
        grid = random_packing(strip.m, rng.randint(2 * strip.m, 2 * strip.m + 6), rng.randint(2 * strip.m, 2 * strip.m + 6), rng)
        d, exact, low = mean_is_exact(strip, tables, grid)
        ok = ok and exact and low >= 0
        print("random packing %2d x %2d, density %s: mean of s exact: %s, minimum %d" % (len(grid), len(grid[0]), d, exact, low))
    print("RESULT:", "accepted" if ok else "REJECTED")

    # Controls: both changes must give violations.
    H = tables["H"]
    rejected = 0
    for w in tight[len(tight) // 2:]:
        k = "".join(r[:-1] for r in w)
        if k not in H:
            continue
        H[k] += 1
        if strip.s(tables, w) < 0:
            rejected = sum(strip.s(tables, x) < 0 for x in tight)
            print("control: H(%s) raised by 1: %d windows with s < 0 among the tight ones" % (k, rejected))
            H[k] -= 1
            break
        H[k] -= 1
    big = {k: {x: v * 10 ** 6 for x, v in t.items()} for k, t in tables.items()}
    strip.p, strip.q = p * 10 ** 6 + 1, q * 10 ** 6
    below = sum(strip.s(big, w) < 0 for w in tight[:50])
    print("control: bound raised by 1/%d: %d of 50 tight windows have s < 0" % (q * 10 ** 6, below))
    if not ok or rejected == 0 or below != 50:
        sys.exit(1)


if __name__ == "__main__":
    main()
