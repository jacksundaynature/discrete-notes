"""Checks for the reduction of paper.md (NP-completeness for fixed bounds).  Python 3.9+, standard library only, exact.
A tournament is a list out[v] of bit masks; a cut is given by the mask S of one side."""
import itertools, random, sys
if not __debug__: raise SystemExit("Assertions required: do not run with python -O or PYTHONOPTIMIZE")
F = [2794, 5500, 3001, 5616, 7841, 6080, 3732, 7426, 2641, 5258, 6405, 4650, 325]
C = [70, 108, 16, 37, 11, 85, 28]
D = 8064
MASK = {(0, 0): 2757, (0, 1): 3008, (0, 2): 3717, (1, 0): 5538, (1, 1): 5890, (1, 2): 5896}
def bits(m):
    while m:
        b = m & -m; yield b.bit_length() - 1; m ^= b
def cnt(m): return bin(m).count('1')
def is_tournament(out):
    n = len(out); inn = [0] * n
    for v in range(n):
        for u in bits(out[v]): inn[u] |= 1 << v
    return all(out[v] & inn[v] == 0 and out[v] | inn[v] == (1 << n) - 1 ^ 1 << v for v in range(n))
def acyclic(out, S):
    """out-neighbourhoods across the cut are nested"""
    R = (1 << len(out)) - 1 ^ S; L = sorted((out[s] & R for s in bits(S)), key=cnt)
    return all(a & ~b == 0 for a, b in zip(L, L[1:]))
def acyclic_direct(out, S):
    """repeated deletion of sources of the digraph of the arcs across the cut"""
    n = len(out); left = (1 << n) - 1; R = left ^ S; inn = [0] * n
    for v in range(n):
        for u in bits(out[v] & (R if S >> v & 1 else S)): inn[u] |= 1 << v
    while left:
        src = sum(1 << v for v in bits(left) if not inn[v] & left)
        if not src: return False
        left &= ~src
    return True
def all_cuts(out, order=None):
    """all acyclic cuts, one side containing the first vertex, by adding vertices (restrictions of acyclic cuts are acyclic)"""
    order = order or list(range(len(out))); level = [(1 << order[0], 0)]; top = 1
    def fits(A, B, v):
        N = out[v] & B; M = B & ~N
        return not any(N & ~out[a] and M & out[a] for a in bits(A))
    for v in order[1:]:
        level = [(A | 1 << v, B) for A, B in level if fits(A, B, v)] + [(A, B | 1 << v) for A, B in level if fits(B, A, v)]; top = max(top, len(level))
    return [A for A, B in level], top
def proper(S, n): return 2 <= cnt(S) <= n - 2
def H(out):
    """for all ordered pairs u, v there is w with u -> w -> v"""
    n = len(out); full = (1 << n) - 1; inn = [full & ~out[v] & ~(1 << v) for v in range(n)]
    return all(u == v or out[u] & inn[v] for u in range(n) for v in range(n))

def build(ncol, cons, pins=True, C=C, F=F, MASK=MASK, group=True):
    """ncol columns, 0 and 1 are the constants A and B; cons = quadruples of columns.
    Returns out, info; info[v] = ('F',i) / ('anchor',colour,type,triangle id or None) / ('col',i,kind,...)"""
    V = [('F', i) for i in range(7)]; pos = [-1] * 7; slot = 0; tri = 0
    def separator():
        nonlocal tri, slot
        for p in (0, 1):
            for h in range(3): V.append(('anchor', p, h, tri)); pos.append(slot)
            tri += 1; slot += 1
    first = True
    def new(items):
        nonlocal slot, first
        if not first: separator()
        first = False
        for x in items: V.append(x); pos.append(slot)
        slot += 1
    for i in range(ncol): new([('col', i, 'f')])
    occ = [0] * ncol
    for q, quad in enumerate(cons):
        L = []
        for a, i in enumerate(quad): L.append(('col', i, 'p', occ[i], q, a)); occ[i] += 1
        new(L)
    for i in range(ncol):
        for t in range(occ[i]):
            for j in range(3): new([('col', i, 'w', t, j)])
    for i in range(ncol):
        new([('col', i, 'c', 0), ('anchor', 0, 0, None), ('col', i, 'c', 1), ('anchor', 1, 0, None)])
        for j in range(2, 7): new([('col', i, 'c', j)])
    for i in reversed(range(ncol)): new([('col', i, 'l')])
    G0 = tri; separator()
    V += [('F', i) for i in range(7, 13)]; pos += [slot] * 6
    n = len(V); out = [0] * n
    def r(x): return 3 if x[2] == 'p' else x[4]
    def column(x, y):
        """does x beat y, both in one column, x listed before y"""
        a, b = x[2], y[2]
        if a == 'f': return False
        if b == 'l': return False
        if a == 'c': return C[x[3]] >> y[3] & 1
        if b == 'c': return r(x) == y[3]
        if a == 'p' and b == 'p': return True
        if a == 'p': return x[3] != y[3]            # W_t beats p_t and loses to the other ports
        if x[3] == y[3]: return (y[4] - x[4]) % 3 == 1
        return (y[4] - x[4]) % 3 != 1
    def beats(i, j):                                  # i < j
        x, y = V[i], V[j]; same = pos[i] == pos[j]
        if x[0] == 'F' and y[0] == 'F': return F[x[1]] >> y[1] & 1
        if x[0] == 'F' or y[0] == 'F':
            f, z = (x, y) if x[0] == 'F' else (y, x); m = D if z[0] == 'col' else MASK[z[1], z[2]]
            zb = m >> f[1] & 1; return (not zb) if x[0] == 'F' else zb
        if x[0] == 'anchor' and y[0] == 'anchor':
            if x[1] != y[1]: return True
            if x[3] is not None and x[3] == y[3]: return (y[2] - x[2]) % 3 == 1
            return False
        if x[0] == 'col' and y[0] == 'col':
            if same and x[2] == 'p': return (x[5], y[5]) != (0, 3)
            return column(x, y) if x[1] == y[1] else True
        if same: return not (x[2:] == ('c', 0) and y[0] == 'anchor' and y[1] == 1)   # c0 a c1 b with b -> c0
        if pins and y[0] == 'anchor' and y[3] is not None and x[2] == 'f' and (x[1], y[3]) in ((0, G0), (1, G0 + 1)): return False
        return True
    for i in range(n):
        for j in range(i + 1, n):
            if beats(i, j): out[i] |= 1 << j
            else: out[j] |= 1 << i
    return out, V
def formula(nvar, clauses, group1=False):
    """columns A=0, B=1, x_i = 2i+2, not x_i = 2i+3; a literal is (variable, sign)"""
    lit = lambda l, neg=0: 2 * l[0] + 2 + ((not l[1]) ^ neg); cons = []
    if group1: cons += [(t, 0, t, 1) for t in range(2, 2 * nvar + 2)]
    for i in range(nvar): cons += [(2 * i + 2, 0, 2 * i + 3, 0), (2 * i + 2, 1, 2 * i + 3, 1)]
    return 2 * nvar + 2, cons + [(lit(a), lit(b, 1), lit(c), 1) for a, b, c in clauses]
def intended(V, col):
    """the cut belonging to values of the columns: mask of the vertices of colour 0"""
    return sum(1 << i for i, x in enumerate(V) if (x[1] % 2 if x[0] == 'F' else x[1] if x[0] == 'anchor' else col[x[1]]) == 0)
def assignments(nvar, clauses):
    for a in itertools.product((0, 1), repeat=nvar):
        if all(any(a[v] == s for v, s in c) for c in clauses): yield a
def order(V): 
    """frame, anchors, first and last vertices of the columns, then the other vertices"""
    key = lambda i: (0 if V[i][0] == 'F' else 1 if V[i][0] == 'anchor' else 2 if V[i][2] in 'fl' else 3, i)
    return sorted(range(len(V)), key=key)

def finite_facts(F=F, C=C, MASK=MASK):
    """the finite statements of Lemma 3; returns the list of those that fail"""
    bad = []; n = 13; full = (1 << n) - 1; inc = lambda x, y: x & ~y and y & ~x
    if not (is_tournament(F) and is_tournament(C)): return ['tournament']
    if not all(F[i] >> j & 1 for i in range(13) for j in range(i + 1, 13) if (i + j) % 2): bad.append('forward')
    ev = sum(1 << i for i in range(0, 13, 2)); od = full ^ ev
    if [S for S in range(1, 1 << 13, 2) if proper(S, 13) and acyclic_direct(F, S)] != [ev]: bad.append('F')
    L = [D] + list(MASK.values())
    if not all(inc(x, y) for x, y in itertools.combinations(L, 2)): bad.append('masks')
    if not all(inc(m & ~(1 << i), F[i]) for m in L for i in range(13)): bad.append('mask-row')
    for (p, h), m in MASK.items():
        P = od if p else ev
        if (m ^ D) & ~P or not m & P & 127 or not ~m & P & D: bad.append('colour')
    for i, j in itertools.combinations(range(7), 2):
        X = {i, j}
        while not {0, 1} <= X:
            Y = X | {z for a, b in itertools.combinations(sorted(X), 2) for z in bits(C[b] & ~C[a])}
            if Y == X: bad.append('C'); break
            X = Y
    if not all(C[i] & ~(1 << r) for i in range(7) for r in range(4)) or not all(any(C[j] >> i & 1 for j in range(7)) for i in range(7)): bad.append('C-neighbours')
    return sorted(set(bad))

def propagate(out, S, R):
    """all consequences of the rule: three vertices of an alternating directed 4-cycle coloured in the forbidden way fix the fourth"""
    n = len(out); full = (1 << n) - 1; inn = [full & ~out[v] & ~(1 << v) for v in range(n)]; side = [S, R]; ch = True
    def bad(x, A, B): return any(out[x] & inn[a] & B and out[a] & inn[x] & B for a in bits(A))   # x cannot join A
    while ch:
        ch = False
        for x in bits(full & ~side[0] & ~side[1]):
            b0, b1 = bad(x, side[0], side[1]), bad(x, side[1], side[0])
            if b0 and b1: return None
            if b0 or b1: side[1 if b0 else 0] |= 1 << x; ch = True
    return side

def main():
    rng = random.Random(189)
    assert finite_facts() == []; print('Lemma 3 (finite facts about the two small tournaments and the masks): all hold')
    F2 = list(F); F2[0] ^= 4; F2[2] ^= 1; C2 = [127 >> i + 1 << i + 1 for i in range(7)]; M2 = dict(MASK); M2[0, 1] = M2[0, 0]
    print('controls: one arc of F reversed:', finite_facts(F=F2), '; C transitive:', finite_facts(C=C2), '; two equal masks:', finite_facts(MASK=M2))
    assert finite_facts(F=F2) and finite_facts(C=C2) and finite_facts(MASK=M2)
    for _ in range(300):
        n = rng.randint(2, 8); out = [0] * n
        for i in range(n):
            for j in range(i): a, b = (i, j) if rng.random() < .5 else (j, i); out[a] |= 1 << b
        good = {S for S in range(1, 1 << n, 2) if acyclic_direct(out, S)}
        assert good == {S for S in range(1, 1 << n, 2) if acyclic(out, S)} == set(all_cuts(out)[0])
        if n >= 4: assert H(out) == (not any(acyclic(out, 1 << u | 1 << v) for u in range(n) for v in range(u)))
    print('three tests for acyclic cuts, and condition (H), agree on 300 random tournaments')
    x, nx, y, ny = (0, 1), (0, 0), (1, 1), (1, 0)
    cases = [('no variable', 0, []), ('x', 1, [(x, x, x)]), ('one free variable', 1, []), ('x and not x', 1, [(x, x, x), (nx, nx, nx)]),
             ('three clauses on x, y', 2, [(x, y, y), (x, ny, ny), (nx, x, y)][:2] + [(nx, y, y)]), ('four clauses on x, y', 2, [(x, y, y), (x, ny, ny), (nx, y, y), (nx, ny, ny)])]
    for name, nv, cl in cases:
        d, cons = formula(nv, cl); out, V = build(d, cons); n = len(out); q = len(cons)
        assert n == 13 + 59 * d + 94 * q and is_tournament(out) and H(out)
        cuts, top = all_cuts(out, order(V)); full = (1 << n) - 1; pc = [S for S in cuts if proper(S, n)]
        want = set()
        for a in assignments(nv, cl):
            S = intended(V, [0, 1] + [z for v in a for z in (v, 1 - v)]); assert acyclic_direct(out, S) and acyclic(out, S); want.add(S)
        assert {S if S >> 0 & 1 else full ^ S for S in pc} == want
        assert len(cuts) - len(pc) == n + 1        # the empty cut and the n cuts with a single vertex
        if pc: assert min(min(cnt(S), n - cnt(S)) for S in pc) >= 6 + 3 * (8 * d + 13 * q)
        print(f'reduction, {name}: {n} vertices, all acyclic cuts found (at most {top} partial cuts): {len(pc)} proper, as many as satisfying assignments', flush=True)
    d, cons = formula(0, []); out, V = build(d, cons, pins=False); n = len(out); pc = [S for S in all_cuts(out, order(V))[0] if proper(S, n)]
    print('control: without the reversed arcs from the last two triangles', len(pc), 'proper cuts instead of 1'); assert len(pc) > 1
    # control (ANS-1027): if the anchors of colour p all get the profile of type 0, the first triangle of colour p is a side of a proper acyclic cut
    for p in (0, 1):
        Mp = {(c, h): MASK[c, 0] if c == p else MASK[c, h] for c, h in MASK}
        for M, expect in ((Mp, True), (MASK, False)):
            out, V = build(d, cons, MASK=M); n = len(out); assert is_tournament(out)
            t = min(z[3] for z in V if z[0] == 'anchor' and z[1] == p and z[3] is not None); S = sum(1 << i for i, z in enumerate(V) if z[0] == 'anchor' and z[3] == t)
            assert cnt(S) == 3 and proper(S, n) and acyclic(out, S) == acyclic_direct(out, S) == expect
        print(f'control: with one profile for the anchors of colour {p}, the first triangle of colour {p} is a side of a proper acyclic cut (not so with the original profiles)')
    # Theorem 2
    d, cons = formula(5, []); out, V = build(d, cons); n = len(out); assert is_tournament(out) and H(out); sol = {}
    for a in itertools.product((0, 1), repeat=5): sol[a] = intended(V, [0, 1] + [z for v in a for z in (v, 1 - v)]); assert acyclic(out, sol[a])
    cols = {}
    for i, z in enumerate(V):
        if z[0] == 'col': cols[z[1]] = cols.get(z[1], 0) | 1 << i
    full = (1 << n) - 1; fr = [n_ for n_ in range(n) if V[n_] == ('F', 0)][0]; tried = forced = 0
    for t in range(12):
        a = rng.choice(list(sol)); S = sol[a]; R = full ^ S
        s = rng.sample(list(bits(S)), 2); r = rng.sample(list(bits(R)), 2)
        if t % 3 == 0:                                 # a directed path s, r, s', r' across the cut
            while not (out[s[0]] >> r[0] & 1 and out[r[0]] >> s[1] & 1 and out[s[1]] >> r[1] & 1): s = rng.sample(list(bits(S)), 2); r = rng.sample(list(bits(R)), 2)
        A, B = propagate(out, 1 << s[0] | 1 << s[1], 1 << r[0] | 1 << r[1]); assert A & R == 0 and B & S == 0
        untouched = [i for i in range(5) if not (cols[2 * i + 2] | cols[2 * i + 3]) & (1 << s[0] | 1 << s[1] | 1 << r[0] | 1 << r[1])]; assert untouched
        for i in untouched: assert (cols[2 * i + 2] | cols[2 * i + 3]) & (A | B) == 0
        assert not acyclic(out, full ^ B) and not acyclic(out, A); tried += 1; forced += cnt(A | B) > 4
    print(f'Theorem 2: {n} vertices, 32 proper cuts verified directly; {tried} sampled guesses with real propagation ({forced} force something), all fail')
    print('ALL ASSERTIONS HOLD')
if __name__ == '__main__': main()
