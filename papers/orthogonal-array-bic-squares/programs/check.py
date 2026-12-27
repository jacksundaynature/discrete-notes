"""Read the certificate in the paper and check the resulting arrays directly."""
from collections import Counter
from itertools import combinations, permutations, product
from pathlib import Path

def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_records():
    paper = Path('paper.md').read_text(encoding='utf-8')
    data = paper.split('~~~text\n')[1].split('~~~')[0].splitlines()
    require(data[0].split() == ['R', 'C', 'B1', 'B2', 'B3'], 'header')
    records = [tuple(line.split()) for line in data[1:] if line.strip()]
    require(len(records) == 18 and all(len(r) == 5 for r in records), 'size')
    require(all(x in list('0123') for r in records[:6] for x in r), 'fixed')
    require(all(x in list('0123abcdefg') for r in records[6:] for x in r), 'alphabet')
    return records[:6], records[6:]


def translate(row, n, t, offset=4):
    return tuple(int(x) if x.isdigit() else offset+(ord(x)-ord('a')+t)%n
                 for x in row)


def family(m, fixed, seeds):
    for row in fixed:
        yield tuple(map(int, row))
    for group in range(m):
        for t in range(7):
            for row in seeds:
                yield translate(row, 7, t, 4+7*group)
    for g, h in permutations(range(m), 2):
        for u, v in product(range(7), repeat=2):
            yield tuple(4+7*((g+j*(h-g))%m)+(u+j*(v-u))%7 for j in range(5))


def arrays(m, fixed, seeds):
    size = 7*m+3
    squares = {i: {} for i in (1, 2, 3)}
    for x, y, *values in family(m, fixed, seeds):
        require((x,y) not in squares[1], 'cell reused')
        for i, value in enumerate(values, 1):
            squares[i][x,y] = value
    return squares


def individual(A, i, s):
    labels = set(range(1, s+1))
    symbols = labels - {i}
    require(A.keys() == set(permutations(labels, 2)), 'domain')
    require(set(A.values()) <= symbols | {0}, 'alphabet')
    for y in labels:
        col = [A[x,y] for x in labels if x != y]
        require(sorted(col) == ([0]*(s-1) if y == i else sorted(symbols)), 'column')
    for x in labels:
        row = [A[x,y] for y in labels if y != x]
        require(sorted(row) == sorted((symbols - {x}) | ({0} if x != i else set())), 'row')


def defects(squares, s):
    for i, A in squares.items():
        individual(A, i, s)
    counts = []
    for i, k in combinations((1, 2, 3), 2):
        found = Counter((squares[i][p], squares[k][p]) for p in squares[i])
        expected = Counter((a,b) for a,b in product(range(s+1), repeat=2)
                           if a != i and b != k and a != b and (a,b) != (k,i))
        counts.append(len((found-expected) + (expected-found)))
    return counts


def partial(n, fixed, seeds):
    # Delete every used ordinary edge from a fresh set of allowed edges.
    s = n+3
    parts = [set(range(1,s+1)), set(range(1,s+1))]
    parts.extend(set(range(s+1))-{i} for i in (1,2,3))
    rows = [tuple(map(int, r)) for r in fixed]
    rows.extend(translate(r,n,t) for r in seeds for t in range(n))
    for h,k in combinations(range(5),2):
        left, right = parts[h], parts[k]
        needs = Counter(product(left,right))
        if h == 1:
            i = k-1
            needs = Counter(product(left-{i},right-{0}))
            needs[i,0] = s-1
        else:
            for a in left & right:
                del needs[a,a]
            if h == 0 and k >= 2:
                del needs[k-1,0]
            if h >= 2:
                del needs[k-1,h-1]
        for r in rows:
            pair = r[h], r[k]
            require(needs[pair] > 0, 'invalid or repeated pair')
            needs[pair] -= 1
        for side in (0,1):
            degree = Counter(pair[side] for pair in needs.elements())
            require(all(degree[v] == (n-7 if v >= 4 else 0) for v in parts[(h,k)[side]]),
                    'residual degree')


def reject(test, reason):
    try:
        test()
    except ValueError as error:
        require(str(error) == reason, 'unexpected rejection: '+str(error))
        return
    raise RuntimeError('negative control accepted')


fixed, seeds = read_records()
for m in (1,5,7,11,13):
    s = 7*m+3
    squares = arrays(m,fixed,seeds)
    require(defects(squares,s) == [0,0,0], 'orthogonality')
    print('order', s, 'passed, cells per square', len(squares[1]))
for m in (2,3):
    bad = arrays(m,fixed,seeds)
    reject(lambda: defects(bad,7*m+3), 'row')
    print('rejected product m =',m)
A = arrays(1,fixed,seeds)
for i, square in A.items():
    overfull = {(x,b) for x in range(1,11) for b in range(11) if b != i and x != b}
    observed = {(x,b) for (x,y),b in square.items()}
    require(overfull - observed == {(i,0)} and len(overfull) == 91, 'row exception')
    print('rejected 91-pair row target for position', i, 'missing', (i,0))
for cell, replacement, reason in [((2,1),3,'column'), ((1,2),0,'column'), ((1,2),1,'alphabet')]:
    damaged = A[1].copy()
    damaged[cell] = replacement
    reject(lambda: individual(damaged,1,10),reason)
    print('rejected',cell,'with',replacement,reason)
swap = {4:5,5:4}
p = lambda x: swap.get(x,x)
A[1] = {(p(x),p(y)):p(v) for (x,y),v in A[1].items()}
errors = defects(A,10)
require(errors == [46,42,0], 'relabel control')
print('single-square relabelling passed individual tests, pair defects', errors)
for n in [7]+list(range(10,101)):
    partial(n,fixed,seeds)
print('partial records and residual degrees passed for n = 7 and 10 through 100')
for n in (8,9):
    reject(lambda: partial(n,fixed,seeds),'invalid or repeated pair')
    print('rejected starters modulo',n)
broken = seeds.copy()
broken[0] = ('a','b','2','e','b')
reject(lambda: partial(7,fixed,broken),'invalid or repeated pair')
print('rejected altered starter modulo 7')
