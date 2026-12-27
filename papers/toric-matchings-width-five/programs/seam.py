"""Exact row counts with a horizontal edge crossing the chosen seam."""
from collections import Counter, defaultdict
from itertools import product, permutations
from certificate import elementary, require, determinant, combine


def projections(pols, limit):
    # Work modulo e3-1 and project by averaging weighted rotations.
    ds = []
    for sign, dim in [(1,16),(-1,14)]:
        traces = [Counter()]
        for h in range(1,limit+1):
            t = Counter()
            for s in range(6):
                for (a,b,c),value in pols[h,s].items():
                    t[a,b,0] += sign**s * value
            require(all(v%6==0 for v in t.values()))
            traces.append(Counter({m:v//6 for m,v in t.items() if v}))
        d = determinant(traces)
        require(not any(d[dim+1:]))
        print("rotation",sign,"determinant at ones",
              [sum(v*3**(a+b) for (a,b,c),v in p.items()) for p in d[:dim+1]])
        ds.append(d)
    half = combine((1,ds[0][4]),(1,ds[1][4]))
    require(any(c%2 for c in half.values()))
    print("integral half-sum control rejected in degree 4")


def row(w):
    # Choose the nonempty subset where the incoming vertical color turns.
    # Between turns the horizontal color stays constant.
    for mask in range(1,1<<len(w)):
        incoming = w[mask.bit_length()-1]
        carry = incoming
        out = list(w)
        for j,c in enumerate(w):
            if c == carry:
                break
            if mask >> j & 1:
                out[j] = carry
                carry = c
        else:
            require(carry == incoming)
            yield tuple(out), incoming


def slices(width, limit):
    k = width//3
    words = [w for w in product(range(3),repeat=width) if
             all(w.count(i)==k for i in range(3))]
    moves = {w:list(row(w)) for w in words}
    print("columns", width, "words",len(words),"moves",sum(map(len,moves.values())))
    total = defaultdict(Counter)
    for start in words:
        if start[0] != 0 or start.index(1) > start.index(2):
            continue
        paths = {start:Counter({(0,0):1})}
        for h in range(1,limit+1):
            after = defaultdict(Counter)
            for w,p in paths.items():
                for v,c in moves[w]:
                    dest = after[v]
                    for (i,j),value in p.items():
                        dest[i+(c==0),j+(c==1)] += value
            paths = after
            for s in range(width):
                total[h,s]
                last = start[s:]+start[:s]
                for (i,j),value in paths.get(last,{}).items():
                    m = (i+sum(c==0 for c in start[:s]),
                         j+sum(c==1 for c in start[:s]),
                         h-i-j+sum(c==2 for c in start[:s]))
                    for z in permutations(m):
                        total[h,s][z] += value
    pols = {}
    terms = 0
    for (h,s),p in sorted(total.items()):
        e = elementary(p)
        require(all(c > 0 for c in e.values()))
        pols[h,s] = e
        terms += len(e)
        if width==3:
            by_formula = Counter()
            from math import comb
            for i in range(h//2+1):
                for a in range(i+1):
                    for b in range(i-a+1):
                        if (h+s+b-a)%3==0:
                            c = i-a-b
                            by_formula[a,b,(h+s-a-2*b)//3] += (
                                6*comb(h,2*i)*comb(i,a)*comb(i-a,b)*3**c)
            require(e == by_formula)
        if h==4:
            print("height",h,"shift",s,"count",sum(p.values()),sorted(e.items()))
    require(len(total)==width*limit)
    if width==6:
        projections(pols,limit)
        require(terms==568)
        require(elementary(total[4,3])[0,2,1]==6)
        require(elementary(total[4,0])[0,2,0]==90)
    print("tests",len(total),"terms",terms)


if __name__ == "__main__":
    slices(3,16)
    slices(6,16)
