"""Stage 1 of the certificate for 24/41: S >= 0 for every legal 4x5 window. Standard library only.
Every 4x5 window is a pair of legal 4x4 windows that share a 4x3 window. Notation: Section 3 of paper.md.
Usage: python3 check_stage1.py ../data/certificate_24_41.txt [constant]   (default constant 4155)"""
import sys
from collections import defaultdict

LABELS = '.<=>^|v'
LR = str.maketrans(LABELS, '.>=<^|v')
UD = str.maketrans(LABELS, '.<=>v|^')
TR = str.maketrans(LABELS, '.^|v<=>')
WIDTH = {'F': 4, 'A': 5, 'B': 4, 'C': 4, 'E': 6}
SIGN = {'F': (1, -1), 'A': (1, -1), 'B': (-1, 1), 'C': (1, 1), 'E': (1, -1)}   # signs under LR and UD


def lr(w): return tuple(r[::-1].translate(LR) for r in w)
def ud(w): return tuple(r.translate(UD) for r in w[::-1])
def tr(w): return tuple(''.join(c).translate(TR) for c in zip(*w))


def expand(path):
    """The five tables, extended by their symmetries."""
    tables = {k: {} for k in WIDTH}
    for line in open(path):
        k, s, v = line.split()
        v, b, (x, y) = int(v), WIDTH[k], SIGN[k]
        w = tuple(s[i:i + b] for i in range(0, len(s), b))
        images = [(w, 1), (lr(w), x), (ud(w), y), (lr(ud(w)), x * y)]
        if k == 'C':
            images += [(tr(p), -g) for p, g in images]
        for p, g in images:
            if tables[k].setdefault(p, g * v) != g * v:
                raise SystemExit('inconsistent table ' + k)
    return tables


def row_ok(s):
    return '...' not in s and all((a == '<') == (b == '=') and (a == '=') == (b == '>') for a, b in zip(s, s[1:]))


def legal_windows(n):
    rows = ['']
    for _ in range(n):
        rows = [r + c for r in rows for c in LABELS]
    rows = [r for r in rows if row_ok(r)]
    fits = lambda a, b: all((x == '^') == (y == '|') and (x == '|') == (y == 'v') for x, y in zip(a, b))
    below = {a: [b for b in rows if fits(a, b)] for a in rows}

    def extend(w):
        if len(w) == n:
            yield w
            return
        for b in below[w[-1]]:
            if len(w) < 2 or not any(x == y == z == '.' for x, y, z in zip(w[-2], w[-1], b)):
                yield from extend(w + (b,))
    for a in rows:
        yield from extend((a,))


def value_n(F, v):
    t = sum(F.get(u[:3], 0) - F.get(u[1:], 0) for u in (v, tr(v)))
    return 100 * (12 * sum(c != '.' for r in v for c in r) - 112) - 2 * t


def main(path, constant):
    t = expand(path)
    F, B, C = t['F'], t['B'], t['C']
    A = {''.join(w): v for w, v in t['A'].items()}
    left, right, ns = defaultdict(list), defaultdict(list), []
    for v in legal_windows(4):
        n, b, c = value_n(F, v), B.get(v, 0), C.get(v, 0)
        ns.append(n)
        left[tuple(r[1:] for r in v)].append((v, 100 * n - b - c))
        right[tuple(r[:3] for r in v)].append((tuple(r[3] for r in v), 100 * n + b - c))
    count = zero = negative = 0
    low, high, get = 10 ** 18, -10 ** 18, A.get
    for middle, pairs in left.items():
        for (a, b, c, d), g in pairs:
            for (p, q, r, s), h in right.get(middle, ()):
                x = b + q + c + r
                y = g + h - get(a + p + x, 0) + get(x + d + s, 0) - constant
                count += 1
                zero += y == 0
                negative += y < 0
                low, high = min(low, y), max(high, y)
    print('4x4 windows %d, n from %d to %d' % (len(ns), min(ns), max(ns)))
    print('4x5 windows %d, S from %d to %d, S=0: %d, negative: %d' % (count, low, high, zero, negative))
    print('stage 1', 'ACCEPTED' if negative == 0 else 'REJECTED')
    return negative == 0


if __name__ == '__main__':
    sys.exit(0 if main(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 4155) else 1)
