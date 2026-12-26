"""General position for alpha = 1/2 (Theorem 2 of the paper): every point is doubled.

The family of check.py (generic points) is scaled by 10^12 and each point p is replaced by
two points close to p, on opposite sides of the designated hyperplane through p.
Exact integers. Every hyperplane through d of the new points is examined: a hyperplane
that splits given sets can be translated and then turned about the points it contains,
without any point crossing it, until it passes through d independent points.

usage: python3 doubled.py [same-side | far]        (broken versions)
"""
import itertools, random, sys

sys.argv, ARG = sys.argv[:1], (sys.argv[1] if len(sys.argv) > 1 else "")
from check import family, normal, sides, bisected

SCALE = 10 ** 12


def run(n, d, k, seed=0):
    rng = random.Random(seed)
    A, pts = family(n, d, k, False, rng)
    off = SCALE * 10 ** 7 if ARG == "far" else 10 ** 4
    new = []
    for i, p in pts:
        for sign in (1, -1):
            q = [SCALE * x + rng.randint(-100, 100) * (off // 10 ** 4) for x in p]
            q[-1] = SCALE * p[-1] + (1 if ARG == "same-side" else sign) * off + rng.randint(-100, 100)
            # the designated hyperplane is x_d = j x_1 + j^2 (scaled): keep x_1 exact up to 100 units
            q[0] = SCALE * p[0] + rng.randint(-100, 100)
            new.append((i, tuple(q)))
    bad = 0
    for j, cols in enumerate(A, 1):
        if len(cols) == k:
            a = [-j] + [0] * (d - 2) + [1]
            s = sides(a, -SCALE * j * j, new, n)
            bad += not (set(cols) <= set(bisected(s)) and all(s[c][1] == 0 for c in cols))
    most = on = 0
    for sub in itertools.combinations(range(len(new)), d):
        a, c = normal([new[t][1] for t in sub])
        assert any(a)
        s = sides(a, c, new, n)
        most = max(most, len(bisected(s)))
        on = max(on, sum(r[1] for r in s))
    size = sorted({sum(1 for i, _ in new if i == c) for c in range(n)})
    ok = bad == 0 and most == k and on == d
    print(f"d={d} k={k} n={n} set_size={size} points={len(new)} tuples_not_split={bad} "
          f"max_classes_split={most} max_points_on_a_hyperplane={on} {'OK' if ok else 'FAIL'}", flush=True)


if __name__ == "__main__":
    print("mode:", ARG or "none")
    for n, d, k in ((4, 2, 3), (5, 2, 3), (6, 2, 3), (7, 2, 3), (6, 2, 4), (5, 3, 4), (6, 3, 4), (6, 3, 5), (6, 4, 5)):
        if ARG and n > 5:
            continue
        run(n, d, k)
