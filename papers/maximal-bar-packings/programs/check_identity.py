"""Tests the averaging identity of Section 3.4 on periodic packings. Standard library only.
For a periodic maximal packing of density d the mean of R over all positions must be 1889280000 (d - 24/41).
Usage: python3 check_identity.py"""
import os
import random
from fractions import Fraction

from check_stage1 import expand, tr, value_n

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, '..', 'data')
T = expand(os.path.join(DATA, 'certificate_24_41.txt'))
memo = {}


def value_s(w):
    if w not in memo:
        a, b, c = T['A'], T['B'], T['C']
        l, r = tuple(x[:4] for x in w), tuple(x[1:] for x in w)
        memo[w] = (100 * (value_n(T['F'], l) + value_n(T['F'], r)) - a.get(w[:3], 0) + a.get(w[1:], 0)
                   - b.get(l, 0) + b.get(r, 0) - c.get(l, 0) - c.get(r, 0) - 4155)
    return memo[w]


def value_r(w):
    t = -1795740
    for u in (w, tr(w)):
        t += 41 * sum(value_s(tuple(x[j:j + 5] for x in u[i:i + 4])) for i in range(3) for j in range(2))
        t -= T['E'].get(u[:5], 0) - T['E'].get(u[1:], 0)
    return t


def labels(picture):
    """Writes the position inside its bar into every covered cell of a periodic H/V picture."""
    h, w = len(picture), len(picture[0])
    out = [['.'] * w for _ in range(h)]
    for letter, dr, dc, names, length in (('H', 0, 1, '<=>', w), ('V', 1, 0, '^|v', h)):
        for r in range(h):
            for c in range(w):
                if picture[r][c] == letter and picture[(r - dr) % h][(c - dc) % w] != letter:
                    k = 0
                    while picture[(r + k * dr) % h][(c + k * dc) % w] == letter:
                        out[(r + k * dr) % h][(c + k * dc) % w] = names[k % 3]
                        k += 1
                    assert k % 3 == 0
    assert all((out[r][c] == '.') == (picture[r][c] == '.') for r in range(h) for c in range(w))
    return [''.join(r) for r in out]


def random_packing(h, w, rng):
    cells = [['.'] * w for _ in range(h)]
    bars = [(n, [((r + t * dr) % h, (c + t * dc) % w) for t in range(3)])
            for n, dr, dc in (('<=>', 0, 1), ('^|v', 1, 0)) for r in range(h) for c in range(w)]
    rng.shuffle(bars)
    for names, bar in bars:
        if all(cells[r][c] == '.' for r, c in bar):
            for x, (r, c) in zip(names, bar):
                cells[r][c] = x
    return [''.join(r) for r in cells]


def test(name, p, rows=None):
    h, w = len(p), len(p[0])
    rows = range(h) if rows is None else rows
    values = [value_r(tuple(''.join(p[(r + i) % h][(c + j) % w] for j in range(6)) for i in range(6)))
              for r in rows for c in range(w)]
    d = Fraction(sum(x != '.' for r in p for x in r), h * w)
    good = Fraction(sum(values), len(values)) == 1889280000 * (d - Fraction(24, 41)) and min(values) >= 0
    print(name, 'density', d, 'minimum R', min(values), 'identity', good)
    return good


if __name__ == '__main__':
    word = open(os.path.join(DATA, 'word82.txt')).read().strip()
    ok = test('word of Section 2,', labels([''.join(word[(c + 59 * r) % 82] for c in range(82)) for r in range(82)]), [0])
    ok &= test('horizontal bars only,', labels([''.join('HHH..'[(c + 2 * r) % 5] for c in range(5)) for r in range(5)]))
    ok &= test('picture 9x81,', labels(open(os.path.join(DATA, 'pattern_9x81.txt')).read().split()))
    rng = random.Random(1)
    for _ in range(12):
        h, w = rng.randint(7, 13), rng.randint(7, 13)
        ok &= test('random %dx%d,' % (h, w), random_packing(h, w, rng))
    print('ALL CORRECT' if ok else 'FAILED')
