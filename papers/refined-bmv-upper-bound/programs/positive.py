"""Control, not used in any proof: exact Gaussian-integer matrices A = G G*, B = H H* and the
pairs with (n-2)(m-2) <= 4, n, m >= 3. Checks |tr W| <= tr(A^n B^m) for the words with at least two blocks. Fixed seed."""
import random
from common import block_words

random.seed(20270102)


def mul(x, y):
    cols = list(zip(*y))
    out = []
    for r in x:
        row = []
        for c in cols:
            re = im = 0
            for (a, b), (p, q) in zip(r, c):
                re += a * p - b * q
                im += a * q + b * p
            row.append((re, im))
        out.append(row)
    return out


def gram(d, rank):
    size = random.choice([1, 3, 30])
    scale = [random.choice([1, 1, 5, 40]) for _ in range(rank)]
    g = [[(s * random.randint(-size, size), s * random.randint(-size, size)) for s in scale] for _ in range(d)]
    star = [[(g[i][j][0], -g[i][j][1]) for i in range(d)] for j in range(rank)]
    return mul(g, star)


def tr(x):
    return sum(x[i][i][0] for i in range(len(x))), sum(x[i][i][1] for i in range(len(x)))


PAIRS = [(3, 3), (3, 4), (3, 5), (3, 6), (4, 4)]
CONTROL = [(3, 7), (4, 5), (5, 5)]     # the bound fails there, but not for these matrices
LISTS = {p: [w for w in block_words(*p) if len(w[0]) > 1] for p in PAIRS + CONTROL}
checked = 0
largest = {p: 0.0 for p in PAIRS + CONTROL}
for trial in range(300):
    d = random.choice([2, 3, 3, 4])
    a, b = gram(d, random.randint(1, d)), gram(d, random.randint(1, d))
    pa, pb = [None, a], [None, b]
    for _ in range(6):
        pa.append(mul(pa[-1], a))
        pb.append(mul(pb[-1], b))
    for p in PAIRS + CONTROL:
        top = tr(mul(pa[p[0]], pb[p[1]]))[0]
        assert top >= 0
        for ns, ms in LISTS[p]:
            prod = None
            for x, y in zip(ns, ms):
                block = mul(pa[x], pb[y])
                prod = block if prod is None else mul(prod, block)
            re, im = tr(prod)
            violation = re * re + im * im > top * top
            assert not violation
            if top:
                largest[p] = max(largest[p], re / top)
            checked += p in PAIRS
print("word traces checked for the five pairs:", checked)
for p in PAIRS + CONTROL:
    print(p, "largest Re tr W / tr(A^n B^m) with K >= 2: %.4f%s" % (largest[p], "  (control)" * (p in CONTROL)))
