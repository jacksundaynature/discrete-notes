"""Enclose the unscaled right Robin residual using rational power series."""
from fractions import Fraction as F
from functools import lru_cache


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def reject(ok, label):
    if ok:
        raise ArithmeticError("false control passed: " + label)
    print("rejected:", label)


@lru_cache(None)
def series(r, length, d):
    # Sum terms of parity d. Bound the absolute tail from the first omitted term.
    x = r * length**2
    term = length**d
    total = F(0)
    for j in range(24):
        total += term
        degree = 2*j + d
        term *= x / ((degree+1)*(degree+2))
    ratio = abs(x) / ((49+d)*(50+d))
    require(ratio < 1, "tail bound")
    error = abs(term) / (1-ratio)
    return total-error, total+error


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def mul(x, y):
    products = [a*b for a in x for b in y]
    return min(products), max(products)


def step(u, v, r, length):
    co = series(r, length, 0)
    si = series(r, length, 1)
    return add(mul(co, u), mul(si, v)), add(mul((r, r), mul(si, u)), mul(co, v))


def residual(k, q, a, b, h, kap=4, c=F(1, 2)):
    lam = (k*k + q) / kap
    u, v = (F(1), F(1)), (F(b), F(b))
    for m, length in [(-1, a), (kap, c), (-1, 1-c-a)]:
        u, v = step(u, v, q-lam*m, length)
    return add(v, mul((h, h), u))


def bracket(q, a, b, h):
    # kc < pi on this entire search grid.
    low, high = 0, 62000
    def sign(j):
        left, right = residual(F(j, 10000), q, a, b, h)
        require(left > 0 or right < 0, "unresolved residual")
        return 1 if left > 0 else -1
    require(sign(low) == 1 and sign(high) == -1, "outer signs")
    while high-low > 1:
        mid = (high+low)//2
        if sign(mid) > 0:
            low = mid
        else:
            high = mid
    require(sign(low) == 1 and sign(high) == -1, "final signs")
    return low


def run():
    places = [F(i, 16) for i in range(9)]
    for b, h, q, winners in [(3, 9, 1, [2]), (3, 9, 5, [0]),
                             (9, 3, 5, [8]), (3, 3, 1, [4]),
                             (3, 3, 6, [0, 8]), (0, 0, 1, [0, 8]),
                             (0, 9, 0, [0])]:
        roots = [bracket(q, a, b, h) for a in places]
        print("B H q =", b, h, q, "lower integers =", *roots)
        best = [i for i, j in enumerate(roots) if j == min(roots)]
        require(best == winners, "unexpected grid minimum")
        require(all(roots[i] > min(roots)+1 for i in range(9) if i not in best),
                "brackets overlap")
        if b == h:
            require(roots == roots[::-1], "reflection")
        if (b, h, q) == (3, 9, 1):
            reject(roots[0] <= roots[2], "left endpoint at low potential")
        if (b, h, q) == (3, 9, 5):
            reject(roots[4] <= roots[0], "centre at high potential")
    print("Every bracket for 10000 k has width 1 and signs +,-.")
    for q, a, j in [(1, F(0), 5767), (1, F(3, 8), 5265),
                    (12, F(0), 6190), (12, F(3, 8), 6224)]:
        left = residual(F(j, 1000), q, a, 6, 12, 2, F(1, 4))
        right = residual(F(j+1, 1000), q, a, 6, 12, 2, F(1, 4))
        require(left[0] > 0 > right[1], "second geometry")
        print("B H q a =", 6, 12, q, a, "1000 k between", j, j+1)


if __name__ == "__main__":
    run()
