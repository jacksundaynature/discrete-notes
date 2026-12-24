"""Bars of four cells (Section 5): the packing of density 8/17, the certificate, controls. Standard library only.
Labels: a b c d from left to right, A B C D from top to bottom, dot = empty.
Usage: python3 check_m4.py ../data/certificate_8_17.txt"""
import random
import sys
from fractions import Fraction

LABELS = '.abcdABCD'
LR = str.maketrans('abcd', 'dcba')
UD = str.maketrans('ABCD', 'DCBA')
TR = str.maketrans('abcdABCD', 'ABCDabcd')
WORD = 'HHHHV...V...V...V'


def lr(w): return tuple(r[::-1].translate(LR) for r in w)
def ud(w): return tuple(r.translate(UD) for r in w[::-1])
def tr(w): return tuple(''.join(c).translate(TR) for c in zip(*w))
def pair_ok(x, y): return all((x == a) == (y == b) for a, b in ('ab', 'bc', 'cd'))


def windows():
    """All legal 4 x 4 windows."""
    rows = ['']
    for _ in range(4):
        rows = [r + x for r in rows for x in LABELS if not r or pair_ok(r[-1], x)]
    rows = [r for r in rows if r != '....']
    below = {r: [s for s in rows if all(pair_ok(x.translate(TR), y.translate(TR)) for x, y in zip(r, s))] for r in rows}
    for r in rows:
        for s in below[r]:
            for t in below[s]:
                for u in below[t]:
                    if not any(x == y == z == v == '.' for x, y, z, v in zip(r, s, t, u)):
                        yield (r, s, t, u)


def expand(records):
    table = {}
    for k, v in records.items():
        w = (k[:4], k[4:8], k[8:])
        for x, sign in ((w, 1), (lr(w), 1), (ud(w), -1), (lr(ud(w)), -1)):
            if table.setdefault(x, sign * v) != sign * v:
                raise SystemExit('inconsistent table')
    return table


def slack(f, w, const=5120):
    t = tr(w)
    covered = 16 - sum(r.count('.') for r in w)
    return 680 * covered - const - 2 * (f.get(w[:3], 0) - f.get(w[1:], 0) + f.get(t[:3], 0) - f.get(t[1:], 0))


def check(records, const=5120):
    f = expand(records)
    count = zero = negative = 0
    least = None
    for w in windows():
        s = slack(f, w, const)
        count += 1
        zero += s == 0
        negative += s < 0
        least = s if least is None else min(least, s)
    return count, least, zero, negative


def check_word():
    """The bars H (residues 0-3) and V (residues 4, 8, 12, 16) form a maximal packing."""
    own = {n: 'H' for n in range(4)}
    for t in range(4):
        assert 4 + 4 * t not in own
        own[4 + 4 * t] = 'V'
    assert ''.join(own.get(n, '.') for n in range(17)) == WORD
    assert all(any(WORD[(n + d * t) % 17] != '.' for t in range(4)) for n in range(17) for d in (1, 4))
    return Fraction(len(own), 17)


def torus_packing(h, w, rng):
    """A random maximal packing of the h x w torus."""
    g = [['.'] * w for _ in range(h)]
    places = [(b, [((r + (b == 'A') * t) % h, (c + (b == 'a') * t) % w) for t in range(4)])
              for b in 'aA' for r in range(h) for c in range(w)]
    rng.shuffle(places)
    for b, cells in places:
        if all(g[r][c] == '.' for r, c in cells):
            for t, (r, c) in enumerate(cells):
                g[r][c] = chr(ord(b) + t)
    return g


def mean_ok(f, g):
    """The mean of the slack over all positions of a torus is 640 (17 d - 8)."""
    h, w = len(g), len(g[0])
    values = [slack(f, tuple(''.join(g[(r + i) % h][(c + j) % w] for j in range(4)) for i in range(4)))
              for r in range(h) for c in range(w)]
    d = Fraction(sum(x != '.' for r in g for x in r), h * w)
    return min(values) >= 0 and Fraction(sum(values), h * w) == 640 * (17 * d - 8)


if __name__ == '__main__':
    print('packing: correct and maximal; density', check_word())
    lines = open(sys.argv[1]).read().split('\n')
    records = {a: int(b) for a, b in (x.split() for x in lines if x and x[0] != '#')}
    print('records %d, largest absolute value %d' % (len(records), max(map(abs, records.values()))))
    print('windows %d, minimum %d, equality %d, violations %d' % check(records))
    f = expand(records)
    letters = dict(zip((0, 1, 2, 3, 4, 8, 12, 16), 'abcdABCD'))
    tori = [[[letters.get((c + 4 * r) % 17, '.') for c in range(17)] for r in range(17)]]
    rng = random.Random(3)
    tori += [torus_packing(rng.randint(8, 13), rng.randint(8, 13), rng) for _ in range(8)]
    print('mean of the slack on %d periodic packings correct:' % len(tori), all(mean_ok(f, g) for g in tori))
    print('control: constant 5120 raised by 1; violations', check(records, 5121)[3])
    # a record that is used by a window with equality, changed by 1 in the direction that lowers the slack
    for w in windows():
        if slack(f, w) == 0:
            net = {}
            for u in (w, tr(w)):
                for x, g in ((u[:3], 1), (u[1:], -1)):
                    for y, e in ((x, 1), (lr(x), 1), (ud(x), -1), (lr(ud(x)), -1)):
                        k = ''.join(y)
                        if k in records:
                            net[k] = net.get(k, 0) + g * e
                            break
            net = {k: v for k, v in net.items() if v}
            if net:
                k, v = next(iter(net.items()))
                changed = dict(records)
                changed[k] += 1 if v > 0 else -1
                print('control: record', k, 'changed by', changed[k] - records[k], '; violations', check(changed)[3])
                break
