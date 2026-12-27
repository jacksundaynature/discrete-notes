"""Compute the finite inequalities using forward state distributions."""
from collections import Counter
from functools import lru_cache
from itertools import permutations
from math import comb

@lru_cache(None)
def reverse(m, w):
    if not m:
        return 1
    ans = 0
    for j in range(len(w)+1):
        if j == len(w) and m in w:
            continue
        before = list(w[:j])
        if m in before:
            before[before.index(m)] = w[j]
        ans += reverse(m-1, tuple(before))
    return ans


def forward(m):
    # Keep one extra spot, recording even histories that use it.
    states = Counter({(0,)*(m+1): 1})
    for i in range(1,m+1):
        updated = Counter()
        for row, count in states.items():
            free = row.index(0)
            for j, car in enumerate(row):
                nxt = list(row)
                nxt[j] = i
                if car:
                    nxt[free] = car
                updated[tuple(nxt)] += count
        states = updated
    assert sum(states.values()) == (m+1)**m
    return states


def catalan(h):
    return comb(2*h,h)//(h+1)


@lru_cache(None)
def base(h,x):
    if h == 0:
        return (1,1,2,4)[x]
    return catalan(h)+sum(base(h-1,j) for j in range(1,x+1))


def rotate_cost(costs):
    return {v:sum(costs[v[j:j+1]+v[:j]] for j in range(len(v)))
            for v in costs}


def correction(a):
    q,s = divmod(a,6)
    return (0,1,4,8,13,18)[s]+(26+6*s)*q+36*comb(q,2)


def gaps(h):
    m = h+3
    labels = tuple(range(1,m+1))
    dist = forward(m)
    mass = 0
    for row,count in dist.items():
        j = row.index(0)
        assert reverse(m,row[:j]) == count
        if j == m:
            mass += count
    assert mass == m**m
    costs = {}
    for v in permutations(labels,3):
        if (h and m not in v) or (not h and v == (3,2,1)):
            continue
        p = tuple(c for c in labels if c not in v)
        g = {}
        for x in (1,2,3):
            for u in permutations(v,x):
                tail = tuple(c for c in v if c not in u)
                g[u] = dist[p+u+(0,)+tail]-base(h,x)
        costs[v] = g
    if not h:
        top = {u:dist[u+(0,)+tuple(c for c in labels if c not in u)]-base(0,x)
               for x in (1,2,3) for u in permutations(labels,x)}
        for a in range(23):
            assert top[(3,2,1)] == correction(a)
            top = rotate_cost(top)
    data = []
    for a in range(h,23):
        data.append([g[v]-correction(a) for v,g in costs.items()])
        costs = {v:rotate_cost(g) for v,g in costs.items()}
    first = min(data[4-h]) if h<=4 else None
    data = data[5-h:]
    result = []
    for _ in range(3):
        result.append(min(map(min,data[:6])))
        data = [[y-x for x,y in zip(left,right)] for left,right in zip(data,data[6:])]
    assert result[0] > 0 and min(result[1:]) >= 0
    assert first is None or first > 0
    print(h, len(costs), first, *result, len(dist), mass, flush=True)
    reverse.cache_clear()


for h in range(6):
    gaps(h)

for a in (3,4,9):
    word = tuple(range(4,a+4))+(3,2,1)
    size = reverse(a+3,word)
    assert size == base(a,3)+correction(a)
    print(a+3, base(a,3), correction(a), size)
assert reverse(6,(3,4,5,2,1,6)) == 41
assert (reverse(6,(6,3,1,4)), reverse(6,(6,3,1,5))) == (25,26)
w = (8,7,6,10,9,5,4,11,3,12,2,1)
assert reverse(12,w) == 3365 and reverse(12,w[:-2]+(1,2)) == 3421
print('controls passed')
