"""Planar family of Theorem 4 of the paper, any alpha = a/b in (0, 1/2]: nested circles. Exact integer arithmetic.

Every k colour classes are to have a common alpha-splitting line, and no line may
alpha-split more than k+1 classes. Every line through two points is examined: the lines
that split a given set of classes, if there are any, include such a line: translate a
splitting line until it meets a point, then turn it about that point until it meets another.

usage: python3 scales.py [same-scale | common-transition]     (broken versions)
"""
import itertools, math, random, sys

MODE = sys.argv[1] if len(sys.argv) > 1 else ""


def build(n, k, a, b, seed=0):
    rng = random.Random(seed)
    tuples = list(itertools.combinations(range(n), k))
    t = math.comb(n - 1, k - 1)                 # bumps per colour
    s = t + 1                                   # points needed on each closed side
    N = (s * b) // a                            # ceil(a N / b) = s
    assert -(-a * N // b) == s and N >= 2 * s
    theta = {A: (j + 0.5) / len(tuples) * math.pi / 2 for j, A in enumerate(tuples)}
    eps = math.pi / 8 / len(tuples)
    pts = []
    scale = 10 ** 9
    for i in range(n):
        word = []                               # (angle of the normal, +1 or -1)
        for A in tuples:
            if i in A:
                word += [(theta[A] - eps, 1), (theta[A] + eps, -1)]
        tau = math.pi / 2 + (0.5 if MODE == "common-transition" else (i + 0.5) / n) * math.pi / 2
        L = N - 2 * s + 2
        for j in range(L):
            word.append((tau + j * (math.pi / 8 / n) / L, 1))
        assert len(word) == N
        r = scale if MODE == "same-scale" else scale * 10 ** (4 * i)
        for phi, sign in word:
            psi = phi + sign * math.pi / 2
            pts.append((i, round(r * math.cos(psi)) + rng.randint(-50, 50),
                        round(r * math.sin(psi)) + rng.randint(-50, 50)))
    return tuples, theta, pts, N, s


def counts(a, b, c, pts, n):
    s = [[0, 0, 0] for _ in range(n)]
    for i, x, y in pts:
        v = a * x + b * y + c
        s[i][(v > 0) - (v < 0) + 1] += 1
    return s


def check(n, k, a, b):
    tuples, theta, pts, N, s = build(n, k, a, b)

    def split(table):
        return [i for i, (lo, on, hi) in enumerate(table) if lo + on >= s and hi + on >= s]

    bad = 0
    for A in tuples:
        u = (round(10 ** 12 * math.cos(theta[A])), round(10 ** 12 * math.sin(theta[A])))
        bad += not set(A) <= set(split(counts(u[0], u[1], 0, pts, n)))
    most = collinear = 0
    for (_, x1, y1), (_, x2, y2) in itertools.combinations(pts, 2):
        A, B, C = y1 - y2, x2 - x1, x1 * y2 - x2 * y1
        table = counts(A, B, C, pts, n)
        collinear += sum(r[1] for r in table) > 2
        most = max(most, len(split(table)))
    ok = bad == 0 and most <= k + 1 and collinear == 0
    print(f"alpha={a}/{b} n={n} k={k} set_size={N} needed_per_side={s} points={len(pts)} "
          f"tuples_not_split={bad} max_classes_split={most} lines_with_3_points={collinear} "
          f"{'OK' if ok else 'FAIL'}", flush=True)


if __name__ == "__main__":
    print("mode:", MODE or "none")
    for a, b in ((1, 2), (1, 3), (1, 5), (2, 5)):
        for n, k in ((5, 2), (7, 2), (5, 3), (6, 3)):
            check(n, k, a, b)
    if not MODE:
        check(8, 2, 1, 2)
        check(8, 3, 1, 2)
