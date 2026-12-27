"""Exact tests for canonical graphical descent rows. Python 3.9+."""
from hashlib import sha256
from itertools import permutations
from math import factorial

Q = 1 << 32
MAX_N = 12
bracket = [(Q**i - 1) // (Q - 1) for i in range(2 * MAX_N + 2)]


def direct(n, thresholds):
    """Use the actual target letter as a one-based index."""
    limit = dict(enumerate(thresholds, 1))
    rows = [0] * (len(thresholds) + 1)
    for word in permutations(range(1, n + 1)):
        count = score = 0
        for i, a in enumerate(word):
            for j in range(i + 1, n):
                b = word[j]
                if a >= limit.get(b, n + 1):
                    if j == i + 1:
                        count += 1
                        score += j
                elif a > b:
                    score += 1
        rows[count] += Q**score
    return rows


def expand(n, thresholds, drop_shift=False):
    """Branch over subsets, with the extras processed in reverse."""
    r = n - len(thresholds)
    extra = [s - i for i, s in enumerate(thresholds, 1)][::-1]
    base = 1
    for i in range(1, r + 1):
        base *= bracket[i]
    rows = [0] * (len(extra) + 1)

    def visit(i, height, weight):
        if i == len(extra):
            rows[height] += weight
            return
        a = extra[i]
        visit(i + 1, height, weight * bracket[a + height])
        length = r + 1 - a + i - height
        shift = 0 if drop_shift else a + height
        visit(i + 1, height + 1, weight * bracket[length] * Q**shift)

    visit(0, 0, base)
    return rows


def carlitz(n, thresholds, denominator):
    """Evaluate the full parameter list and use a triangular dot product."""
    params = [i - sum(s <= i for s in thresholds) for i in range(1, n + 1)]
    series = []
    rows = []
    for d in range(len(thresholds) + 1):
        term = 1
        for a in params:
            term *= bracket[d + a]
        series.append(term)
        rows.append(sum(denominator[i] * series[d - i] for i in range(d + 1)))
    return rows


def determinant(a, b, c):
    return b * b - a * c


def validate(row):
    if not row or row != row[::-1] or min(row) <= 0:
        raise ValueError("support or symmetry")
    for triple in zip(row, row[1:], row[2:]):
        if determinant(*triple) <= 0:
            raise ValueError("strict log-concavity")


def agree(a, b):
    if a != b:
        raise ValueError("coefficient mismatch")


def reject(function, *args):
    try:
        function(*args)
    except ValueError as error:
        print("rejected", function.__name__, str(error))
        return
    raise RuntimeError("negative control accepted")


def check_factorial_example():
    """Recover the quotient in Section 2 from all permutations of six letters."""
    value = direct(6, (2, 6))[1]
    quotient, remainder = divmod(value, Q * bracket[2] * bracket[3] * bracket[4])
    agree(remainder, 0)
    coefficients = []
    while quotient:
        quotient, digit = divmod(quotient, Q)
        coefficients.append(digit)
    agree(coefficients, [1, 2, 3, 5, 5, 3, 2, 1])
    triple = coefficients[1:4]
    agree(determinant(*triple), -1)
    print("n=6 S=(2, 6) normalized row 1 divided by [4]!", coefficients)
    print("quotient triple", triple, "determinant", determinant(*triple))


def main():
    check_factorial_example()
    m = 2**60
    for row in ([1, 2, 2, 3, 2, 2, 1], [1, 0, 1], [m+1, m, m, m+1]):
        triple = row[1:4] if len(row) == 7 else row[:3]
        print("control determinant", determinant(*triple))
        reject(validate, row)
    reject(agree, direct(4, (2, 4)), expand(4, (2, 4), drop_shift=True))
    reject(agree, direct(4, (2, 4)), expand(4, (2, 3)))
    streams = {}
    sets = rows = triples = pairs = 0
    for n in range(1, MAX_N + 1):
        assert factorial(n) < Q
        denominator = [1]
        for power in range(n + 1):
            denominator = [a - Q**power * b for a, b in
                           zip(denominator + [0], [0] + denominator)]
        for mask in range(1 << (n - 1)):
            thresholds = tuple(i + 2 for i in range(n - 1) if mask & (1 << i))
            sets += 1
            stream = streams[n, mask] = bytearray()
            values = expand(n, thresholds)
            agree(values, carlitz(n, thresholds, denominator))
            if n <= 7:
                agree(values, direct(n, thresholds))
                pairs += factorial(n)
            total = 0
            for d, value in enumerate(values):
                assert value > 0
                coeff = []
                for _ in range(n * (n - 1) // 2 + 1):
                    value, digit = divmod(value, Q)
                    coeff.append(digit)
                assert value == 0
                total += sum(coeff)
                start = next(i for i, a in enumerate(coeff) if a)
                end = 1 + max(i for i, a in enumerate(coeff) if a)
                row = coeff[start:end]
                validate(row)
                rows += 1
                triples += max(0, len(row) - 2)
                stream.extend(bytes((n, mask % 256, mask // 256, d)))
                for a in coeff:
                    stream.extend(a.to_bytes(8, "little"))
                if (n, thresholds) in [(6, (2, 5)), (7, (2, 4, 6)), (5, (2, 3, 4, 5))]:
                    print(n, thresholds, d, start, row)
            assert total == factorial(n)
        print("through", n, "sets", sets, "rows", rows, "strict triples", triples)
    digest = sha256()

    def preorder(n, mask):
        digest.update(streams[n, mask])
        if n < MAX_N:
            preorder(n + 1, mask)
            preorder(n + 1, mask + (1 << (n - 1)))

    preorder(1, 0)
    print("permutation/set pairs", pairs)
    print("sha256", digest.hexdigest())
    assert digest.hexdigest() == "31742c65c2209017427a48a2ce7cf0ff3fdc213836504d8484d1d60986f234a4"


if __name__ == "__main__":
    main()
