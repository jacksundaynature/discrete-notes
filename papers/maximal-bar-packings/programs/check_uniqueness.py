"""The covered set of a periodic packing of density 24/41 (Section 6). Standard library only; no SAT solver.
Input: the 6 x 6 windows with R = 0, one per line, as written by verify_certificate.
Usage: python3 check_uniqueness.py ../data/zero_windows.txt [K]      (K x K positions, default 17)"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
WORD = open(os.path.join(HERE, '..', 'data', 'word82.txt')).read().strip()


def lr(w): return tuple(r[::-1] for r in w)
def tr(w): return tuple(''.join(c) for c in zip(*w))
def left(w): return tuple(r[:-1] for r in w)
def right(w): return tuple(r[1:] for r in w)
def top(w): return w[:-1]
def bottom(w): return w[1:]
def cover(w): return tuple(''.join('.' if x == '.' else '#' for x in r) for r in w)


FLIPS = [lambda w: w, lr, lambda w: w[::-1], lambda w: lr(w[::-1])]
D4 = FLIPS + [lambda w, f=f: f(tr(w)) for f in FLIPS]


def grow(patterns):
    """All (n+1) x (n+1) patterns whose four n x n windows belong to the given set."""
    by_left, by_top = defaultdict(list), defaultdict(list)
    for w in patterns:
        by_left[left(w)].append(w)
    wide = [tuple(a + b[-1] for a, b in zip(w, x)) for w in patterns for x in by_left[right(w)]]
    for w in wide:
        by_top[top(w)].append(w)
    return {w + (x[-1],) for w in wide for x in by_top[bottom(w)]}


def images(n):
    """The n x n covered patterns of the packing of Section 2 and of its reflections and rotations."""
    rows = [''.join('.' if WORD[(c + 59 * r) % 82] == '.' else '#' for c in range(82 + n)) for r in range(n)]
    base = [tuple(r[c:c + n] for r in rows) for c in range(82)]
    out = []
    for f in D4:
        q = frozenset(f(w) for w in base)
        if q not in out:
            out.append(q)
    return out


def neighbour_masks(windows, f, g):
    """For each window w the set (bit mask) of the windows x with f(x) = g(w)."""
    d = defaultdict(int)
    for i, w in enumerate(windows):
        d[f(w)] |= 1 << i
    return [d.get(g(w), 0) for w in windows]


def survives(pattern, windows, nb, at, size):
    """Start with all windows that agree with the 9 x 9 pattern. The pattern
    begins at row and column (size - 9) / 2, counted from 0. Delete a window
    if it fits no remaining window at a neighbouring position. False if a position is left without a window."""
    h, full, dom = (size - 9) // 2, (1 << len(windows)) - 1, {}
    for r in range(size):
        for c in range(size):
            x = full
            for i in range(6):
                for j in range(6):
                    if 0 <= r + i - h < 9 and 0 <= c + j - h < 9:
                        x &= at[i, j, pattern[r + i - h][c + j - h]]
            dom[r, c] = x
    if not all(dom.values()):
        return False
    todo, memo = set(dom), {}
    while todo:
        p = todo.pop()
        for k, (dr, dc, masks) in enumerate(nb):
            q = (p[0] + dr, p[1] + dc)
            if q not in dom:
                continue
            key = (k, dom[p])
            if key not in memo:
                u, y = 0, dom[p]
                while y:
                    b = y & -y
                    u |= masks[b.bit_length() - 1]
                    y ^= b
                memo[key] = u
            new = dom[q] & memo[key]
            if not new:
                return False
            if new != dom[q]:
                dom[q] = new
                todo.add(q)
    return True


def main(file, size):
    windows = [tuple(s[i:i + 6] for i in range(0, 36, 6)) for s in open(file).read().split()]
    # the list is closed under the reflections and the transposition (with the labels changed)
    maps = ('.<=>^|v', '.>=<^|v'), ('.<=>^|v', '.<=>v|^'), ('.<=>^|v', '.^|v<=>')
    known = set(windows)
    for f, m in zip((lr, lambda w: w[::-1], tr), maps):
        t = str.maketrans(*m)
        assert {tuple(r.translate(t) for r in f(w)) for w in windows} == known
    pats = {cover(w) for w in windows}
    counts = [len(pats)]
    for _ in range(3):
        pats = grow(pats)
        counts.append(len(pats))
    print('windows with R=0:', len(windows), '; covered patterns of size 6, 7, 8, 9:', counts)
    fam = images(9)
    union = frozenset().union(*fam)
    assert len(union) == sum(map(len, fam)) and union <= pats
    print('image families:', len(fam), 'with', [len(q) for q in fam], 'patterns, pairwise disjoint')
    own = {w: i for i, q in enumerate(fam) for w in q}
    for f, g in ((left, right), (right, left), (top, bottom), (bottom, top)):
        d = defaultdict(list)
        for w in union:
            d[f(w)].append(w)
        assert all(len(d[g(w)]) == 1 and own[d[g(w)][0]] == own[w] for w in union)
    print('inside the families every neighbour is unique and lies in the same family')
    nb = ((0, 1, neighbour_masks(windows, left, right)), (0, -1, neighbour_masks(windows, right, left)),
          (1, 0, neighbour_masks(windows, top, bottom)), (-1, 0, neighbour_masks(windows, bottom, top)))
    at = {(i, j, x): sum(1 << n for n, w in enumerate(windows) if (w[i][j] != '.') == (x == '#'))
          for i in range(6) for j in range(6) for x in '.#'}
    seen, results = set(), []
    for w in sorted(pats - union):
        if w not in seen:
            seen.update(f(w) for f in D4)
            results.append(survives(w, windows, nb, at, size))
    print('other patterns: %d in %d classes; not excluded on %d x %d positions: %d'
          % (len(pats - union), len(results), size, size, sum(results)))
    print('control: patterns of the packing that are excluded:', sum(not survives(w, windows, nb, at, size) for w in sorted(fam[0])))
    # the frame of Section 6 and its two tilings
    frame = [''.join(WORD[(8 + c + 59 * r) % 82] for c in range(4)) for r in range(4)]
    print('frame at residue 8:', frame, '; translations that could make two frames overlap:',
          [(r, c) for r in range(-3, 4) for c in range(-3, 4) if (r, c) != (0, 0) and (c + 59 * r) % 82 == 0])


if __name__ == '__main__':
    main(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 17)
