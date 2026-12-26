# Cell types of the strip construction (16 columns, 12 rows, 200 units per row, odd columns raised by 10 units):
# the contact graph of the targets of each type is a path between its ports, or a triangle with three paths to the ports.
import itertools
from pbuild import cell_targets, S, ROWS, WCOL, CX, sh, key

TYPES = ['LR', 'LR*', 'UD', 'UD*', 'LU', 'LD', 'RU', 'RD', 'LRU', 'LRD', 'LUD', 'RUD']

def targets(name):
    d = name.rstrip('*'); t = cell_targets(set(d), name.endswith('*'))
    return sorted((j, int(round(a * S)) + sh(j), int(round(b * S)) + sh(j)) for j in t for a, b in t[j])

def touch(s, t):
    (j, a, b), (k, c, d) = s, t
    if j == k: return b == c or d == a
    return abs(j - k) == 1 and max(a, c) <= min(b, d)

def analyse(name):
    T = targets(name); d = name.rstrip('*'); n = len(T); top = ROWS * S
    E = [(p, q) for p, q in itertools.combinations(range(n), 2) if touch(T[p], T[q])]
    adj = {k: set() for k in range(n)}
    for p, q in E: adj[p].add(q); adj[q].add(p)
    port = {}
    for k, (j, a, b) in enumerate(T):
        if j == 0: assert 'L' in d and (a, b) == (5*S, 7*S); port['L'] = k
        if j == WCOL - 1: assert 'R' in d and (a, b) == (6*S + 10, 8*S + 10); port['R'] = k
        if j == CX and b == top: assert 'U' in d; port['U'] = k
        if j == CX and a == 0: assert 'D' in d; port['D'] = k
        assert 0 <= a < b <= top + 10
        if j != CX: assert 0 < a and b < top
    assert sorted(port) == sorted(d), 'ports'
    seen = {0}; todo = [0]
    while todo:
        for k in adj[todo.pop()] - seen: seen.add(k); todo.append(k)
    assert len(seen) == n, 'not connected'
    tri = [c for c in itertools.combinations(range(n), 3) if all(touch(T[p], T[q]) for p, q in itertools.combinations(c, 2))]
    ends = set(port.values())
    if len(d) == 2:
        assert not tri and len(E) == n - 1 and all(len(adj[k]) == (1 if k in ends else 2) for k in range(n))
        arms = {d: n}
    else:
        assert len(tri) == 1; c = set(tri[0])
        assert len(E) == n and all(len(adj[k]) == (1 if k in ends else 2) or k in c for k in range(n))
        arms = {}
        for s in c:
            prev, cur, L = None, s, 1
            while True:
                nxt = [k for k in adj[cur] if k != prev and k not in c]
                if not nxt: break
                prev, cur, L = cur, nxt[0], L + 1
            assert cur in ends
            arms[[x for x, k in port.items() if k == cur][0]] = L
        assert sorted(arms) == sorted(d) and sum(arms.values()) == n
    return T, E, port, arms

if __name__ == '__main__':
    A = {}
    for name in TYPES:
        T, E, port, arms = analyse(name); A[name] = arms
        print(name, 'targets', n if (n := len(T)) else 0, 'ports', ' '.join('%s:%d' % kv for kv in sorted(port.items())), 'arms', arms)
        print('   targets (column: bottom-top in rows):', ' '.join('%d:%g-%g' % (j, a/S, b/S) for j, a, b in T))
    assert A['LR*']['LR'] == A['LR']['LR'] + 1 and A['UD*']['UD'] == A['UD']['UD'] + 1
    print('all %d types: path between the ports, or triangle with three paths to the ports; the starred types have one more target' % len(TYPES))
