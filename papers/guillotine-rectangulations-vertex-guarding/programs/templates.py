# The finite case check behind Lemma 4: for each of the cell types, the contact graph of its
# target intervals (two targets touch if they are in the same column and share an end, or are
# in neighbouring columns and their closed height intervals meet).
import itertools
from build import template

TYPES = ['LR', 'LR*', 'UD', 'UD*', 'LU', 'LD', 'RU', 'RD', 'LRU', 'LRD', 'LUD', 'RUD']
FULL = 12 * 20

def targets(name):
    t = template(set(name.rstrip('*')), name.endswith('*'))
    return sorted((j, int(round(a*20)) + j % 2, int(round(b*20)) + j % 2) for j in t for a, b in t[j])

def touch(s, t):
    (j, a, b), (k, c, d) = s, t
    if j == k: return b == c or d == a
    return abs(j-k) == 1 and max(a, c) <= min(b, d)

def analyse(name):
    T = targets(name); d = name.rstrip('*'); n = len(T)
    E = [(p, q) for p, q in itertools.combinations(range(n), 2) if touch(T[p], T[q])]
    port = {}
    for k, (j, a, b) in enumerate(T):
        # only these targets can touch a neighbouring cell
        if j == 0: assert 'L' in d and (a, b) == (100, 140); port['L'] = k
        if j == 5: assert 'R' in d and (a, b) == (121, 161); port['R'] = k
        if j == 2 and b == FULL: assert 'U' in d; port['U'] = k
        if j == 2 and a == 0: assert 'D' in d; port['D'] = k
        assert 0 <= a < b <= FULL + 1
        if j != 2: assert 0 < a and b < FULL
    assert sorted(port) == sorted(d), 'ports'
    adj = {k: set() for k in range(n)}
    for p, q in E: adj[p].add(q); adj[q].add(p)
    tri = [c for c in itertools.combinations(range(n), 3) if all(touch(T[p], T[q]) for p, q in itertools.combinations(c, 2))]
    ends = set(port.values())
    seen = {0}; todo = [0]
    while todo:
        for k in adj[todo.pop()] - seen: seen.add(k); todo.append(k)
    assert len(seen) == n, 'contact graph not connected'
    if len(d) == 2:
        assert not tri and len(E) == n-1, 'not a tree without triangle'
        assert all(len(adj[k]) == (1 if k in ends else 2) for k in range(n)), 'not a path between the ports'
        arms = {d: n}
    else:
        assert len(tri) == 1
        c = set(tri[0]); cols = sorted(T[k][0] for k in c)
        assert len(set(cols)) == 2, 'triangle must be two stacked targets and a straddler'
        rest = [e for e in E if not (e[0] in c and e[1] in c)]
        assert len(rest) == n-3, 'extra contacts'
        arms = {}
        for s in c:
            prev, cur, L = None, s, 1
            while True:
                nxt = [k for k in adj[cur] if k != prev and k not in c]
                if not nxt: break
                assert len(nxt) == 1; prev, cur, L = cur, nxt[0], L+1
            assert cur in ends
            arms[[x for x, k in port.items() if k == cur][0]] = L
        assert sorted(arms) == sorted(d) and sum(arms.values()) == n
    return T, E, port, arms

if __name__ == '__main__':
    A = {}
    for name in TYPES:
        T, E, port, arms = analyse(name); A[name] = arms
        nm = lambda k: 't%d' % k
        print(name, 'targets', ' '.join('%s=c%d[%g,%g]' % (nm(k), j, a/20, b/20) for k, (j, a, b) in enumerate(T)))
        print('   contacts', ' '.join('%s-%s' % (nm(p), nm(q)) for p, q in E))
        print('   ports', ' '.join('%s:%s' % (x, nm(k)) for x, k in sorted(port.items())), ' arm sizes', arms)
    assert A['LR*']['LR'] == A['LR']['LR'] + 1 and A['UD*']['UD'] == A['UD']['UD'] + 1
    print('all %d types are a path between their two ports, or a triangle with three paths to the three ports' % len(TYPES))
