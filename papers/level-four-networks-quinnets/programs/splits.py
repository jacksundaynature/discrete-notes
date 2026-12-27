from itertools import product
from collections import Counter

def branch(m):
    # Include the stem split of each recursively generated subtree.
    if m & (m-1) == 0:
        yield (m,)
        return
    a = (m-1) & m
    while a:
        if a < (m ^ a):
            for l in branch(a):
                for r in branch(m ^ a):
                    yield (m,) + l + r
        a = (a-1) & m

def swap(s,f):
    d = (s ^ (s >> 1)) & f
    return s ^ d ^ (d << 1)

F = [f for f in range(86) if f & 85 == f]
def norm(s,m):
    return min(s,m^s)
def clean(S,m):
    # Each internal split must change under the simultaneous pair flip.
    return all(s & (s-1) == 0 or (m^s) & ((m^s)-1) == 0
               or swap(s,85) != s for s in S)

def card(U,i):
    m = 1023 ^ (3 << i)
    S = {norm(s&m,m) for s in U} - {0}
    if not clean(S,m):
        return ()
    return min(tuple(sorted(norm(swap(s,f),m) for s in S))
               for f in F if f&m == f)

def attach(T,x,y,b):
    # x and y are edge masks. On one edge, b selects the nearer tip.
    X,Y = (512,256) if b else (256,512)
    for s in T:
        cluster = s
        if s != x and (s & x) == x:
            cluster |= X
        if s != y and (s & y) == y:
            cluster |= Y
        yield cluster
    yield x | X
    yield y | Y | (X if x == y else 0)
    yield 256
    yield 512

def run():
    seen = set()
    cnt = Counter()
    labelled = 0
    for T in branch(127):
        labelled += 1
        T = tuple(sorted(T))
        if T in seen or not clean(T,255):
            continue
        # The stabilizer preserves the family of splits setwise.
        H = []
        for f in F:
            U = tuple(sorted(norm(swap(s,f),255) for s in T))
            seen.add(U)
            if U == T:
                H.append(f)
        cnt['trees',len(H)] += 1
        def single(x):
            return min(norm(swap(x,f),255) for f in H)
        keys = set()
        for x,y in product(T,repeat=2):
            for b in range(1+(x==y)):
                # A complemented shared split reverses the order bit.
                images = [(swap(x,f),swap(y,f)) for f in H]
                if (x,y,b) != min((norm(u,255),norm(v,255),b^int(x==y and u>127))
                                  for u,v in images):
                    continue
                U = list(attach(T,x,y,b))
                D = tuple(card(U,i) for i in range(0,8,2))
                k = (single(x),single(y),D)
                if k in keys:
                    cnt['collisions'] += 1
                    raise ValueError((T, x, y, b, k))
                keys.add(k)
                cnt['clean',4-D.count(())] += 1
        cnt['orbits'] += len(keys)
        cnt['extra'] += len(keys)-len({k[:2] for k in keys})
        cnt['no singles'] += len(keys)-len({k[2] for k in keys})
    assert labelled == 10395
    assert set(k[1] for k in cnt if isinstance(k, tuple) and k[0] == 'trees') == {1, 2}
    print('labelled binary trees', labelled)
    print('trivial group', cnt['trees', 1])
    print('group of order two', cnt['trees', 2])
    print('cores', cnt['trees', 1] + cnt['trees', 2])
    print('placement orbits', cnt['orbits'])
    for j in range(5):
        print('clean deletions', j, cnt['clean', j])
    print('excess with both singletons and all deletion entries', cnt['collisions'])
    print('excess without singletons', cnt['no singles'])
    print('excess without deletions', cnt['extra'])
run()
