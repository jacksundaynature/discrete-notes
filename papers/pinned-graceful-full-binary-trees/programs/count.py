"""Second check using the root split and the label-indexed edges directly."""
from collections import Counter
from pathlib import Path


def verify(row):
    n = len(row)+1
    edges = [(int(d, 36), x) for x, d in enumerate(row, 1)]
    if {abs(x-y) for x, y in edges} != set(range(1, n)):
        raise ValueError('edge set')
    kids = {x: [] for x in range(n)}
    for p, v in edges:
        kids[p].append(v)
    if any(len(pair) not in (0, 2) for pair in kids.values()):
        raise ValueError('not full')
    todo = [(0, 0)]
    for v, depth in todo:
        todo.extend((u, depth+1) for u in kids[v])
    if len(todo) != n:
        raise ValueError('unreachable nodes')
    h = max(d for _, d in todo)
    x = 0
    for d in range(1, h+1):
        y = n - d
        prev = x
        x = prev + y if d%2 else prev - y
        if x not in kids[prev]:
            raise ValueError('missing spine edge')

    def form(v):
        if not kids[v]:
            return '*' if v == x else '.'
        a, b = sorted(map(form, kids[v]))
        return '('+a+b+')'

    return form(0)


# U counts ordinary trees of exact height. P counts deepest-leaf orbits.
U = Counter({(0,0): 1})
P = U.copy()
for k in range(1, 16):
    for (i, a), left in list(U.items()):
        j = k-1-i
        if j < 0:
            continue
        for b in range(j+1):
            right = U[j,b]
            if not right:
                continue
            h = 1+max(a,b)
            if (i,a) < (j,b):
                U[k,h] += left*right
            if (i,a) == (j,b):
                U[k,h] += left*(left+1)//2
            if a >= b:
                P[k,h] += P[i,a]*right

seen = set()
for row in Path('output/parents.txt').read_text().splitlines():
    obj = verify(row)
    if obj in seen:
        raise ValueError('repeated marked shape')
    seen.add(obj)
    # Only the total is needed because every verified object is in range.
    if not 2 <= len(row) <= 30:
        raise ValueError('size')
if len(seen) != sum(P.values())-1:
    raise ValueError('coverage')
print('Root split excluding singleton:', sum(U.values())-1, 'trees,', len(seen), 'marked trees.')
