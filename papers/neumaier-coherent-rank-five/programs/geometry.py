"""Point packings in two hexagons, plane packings and negative controls."""
from itertools import combinations
from collections import Counter


def require(ok):
    if not ok:
        raise ValueError("invalid incidence or packing data")


def planes():
    triples = list(combinations(range(7),3))
    pairs = list(combinations(range(7),2))
    blocks = [{i for i,p in enumerate(pairs) if set(p) <= set(t)} for t in triples]
    return list(pack(blocks, 7))


def pack(blocks, size):
    # Increasing indices: a new block must miss all earlier blocks.
    def extend(candidates, left):
        if left == 0:
            yield ()
            return
        for j,a in enumerate(candidates):
            if len(candidates)-j < left:
                break
            rest = [b for b in candidates[j+1:] if blocks[b].isdisjoint(blocks[a])]
            for tail in extend(rest, left-1):
                yield (a,)+tail
    yield from extend(list(range(len(blocks))), size)


def hexagon():
    labels = range(1,8)
    lines = sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(labels,2)})
    triples = []
    def pair(x,h):
        return 14+7*(x-1)+h
    for h,L in enumerate(lines):
        for x in L:
            a,b = sorted(set(L)-{x})
            j,k = [t for t,S in enumerate(lines) if x in S and t!=h]
            triples.append({x-1,7+h,pair(x,h)})
            for u,v in [(j,k),(k,j)]:
                triples.append({pair(x,h),pair(a,u),pair(b,v)})
    return triples


def check(lines):
    require(len(lines)==63 and all(len(L)==3 for L in lines))
    pencils = [{i for i,L in enumerate(lines) if x in L} for x in range(63)]
    require(all(len(P)==3 for P in pencils))
    adj = [[i+63 for i in P] for P in pencils] + [list(L) for L in lines]
    for v in range(126):
        seen = {v}
        layer = {v}
        for size in (3,6,12,24,48,32):
            layer = {j for i in layer for j in adj[i]}-seen
            require(len(layer)==size)
            seen.update(layer)
    return pencils


def intersections(family):
    return sorted(Counter(len(set(a).intersection(b)) for a,b in combinations(family,2)).items())


def reject(test, name):
    try:
        test()
    except ValueError:
        print("rejected:",name)
    else:
        raise RuntimeError("control accepted")


if __name__ == "__main__":
    P = planes()
    print("planes, pair intersections",len(P),intersections(P))
    require(not list(pack(list(map(set,P)),3)))
    print("disjoint plane triples: 0")
    L = hexagon()
    D = check(L)
    for name, lines in [('points',L), ('dual points',D)]:
        stars = check(lines)
        balls = [set().union(*(lines[i] for i in star)) for star in stars]
        require(all(len(B)==7 for B in balls))
        O = list(pack(balls,9))
        print(name, "126 layer checks, packings, pair intersections",len(O),intersections(O))
        require(not any(set(a).isdisjoint(b) for a,b in combinations(O,2)))
        if O:
            require(any(len(set(a)&set(b))==1 for a,b in combinations(O,2)))
            reject(lambda: require(set(O[0]).isdisjoint(O[1])), "disjointness of two packings")
    bad = [set(B) for B in L]
    a,b = sorted(L[0])[:2]
    idx = next(i for i,B in enumerate(L) if a not in B and b not in B and B & L[0])
    c = min(L[idx]-L[0])
    bad[0] = (L[0]-{a})|{c}
    bad[idx] = (L[idx]-{c})|{a}
    reject(lambda: check(bad), "degree-preserving incidence switch")
