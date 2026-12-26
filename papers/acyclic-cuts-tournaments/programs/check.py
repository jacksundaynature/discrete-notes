"""Exact checks for acyclic cuts in tournaments (Section numbers refer to paper.md).  Python 3.9+, standard library only.
A tournament on 0..n-1 is a list out[v] of bit masks.  A cut is given by the mask of one side."""
import itertools, random, sys

# ---------- basic tests
def bits(m):
    while m:
        b = m & -m; yield b.bit_length() - 1; m ^= b
def acyclic_cut(out, S, R):
    """directly: remove sources of the bipartite digraph of the arcs between S and R until nothing is left"""
    inn = {v: 0 for v in bits(S | R)}
    for v in inn:
        for u in bits(out[v] & (R if S >> v & 1 else S)): inn[u] |= 1 << v
    left = S | R
    while left:
        src = 0
        for v in bits(left):
            if not inn[v] & left: src |= 1 << v
        if not src: return False
        left &= ~src
    return True
def nested_cut(out, S, R):
    """the same by the chain condition: the sets N+(s) & R, s in S, are nested"""
    L = sorted((out[s] & R for s in bits(S)), key=lambda x: bin(x).count('1'))
    return all(a & ~b == 0 for a, b in zip(L, L[1:]))
def random_tournament(n, rng):
    out = [0] * n
    for i in range(n):
        for j in range(i):
            if rng.random() < .5: out[i] |= 1 << j
            else: out[j] |= 1 << i
    return out
def fits(out, S, R, v, side):
    """S|R is an acyclic cut; is it still one when v is added to the side S (side=0) or R (side=1)?  Only 4-cycles through v matter."""
    A, B = (S, R) if side == 0 else (R, S); N = out[v] & B; M = B & ~N
    for a in bits(A):
        if N & ~out[a] and M & out[a]: return False
    return True
def all_acyclic_cuts(out, order):
    """all acyclic cuts up to exchange of the sides, by adding the vertices one after the other (every restriction of an acyclic cut is acyclic)"""
    level = [(1 << order[0], 0)]; top = 1
    for v in order[1:]:
        new = []
        for S, R in level:
            if fits(out, S, R, v, 0): new.append((S | 1 << v, R))
            if fits(out, S, R, v, 1): new.append((S, R | 1 << v))
        level = new; top = max(top, len(level))
    return level, top

# ---------- Lemma 1: the tournaments P_Q
def irreducible(d):
    """first monic polynomial of degree d over F_3 without a divisor of degree 1..d/2; coefficients from the constant term"""
    def rem(a, b):
        a = list(a)
        while len(a) >= len(b):
            c = a[-1]
            for i in range(len(b)): a[len(a) - len(b) + i] = (a[len(a) - len(b) + i] - c * b[i]) % 3
            a.pop()
        return a
    for low in itertools.product(range(3), repeat=d):
        p = low + (1,)
        if all(any(rem(p, l + (1,))) for e in range(1, d // 2 + 1) for l in itertools.product(range(3), repeat=e)): return p
def paley3(d):
    p = irreducible(d); Q = 3 ** d
    el = list(itertools.product(range(3), repeat=d)); num = {x: i for i, x in enumerate(el)}
    def mul(a, b):
        c = [0] * (2 * d - 1)
        for i, x in enumerate(a):
            for j, y in enumerate(b): c[i + j] = (c[i + j] + x * y) % 3
        for k in range(2 * d - 2, d - 1, -1):
            for i in range(d): c[k - d + i] = (c[k - d + i] - c[k] * p[i]) % 3
            c[k] = 0
        return tuple(c[:d])
    sq = {mul(x, x) for x in el if any(x)}; assert len(sq) == (Q - 1) // 2
    out = [0] * Q
    for i, x in enumerate(el):
        for s in sq: out[i] |= 1 << num[tuple((a + b) % 3 for a, b in zip(x, s))]
    return out
def paley_prime(q):
    sq = {x * x % q for x in range(1, q)}
    return [sum(1 << (i + s) % q for s in sq) for i in range(q)]
def is_tournament(out):
    n = len(out); full = (1 << n) - 1; inn = [0] * n
    for v in range(n):
        for u in bits(out[v]): inn[u] |= 1 << v
    return all(out[v] & inn[v] == 0 and out[v] | inn[v] == full ^ (1 << v) for v in range(n))
def lemma1(out, name, full=True):
    n = len(out); assert is_tournament(out)
    assert all(bin(x).count('1') == (n - 1) // 2 for x in out)
    if n > 3:
        assert all(bin(out[a] & out[b]).count('1') == (n - 3) // 4 for a in range(n) for b in range(a))
    if full:
        order = list(range(n)); random.Random(n).shuffle(order)
        cuts, top = all_acyclic_cuts(out, order)
        sizes = [min(bin(S).count('1'), bin(R).count('1')) for S, R in cuts]
        assert max(sizes) <= 1 and len(cuts) == n + 1 and sizes.count(0) == 1
        print(f'Lemma 1, {name}: all cuts examined; the acyclic ones are the empty cut and the {n} cuts with a single vertex (at most {top} partial cuts at a time)', flush=True)
def lemma1_sample(out, name, rng, trials):
    n = len(out); full = (1 << n) - 1
    for t in range(trials):
        k = 2 if t % 3 == 0 else rng.randint(2, n // 2); S = sum(1 << v for v in rng.sample(range(n), k))
        assert not acyclic_cut(out, S, full ^ S) and not nested_cut(out, S, full ^ S)
    for v in range(n): assert nested_cut(out, 1 << v, full ^ 1 << v)
    print(f'Lemma 1, {name}: {trials} random cuts with at least two vertices on each side have a directed cycle')

# ---------- the reduction (Section 3)
def reduction(n, E, close=True, back=True):
    """vertices in the order of the construction; returns out for the W small vertices and one vertex x,y,z for each of X,Y,Z, and their names"""
    m = len(E); D = 2 * m + 4; deg = [sum(v in e for e in E) for v in range(n)]; V = []; rev = set()
    for i, (u, v) in enumerate(E):
        k = len(V); V += [('occ', u), ('aux', i, 'a'), ('occ', v), ('aux', i, 'b')]
        if close: rev.add((k, k + 3))
    for v in range(n): V += [('occ', v)] * (D - 1 - deg[v])
    cut = len(V); V += ['X', 'Y', 'Z'] + [('rep', v) for v in range(n)]
    N = len(V); W = N - 3; assert W == n * D + 2 * m
    for i in range(cut):
        for j in range(cut, N):
            if V[i][0] == 'occ' and V[j] == ('rep', V[i][1]): rev.add((i, j))
            if back and V[i][0] == 'aux' and V[j] == 'Z': rev.add((i, j))
    q = 3
    while q <= W + 3: q *= 9
    out = [0] * N
    for i in range(N):
        for j in range(i + 1, N):
            if (i, j) in rev: out[j] |= 1 << i
            else: out[i] |= 1 << j
    return out, V, D, W, q
def independent(n, E):
    return {I for I in range(1 << n) if not any(I >> u & 1 and I >> v & 1 for u, v in E)}
def small_part(n, E, **kw):
    """all acyclic cuts with x, z in R and y in S, as masks of S"""
    out, V, D, W, q = reduction(n, E, **kw); N = len(V); x = V.index('X')
    level = [(1 << x + 1, 1 << x | 1 << x + 2)]
    for v in [v for v in range(N - 1, -1, -1) if not x <= v <= x + 2]:
        level = [(S | 1 << v, R) for S, R in level if fits(out, S, R, v, 0)] + [(S, R | 1 << v) for S, R in level if fits(out, S, R, v, 1)]
    assert all(acyclic_cut(out, S, R) for S, R in level[:50])
    return {S for S, R in level}, V, D, W, q
def expected(n, E, V):
    return {1 << V.index('Y') | sum(1 << i for i, t in enumerate(V) if t[0] in ('occ', 'rep') and I >> t[1] & 1) for I in independent(n, E)}
def full_tournament(n, E, blocks):
    """the tournament of the reduction with the blocks X, Y, Z filled in"""
    out, V, D, W, q = reduction(n, E); x = V.index('X'); pos = []; size = 0
    for t in V:
        k = {'X': q, 'Y': 9 * q, 'Z': q}.get(t if isinstance(t, str) else None, 1); pos.append((size, k)); size += k
    mask = [((1 << k) - 1) << p for p, k in pos]; big = [0] * size
    for i, (p, k) in enumerate(pos):
        o = 0
        for j in bits(out[i]): o |= mask[j]
        for a in range(k): big[p + a] = o | (blocks[k][a] << p if k > 1 else 0)
    return big, V, D, W, q, pos, mask

def main():
    rng = random.Random(923)
    # the two tests for acyclicity and the incremental one, against each other
    for n in range(2, 6):
        pairs = list(itertools.combinations(range(n), 2))
        for c in range(1 << len(pairs)):
            out = [0] * n
            for b, (i, j) in enumerate(pairs):
                if c >> b & 1: out[i] |= 1 << j
                else: out[j] |= 1 << i
            good = {S for S in range(1 << n) if not S >> 0 & 1 == 0 and acyclic_cut(out, S, (1 << n) - 1 ^ S)}
            assert good == {S for S in range(1, 1 << n, 2) if nested_cut(out, S, (1 << n) - 1 ^ S)} == {S for S, R in all_acyclic_cuts(out, list(range(n)))[0]}
    print('three tests for acyclic cuts agree on all labelled tournaments with 2 to 5 vertices')
    # Lemma 1
    P = {3: paley3(1), 27: paley3(3), 243: paley3(5)}
    lemma1(P[3], 'Q=3')
    for q in (7, 11, 19): lemma1(paley_prime(q), f'the prime {q}')
    lemma1(P[27], 'Q=27'); lemma1_sample(P[243], 'Q=243', rng, 3000)
    lemma1(P[243], 'Q=243')
    out = random_tournament(27, rng); two = sum(min(bin(S).count('1'), bin(R).count('1')) >= 2 for S, R in all_acyclic_cuts(out, list(range(27)))[0])
    tt = [((1 << 27) - 1) >> i + 1 << i + 1 for i in range(27)]; assert is_tournament(tt) and nested_cut(tt, 3, (1 << 27) - 1 ^ 3)
    print('control: in a transitive tournament a cut with two vertices on one side is acyclic; in a random tournament with 27 vertices', two, 'such cuts are')
    # block sizes
    n = 0
    for W in range(4, 400):
        q = 3
        while q <= W + 3: q *= 9
        assert q <= 9 * (W + 3)
        for c in itertools.product((0, 1), repeat=3):
            h = c[0] + 9 * c[1] + c[2]
            lo, hi = h * q - 3, h * q + 3 + W; n += 1
            assert (hi >= 9 * q and lo <= 9 * q + W) == (c == (0, 1, 0))
    print('sizes: only the majorities R, S, R are compatible with 9q <= |S| <= 9q+W;', n, 'cases')
    # the small part of the reduction, all graphs with at most 4 vertices and some with 5
    cnt = bad1 = bad2 = 0
    for n in range(1, 6):
        pairs = list(itertools.combinations(range(n), 2)); graphs = [[pairs[i] for i in bits(c)] for c in range(1 << len(pairs))]
        if n == 5: graphs = rng.sample(graphs, 40) + [pairs]
        for E in graphs:
            E = [e if rng.random() < .5 else e[::-1] for e in E]
            got, V, D, W, q = small_part(n, E); exp = expected(n, E, V); cnt += 1; assert got == exp
            alpha = max(bin(I).count('1') for I in independent(n, E)); most = max(bin(S).count('1') - 1 for S in got)
            assert most == D * alpha and q > W + 3
            for k in range(1, n + 1): assert (9 * q + most + 2 >= 9 * q + k * D) == (alpha >= k) == (9 * q + most >= 9 * q + k * D)
            if E and n <= 3:
                g1 = small_part(n, E, close=False)[0]; g2 = small_part(n, E, back=False)[0]
                bad1 += g1 != exp; bad2 += g2 != exp; assert exp < g1 and exp < g2
    print(f'reduction, one vertex for each of X, Y, Z: {cnt} graphs, the acyclic cuts are exactly those of the independent sets')
    print(f'controls: without the arcs b_e -> u_e, or without the arcs from Z to the auxiliary vertices, there are more ({bad1} and {bad2} graphs)')
    # the full tournament with q = 27, all exceptions
    for n, E in ((1, []), (2, []), (2, [(0, 1)]), (3, []), (3, [(0, 1)]), (4, [])):
        big, V, D, W, q, pos, mask = full_tournament(n, E, P); N = len(big); assert q == 27 and N == 11 * q + W and is_tournament(big); full = (1 << N) - 1
        ix, iy, iz = V.index('X'), V.index('Y'), V.index('Z'); best = seen = 0
        for S0 in small_part(n, E)[0]:
            base = mask[iy]
            for i in bits(S0): base |= mask[i]
            assert nested_cut(big, base, full ^ base)
            for a in [0] + [1 << v for v in bits(mask[ix])]:
                for c in [0] + [1 << v for v in bits(mask[iz])]:
                    S = base | a | c        # an exception in Y makes S smaller, so these cuts decide the maximum of |S|
                    seen += 1
                    if nested_cut(big, S, full ^ S): best = max(best, bin(S).count('1'))
        alpha = max(bin(I).count('1') for I in independent(n, E))
        assert 9 * q + D * alpha <= best <= 9 * q + D * alpha + 2
        for k in range(1, n + 1): assert (best >= 9 * q + k * D) == (alpha >= k)
        print(f'full tournament with {N} vertices, graph with {n} vertices and {len(E)} edges: largest |S| is 9q + D*{alpha} + {best - 9 * q - D * alpha}, {seen} cuts', flush=True)
    print('ALL ASSERTIONS HOLD')

if __name__ == '__main__': main()
