"""Lattice enumeration and disjoint perfect matching pairs by bit sets."""
from collections import Counter, defaultdict
from math import gcd
from certificate import require, elementary, walks, matrix


def cases(n):
    for h in range(1,n+1):
        if n % h:
            continue
        w = n//h
        for s in range(w):
            def inside(i,j):
                return j % h == 0 and (i-s*(j//h)) % w == 0
            center = n % 3 == 0 and inside(n//3,n//3)
            for b in range(1,n+1):
                for a in range(b+1):
                    if (b-a)%3 or not inside(a,b):
                        continue
                    if any(inside(a//d,b//d) for d in range(2,gcd(a,b)+1)
                           if gcd(a,b)%d == 0):
                        continue
                    points = [(i,j) for i in range(n+1) for j in range(n-i+1)
                              if inside(i,j) and 3*(b*i-a*j) == (b-a)*n]
                    if len(points) >= 3 and (a+b > 5 or (center and a+b <= n//3)):
                        yield (w,s,h,a,b), center, points


def count(key, points):
    w,s,h,a,b = key
    n = w*h
    if (a,b)==(1,1) and n>9:
        # Here n_0 = N - 2*n_B. Use the reversed direction,
        # then invert and restore the common shift floor(N/2).
        p = walks(matrix(2,1),n)[n]
        e = Counter({(j,i,n//2-i-j-k):c for (i,j,k),c in p.items()})
        require(all(c>0 and k>=0 for (i,j,k),c in e.items()))
        return e,sum(v*3**(i+j) for (i,j,k),v in e.items())
    def white(x,y):
        return w*(y%h) + (x-s*(y//h))%w
    adj = [(white(x,y),white(x+1,y),white(x,y+1))
           for y in range(h) for x in range(w)]
    exps = {pt:k for k,pt in enumerate(points)}
    by_level = [0]*len(points)
    containing = [0]*(3*n)
    choices = []

    # Cover a forced vertex whenever possible, from either side.
    ends = [(u,n+v) for u,row in enumerate(adj) for v in row]
    incidence = [0]*(2*n)
    for e,(u,v) in enumerate(ends):
        incidence[u] |= 1<<e
        incidence[v] |= 1<<e
    remove = [incidence[u] | incidence[v] for u,v in ends]
    cover = [(1<<u) | (1<<v) for u,v in ends]
    path = []
    def visit(uncovered, available, i, j):
        if not uncovered:
            if (i,j) in exps:
                level = exps[i,j]
                bit = 1 << len(choices)
                by_level[level] |= bit
                for e in path:
                    containing[e] |= bit
                choices.append((level, tuple(path)))
            return
        left = uncovered
        best = 4
        while left:
            first = left & -left
            opts = incidence[first.bit_length()-1] & available
            if not opts:
                return
            size = bin(opts).count('1')
            if size < best:
                best, branch = size, opts
                if size == 1:
                    break
            left ^= first
        while branch:
            bit = branch & -branch
            e = bit.bit_length()-1
            path.append(e)
            visit(uncovered ^ cover[e], available & ~remove[e], i+(e%3==1), j+(e%3==2))
            path.pop()
            branch ^= bit
    visit((1<<(2*n))-1,(1<<(3*n))-1,0,0)
    total = (n-3*points[0][1])//b
    poly = Counter()
    for i, edges in choices:
        allowed = (1<<len(choices))-1
        for e in edges:
            allowed &= ~containing[e]
        for j, mask in enumerate(by_level):
            c = bin(allowed & mask).count('1')
            if c:
                k = total-i-j
                require(0 <= k < len(points))
                poly[i,j,k] += c
    e = elementary(poly)
    require(all(v>0 for v in e.values()))
    return e, sum(poly.values())


if __name__ == "__main__":
    examples = {(6,1,1,1,1), (12,4,1,0,3), (9,5,2,1,4),
                (12,7,1,2,2), (6,2,2,2,2)}
    totals = defaultdict(Counter)
    for n in range(1,28):
        for key, center, pts in cases(n):
            w,s,h,a,b = key
            e, c = count(key,pts)
            if key in examples:
                print("example",key,c,sorted(e.items()))
                examples.remove(key)
            if a+b>5:
                totals["wide",n].update(cases=1,terms=len(e),colorings=c)
            if center and a+b<=n//3:
                label = "interior" if 2*a+b >= 6 else "near"
                totals[label,n].update(cases=1,terms=len(e),colorings=c)
    require(not examples)
    require((1-4*7)%18 != 0)
    require(count((18,7,1,2,8),[(6,6)]) == ({(0,0,0):2256},2256))
    require(totals["interior",18]["colorings"]==23196)
    require(totals["wide",27]["terms"]==18)
    print("invalid period control rejected")
    for group in ["near","interior","wide"]:
        all_rows = Counter()
        for (g,n),row in sorted(totals.items()):
            if g == group:
                print(g,n,*[row[k] for k in ("cases","terms","colorings")])
                all_rows.update(row)
        print(group,"total",dict(all_rows))
