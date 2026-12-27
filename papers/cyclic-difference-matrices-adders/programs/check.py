"""Finite checks for the signed construction, using only integer arithmetic."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd

forms = [(1,0,0,0), (0,1,0,0), (0,0,1,0)] + [
    signs + (1,) for signs in product((-1,1), repeat=3)]
indices = range(len(forms))
zero = (0,0,0,0)


def require(condition):
    if not condition:
        raise AssertionError("check failed")


def reject(label, test, *args):
    try:
        test(*args)
    except AssertionError:
        print("Rejected:", label)
        return
    raise AssertionError("unexpected acceptance: " + label)


def value(i, x, n=9):
    return sum(a*b for a,b in zip(forms[i], x)) % n


def shift(x, y, t=1, n=9):
    return tuple((a+t*b) % n for a,b in zip(x,y))


def projections(rows, multiplicity):
    for i in indices:
        counts = [0]*9
        for sign, x in rows:
            counts[value(i,x)] += sign
        require(counts == [multiplicity]*9)


directions = [(3,3,3,1), (1,1,1,0), (1,1,-1,0), (3,3,1,0), (1,-1,3,0)]
lines = [(1 if j<3 else -1, shift(zero,d,t))
         for j,d in enumerate(directions) for t in range(9)]
projections(lines,1)
print("Five lines: 11 signed histograms OK")
reject("missing negative line", projections, lines[:-9], 1)


def basis(i):
    if i < 3:
        return [(1,1,1)[:i]+(0,)+(1,1,1)[i:],
                (1,1,3)[:i]+(0,)+(1,1,3)[i:],
                (1,3,1)[:i]+(0,)+(1,3,1)[i:]]
    return [tuple(s*t % 9 for s,t in zip(forms[i], d))
            for d in [(1,1,1,-3),(2,1,1,-4),(1,2,1,-4)]]


def allowed(i,d):
    require([j for j in indices if value(j,d)==0] == [i])


def routing(i):
    u,v,w = basis(i)
    increments = [shift(zero,u,-2), shift(v,u,-1), shift(w,u,-1)]
    allowed(i,u)
    for d in increments:
        allowed(i,shift(u,d))
    paths = {}
    for coeff in product(range(9),repeat=3):
        path = [d for d,c in zip(increments,coeff) for _ in range(c)]
        dest = u
        for d in path:
            dest = shift(dest,d)
        paths[dest] = path
    require(len(paths)==729)
    positives = defaultdict(list)
    for k,(s,x) in enumerate(lines):
        if s>0:
            positives[value(i,x)].append((k,x))
    # Each (base, serial) names a distinct default edge.
    used = Counter()
    edges = []
    for k,(s,x) in enumerate(lines):
        if s>0:
            continue
        last,z = positives[value(i,x)].pop()
        neg = ("original", k)
        for d in paths[shift(z,x,-1)]:
            x = shift(x,d)
            used[x] += 1
            label = ("default", x, used[x])
            edges.append((neg, label))
            neg = label
        edges.append((neg, ("original", last)))
    require(max(used.values()) <= 432)
    require(all(len(positives[t])==1 for t in range(9)))
    for side in (0,1):
        require(len({e[side] for e in edges}) == len(edges))
    def point(label, side):
        if label[0]=="original":
            return lines[label[1]][1]
        return shift(label[1],u,side)
    for left,right in edges:
        allowed(i,shift(point(right,1),point(left,0),-1))
    return len(edges)-18


print("Rerouted default edges by projection:", [routing(i) for i in indices])
reject("zero default step", allowed, 0, zero)
plane = [(1,(u,v,u+v,u-v)) for u,v in product(range(9),repeat=2)]
projections(plane,9)
for _,x in lines:
    projections([(s,shift(x,y)) for s,y in plane],9)
print("81-point plane: all 11 projections, including all 45 seed translates, OK")
reject("lost z coordinate", projections, [(s,(*x[:3],0)) for s,x in plane],9)

# One negative vertex and eleven positive leaves. Blocks of three variables
# parameterize a kernel by eliminating a coordinate with coefficient 1.
def star(refine=True):
    rows = []
    positions = [zero] + [basis(i)[0] for i in indices]
    shared = [(0,i) for i in indices]
    for vertex,x in enumerate(positions):
        sign = 1 if vertex else -1
        incident = [shared[i] if vertex in (0,i+1) else (vertex,i) for i in indices]
        for size in range(1,12):
            for subset in combinations(indices,size):
                if refine and size==1 and incident[subset[0]][0]==0:
                    i = subset[0]
                    other = [k for k in indices if k!=i]
                    for length in range(1,11):
                        for extra in combinations(other,length):
                            rows.append((sign*(-1)**(length+1), x,
                                         (shared[i],)+tuple((12+i,k) for k in extra)))
                else:
                    rows.append((sign*(-1)**(size+1), x, tuple(incident[i] for i in subset)))
    return rows


def check_star(rows):
    for j,f in enumerate(forms):
        # Evaluate j on a symbolic kernel block in characteristic 5.
        restrictions = []
        for g in forms:
            pivot = g.index(1)
            restrictions.append(tuple((f[k]-f[pivot]*g[k])%5 for k in range(4) if k!=pivot))
        counts = defaultdict(Counter)
        for sign,x,blocks in rows:
            terms = sorted((block,restrictions[block[1]]) for block in blocks if block[1]!=j)
            if terms:
                first = next(c for c in terms[0][1] if c)
                require(first in (1,2,3,4))
                inv = pow(first,-1,5)
                key = tuple((block,tuple(c*inv%5 for c in vec)) for block,vec in terms)
                counts[value(j,x),key][sign,first] += 1
            else:
                require(len(blocks)==1 and blocks[0][0]>0 and sign==1)
                counts[value(j,x),()][sign,0] += 1
        zeros = Counter()
        for (x,key),cnt in counts.items():
            if key:
                require(len(cnt)==2 and sum(cnt.values())==2)
                s,c = next(iter(cnt))
                require(cnt[-s,c]==1)
            else:
                zeros[x] += cnt[1,0]
        require(zeros == Counter(value(j,basis(i)[0]) for i in indices if i!=j))


rows = star()
check_star(rows)
print("Star over F_5: positive, negative =", sum(s>0 for s,x,t in rows), sum(s<0 for s,x,t in rows))
reject("unrefined star", check_star, star(False))
reject("missing star row", check_star, rows[1:])
reject("repeated star row", check_star, rows+[rows[0]])
b = 2+432*9**3
neg = (2**10-1)*9*(b+1)+2**10*9*b+11*9*b*(2**10-2)
r = neg//9
q = neg*18
require(neg==9*r and q==677987138466 and q>11*neg)
print("b, r, q, k =", b,r,q,99*q)
print("Full grids would give", 2*9**4*r)
