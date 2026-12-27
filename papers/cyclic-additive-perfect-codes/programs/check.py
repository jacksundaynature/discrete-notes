"""Check the three binary spaces using only Python integer operations."""
from math import factorial, gcd, prod


def require(ok, label):
    if not ok:
        raise ValueError(label)


def multiples(d, modulus):
    """Successive powers of the residue of t, certifying a field."""
    size = 1 << d
    require(modulus.bit_length() == d + 1, "modulus degree")
    x = 1
    powers = []
    for _ in range(size - 1):
        powers.append(x)
        x <<= 1
        if x >= size:
            x ^= modulus
    require(x == 1 and sorted(powers) == list(range(1, size)), "power cycle")
    return powers


def combination(basis, mask):
    x = 0
    for j, b in enumerate(basis):
        if mask >> j & 1:
            x ^= b
    return x


def small():
    powers = multiples(12, 0x1053)
    logs = {v: i for i, v in enumerate(powers)}
    print("Order tests", [powers[4095 // p] for p in (3, 5, 7, 13)])
    basis = (1, 2, 116, 300)
    values = [combination(basis, i) for i in range(1, 16)]
    exponents = [logs[x] % 15 for x in values]
    print("Nonzero masks in order", values)
    print("Norm exponents", exponents)
    require(sorted(exponents) == list(range(15)), "small norm")

    # Advance all columns of a block by multiplying by t one step at a time.
    # No discrete logarithms enter this enumeration.
    def syndromes(step):
        block = list(basis)
        found = {0}
        for _ in range(273):
            found.update(combination(block, i) for i in range(1, 16))
            for _ in range(step):
                block = [(x << 1) ^ (0x1053 if x & 2048 else 0) for x in block]
        require(block == list(basis), "shift closure")
        return len(found) - 1

    print("Multiplier", powers[15])
    for step, expected in [(15, 4095), (45, 1365)]:
        count = syndromes(step)
        print("Step", step, "distinct nonzero syndromes", count)
        require(count == expected, "syndrome count")

    # Include zero and all dependent choices of the four powers.
    successes = 0
    for z in range(4096):
        v = [1] + [powers[(j * logs[z]) % 4095] if z else 0 for j in (1, 2, 3)]
        images = {logs.get(combination(v, i), -1) % 15
                  for i in range(1, 16) if combination(v, i)}
        successes += len(images) == 15
    print("Power bases accepted out of 4096", successes)
    require(successes == 0, "power basis search")


def tower(k, modulus, h):
    q = 1 << k
    m = len(h) - 1
    print("Tower", k, m)
    powers = multiples(k, modulus)
    log = {v: i for i, v in enumerate(powers)}
    times = [[powers[(log[a] + log[b]) % (q - 1)] if a and b else 0
              for b in range(q)] for a in range(q)]
    require(h[-1] == 1 and all(0 <= v < q for v in h), "coefficients")
    if k == 6:
        # Translate the polynomial with the eighth powers of its coefficients.
        translated = []
        for a in reversed(h):
            row = [0] + translated
            for j, x in enumerate(translated):
                row[j] ^= x
            row[0] ^= powers[(8 * log[a]) % 63] if a else 0
            translated = row
        require(translated == h, "translation symmetry")
        print("Eighth-power translation verified")

    def shift(v):
        # Multiplication by X modulo h.
        top = times[v[-1]]
        return [x ^ top[c] for x, c in zip([0] + v[:-1], h[:-1])]

    def rank_det(columns):
        rows = list(map(list, zip(*columns)))
        rank, det = 0, 1
        for j in range(m):
            pivot = next((i for i in range(rank, m) if rows[i][j]), None)
            if pivot is None:
                continue
            rows[rank], rows[pivot] = rows[pivot], rows[rank]
            a = rows[rank][j]
            det = times[det][a]
            inv = powers[-log[a]]
            row = [times[inv][x] for x in rows[rank]]
            for i in range(rank + 1, m):
                if rows[i][j]:
                    factor = times[rows[i][j]]
                    rows[i] = [x ^ factor[y] for x, y in zip(rows[i], row)]
            rank += 1
        return rank, det if rank == m else 0

    unit = [1] + [0] * (m - 1)
    v = unit
    columns = []
    for i in range(m):
        col = v.copy()
        col[i] ^= 1
        columns.append(col)
        for _ in range(q):
            v = shift(v)
    rank, _ = rank_det(columns)
    print("Rank of Frobenius minus identity", rank)
    require(rank == m - 1, "fixed space")

    def determinant(v):
        cols = []
        for _ in range(m):
            cols.append(v)
            v = shift(v)
        return rank_det(cols)[1]

    derivative = [h[i] if i % 2 else 0 for i in range(1, m + 1)]
    d = determinant(derivative)
    print("Derivative determinant", d)
    require(d != 0, "repeated factor")
    norms = []
    for mask in range(q):
        vector = [(mask >> i) & 1 for i in range(k)] + [0] * (m - k)
        norms.append(determinant(vector))
    require(sorted(norms) == list(range(q)), "norm collision")
    print("Norm exponents", [log[x] for x in norms[1:]])
    damaged = set()
    for mask in range(q):
        vector = [(mask >> i) & 1 for i in range(k - 1)] + [0] * (m - k + 1)
        vector[0] ^= mask >> (k - 1)
        damaged.add(determinant(vector))
    require(len(damaged) == q // 2, "restricted image")
    print("Repeated last column, image size", len(damaged))


def parameters():
    for k, cases in [(4, [3, 6, 9]), (6, [21]), (8, None)]:
        counts = []
        for j in range(1, k):
            rest = 2**j - sum(i * counts[i-1] for i in range(1, j) if j % i == 0)
            require(rest % j == 0, "irreducible count")
            counts.append(rest // j)
        threshold = 2 * sum(counts) + 2
        print("k", k, "counts", counts, "threshold", threshold)
        if cases:
            gaps = [m for m in range(2, threshold)
                    if all(gcd(m, 2**(k//p) - 1) > 1
                           for p in (2, 3) if k % p == 0)]
            require(gaps == cases, "missing parameter")
            print("Cases beyond restriction below threshold", gaps)
        else:
            c = prod(factorial(x) for x in counts)
            b = sum(i * x for i, x in enumerate(counts, 1))
            print("B", b, "C", c)
            require(b == 232 and 256**10 < c < 256**11, "factorial bound")
            require(gcd(75, 15) > 1 and gcd(75, 255) > 1, "example")


def controls():
    for k, m, modulus in [(4, 3, 19), (4, 9, 19), (6, 21, 67)]:
        roots = multiples(k, modulus)
        images = {0} | {roots[i * m % len(roots)] for i in range(len(roots))}
        print("Subfield control", k, m, len(images))
        require(len(images) == 1 + len(roots) // gcd(m, len(roots)) < 2**k,
                "subfield control")
    for h, expected in [([0] * 9 + [1], "repeated factor"),
                        ([1] + [0] * 8 + [1], "fixed space")]:
        try:
            tower(4, 19, h)
        except ValueError as exc:
            require(str(exc) == expected, "wrong rejection")
            print("Rejected as expected", exc)
        else:
            raise ValueError("accepted bad modulus")


small()
tower(4, 19, [2,14,1,12,3,12,13,13,12,1])
tower(6, 67, [2,4,38,20,39,3,34,31,34,46,53,31,18,9,7,25,12,40,28,23,44,1])
parameters()
controls()
print("PASS")
