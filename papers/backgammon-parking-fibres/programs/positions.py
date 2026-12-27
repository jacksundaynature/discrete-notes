"""Assign cars to spots. A sentinel at k represents every exterior spot."""
from functools import lru_cache
from math import factorial
from pathlib import Path


@lru_cache(350000)
def cost(k, places):
    if not places:
        return low[k]
    p, *rest = places
    result = 0
    for cut in range(k+int(p==k)):
        dest = []
        for x in rest:
            if x < cut:
                dest.append(x)
            elif x == cut and p < cut:
                dest.append(p)
            else:
                dest.append(cut)
        result += cost(cut,tuple(dest))
    return result


def extend(places, free):
    global missed
    if places and cost(n,places) > cap:
        missed += factorial(len(free))
    elif not free:
        found.append(tuple(n-places.index(j) for j in range(n)))
    else:
        for x in free:
            extend(places+(x,),free-{x})


low = [1]
for line in Path('output/search.txt').read_text().splitlines():
    size, threshold, cumulative, leaves, pruned, *words = line.split()
    n, cap = int(size), int(threshold)
    if n>12:
        break
    found = []
    missed = 0
    extend((),set(range(n)))
    assert len(found)+missed == factorial(n)
    assert sorted(found) == [tuple(map(int,w.split(','))) for w in words]
    low.append(cap)
    print(n, cap, len(found), missed, flush=True)
    cost.cache_clear()
