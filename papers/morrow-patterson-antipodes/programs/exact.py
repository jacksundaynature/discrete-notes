"""Cramer's rule in Z[sqrt(5)] for degree two, after scaling the coordinates."""
from itertools import permutations

# Pairs encode a + b sqrt(5).
def mul(x, y):
    a, b = x
    c, d = y
    return a*c + 5*b*d, a*d + b*c


def sign(x):
    a, b = x
    if a*b < 0:
        return sign((a*a - 5*b*b, 0)) * sign((a, 0))
    return (a+b > 0) - (a+b < 0)


def det(rows):
    u = v = 0
    for p in permutations(range(6)):
        inv = sum(p[i] > p[j] for i in range(6) for j in range(i))
        term = ((-1)**inv, 0)
        for row, col in zip(rows, p):
            term = mul(term, row[col])
        u += term[0]
        v += term[1]
    return u, v


def row(x, y):
    return [(1, 0), (x, 0), y, (x*x, 0), mul((x, 0), y), mul(y, y)]


def require(ok):
    if not ok:
        raise ValueError("exact check failed")


def run():
    # X = sqrt(2) x and Y = 4y. Order by column, then decreasing Y.
    rows = [row(x, y) for x in (1, 0, -1)
            for y in ([(-1, 1), (-1, -1)] if x else [(1, 1), (1, -1)])]
    den = det(rows)
    require(sign(den) != 0)

    def evaluate(r):
        weights = []
        for i in range(6):
            num = det(rows[:i] + [r] + rows[i+1:])
            weights.append(mul(num, (den[0], -den[1])))
        norm = mul(den, (den[0], -den[1]))[0]
        if norm < 0:
            weights = [(-a, -b) for a, b in weights]
        return weights, abs(norm)

    for i, r in enumerate(rows):
        vals, scale = evaluate(r)
        require(vals == [(scale * (i == j), 0) for j in range(6)])
    print("cardinal matrix: identity (6 by 6)")
    for y, target, pattern in [((1, 0), (40, 10), "+-+++-"),
                               ((-1, 0), (0, 20), "+--++-"),
                               ((1, 1), (40, 0), "00+000"),
                               ((-1, -1), (80, 8), "-+++-+")]:
        weights, scale = evaluate(row(0, y))
        signs = ''.join('0+-'[sign(w)] for w in weights)
        total = tuple(sum(sign(w)*w[i] for w in weights) for i in range(2))
        require(mul(total, (40, 0)) == mul(target, (scale, 0)))
        print("4y =", y, "signs", signs, "40 lambda =", target)
        require(signs == pattern)
        if y[1] == 0:
            require(sum(a for a, b in weights) == scale and sum(b for a, b in weights) == 0)
            require(total != (scale, 0))
    print("rejected: signed sum in place of absolute sum at both rational points")


if __name__ == "__main__":
    run()
