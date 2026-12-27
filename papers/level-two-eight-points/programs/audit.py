"""Count marked completions using affine line pencils. Check maximal orbits."""
from itertools import combinations, permutations, product
from collections import Counter
from math import factorial
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

# Monic moduli encoded in base p, including the leading coefficient.
fields = {4:(2,7), 8:(2,11), 9:(3,10), 16:(2,19), 25:(5,27),
          27:(3,34), 32:(2,37)}
orders = [2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31,32]
examples = {
    11:[(7,4)], 13:[(4,10)], 16:[(4,10)], 17:[(4,11)], 19:[(4,10)],
    23:[(6,4),(19,18)], 25:[(5,7),(8,13)], 27:[(4,5),(15,7)],
    29:[(4,10),(9,11)], 31:[(4,10),(5,16)], 32:[(4,8),(17,21),(27,24)]
}

def arithmetic(q):
    p, modulus = fields.get(q, (q,q))
    def digits(a):
        out = []
        while a:
            a, r = divmod(a,p)
            out.append(r)
        return out
    f = digits(modulus)
    d = len(f)-1
    assert p**d == q and f[-1] == 1
    def encode(v):
        return sum((x%p)*p**i for i,x in enumerate(v))
    def multiply(a,b):
        h = [0]*(2*d-1)
        for i,u in enumerate(digits(a)):
            for j,v in enumerate(digits(b)):
                h[i+j] += u*v
        while len(h)>d:
            shift = len(h)-1-d
            z = h.pop()
            for i in range(d):
                h[shift+i] -= f[i]*z
        return encode(h)
    K = range(q)
    add = [[encode([(a//p**i)%p+(b//p**i)%p for i in range(d)])
            for b in K] for a in K]
    mul = [[multiply(a,b) for b in K] for a in K]
    assert all(sorted(row)==list(K) for row in mul[1:])
    return add, mul, [row.index(0) for row in add], [0]+[row.index(1) for row in mul[1:]]

def audit(q, expected):
    add, mul, neg, inv = arithmetic(q)
    K = range(q)
    plane = [(1,x,y) for x,y in product(K, repeat=2)] + [(0,1,t) for t in K] + [(0,0,1)]
    index = {v:i for i,v in enumerate(plane)}
    frame = (0,q*q,q*q+q,q+1)
    size = len(plane)
    # All lines from their affine equations, including the line at infinity.
    lines = [list(range(q*q,size))]
    for b in K:
        lines.append([b*q+y for y in K]+[q*q+q])
        for t in K:
            lines.append([x*q+add[mul[t][x]][b] for x in K]+[q*q+t])
    through = [[0]*size for _ in plane]
    for line in lines:
        mask = sum(1<<i for i in line)
        for a,b in combinations(line,2):
            assert through[a][b]==0
            through[a][b]=through[b][a]=mask
    assert all(row.count(0)==1 for row in through)
    assert all(len(set(line))==q+1 for line in lines)

    def choices(S):
        # For each quadruple, forbid joins of its diagonal points
        # to the other selected points.
        blocked = 0
        for a,b in combinations(S,2):
            blocked |= through[a][b]
        for a,b,c,d in combinations(S,4):
            for x,y,z in ((b,c,d),(c,b,d),(d,b,c)):
                bit = through[a][x] & through[y][z]
                assert bit and bit & (bit-1)==0
                pencil = through[bit.bit_length()-1]
                for t in S:
                    if t!=a and t!=b and t!=c and t!=d:
                        blocked |= pencil[t]
        return ((1<<size)-1) ^ blocked

    def members(mask):
        while mask:
            bit = mask & -mask
            yield bit.bit_length()-1
            mask -= bit

    def direct(S):
        weights = Counter()
        for a,b in combinations(S,2):
            row = through[a][b]
            if any(row>>t & 1 for t in S if t!=a and t!=b):
                return False
            weights.update(members(row))
        return all(weights[x]<=2 for x in weights if x not in S)

    def images(S):
        for H in permutations(S,4):
            # Reduce the first three columns to I, carrying the others.
            P = H + tuple(i for i in S if i not in H)
            R = [list(row) for row in zip(*(plane[i] for i in P))]
            for j in range(3):
                k = next(i for i in range(j,3) if R[i][j])
                R[k],R[j] = R[j],R[k]
                R[j] = [mul[inv[R[j][j]]][v] for v in R[j]]
                for i in range(3):
                    if i!=j:
                        coeff = neg[R[i][j]]
                        R[i] = [add[x][mul[coeff][y]] for x,y in zip(R[i],R[j])]
            assert all(row[3] for row in R)
            R = [[mul[inv[row[3]]][x] for x in row] for row in R]
            def image(v):
                a,b,c = v
                assert a and b and c
                return index[1,mul[b][inv[a]],mul[c][inv[a]]]
            yield tuple(sorted(image(v) for v in list(zip(*R))[4:]))

    # Enumerate marked fifth points up to change of frame.
    unseen = set(members(choices(frame)))
    assert unseen=={x*q+y for x in range(2,q) for y in range(2,q) if x!=y}
    totals = Counter()
    def walk(S,pool,m):
        totals[len(S)] += m
        if pool:
            for w in members(pool & choices(S)):
                walk(S+(w,),pool >> (w+1) << (w+1),m)

    while unseen:
        u = min(unseen)
        S = frame+(u,)
        orbit = {v for v, in images(S)}
        assert u in orbit and orbit<=unseen
        unseen -= orbit
        live = choices(S)
        walk(S,live,len(orbit))
        if q==23:
            h = Counter()
            for v in members(live):
                W = choices(S+(v,))
                h[bin(W).count("1")] += 1
                assert all(choices(S+(v,w))==0 for w in members(W))
            assert max(h)<=3
            print("fifth",divmod(u,q),len(orbit),[h[i] for i in range(4)])
    counts = [1]
    for k in range(5,10):
        a,b = divmod(totals[k],k-4)
        assert not b
        counts.append(a)
    assert not any(totals[k] for k in totals if k>=9)
    assert counts==expected
    print("counts",q,*counts,flush=True)
    reps = [([] if q<4 else [(2,3)]+examples.get(q,[]))]
    if q==23:
        reps.extend([[(2,3),(6,5),(7,19)],[(2,3),(6,10),(9,19)]])
    union = set()
    for extra in reps:
        S = frame+tuple(q*x+y for x,y in extra)
        assert direct(S) and not choices(S) and counts[len(S)-4] and not counts[len(S)-3]
        if q in (23,32):
            orbit = set(images(S))
            assert len(orbit)==factorial(len(S))//factorial(len(S)-4)
            assert union.isdisjoint(orbit)
            union.update(orbit)
            print("images",q,len(orbit),min(orbit))
        if q==32:
            axes = frame[:3]
            x,y = 2,21
            cycle = []
            for _ in range(5):
                cycle.append(x*q+y)
                x,y = mul[x][x],mul[y][y]
            assert (x,y)==(2,21) and len(set(cycle))==5
            B = axes+tuple(cycle)
            assert direct(B) and set(images(B))==union
            print("Frobenius cycle", [divmod(i,q) for i in cycle])
        if q==23:
            lines_S = [through[a][b] for a,b in combinations(S,2)]
            hist = Counter(sum(L>>x&1 for L in lines_S) for x in range(size) if x not in S)
            assert hist=={0:189,1:252,2:105}
            costs = []
            for x in range(size):
                if any(L>>x&1 for L in lines_S):
                    continue
                costs.append(sum(bool(L & M & through[t][x])
                                 for L,M in combinations(lines_S,2) for t in S
                                 if not ((L|M)>>t & 1)))
            print("external",sorted(hist.items()),"obstructions",min(costs),max(costs))
    if q in (23,32):
        assert len(union)==counts[len(S)-4]
    assert not direct(frame+(q,)) and not (choices(frame)>>q&1)
    if q>=7:
        pairs = [(x,add[1][neg[x]]) for x in K if x<add[1][neg[x]]]
        bad = tuple(x*q+mul[x][x] for pair in pairs[:3] for x in pair)
        assert len(bad)==6 and all(direct(B) for B in combinations(bad,5))
        assert not direct(bad) and not (choices(bad[:5])>>bad[5]&1)
    if q==23:
        A = frame+(2*q+3,6*q+4,19*q+18)
        w = 3*q+6
        assert all(not (through[a][b]>>w&1) for a,b in combinations(A,2))
        assert not direct(A+(w,))
        D = index[1,1,0]
        assert all(through[a][b]>>D&1 for a,b in [(0,q*q),(q*q+q,q+1),(2*q+3,w)])
        conic = (q*q+q,0,q+1)
        rest = [x*q+mul[x][x] for x in range(2,q)]
        for k in (3,4):
            print("conic",k+3,sum(direct(conic+B) for B in combinations(rest,k)))

with open(sys.argv[1], encoding="ascii") as stream:
    next(stream)
    rows = [list(map(int,line.split())) for line in stream]
assert [row[0] for row in rows]==orders
for row in rows:
    audit(row[0],row[1:])
print("Negative controls passed")
