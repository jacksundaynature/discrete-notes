"""Builds the cycles of Sections 2-4 of the note for small n, d and verifies them from the definition.
Python 3, standard library. usage: python3 check_cycles.py"""
import itertools, math, random
from fractions import Fraction as Fr

def red(w):
    o = {v: i + 1 for i, v in enumerate(sorted(set(w)))}
    return tuple(o[v] for v in w)

# ---------- verifier: uses only the definition of a u-cycle with incomparable elements ----------
def extensions(w):
    """all permutations of [n] that are linear extensions of the word w (equal entries incomparable)"""
    n = len(w)
    for p in itertools.permutations(range(1, n + 1)):
        if all((p[i] < p[j]) for i in range(n) for j in range(n) if w[i] < w[j]):
            yield p

def is_ucycle(rows, n, cache={}):
    length = len(rows[0]); seen = set()
    for s in range(length):
        ext = []
        for row in rows:
            w = red([row[(s + t) % length] for t in range(n)])
            if w not in cache: cache[w] = list(extensions(w))
            ext.append(cache[w])
        for tup in itertools.product(*ext):
            if tup in seen: return False
            seen.add(tup)
    return len(seen) == math.factorial(n) ** len(rows)

# ---------- construction ----------
def build_graph(n, r, i, rng):
    """compressed graph: list of arcs (tail, head, rows); each row is ('strict', sigma) or ('tie', None)"""
    m = n - 1
    perms = list(itertools.permutations(range(1, n + 1)))
    twin = lambda p: abs(p[0] - p[-1]) == 1
    mono = lambda p: list(p) in (sorted(p), sorted(p, reverse=True))
    bundles = {}; singles = []
    for tup in itertools.product(perms, repeat=r):
        J = tuple(k for k in range(r) if twin(tup[k]))
        if J and all(mono(tup[k]) for k in range(r) if k not in J):
            v = tuple(red(p[:-1]) for p in tup)
            bundles.setdefault((J, v), []).append(tup)
        else:
            singles.append(tup)
    orbits = []; done = set()
    for J, v in bundles:
        if (J, v) in done: continue
        orb = []; u = v
        while (J, u) not in done:
            done.add((J, u)); orb.append((J, u))
            u = tuple(u[k][1:] + u[k][:1] if k in J else u[k] for k in range(r))
        assert len(orb) == m
        orbits.append(orb)
    cap = [2 ** len(o[0][0]) - 1 for o in orbits]
    assert sum(cap) * m == 2 ** r * (1 + math.factorial(m)) ** r - (2 + math.factorial(m)) ** r
    assert 0 <= i <= sum(cap)
    order = list(range(len(orbits))); rng.shuffle(order)
    save = [0] * len(orbits); left = i
    for o in order:
        save[o] = min(left, cap[o]); left -= save[o]
    arcs = []
    def arc(rows, tup):
        return (tuple(red(p[:-1]) for p in tup), tuple(red(p[1:]) for p in tup), rows, frozenset())
    for tup in singles:
        arcs.append((tuple(red(p[:-1]) for p in tup), tuple(red(p[1:]) for p in tup),
                     tuple(('strict', p) for p in tup), frozenset([tup])))
    for o, orb in enumerate(orbits):
        J = orb[0][0]; parts_wanted = 2 ** len(J) - save[o]
        for key in orb:
            tups = bundles[key]
            choices = {k: sorted({t[k] for t in tups}) for k in J}
            parts = [dict()]                       # a part = fixed coordinates {row: 0/1}
            while len(parts) < parts_wanted:
                P = rng.choice([p for p in parts if len(p) < len(J)])
                k = rng.choice([k for k in J if k not in P])
                parts.remove(P); parts += [{**P, k: 0}, {**P, k: 1}]
            for P in parts:
                members = [t for t in tups if all(t[k] == choices[k][b] for k, b in P.items())]
                t0 = members[0]
                rows = tuple(('tie', None) if (k in J and k not in P) else ('strict', t0[k]) for k in range(r))
                arcs.append((tuple(red(p[:-1]) for p in t0), tuple(red(p[1:]) for p in t0), rows, frozenset(members)))
    return arcs

def euler(arcs, start, rng, last=None):
    out = {}
    for a in arcs: out.setdefault(a[0], []).append(a)
    for l in out.values(): rng.shuffle(l)
    stack = [(start, None)]; path = []
    while stack:
        v = stack[-1][0]
        if out.get(v):
            a = out[v].pop(); stack.append((a[1], a))
        else:
            _, a = stack.pop()
            if a is not None: path.append(a)
    path.reverse()
    assert len(path) == len(arcs), "not Eulerian / not connected"
    if last is not None:                           # rotate the circuit so that `last` is the final arc
        k = next(k for k, a in enumerate(path) if a is last) + 1
        path = path[k:] + path[:k]
    assert all(path[k][1] == path[k + 1][0] for k in range(len(path) - 1)) and path[0][0] == start == path[-1][1]
    return path

def lift(path, m, r):
    rows = [[Fr(x) for x in path[0][0][k]] for k in range(r)]
    for _, _, spec, _ in path:
        for k in range(r):
            kind, p = spec[k]; row = rows[k]
            if kind == 'tie': row.append(row[-m]); continue
            old = sorted(row[-m:]); j = p[-1]                  # new entry gets rank j among the n
            if j == 1: x = old[0] - 1
            elif j == m + 1: x = old[-1] + 1
            else: x = (old[j - 2] + old[j - 1]) / 2
            row.append(x)
    return rows

def reserve(arcs, tuples):
    res = []
    for t in tuples:
        hit = [a for a in arcs if t in a[3]]
        assert len(hit) == 1
        res.append(hit[0])
    assert len({id(a) for a in res}) == len(res)
    ids = {id(a) for a in res}
    return res, [a for a in arcs if id(a) not in ids]

def build(n, r, i, rng, mutate=False):
    m = n - 1; arcs = build_graph(n, r, i, rng)
    if n >= 4:
        X = list(range(9 * n, 9 * n - m, -1))                        # template of Section 3
        word = X + list(range(1, m + 1)) + [20 * n, 2 * n] + list(range(8 * n, 8 * n - m, -1))
        P = [red(word[s:s + n]) for s in range(2 * n)]
        res, rest = reserve(arcs, [(p,) * r for p in P])
        D = tuple(range(m, 0, -1))
        lastp = (3,) + tuple(range(n, 3, -1)) + (2, 1)
        target = (lastp,) + (tuple(range(n, 0, -1)),) * (r - 1)
        last = [a for a in rest if target in a[3]]; assert len(last) == 1
        path = euler(rest, (D,) * r, rng, last[0])
        assert path[-1] is last[0]
        rows = lift(path, m, r)
        for k in range(r):
            row = rows[k]; A = row[:m]
            low = min(row) - 2 * n; L = [low + t for t in range(m)]; H = max(row) + 1
            T = (L[-1] + min(row)) / 2
            if res[m - 1][2][k][0] == 'tie': row[-1] = L[-1]          # window starting at X_m
            if res[2 * n - 1][2][k][0] == 'tie' and not mutate: T = A[-1]   # window starting at T
            row += L + [H, T]
    elif r == 1:
        return [[1, 4, 5, 2, 4, 3]] if i == 0 else [[1, 2, 3, 2]]
    else:
        bits = [(0, 0), (0, 1), (0, 1), (1, 1), (1, 0), (1, 0), (0, 0)]     # Section 4
        other = {(0, 0): (1, 2, 3), (1, 1): (3, 2, 1)}
        def sigma(k, t):
            a, b = bits[t][k == 1], bits[t + 1][k == 1]
            if a == b: return other[a, a]
            if k != 1: return (2, 3, 1) if a == 0 else (3, 1, 2)
            return (2, 3, 1) if a == 0 else (2, 1, 3)
        res, rest = reserve(arcs, [tuple(sigma(k, t) for k in range(r)) for t in range(6)])
        start = ((1, 2),) * r
        rows = lift(euler(rest, start, rng), m, r)
        for k in range(r):
            row = rows[k]; b, c = row[0], row[1]; x, y = row[-2], row[-1]; assert x < y and b < c
            tie = lambda t: res[t][2][k][0] == 'tie'
            if k != 1:
                u = max(y, b, c) + 3
                w = u if tie(2) else u - 1
                a = c if (tie(5) and not mutate) else c + 1
                row += [u, u + 1, w, a]
            else:
                u = x if tie(0) else x - 1
                v = min(x, u, b) - 3
                a = v if (tie(3) and not mutate) else v + 1
                row += [u, v, v - 1, a]
    return rows

def Bmax(n, r):
    F = math.factorial(n - 1)
    return (2 ** r * (1 + F) ** r - (2 + F) ** r) // (n - 1)

rng = random.Random(886); total = 0
for n, r, step in [(3, 1, 1), (3, 2, 1), (3, 3, 1), (3, 4, 1), (4, 1, 1), (4, 2, 1), (4, 3, 7), (5, 1, 1), (5, 2, 1), (6, 1, 1)]:
    B = Bmax(n, r); values = sorted(set(range(0, B + 1, step)) | {B})
    for i in values:
        rows = build(n, r, i, rng)
        assert len(rows[0]) == math.factorial(n) ** r - (n - 1) * i and all(len(x) == len(rows[0]) for x in rows)
        assert is_ucycle(rows, n), (n, r, i)
    total += len(values)
    print(f"n={n} d={r+1}: B={B}, {len(values)} values of i verified", flush=True)
print("cycles verified:", total)

# controls: the verifier and the joining rules are not vacuous
bad = build(4, 2, 5, rng); bad[0][3] += 100
print("control, one entry changed: accepted =", is_ucycle(bad, 4))
assert not is_ucycle(bad, 4)
for n, r in [(4, 2), (3, 3)]:
    failed = sum(not is_ucycle(build(n, r, Bmax(n, r), rng, mutate=True), n) for _ in range(20))
    print(f"control n={n} d={r+1}: tie at the join ignored -> rejected in {failed} of 20 runs")
    assert failed > 0
print("all checks passed")
