"""Checks the identities of Section 3 on periodic maximal packings.

Usage: python3 check_contacts.py

Standard library only, integers only. A packing lives on a torus of height x width
cells. For each packing the program counts bars, contacts, the deficiency delta, the
components of the graph of long sides, and asserts
  T = M contacts + delta - 2 M bars = (m^2 + 1) bars - 2 cells               (Proposition 1)
  T = M sum (c(K) - v(K)) + M eps + delta, c(K) >= v(K) - 1                   (Lemma 2, Proposition 3)
"""
import random


def places(m, height, width):
    return [(d, tuple(((r + (d == "V") * t) % height, (c + (d == "H") * t) % width) for t in range(m)))
            for d in "HV" for r in range(height) for c in range(width)]


def statistics(m, height, width, bars):
    M = m - 1
    owner = {}  # cell -> (number of the bar, position in the bar)
    for i, (_, cells) in enumerate(bars):
        for t, x in enumerate(cells):
            assert x not in owner, "bars overlap"
            owner[x] = i, t
    contacts = eps = delta = 0
    side = {(i, e): [] for i in range(len(bars)) for e in (1, -1)}
    for r in range(height):
        for c in range(width):
            for d, y in (("H", (r, (c + 1) % width)), ("V", ((r + 1) % height, c))):
                if (r, c) not in owner or y not in owner:
                    continue
                (i, s), (j, t) = owner[r, c], owner[y]
                if i == j and bars[i][0] == d and t == s + 1:
                    continue  # inside a bar; a bar may touch its own translate, which is a contact
                contacts += 1
                first, second = bars[i][0] != d, bars[j][0] != d  # does the contact lie on a long side?
                if first:
                    side[i, 1].append((j, -1) if second else None)
                if second:
                    side[j, -1].append((i, 1) if first else None)
                eps += not first and not second
    lines = [[(r, c) for c in range(width)] for r in range(height)] + [[(r, c) for r in range(height)] for c in range(width)]
    for line in lines:
        full = [x in owner for x in line]
        assert any(full), "not maximal"
        start, run = full.index(True), 0
        for k in range(1, len(line) + 1):
            if full[(start + k) % len(line)]:
                if run:
                    assert run <= M, "not maximal"
                    delta += M - run
                run = 0
            else:
                run += 1
    T = M * contacts + delta - 2 * M * len(bars)
    assert T == (m * m + 1) * len(bars) - 2 * height * width
    seen, bad, surplus = set(), 0, 0
    for x in side:
        if x in seen:
            continue
        seen.add(x)
        stack, v, twice = [x], 0, 0
        while stack:
            y = stack.pop()
            v += 1
            assert side[y], "a long side without contact"
            for z in side[y]:
                twice += 2 if z is None else 1
                if z is not None and z not in seen:
                    seen.add(z)
                    stack.append(z)
        assert twice % 2 == 0 and twice // 2 >= v - 1
        if twice // 2 == v - 1:
            bad += 1
        else:
            surplus += twice // 2 - v
    assert T == M * (surplus - bad + eps) + delta and bad <= len(bars)
    return dict(cells=height * width, bars=len(bars), contacts=contacts, T=T, bad=bad, surplus=surplus, eps=eps, delta=delta)


def random_packing(m, height, width, rng):
    used, bars, order = set(), [], places(m, height, width)
    rng.shuffle(order)
    for bar in order:
        if used.isdisjoint(bar[1]):
            used.update(bar[1])
            bars.append(bar)
    return bars


def packing_by_residues(m, N, step, horizontal, vertical):
    return [bar for bar in places(m, N, N)
            if (bar[1][0][1] + step * bar[1][0][0]) % N in (horizontal if bar[0] == "H" else vertical)]


def sparse_packings(m, height, width, seed, steps):
    """Packings with few bars: empty a small box, fill it again, mostly keep changes that do not add bars."""
    rng = random.Random(seed)
    at = {}
    for bar in places(m, height, width):
        for x in bar[1]:
            at.setdefault(x, []).append(bar)
    owner = {}

    def fill(candidates):
        rng.shuffle(candidates)
        new = []
        for bar in candidates:
            if all(x not in owner for x in bar[1]):
                new.append(bar)
                for x in bar[1]:
                    owner[x] = bar
        return new

    bars = set(fill(places(m, height, width)))
    for k in range(steps):
        r0, c0, size = rng.randrange(height), rng.randrange(width), rng.randint(1, m)
        box = [((r0 + i) % height, (c0 + j) % width) for i in range(size) for j in range(size)]
        old = {owner[x] for x in box if x in owner}
        cells = sorted(x for bar in old for x in bar[1])
        for x in cells:
            del owner[x]
        new = fill(sorted({bar for x in cells for bar in at[x]}))  # sorted: the run does not depend on hashing
        if len(new) > len(old) and rng.random() > 0.02:
            for bar in new:
                for x in bar[1]:
                    del owner[x]
            for bar in old:
                for x in bar[1]:
                    owner[x] = bar
        else:
            bars = (bars - old) | set(new)
        if k % 20 == 0:
            yield sorted(bars)


def main():
    rng, number = random.Random(1), 0
    for m in range(3, 9):
        for _ in range(40):
            h, w = rng.randint(2 * m, 5 * m), rng.randint(2 * m, 5 * m)
            statistics(m, h, w, random_packing(m, h, w, rng))
            number += 1
    print("random packings, m = 3 to 8: %d checked" % number)
    number = bad = 0
    for m in range(3, 8):
        k = b = 0
        for seed, (h, w) in enumerate([(2 * m, 2 * m + 3), (2 * m + 1, 3 * m), (3 * m, 3 * m + 2)]):
            for bars in sparse_packings(m, h, w, seed, 1500):
                k += 1
                b += statistics(m, h, w, bars)["bad"]
        print("sparse packings, m = %d: %d checked, %d bad chains in total" % (m, k, b))
        number += k
        bad += b
    print("sparse packings: %d checked, %d bad chains in total" % (number, bad))
    print("m = 3, density 24/41:", statistics(3, 82, 82, packing_by_residues(3, 82, 59, {3, 9, 15, 21, 28, 36, 50, 64, 72, 79}, {8, 25, 41, 58, 70, 78})))
    for m in (4, 5):
        N = m * m + 1
        print("m = %d, density %d/%d:" % (m, 2 * m, N), statistics(m, N, N, packing_by_residues(m, N, m, {0}, {m})))
    # A torus as small as one bar: each bar touches its own translate. T must scale with the area.
    for N in (3, 6):
        full = [bar for bar in places(3, N, N) if bar[0] == "H" and bar[1][0][1] % 3 == 0]
        print("m = 3, all cells covered, %d x %d:" % (N, N), statistics(3, N, N, full))
    # Control: a packing that is not maximal must be refused.
    bars = packing_by_residues(4, 17, 4, {0}, {4})
    refused = 0
    for i in range(len(bars)):
        try:
            statistics(4, 17, 17, bars[:i] + bars[i + 1:])
        except AssertionError:
            refused += 1
    print("control: one bar removed, refused in %d of %d cases" % (refused, len(bars)))
    assert refused == len(bars), "a control was not refused"


if __name__ == "__main__":
    main()
