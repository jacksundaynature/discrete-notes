"""Small instances from addition tables, with deliberate false predictions."""
from itertools import combinations, product


def require(condition):
    if not condition:
        raise ValueError("verification failed")


def reject(name, actual, proposed):
    if actual == proposed:
        raise ValueError("false prediction survived: " + name)
    print("rejected", name)


def table(radices):
    points = list(product(*(range(d) for d in radices)))
    index = dict(zip(points, range(len(points))))
    add = [[index[tuple((a+b) % d for a,b,d in zip(x,y,radices))]
            for y in points] for x in points]
    return points, add


def obstructions(add, distinct):
    return {frozenset((x,y,z)) for x,row in enumerate(add)
            for y,z in enumerate(row) if not distinct or len({x,y,z}) == 3}


def triangles(vertices, edges):
    neighbors = {x:set() for x in vertices}
    for x,y in edges:
        neighbors[x].add(y)
        neighbors[y].add(x)
    return all(len(adj) == 2 and adj - {y} <= neighbors[y]
               for adj in neighbors.values() for y in adj) and all(neighbors.values())


def labels():
    points, add = table([3,7])
    forbidden = obstructions(add, False)
    found = []
    for f in product(range(3), repeat=7):
        b = {7*a+i for i,a in enumerate(f)}
        if not any(e <= b for e in forbidden):
            found.append(f)
    require(len(found)==14)
    normalized = [f for f in found if f[0]==1]
    print("normalized labels", *(''.join(map(str,f)) for f in normalized))
    require(len(normalized)==7)
    reject("all normalized labels constant", normalized, [(1,)*7])
    return found


def check_links(patterns):
    points, add = table([3,3,7])
    group = set(range(63))
    kernel = {7,14}  # first coordinate zero, last coordinate zero
    for distinct in (False,True):
        forbidden = obstructions(add, distinct)
        passes = []
        for f in patterns:
            b = {x for x,(a,_,h) in enumerate(points) if f[h]==a}
            links = {x:set() for x in group-b}
            for e in forbidden:
                outside = e-b
                if len(outside)==1 and len(e & b)==2:
                    links[next(iter(outside))].add(tuple(sorted(e & b)))
            for size in (0,1,2):
                for seed in combinations(sorted(group-b),size):
                    s=set(seed)
                    if any(e <= s for e in forbidden):
                        continue
                    if any(e-s <= b and len(e-s)==1 for e in forbidden if e & s):
                        continue
                    edges=set().union(*(links[x] for x in seed))
                    if triangles(b,edges):
                        passes.append((f,seed))
        expected = {(f,s) for f in patterns if len(set(f))==1
                    for s in ([(7,),(14,),(0,7),(0,14),(7,14)] if distinct else [(7,),(14,)])}
        require(set(passes)==expected)
        print("distinct" if distinct else "ordinary", "triangle links",len(passes))
        if not distinct:
            reject("translations suffice for every label", set(passes),
                   {(f,(s,)) for f in patterns for s in kernel})


def word_maximal(word, seed, distinct):
    # The template has points (1, word[i], i). Seeds have index zero.
    for shift in (1, 2, 3):
        differences = {(word[(i + shift) % 7] - word[i]) % 3 for i in range(7)}
        if len(differences) < 3:
            return False
    for i in range(7):
        # Test all points (2, y, 2i).
        blocked = {(word[i-j] + word[(i+j) % 7]) % 3 for j in (1, 2, 3)}
        blocked.update((s - word[(-2*i) % 7]) % 3 for s in seed)
        if not distinct:
            blocked.add(-word[i] % 3)
            blocked.add(-word[(4*i) % 7] % 3)
        if len(blocked) < 3:
            return False
    return True


def word_counts():
    for seed, expected in [((1,), 234), ((0, 1), 225), ((1, 2), 132)]:
        good = [f for f in product(range(3), repeat=7)
                if word_maximal(f, seed, len(seed) == 2)]
        require(len(good) == expected)
        nearly_constant = {f for f in good if max(f.count(c) for c in range(3)) >= 6}
        expected_words = set()
        if seed != (1, 2):
            expected_words = {((c-1) % 3,) + (c,)*6 for c in range(3)}
        require(nearly_constant == expected_words)
        print("seed", seed, "maximal words", len(good), "with six equal", len(nearly_constant))
    example = (0, 1, 1, 1, 1, 1, 1)
    for seed in ((1,), (0, 1)):
        require(word_maximal(example, seed, len(seed) == 2))
        require(not word_maximal(example[1:] + example[:1], seed, len(seed) == 2))


def constructions(radices):
    points, add = table(radices)
    n = len(points)
    k = radices.count(3)
    for distinct in (False,True):
        forbidden = obstructions(add,distinct)
        tests = [[] for _ in points]
        for e in forbidden:
            for v in e:
                tests[v].append(sum(1 << x for x in e if x != v))

        def legal(mask,v):
            return all(mask & test != test for test in tests[v])

        seen = {}
        attempts = successes = 0
        for coeff in product(range(3),repeat=k):
            if not any(coeff):
                continue
            values = [sum(a*b for a,b in zip(coeff,x))%3 for x in points]
            b = {i for i,u in enumerate(values) if u==1}
            for s in range(1,n):
                t = add[s][s]
                if values[s] or add[s][t]!=0 or t<s:
                    continue
                parts = {tuple(sorted((x,add[x][s],add[x][t]))) for x in b}
                require(3*len(parts)==len(b))
                seeds = [(0,s),(0,t),(s,t)] if distinct else [(s,),(t,)]
                if n == 63:
                    # Choose a second linear coordinate taking s to 1.
                    axis = 0 if points[s][0] else 1
                    def ordinate(v):
                        return points[v][axis] * points[s][axis] % 3

                for transversal in product(*sorted(parts)):
                    if n == 63:
                        word = tuple(ordinate(x) for x in sorted(transversal, key=lambda x: points[x][-1]))
                    for seed in seeds:
                        attempts += 1
                        mask = 0
                        for x in seed+transversal:
                            require(legal(mask,x))
                            mask |= 1 << x
                        maximal = all(mask >> v & 1 or not legal(mask,v) for v in range(n))
                        if n == 63:
                            coords = tuple(ordinate(v) for v in seed)
                            require(maximal == word_maximal(word, coords, distinct))
                        if maximal:
                            successes += 1
                            seen[mask] = seen.get(mask, 0) + 1
        q=3**k
        require(attempts==(q-1)*(q//3-1)//2*(3 if distinct else 2)*3**(n//9))
        print(radices, "distinct" if distinct else "ordinary", "trials, maximal, unique maximal",
              attempts,successes,len(seen))
        if n == 63:
            require(successes == (4656 if distinct else 3744))
            require(sum(v == 2 for v in seen.values()) == 24 and max(seen.values()) == 2)
        if n==9 and not distinct:
            reject("every transversal maximal",successes,attempts)


def negative_counts():
    with open("output/count.txt",encoding="ascii") as data:
        rows = [line.split() for line in data.readlines()[1:-1]]
    counts = {f:(int(a),int(b)) for n,f,a,b in rows}
    _, add = table([3])
    def families(distinct):
        bad = obstructions(add, distinct)
        legal = [set(a) for j in range(4) for a in combinations(range(3),j)
                 if not any(e <= set(a) for e in bad)]
        return [a for a in legal if not any(a < b for b in legal)]
    require(tuple(len(families(d)) for d in (False,True)) == counts["3"])
    reject("ordinary rules in distinct count",families(True),families(False))
    reject("omit the nonzero distinct pair",counts["3"],(2,2))
    reject("only largest ordinary sets",counts["4"],(1,3))


negative_counts()
check_links(labels())
word_counts()
for factors in ([3,3],[3,3,3],[3,3,7]):
    constructions(factors)
