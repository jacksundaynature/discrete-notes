"""Rebuild the second graph using coordinate tuples and check periodic equality."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product


def check(ok):
    if not ok:
        raise ValueError("failed audit")


def shape(height):
    return [(x, y) for y in range(height+4) for x in range(6)
            if x in range(1, 5) or y not in (0, height+3)]


def unpack(mask, height):
    check(mask >= 0)
    pattern = {p for p in shape(height) if mask >> (p[0]+6*p[1]) & 1}
    check(sum(1 << (x+6*y) for x, y in pattern) == mask)
    return frozenset(pattern)


def matches(first_patterns, first, second_patterns, second, dx, dy):
    # Use ordinary tuples of bits on the shared coordinates.
    overlap = [(x, y) for x, y in second if (x+dx, y+dy) in first]
    index = defaultdict(list)
    for v in second_patterns:
        index[tuple(p in v for p in overlap)].append(v)
    for u in first_patterns:
        for v in index[tuple((x+dx, y+dy) in u for x, y in overlap)]:
            yield u, v


def sub(p, j):
    return frozenset((x,y) for x,y in shape4 if (x,y+j) in p)


def price(p, row):
    # Direct evaluation of each reflected lookup in increasing file order.
    val = 46800000*sum((x,y+row) in p for x,y in window)-523900000
    for (a,b), table in tables.items():
        for sx, sy in product([-1,1], repeat=2):
            def read(u,v):
                number=0
                for x,y in reversed(overlaps[a,b]):
                    i=x+u if sx==1 else 5-x-u
                    j=y+v if sy==1 else 4-y-v
                    number=2*number+int((i,j+row) in p)
                return table.get(number,0)
            val += 26*(read(a,b)-read(0,0))
    return val


tile = {0, 1, 5, 7, 9, 11, 14, 17, 18, 21, 24, 26, 28, 30, 34, 35,
        38, 39, 41, 45, 47, 48}

tables = {(1,0):{}, (0,1):{}, (1,1):{}}
with open("certs/king26.txt") as f:
    next(f)
    coords = list(map(int, next(f).split()))
    window = list(zip(coords[::2], coords[1::2]))
    check(window == shape(1))
    for line in f:
        a,b,n,v = map(int,line.split())
        tables[a,b][n]=v
overlaps = {(a,b):[(x,y) for x,y in window if (x+a,y+b) in window]
            for a,b in tables}
A,B,T=67542540,172380,11000000
shape4=shape(4)
with open("strips.txt") as f:
    strips = {unpack(k,4):(w,d,e) for k,w,d,e in (map(int,l.split()) for l in f)}
check(len(strips)==3340)
for p,(w,d,e) in strips.items():
    check(17*sum(price(p,r) for r in range(4))==w and 0<=e<T and w+d-A>=e)
print("recomputed",len(strips),"strip prices")

# Join at y+1 and y+2, each time imposing the full overlap.
layer={p:e for p,(_,_,e) in strips.items()}
for j in (1,2):
    more={}
    for u,v in matches(layer,shape(j+3),strips,shape4,0,j):
        w=layer[u]+strips[v][2]
        if w<T:
            union=u.union((x,y+j) for x,y in v)
            check(union not in more)
            more[union]=w
    layer=more
    print("joined",j+1,len(layer))
with open("triples.txt") as f:
    triples={unpack(k,6):(w,q) for k,w,q in (map(int,l.split()) for l in f)}
check(layer=={p:w for p,(w,q) in triples.items()})
check(all(0<=q<=T-B and w+q>=B for w,q in triples.values()))

H=shape(6)
labels={v:[strips[sub(v,j)] for j in range(3)] for v in triples}
def margin(u,v):
    return (sum(w+d-a[1]-A for a,(w,d,_) in zip(labels[u],labels[v]))
            +triples[v][1]-triples[u][1]-B)


edges=set(matches(triples,H,triples,H,1,0))
gaps=[margin(u,v) for u,v in edges]
check(len(edges)==6418 and min(gaps)==0)
print("arcs",len(edges),"tight",gaps.count(0))
check(min(margin(v,u) for u,v in edges)<0)
print("reversed arcs fail")
cycle=[frozenset((x,y) for x,y in H if (i+x-16*y)%51 in tile) for i in range(51)]
check(all((cycle[i-1],v) in edges and margin(cycle[i-1],v)==0
          for i,v in enumerate(cycle)))
print("51 equalities, raising the target by 1 fails")
D=26*4*11700000
check(F(523900000,D)==F(31,72))
check(F(31,72)+F(3*A+B,17*12*D)==F(22,51))
print("exact density",F(31,72)+F(3*A+B,17*12*D))
