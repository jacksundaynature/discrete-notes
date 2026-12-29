from isolate import *
from itertools import product

def reject(job):
    try:
        job()
    except (AssertionError, ZeroDivisionError, ValueError):
        return
    raise RuntimeError("bad control passed")

def check_cut():
    def term(x, u, v):
        return x * (u / v + v / u) - u * v / x

    for i, j in product(range(1, 61), repeat=2):
        t, s = Q(i, 60), Q(j, 60)
        a, b, c = (t * s)**2, s**2, Q(1)
        direct = term(a, b, c) / (t * s) + term(b, a, c) / s + term(c, a, b)
        first = t**2 + t**-2 - (1/t - 1) * (t**-2 - t**2) / s
        last = (t + t**2) * s**3 - t**2 * s**4
        assert direct == first + last and first <= 2 and last <= t
        if i == j == 30:
            assert direct == Q(-203, 64)
    print("Full cut identity and bounds OK on 3600 rational pairs")

def check_closure(n, tri):
    longest = 0
    for mask in range(1, 1 << n):
        cost = [1 if (mask >> i) & 1 else 6 for i in range(n)]
        while True:
            before = cost.copy()
            for indices, weight in tri:
                for i in indices:
                    cost[i] = min(cost[i], sum(cost[j] for j in indices if i != j))
            if cost == before:
                break
        if max(cost) == 6:
            # Distinguish failure to generate from a derivation costing over five.
            closed = {i for i in range(n) if cost[i] < 6}
            assert any(len(set(indices) & closed) == 2 for indices, _ in tri) is False
        else:
            longest = max(longest, max(cost))
    return longest

def check(t):
    n,tri,group = system(t)
    # Compare with the indexed triangles used for the cover.
    if t=='A':
        edges=list(combinations(range(5),2))
        test=[(tuple(edges.index(e) for e in combinations(s,2)),Q(1,5))
              for s in combinations(range(5),3)]
    else:
        test=[((i,j,2+3*((i//3)^(j//3))),Q(1,5 if t=='B' else 8))
              for i in (0,3) for j in (1,4)]
        for i,(a,b) in enumerate(combinations(range(3),2)):
            for h in (0,1):
                test.append(((i+3*h,6+a,6+b),Q(1,5)) if t=='B'
                            else ((i,i+3,6+(a,b)[h]),Q(1,4)))
    def signature(items):
        return sorted((tuple(sorted(idx)),l) for idx,l in items)
    assert signature(test)==signature(tri)
    limit = check_closure(n, tri)
    assert limit == (4 if t == 'A' else 5)
    print(t, 'generating sets checked, maximum cost', limit)
    for p in group:
        assert signature([(tuple(p[i] for i in idx),l) for idx,l in tri])==signature(tri)
    if t=='A':
        assert all(any(p[0]==i and p[1]==j for p in group)
                   for i,j in permutations(range(n),2) if set(edges[i])&set(edges[j]))
    else:
        for anchor in (0,6):
            for order in permutations((6,7,8)):
                if anchor==6 and order[0]!=6: continue
                for flips in product((0,1),repeat=3):
                    z=[0]*9
                    for i,h in enumerate(order): z[h]=10-i
                    for i,h in enumerate(flips): z[i],z[i+3]=1+h,1-h
                    z[anchor]=20
                    def accepts(p):
                        w=[z[i] for i in p]
                        return w[anchor]==20 and w[6]>=w[7] and w[1]>=w[4] and (
                            anchor==0 or (w[7]>=w[8] and w[0]>=w[3]))
                    assert any(map(accepts,group))
    print(t,'root data and symmetry OK')

check_cut()
for t in 'ABC':
    check(t)
    _,tri,_=system(t)
    line=next(row for row in Path('output/roots.txt').read_text().splitlines() if row.startswith(t+' ') and 'nodes' not in row)
    c=list(map(int,line.split()[2:]))
    c[-1]+=10**7
    reject(lambda:prove(c,tri))
    print(t,'shifted center rejected')
    reject(lambda:classify(t,True))
    print(t,'missing triangle rejected')
n,tri,G=system("C")
points={}
for line in Path('output/roots.txt').read_text().splitlines():
    if line.startswith('C ') and 'nodes' not in line and 'classes' not in line:
        a=list(map(int,line.split()[2:]))
        k=1+len(set(points.values()))
        for p in G:
            points[tuple(a[i] for i in p)]=k
for i,j in combinations(range(3),2):
    for u,v in product((-1,1),repeat=2):
        z=list(range(9))
        for h,(l,r) in enumerate(combinations(range(3),2)):
            row=[0,1,2]
            row[i],row[j]=j,i
            signs=[1,1,1]
            signs[i],signs[j]=u,v
            pos=list(combinations(range(3),2)).index(tuple(sorted((row[l],row[r]))))
            z[h]=pos+3*(signs[l]!=signs[r])
            z[h+3]=(z[h]+3)%6
        z[i+6],z[j+6]=j+6,i+6
        vals=sorted(k for c,k in points.items() if tuple(c[h] for h in z)==c)
        assert vals==([2,2,4,4] if u==v else [])
        print("C signed swap",i,j,u,v,"fixed",vals)
# A known exact metric. The stronger coordinate-wise cutoff would lose it.
_,tri,_=system('A')
order=(1,2,0,3,4)
w=[Q(5,abs(i-j)) for i,j in combinations(order,2)]
assert all(z==0 for z in evaluate(w,tri,True)[0])
assert 4>2*min(w)
assert any(all(a<=x<=b for x,(a,b) in zip(w,box)) for box in read_boxes('A'))
print("A exact Kahler metric covered, pointwise cutoff refuted")
