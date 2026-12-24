"""Tests and controls for check_all_m.py and for the counting in Section 6.

Usage: python3 test_all_m.py ../data/certificate_all_m.txt     (standard library only)

1. The inequality f >= 0 is checked by enumeration for some m > 10, without the induction.
2. On periodic maximal packings: every step of every strip obeys the rules of Section 4,
   and the sum of f over the packing and its transpose is exactly 6 D T.
3. On squares cut out of these packings: the error terms of Section 6 hold.
4. Controls: changed certificates and a stronger bound must be rejected.
"""
import random
import sys

from check_all_m import Check, TR, column_ok, key, load, lr, row_next, row_states, tr, ud


def draw(m, height, width, bars):
    grid = [["."] * width for _ in range(height)]
    for d, cells in bars:
        for t, (r, c) in enumerate(cells):
            assert grid[r][c] == "."
            grid[r][c] = ("<" if t == 0 else ">" if t == m - 1 else "=") if d == "H" else ("^" if t == 0 else "v" if t == m - 1 else "|")
    return grid


def places(m, height, width):
    return [(d, tuple(((r + (d == "V") * t) % height, (c + (d == "H") * t) % width) for t in range(m)))
            for d in "HV" for r in range(height) for c in range(width)]


def standard(m):
    N = m * m + 1
    return draw(m, N, N, [b for b in places(m, N, N) if (b[1][0][1] + m * b[1][0][0]) % N == (0 if b[0] == "H" else m)])


def sparse(m, height, width, rng, tries):
    """A random maximal packing; then small boxes are emptied and filled again, never with more bars."""
    at, owner = {}, {}
    for b in places(m, height, width):
        for x in b[1]:
            at.setdefault(x, []).append(b)

    def fill(candidates):
        rng.shuffle(candidates)
        new = []
        for b in candidates:
            if all(x not in owner for x in b[1]):
                new.append(b)
                owner.update((x, b) for x in b[1])
        return new

    bars = set(fill(places(m, height, width)))
    for _ in range(tries):
        a, b, s = rng.randrange(height), rng.randrange(width), rng.randint(1, m)
        box = [((a + i) % height, (b + j) % width) for i in range(s) for j in range(s)]
        old = {owner[x] for x in box if x in owner}
        cells = sorted(x for bar in old for x in bar[1])
        for x in cells:
            del owner[x]
        new = fill(sorted({bar for x in cells for bar in at[x]}))
        if len(new) > len(old):
            for bar in new:
                for x in bar[1]:
                    del owner[x]
            for bar in old:
                owner.update((x, bar) for x in bar[1])
        else:
            bars = (bars - old) | set(new)
    return draw(m, height, width, sorted(bars))


def transpose(grid):
    return [[TR[x] for x in column] for column in zip(*grid)]


def tables(check, m, grid):
    """For each position of a periodic packing: f of the step in the strip of the rows r, r+1, r+2, and the cost of row r."""
    M, h, w = m - 1, len(grid), len(grid[0])
    state = []
    for line in grid:
        start = next(c for c in range(w) if line[c] != ".")
        x, row = None, [None] * w
        for z in range(2 * w):  # the clocks are correct in the second round
            c = (start + z) % w
            a, p = line[c], line[c - 1]
            if a == ".":
                x = x - 1 if p == "." and x is not None else M - 1
                assert x >= 0, "not maximal"
            elif a == "<":
                x = M
            elif a in "=>":
                x = x - 1 if x is not None else None
            else:
                x = None
            row[c] = p, a, x
        state.append(row)
    cost = [[None] * w for _ in range(h)]
    for r in range(h):
        for c in range(w):
            q = state[r][(c + 1) % w]
            fit = [t for t in row_next(state[r][c], M) if t[0] == q[1]]
            assert len(fit) == 1 and fit[0][1] == q[2], "a step breaks the rules"
            cost[r][c] = fit[0][2]
    f = [[None] * w for _ in range(h)]
    for r in range(h):
        for c in range(w):
            a = [state[(r + i) % h][c] for i in range(3)]
            b = [state[(r + i) % h][(c + 1) % w] for i in range(3)]
            n = "".join(t[1] for t in b)
            assert column_ok(n)
            f[r][c] = check.f("".join(t[0] for t in a), "".join(t[1] for t in a), tuple(t[2] for t in a), n,
                              tuple(t[2] for t in b), sum(cost[(r + i) % h][c] for i in range(3)), M)
    return f, cost


def main():
    certificate = load(sys.argv[1])
    check = Check(certificate)
    D = check.D
    for m in (11, 12, 13, 14, 16):
        result = check.enumerate(m - 1)
        print("m = %d by enumeration: %d steps, minimum of f %d, f = 0: %d, f < 0: %d" % ((m,) + result), flush=True)
        assert result[3] == 0, "a step with f < 0"

    a, b = check.bounds()
    rng = random.Random(7)
    packings = squares = 0
    worst = 0.0
    for m in range(5, 13):
        M = m - 1
        grids = [standard(m)] + [sparse(m, rng.randint(2 * m, 3 * m), rng.randint(2 * m, 3 * m), rng, t) for t in (0, 300, 1500)]
        for grid in grids:
            h, w = len(grid), len(grid[0])
            bars = sum(x in "<^" for r in grid for x in r)
            T = (m * m + 1) * bars - 2 * h * w
            f, cost = tables(check, m, grid)
            f2, cost2 = tables(check, m, transpose(grid))
            assert min(map(min, f)) >= 0 and min(map(min, f2)) >= 0 and T >= 0
            assert sum(map(sum, f)) + sum(map(sum, f2)) == 6 * D * T
            assert sum(map(sum, cost)) + sum(map(sum, cost2)) == 2 * T
            packings += 1
            for _ in range(25):
                N, r0, c0 = rng.randint(1, 4 * m), rng.randrange(h), rng.randrange(w)
                Q = [(r0 + i, c0 + j) for i in range(N) for j in range(N)]
                X = sum(grid[r % h][c % w] != "." for r, c in Q)
                main_term = (m * m + 1) * X - 2 * m * N * N  # times 2 / m
                s = sum(cost[r % h][c % w] + cost2[c % w][r % h] for r, c in Q)
                assert abs(m * s - 2 * main_term) <= 14 * m * M * N
                worst = max(worst, abs(m * s - 2 * main_term) / (m * M * N))
                s = sum(f[r % h][c % w] + f2[c % w][r % h] for r, c in Q)
                assert abs(m * s - 6 * D * main_term) <= m * M * N * (66 * D + 4 * (a + b))
                squares += 1
    print("%d periodic packings, m = 5 to 12: rules obeyed, f >= 0, sum of f = 6 D T" % packings)
    print("%d squares cut out: both error estimates hold; largest error of the cost %.2f M N (allowed 14 M N)" % (squares, worst))

    # Controls at m = 6.
    D, phi, Phi = certificate
    tight = [e for e in check.steps(5) if check.f(*e, 5) == 0]
    pattern = lambda e: "".join(e[0][r] + e[1][r] + e[3][r] for r in range(3))
    p = next(pattern(e) for e in tight if phi.get(pattern(e), (0, 0)) != (0, 0))
    changed = dict(phi)
    for q, sign in ((p, -1), (tr(p), 1)):
        for x in {q, lr(q), ud(q), lr(ud(q))}:
            changed[x] = phi[x][0], phi[x][1] + sign
    one = Check((D, changed, Phi)).enumerate(5)[3]
    print("control: phi changed by 1 on one pattern and its images: %d steps with f < 0 for m = 6" % one)
    e = next(e for e in tight if key(*e[:3]) != key(e[1], e[3], e[4]))
    k = key(*e[:3])
    v = Phi[k]
    two = Check((D, phi, {**Phi, k: (v[0] - 1,) + v[1:]})).enumerate(5)[3]
    print("control: one constant c0 lowered by 1: %d steps with f < 0 for m = 6" % two)
    other = Check((D, phi, {**Phi, k: (v[0] + 5, v[1] - 1) + v[2:]}))
    three = other.compare(10)[2]
    print("control: one coefficient cM lowered by 1, c0 raised by 5: %d steps with f < 0 for m = 6, %d negative comparisons" % (other.enumerate(5)[3], three))
    four = sum(check.f(*e, 5) < 1 for e in check.steps(5))
    print("control: D cost lowered by 1 in every step: %d steps with f < 0 for m = 6" % four)
    assert min(one, two, three, four) > 0
    print("RESULT: all tests passed")


if __name__ == "__main__":
    main()
