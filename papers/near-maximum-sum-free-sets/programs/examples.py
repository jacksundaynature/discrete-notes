"""Check maximality directly in the additive group, allowing repeated terms."""
from itertools import product


def require(condition):
    if not condition:
        raise ValueError("unexpected result")


def check(p, n, k, ell):
    t, remainder = divmod(p - 1, k + ell)
    require(remainder == 0 and all(p % d for d in range(2, p)))
    group = set(product(range(p), repeat=n))
    if n == 1:
        a = next(x for x in range(p) if ((k - ell)*x - ell*t + 1) % p == 0)
        points = {((a + i) % p,) for i in range(t + 1) if i not in (1, t - 1)}
        bad = ((a + 1) % p,)
        deficit = 1
    else:
        require(ell == 1)
        a = next(x for x in range(p) if ((k - 1)*x - t) % p == 0)
        points = set()
        for x in group:
            offset = (x[0] - a) % p
            lower = x[1] in (0, 1) and not any(x[2:])
            upper = x[1] > k or any(x[2:])
            if 0 < offset < t or (offset == 0 and lower) or (offset == t and upper):
                points.add(x)
        bad = ((a + t) % p, 1) + (0,)*(n - 2)
        deficit = k - 1

    def free(candidate):
        sums = {(0,)*n}
        for h in range(1, k + 1):
            sums = {tuple((u + v) % p for u, v in zip(x, y))
                    for x in sums for y in candidate}
            if h == ell:
                target = sums
        return sums.isdisjoint(target)

    require(len(points) == t*p**(n-1) - deficit)
    require(free(points))
    extensions = sum(free(points | {x}) for x in group - points)
    require(extensions == 0)
    require(bad not in points and not free(points | {bad}))
    smaller = points - {min(points)}
    require(free(smaller) and any(free(smaller | {x}) for x in group - smaller))
    print(p, n, k, ell, a, len(points), len(group - points), extensions)


print("p n k ell a size missing extensions")
for case in [(13, 2, 2, 1), (13, 2, 3, 1), (11, 2, 4, 1), (13, 2, 5, 1),
             (7, 3, 2, 1), (31, 1, 2, 1), (29, 1, 3, 1), (41, 1, 4, 1),
             (41, 1, 3, 2), (61, 1, 4, 2), (73, 1, 5, 3), (73, 1, 5, 4)]:
    check(*case)
print("Each addition control violated disjointness; each deletion allowed extension.")
