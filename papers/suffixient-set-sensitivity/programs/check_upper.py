"""Finite checks for the upper bound. Words are strings; '$' is an ordinary letter."""
from itertools import combinations, product
from math import ceil

def factors(t):
    return {t[i:j] for i in range(len(t) + 1) for j in range(i, len(t) + 1)}

def edges(pieces):
    F = set().union(*(factors(p) for p in pieces))
    foll = {}
    for f in F:
        if f:
            foll.setdefault(f[:-1], set()).add(f[-1])
    return {x + a for x, s in foll.items() if len(s) > 1 for a in s}

def maximal(S):
    return {x for x in S if not any(y != x and y.endswith(x) for y in S)}

def chi_direct(w):
    T = w + '$'
    E = edges([T])
    for k in range(len(T) + 1):
        for P in combinations(range(1, len(T) + 1), k):
            if all(any(T[:p].endswith(x) for p in P) for x in E):
                return k

def lcp(T, c, j):
    i = 0
    while c + i < len(T) and j + i < len(T) and T[c + i] == T[j + i]:
        i += 1
    return i

def lcs(T, c, j):
    d = 0
    while d < c and d < j and T[c - 1 - d] == T[j - 1 - d]:
        d += 1
    return d

def groups(T, c, U, old):
    """for each start j: (i, the counted words of this pair), as in the proof:
    x+T[c+i] must lie in no piece; x+T[j+i] is taken only if it lies in a piece"""
    out = []
    for j in range(len(T)):
        if j == c:
            continue
        i = lcp(T, c, j)
        if c + i >= len(T) or j + i >= len(T):
            continue
        d = lcs(T, c, j)
        if d == 0:
            continue
        x = T[c - d:c + i]
        y, z = x + T[c + i], x + T[j + i]
        if y in old:
            continue
        out.append((j, i, {w for w in (y, z) if w == y or w in old} & U))
    return out

def check(T, cuts, stats):
    N = len(T)
    ends = [0] + list(cuts) + [N]
    pieces = [T[a:b] for a, b in zip(ends, ends[1:])]
    U = maximal(edges([T]) - edges(pieces))
    old = set().union(*(factors(p) for p in pieces))
    G = [groups(T, c, U, old) for c in cuts]
    covered = set().union(set(), *(w for g in G for _, _, w in g))
    assert U <= covered, (T, cuts, U - covered)
    for g in G:
        for K in range(1, N + 1):
            h = ceil(K / 2)
            short, block = {}, {}
            for j, i, ws in g:
                if i < K:
                    short.setdefault(i, set()).update(ws)
                else:
                    block.setdefault(j // h, set()).update(ws)
            for s in short.values():
                assert len(s) <= 2, (T, cuts, K)
                stats['short'] = max(stats['short'], len(s))
            for s in block.values():
                assert len(s) <= 6, (T, cuts, K)
                stats['block'] = max(stats['block'], len(s))
    assert len(U) <= min(len(cuts) * (2 * K + 6 * ceil(N / ceil(K / 2))) for K in range(1, N + 1))
    stats['n'] += 1

# 1. the two definitions of chi agree
cnt = 0
for n in range(0, 9):
    for w in product('ab', repeat=n):
        w = ''.join(w)
        assert chi_direct(w) == len(maximal(edges([w + '$']))), w
        cnt += 1
print('chi: direct minimum = number of supermaximal extensions of w$, words:', cnt)

# 2. cut lemma, one cut and two cuts, on words and terminated words
stats = dict(short=0, block=0, n=0)
for alpha, top in (('ab', 11), ('abc', 7)):
    for n in range(1, top + 1):
        for w in product(alpha, repeat=n):
            w = ''.join(w)
            for T in (w, w + '$'):
                for c in range(1, len(T)):
                    check(T, [c], stats)
                if n <= (8 if alpha == 'ab' else 5):
                    for c, e in combinations(range(1, len(T)), 2):
                        check(T, [c, e], stats)
print('cut lemma checked on', stats['n'], 'word/cut cases; largest group per short length',
      stats['short'], '; per block', stats['block'])

# 2b. longer words built from a short period with a few changes (many long matches)
import random
rng = random.Random(1)
stats = dict(short=0, block=0, n=0)
for _ in range(120):
    per = ''.join(rng.choice('ab') for _ in range(rng.randint(1, 5)))
    T = list((per * 60)[:rng.randint(20, 48)])
    for _ in range(rng.randint(1, 4)):
        T[rng.randrange(len(T))] = rng.choice('abc')
    T = ''.join(T) + '$'
    for c in range(1, len(T)):
        check(T, [c], stats)
print('near-periodic words:', stats['n'], 'cases; largest group per short length',
      stats['short'], '; per block', stats['block'])

# 3. the isolated middle letter adds at most 2 to s(D)
cnt = 0
for n in range(0, 9):
    for w in product('ab', repeat=n):
        w = ''.join(w)
        for k in range(len(w) + 1):
            X, Y = w[:k], w[k:] + '$'
            for c in 'abc':
                assert len(maximal(edges([X, c, Y]))) <= len(maximal(edges([X, Y]))) + 2
                cnt += 1
print('isolated letter: s(D) <= s(D0)+2 in', cnt, 'cases')

# controls (the checked statements are not vacuous)
U = maximal(edges(['aab']) - edges(['a', 'ab']))
g = groups('aab', 1, U, factors('a') | factors('ab'))
by_i = {}
for j, i, ws in g:
    by_i.setdefault(i, set()).update(ws)
assert max(len(s) for s in by_i.values()) == 2
print('control: on a|ab one short length gives 2 new supermaximal extensions', sorted(U))
