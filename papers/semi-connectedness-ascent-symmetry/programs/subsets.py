"""A second count via optimal first blocks on vertex subsets."""
from collections import Counter
from hashlib import sha256
from functools import lru_cache
from itertools import combinations, product


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask -= bit


def graph(n, arcs):
    out = [0]*n
    for a,b in arcs:
        out[a] |= 1 << b
    return out


def tables(out):
    size = 1 << len(out)
    value = [0]*size
    first = [[] for _ in range(size)]
    pairs = [[] for _ in range(size)]
    for s in range(1, size):
        for i in bits(s):
            rest = s ^ (1 << i)
            score = value[rest]+bin(out[i] & rest).count('1')
            if score > value[s]:
                first[s].clear()
                value[s] = score
            if score == value[s]:
                first[s].append(i)
        for i in first[s]:
            for j in first[s ^ (1 << i)]:
                if i < j and not (out[i] >> j & 1):
                    pairs[s].append((1 << i) | (1 << j))
    return first, pairs


def classify():
    total = Counter()
    for digits in product(range(3),repeat=10):
        out = graph(5, [(a,b) if k==1 else (b,a)
                        for (a,b),k in zip(combinations(range(5),2),digits) if k])
        reach = [m | (1<<i) for i,m in enumerate(out)]
        for k in range(5):
            for i in range(5):
                if reach[i] >> k & 1:
                    reach[i] |= reach[k]
        if min(reach) != 31:
            continue
        first, pairs = tables(out)
        total[len(pairs[31])] += 1
        assert all(not any(not out[k] & p and all(not out[i] >> k & 1 for i in bits(p))
                           for k in first[31 ^ p]) for p in pairs[31])
        if len(pairs[31]) < 2:
            continue
        rev = graph(5, [(j,i) for i in range(5) for j in bits(out[i])])
        last = sum(1 << i for i in tables(rev)[0][31])
        usable = []
        for p in pairs[31]:
            s = 31 ^ p
            while s and not pairs[s]:
                assert len(first[s]) == 1
                s ^= 1 << first[s][0]
            if not s:
                usable.append(p)
        assert len(usable) <= 2
        assert all(last & ~(p|r) for p,r in combinations(usable,2))
        internal = [p for p in pairs[31] if pairs[31 ^ p]]
        assert len(internal) == int(len(pairs[31])==4)
        if internal:
            assert len(pairs[31 ^ internal[0]])==1 and not (usable[0] & usable[1])
    print('labeled strong graphs', sorted(total.items()))


def residual(code):
    # Terminal vertices 0..4 and chain 5,6,7. Process only eligible first blocks.
    out = graph(5, [(int(e[1]),int(e[0])) for e in code.split()])
    first,pairs = tables(out)
    checked = forks = 0
    digest = sha256()
    fork_digest = sha256()
    for q in range(1,32):
        seen = {}

        @lru_cache(None)
        def solve(s, masks):
            if not s and not masks:
                return (1,)
            banned = 0
            for m in masks:
                banned |= m
            choices = [1 << a for a in first[s] if not (1 << a) & banned]
            ties = [p for p in pairs[s] if not p & banned]
            if masks:
                ties.extend([256 | v for v in choices])
                choices.append(256)
            ans = [0]*(bin(s).count('1')+len(masks))
            for b in choices:
                tail = solve(s ^ (b & 31), masks[bool(b & 256):])
                for i,c in enumerate(tail):
                    ans[i if not i else i+1] += c
            for b in ties:
                ans[1] += solve(s ^ (b & 31), masks[bool(b & 256):])[0]
            return tuple(ans)

        for x,y in product(range(32),repeat=2):
            a = solve(31,(x,y,q))[1:]
            digest.update(bytes(str(tuple(a)), "ascii"))
            key = tuple(z-a[-1] for z in a[:-1])
            target = solve(31,())[0]
            assert any(key) or a[-1] < target
            opposite = tuple(-k for k in key)
            if opposite in seen:
                assert a[-1]+seen[opposite] < 2*target
            seen[key] = max(a[-1],seen.get(key,0))
            checked += 1
        for p in range(1,32):
            if any(not (p|q) >> i & 1 for i in first[31]):
                continue
            # After y, either singleton may start, alone or tied with the other.
            # Every terminal starter has a singleton input.
            after_y = [target]+[u+v for u,v in zip(solve(31,(q,))[1:],solve(31,(p,))[1:])]
            for h in range(32):
                for free in (False,True):
                    f = [0]+after_y
                    if free:
                        # Start with a or with the tied pair y,a.
                        f[0] = solve(31,(q,))[0]
                        for i,z in enumerate(solve(31,(h,q))[1:]):
                            f[i+1] += z
                    fork_digest.update(bytes(str(tuple(f)), "ascii"))
                    opposite = tuple(f[-1]-z for z in f[:-1])
                    assert any(opposite) or f[-1]<6*target
                    if opposite in seen:
                        assert f[-1]+seen[opposite]<6*target
                    forks += 1
        solve.cache_clear()
    print(code,checked,forks)
    print(digest.hexdigest())
    print(fork_digest.hexdigest())


def profile(n, arcs, limit):
    # External edges must go forward. Internal optimal choices come from tables.
    comps, external = [], []
    for vertices, edges in arcs:
        if vertices:
            mask = sum(1 << v for v in vertices)
            local = graph(len(vertices), [(vertices.index(i),vertices.index(j)) for i,j in edges])
            first,pairs = tables(local)
            comps.append((vertices,mask,first,pairs))
        else:
            external.extend(edges)

    @lru_cache(None)
    def visit(s, left):
        if s == 0:
            return Counter({():1}) if left == 0 else Counter()
        if 2*left > bin(s).count('1'):
            return Counter()
        forbidden = 0
        for i,j in external:
            if s >> i & 1:
                forbidden |= 1 << j
        single, double = [], []
        for vertices,mask,first,pairs in comps:
            t = sum(1 << i for i,v in enumerate(vertices) if s >> v & 1)
            new = [1 << vertices[i] for i in first[t] if not forbidden >> vertices[i] & 1]
            double.extend(a | b for a in single for b in new)
            single.extend(new)
            for pair in pairs[t]:
                block = sum(1 << vertices[i] for i in bits(pair))
                if not block & forbidden:
                    double.append(block)
        res = Counter()
        for k,choices in ((1,single),(2,double)):
            if k == 2 and not left:
                continue
            for block in choices:
                for tail,c in visit(s ^ block,left-(k-1)).items():
                    res[(k,)+tail] += c
        return res

    ans = visit((1 << n)-1,limit)
    visit.cache_clear()
    return ans


def middle():
    tested = kept = 0
    for extra in [[],[(4,6)],[(4,6),(5,7)]]:
        parts = [([0,1,2],[(0,1),(1,2),(2,0)]),([3],[]),
                 ([4,5,6,7],[(4,5),(5,6),(6,7),(7,4)]+extra),
                 ([8,9,10],[(8,9),(9,10),(10,8)])]
        for v,u in combinations(range(4,8),2):
            for a,b in [(v,u),(u,v)]:
                for l,r in product(range(1,8),repeat=2):
                    edges = [(i,3) for i in range(3)]+[(3,8+i) for i in range(3)]
                    edges += [(i,a) for i in bits(l)]+[(b,8+i) for i in bits(r)]
                    current = parts+[([],edges)]
                    p = profile(11,current,4)
                    tested += 1
                    if len(p)==35 and len(set(p.values()))==1:
                        kept += 1
                        h = profile(11,current,3)
                        assert len(h)!=56 or len(set(h.values()))>1
    print('middle',tested,kept,'survived both',0)


def nine():
    parts = [([0,1,2],[(0,1),(1,2),(2,0)]),([3],[]),([4],[]),
             ([5,6,7,8],[(5,6),(6,7),(7,8),(8,5)])]
    checked = 0
    for l,r in product(range(1,8),repeat=2):
        for p,q in product(range(1,16),repeat=2):
            arcs = [(i,3) for i in bits(l)]+[(i,4) for i in bits(r)]
            arcs += [(3,i+5) for i in bits(p)]+[(4,i+5) for i in bits(q)]
            data = parts+[([],arcs)]
            f = profile(9,data,1)
            vec = [f[(1,)*i+(2,)+(1,)*(7-i)] for i in range(8)]
            assert len(set(vec))>1
            if (l,r,p,q)==(1,6,7,8):
                assert vec==[0,20,35,35,35,25,15,0]
                assert profile(9,data,0)[(1,)*9]==126
                print('nine-vertex example', vec, 'strict',126)
            checked += 1
    print('nine-vertex family',checked,'constant vectors',0)


if __name__ == '__main__':
    for edges,expected in [([(0,1),(0,2)],[0,1]), ([(0,1),(1,2),(2,0)],[0,0]),
                           ([(0,1),(0,2),(1,3),(2,3)],[0,1,0]), ([],[12,12,12])]:
        n = len(expected)+1
        f = profile(n,[(list(range(n)),edges)],1)
        assert [f[(1,)*i+(2,)+(1,)*(n-2-i)] for i in range(n-1)] == expected
    print('controls passed')
    classify()
    for code in ['03 12 24 34 40 41','03 12 23 24 34 40 41',
                 '03 12 23 24 31 34 40','03 12 14 23 31 34 40','03 12 14 23 24 31 34 40']:
        residual(code)
    middle()
    nine()
