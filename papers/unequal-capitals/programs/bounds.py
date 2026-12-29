"""Integer enclosures for draw probabilities. Only the standard library is used."""

D = 10**14
A = {2: 3, 20: 2}
SYMMETRIC = (1, 48, 1)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def transition(k, weights, coefficients):
    # Arguments have denominator H. Clear all powers before rounding once.
    width = k - 1
    H = D * sum(weights)
    degree = max(coefficients)
    denominator = sum(coefficients.values()) * H**degree
    terms = [(t, c * D * H**(degree-t)) for t, c in coefficients.items()]

    def step(matrix, up):
        offset = denominator - 1 if up else 0
        out = []
        for row in matrix:
            # The current opponent becomes the mover. Endpoints give
            # success probabilities for that new mover of 1 and 0.
            values = [D] + [D-v for v in row] + [0]
            for i in range(width):
                argument = sum(w * values[i+s] for s, w in enumerate(weights))
                numerator = sum(c * argument**t for t, c in terms)
                out.append((numerator + offset) // denominator)
        return [out[i::width] for i in range(width)]

    return step


def le(left, right):
    return all(x <= y for r, s in zip(left, right) for x, y in zip(r, s))


def valid(step, a, b):
    return (all(0 <= x <= D for matrix in (a, b) for row in matrix for x in row)
            and le(step(b, True), a) and le(b, step(a, False)))


def shift(matrix, delta):
    return [[x + delta for x in r] for r in matrix]


def bounds(k, weights, coefficients, rounds):
    step = transition(k, weights, coefficients)
    lo = [[0]*(k-1) for _ in range(k-1)]
    hi = shift(lo, D)
    for _ in range(rounds):
        lo, hi = step(hi, False), step(lo, True)

    # Search for an inner pair. Only the checked inequalities certify it.
    a, b = lo, hi
    for count in range(101):
        if valid(step, a, b):
            break
        a, b = shift(step(b, True), 100), shift(step(a, False), -100)
    require(valid(step, a, b), "inner inequalities failed")
    require(le(lo, a) and le(b, hi), "inconsistent bounds")
    require(not valid(step, shift(a, -D//10000), b), "bad pair accepted")

    def interval(i, j):
        return b[i-1][j-1]-a[i-1][j-1], hi[i-1][j-1]-lo[i-1][j-1]

    return interval, count


def show(name, k, weights, law, rounds, sign):
    interval, count = bounds(k, weights, law, rounds)
    x, y = interval(1, 2), interval(2, 1)
    require(min(x[0], y[0]) > 0, "positive draws required")
    gap = x[0]-y[1] if sign == ">" else y[0]-x[1]
    require(gap > 0, "comparison failed")
    print(name, k, rounds, count, *x, *y, sign, gap)
    return interval


if __name__ == "__main__":
    print("scale", D)
    print("case k rounds inner_steps d12_lo d12_hi d21_lo d21_hi order gap_lo")
    for k in range(4, 13):
        d = show("A", k, SYMMETRIC, A, 1600, "<")
        require(d(1, 2)[1] < 26*D//1000 and d(2, 1)[0] > 28*D//1000,
                "uniform finite bounds failed")
    show("B", 4, (1, 94, 5), {2: 1, 15: 1}, 600, "<")
    show("C", 4, (0, 9, 1), {3: 3, 30: 7}, 600, "<")
    show("target3", 3, (1, 98, 1), A, 500, ">")
    d = show("binary", 3, (1, 36, 3), {2: 1}, 500, ">")
    table = {(1, 1): 982516861, (1, 2): 906997229,
             (2, 1): 716012057, (2, 2): 760068679}
    for (i, j), entry in table.items():
        lower, upper = d(i, j)
        center = entry * (D // 10**9)
        require(center - D//10**8 < lower <= upper < center + D//10**8,
                "Table 1 mismatch")
        print("binary", i, j, lower, upper)
    swapped = show("swapped", 3, (3, 36, 1), {2: 1}, 500, ">")
    require(swapped(1, 2)[0] > table[1, 2] * (D//10**9) + D//10**8, "weight swap undetected")
    # 1-(1-x)^3 is increasing but concave. Its signed expansion is exact.
    show("concave", 3, (1, 8, 1), {1: 3, 2: -3, 3: 1}, 500, "<")
    print("All shifted pairs rejected. Swapped weights fail the binary benchmark.")
