"""Exact checks for Section 5: minimal bipartite tournaments with acyclic dichromatic number larger than 2.
A bipartite tournament is a list of rows; row = mask of the columns to which its arcs go."""
import itertools, random
def bits(m):
    while m:
        b = m & -m; yield b.bit_length() - 1; m ^= b
def acyclic(n, arcs):
    left = set(range(n)); ar = list(arcs)
    while left:
        t = {v for u, v in ar}; s = [v for v in left if v not in t]
        if not s: return False
        left -= set(s); ar = [(u, v) for u, v in ar if u in left]
    return True
def direct(rows, b):
    """by the definition: both classes and the cut between them are acyclic"""
    p = len(rows); n = p + b; arcs = [(i, p + j) if rows[i] >> j & 1 else (p + j, i) for i in range(p) for j in range(b)]
    for c in range(1 << n - 1):
        col = lambda v: c >> v & 1
        if (acyclic(n, [(u, v) for u, v in arcs if col(u) == col(v) == 0]) and acyclic(n, [(u, v) for u, v in arcs if col(u) == col(v) == 1])
                and acyclic(n, [(u, v) for u, v in arcs if col(u) != col(v)])): return True
    return False
def row_colouring(rows, red, b):
    """for given red columns: rows that are not comparable on the red or on the blue columns need different colours"""
    blue = (1 << b) - 1 & ~red; col = {}
    bad = lambda x, y: any(x & ~y & c and y & ~x & c for c in (red, blue))
    for s in range(len(rows)):
        if s in col: continue
        col[s] = 0; st = [s]
        while st:
            u = st.pop()
            for v in range(len(rows)):
                if v != u and bad(rows[u], rows[v]):
                    if v not in col: col[v] = 1 - col[u]; st.append(v)
                    elif col[v] == col[u]: return None
    return col
def two_colourable(rows, b): return any(row_colouring(rows, red, b) is not None for red in range(1 << max(b - 1, 0)))
def example(n):
    """rows 0..n-1 principal, then A1, A2, A3, B; returns rows, number of columns, masks of X and Y"""
    new = itertools.count(); rows = [0] * n
    def side(blocks):
        used = 0
        for bl in blocks:
            c = [1 << next(new) for _ in bl]; loc = [c[0], c[1]] + ([c[0] | c[2]] if len(bl) == 3 else [])
            for i, l in zip(bl, loc): rows[i] |= used | l
            used |= sum(c)
        return used
    X = side([(0, 1, 2)] + [(i, i + 1) for i in range(3, n, 2)]); Y = side([(i, (i + 1) % n) for i in range(2, n, 2)])
    p1, p2, t = (1 << next(new) for _ in range(3))
    return [r | p1 | p2 for r in rows] + [X | p1, X | p2, X | t, Y | p1 | p2], t.bit_length(), X, Y
def main():
    for p, b in ((2, 2), (2, 3), (3, 3)):
        for rows in itertools.product(range(1 << b), repeat=p): assert direct(rows, b) == two_colourable(rows, b)
    rng = random.Random(5); no = 0
    for _ in range(60):
        rows = [rng.randrange(16) for _ in range(4)]; assert direct(rows, 4) == two_colourable(rows, 4)
    allno = sum(not two_colourable(r, 4) for r in itertools.product(range(16), repeat=4))
    print('matrix criterion agrees with the definition for 2x2, 2x3, 3x3 and 60 random 4x4 cases;', allno, 'of the 65536 labelled 4x4 cases need more than two colours')
    assert allno
    for n in (3, 5, 7, 9):
        rows, b, X, Y = example(n)
        for i in range(n):
            for j in range(i):
                u, v = rows[i] & ~rows[j], rows[j] & ~rows[i]
                assert ((u & X and v & X) or (u & Y and v & Y) or 0) != 0 if (i - j in (1, n - 1)) else not (u & X and v & X) and not (u & Y and v & Y)
        ok = [red for red in range(1 << b - 1) if row_colouring(rows[n:], red, b) is not None]
        assert ok and all((red & X, red & Y) in ((X, 0), (0, Y)) for red in ok)
        assert not two_colourable(rows, b)
        for i in range(n): assert two_colourable(rows[:i] + rows[i + 1:], b)
        # shrink to a minimal one
        R = list(rows); C = (1 << b) - 1; change = True
        def sub(R, C):
            cs = list(bits(C)); return [sum((r >> c & 1) << k for k, c in enumerate(cs)) for r in R], len(cs)
        while change:
            change = False
            for r in list(R):
                T = [x for x in R if x is not r] if R.count(r) == 1 else None
                if T and not two_colourable(*sub(T, C)): R = T; change = True
            for c in list(bits(C)):
                if not two_colourable(*sub(R, C & ~(1 << c))): C &= ~(1 << c); change = True
        assert all(r in R for r in rows[:n])
        print(f'n={n}: {len(rows)} rows, {b} columns, no 2-colouring; without any one principal row there is one; a minimal example inside has {len(R)} rows and {bin(C).count("1")} columns', flush=True)
        broken = list(rows); broken[1] = rows[0]; assert two_colourable(broken, b)
    print('control: with row 1 replaced by a copy of row 0 the cycle is broken and a 2-colouring exists')
    print('ALL ASSERTIONS HOLD')
if __name__ == '__main__': main()
