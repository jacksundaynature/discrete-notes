"""Integer bounds for the norms of tensor Bernstein coefficients."""
from math import comb, factorial

D = 1 << 112


def cheb(m, x):
    # D^k U_k(x/D), 0 <= k <= m
    v = [1, 2*x]
    for k in range(2, m+1):
        v.append(2*x*v[-1] - D*D*v[-2])
    return v


def roots(m):
    def value(t):
        return cheb(m-1, t)[-1]

    # Avoid endpoints at roots, including the middle root.
    grid = [j*(D//512) for j in range(-511, 512, 2)]
    vals = [value(x) for x in grid]
    assert 0 not in vals
    intervals = [(x, y) for x, y, u, v in zip(grid, grid[1:], vals, vals[1:])
                 if u*v < 0]
    assert len(intervals) == m-1
    out = []
    for lo, hi in reversed(intervals):
        sign = value(lo) > 0
        while hi-lo > 1:
            mid = (lo+hi)//2
            t = value(mid)
            if t == 0:
                lo = hi = mid
            elif (t > 0) == sign:
                lo = mid
            else:
                hi = mid
        assert value(lo)*value(hi) <= 0
        out.append(lo)
    return out


def transform(n, r):
    # U_k((r+t)/2) in powers of t, then factorial-scaled Bernstein form.
    powers = [[1], [r, 1]]
    for k in range(2, n+1):
        p = powers[-1] + [0]
        q = powers[-2] + [0, 0]
        powers.append([r*p[i] + (p[i-1] if i else 0) - q[i]
                       for i in range(k+1)])
    f = factorial(n)
    return [[sum(c*comb(i, h)*(f//comb(n, h)) for h, c in enumerate(poly))
             for poly in powers] for i in range(n+1)]


def certify(n):
    a, b = n+2, n+3
    f = factorial(n)
    coords = range(-2, 2)
    B = {r: transform(n, r) for r in coords}
    xs, ys = roots(a), roots(b)
    scores = {(r, s): [[0]*(n+1) for _ in range(n+1)]
              for r in (0, 1) for s in coords}
    top = 0
    for i, x in enumerate(xs, 1):
        u = cheb(n, x)
        for j, y in enumerate(ys, 1):
            if (i+j) % 2 == 0:
                continue
            v = cheb(n, y)
            weight = 8*(D*D-x*x)*(D*D-y*y)
            row = [[u[k]*v[l]*D**(n-k-l) for l in range(n+1-k)]
                   for k in range(n+1)]
            top += weight*f*f*abs(sum((k+1)*(l+1)*c for k, line in enumerate(row)
                                      for l, c in enumerate(line)))
            for r in (0, 1):
                for h, coeff in enumerate(B[r]):
                    tmp = [sum(coeff[k]*row[k][l] for k in range(n+1-l))
                           for l in range(n+1)]
                    for s in coords:
                        dest = scores[r, s][h]
                        for t, vec in enumerate(B[s]):
                            dest[t] += weight*abs(sum(c*d for c, d in zip(tmp, vec)))
    assert scores[1, 1][n][n] == top
    others = max(val for (r, s), box in scores.items() for h, line in enumerate(box)
                 for t, val in enumerate(line) if (r, s, h, t) != (1, 1, n, n))
    den = a*b*D**(n+4)*f*f
    assert abs(scores[1, -2][n][0] - (n+1)*den)*10**12 < den
    gap = top-others
    assert gap > den if n < 20 else gap < -den
    print(n, top*10**6//den, gap*10**6//den, "PASS" if gap > 0 else "REJECT")


if __name__ == "__main__":
    print("n  upper_x1e6_floor  gap_x1e6_floor  test")
    for degree in range(2, 21, 2):
        certify(degree)
