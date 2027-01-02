"""Relations of pieces of (subdivided) cubic Halin graphs for 2-tone 6-colourings.
Labels: 2-subsets of {0,..,5}.  State of an edge cut by a piece: (label of the end inside, label of the end
outside), an ordered pair of disjoint labels; 90 states.  The group S_6 is transitive on the states, and a
relation is invariant under S_6, so it is stored for the root state E0 only: rel[l] is a 90-bit integer whose
bit r says that (E0, l, r) = (root, left, right) belongs to the relation.  Standard library only."""
from itertools import combinations, permutations
LAB = [frozenset(c) for c in combinations(range(6), 2)]
ARC = [(a, b) for a in LAB for b in LAB if not a & b]
N = len(ARC)
IX = {e: i for i, e in enumerate(ARC)}
REV = [IX[b, a] for a, b in ARC]
E0 = IX[frozenset((0, 1)), frozenset((2, 3))]
TO = [None] * N                       # TO[e]: action on the states of a permutation that maps E0 to e
for p in permutations(range(6)):
    im = [IX[frozenset(p[i] for i in a), frozenset(p[i] for i in b)] for a, b in ARC]
    if TO[im[E0]] is None:
        TO[im[E0]] = im
assert N == 90 and None not in TO
A0, P0 = ARC[E0]
NB = [x for x in LAB if not x & A0 and x != P0]

def bits(x):
    while x:
        l = x & -x
        yield l.bit_length() - 1
        x ^= l

def expand(m):
    """the relation for all 90 root states"""
    bl = [list(bits(r)) for r in m]
    out = []
    for g in TO:
        s = [0] * N
        for l, b in enumerate(bl):
            x = 0
            for i in b:
                x |= 1 << g[i]
            s[g[l]] = x
        out.append(s)
    return out

def leaf():
    """one leaf; its three neighbours have different labels disjoint from its own"""
    m = [0] * N
    for x in NB:
        for y in NB:
            if x != y:
                m[IX[A0, x]] |= 1 << IX[A0, y]
    return m

def join(A, B):
    """new root with the pieces A (left) and B (right), given expanded"""
    m = [0] * N
    for x in NB:
        for y in NB:
            if x != y:
                a, b = A[IX[x, A0]], B[IX[y, A0]]
                for l in range(N):
                    for i in bits(a[l]):
                        m[l] |= b[REV[i]]
    return m

def sub_root(A):
    """one more vertex on the root edge"""
    m = [0] * N
    for x in NB:
        a = A[IX[x, A0]]
        for l in range(N):
            m[l] |= a[l]
    return m

STEP = [sum(1 << IX[b, c] for c in LAB if not c & b and c != a) for a, b in ARC]

def sub_right(m):
    """one more vertex on the right edge"""
    r = [0] * N
    for l in range(N):
        for i in bits(m[l]):
            r[l] |= STEP[i]
    return r

def compatible(a, B):
    """do the pieces a (slice) and B (expanded) close up to a coloured graph?"""
    b = B[REV[E0]]
    return any(b[REV[i]] >> REV[l] & 1 for l in range(N) for i in bits(a[l]))

def size(m):
    return sum(bin(r).count('1') for r in m)

def contains(big, small):
    return all(s & ~b == 0 for s, b in zip(small, big))

def parse(t):
    """'.' leaf, '(AB)' join, prefix u: sub_root, prefix c: sub_right; returns a nested tuple"""
    def go(i):
        if t[i] in 'uc':
            x, j = go(i + 1)
            return (t[i], x), j
        if t[i] == '.':
            return '.', i + 1
        x, j = go(i + 1)
        y, j = go(j)
        assert t[j] == ')'
        return ('j', x, y), j + 1
    x, j = go(0)
    assert j == len(t)
    return x

def relation(x):
    if x == '.':
        return leaf()
    if x[0] == 'j':
        return join(expand(relation(x[1])), expand(relation(x[2])))
    return sub_root(expand(relation(x[1]))) if x[0] == 'u' else sub_right(relation(x[1]))
