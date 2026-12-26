"""Exact checks of: G is a circuit of C_d  <=>  cone(G) is a circuit of C_{d+1}
(graphs without isolated vertices).  Arithmetic mod a large prime at random points,
plus a small rational run.  Standard library only."""
import random, itertools
from fractions import Fraction
from math import comb

P = 2**61 - 1
inv_p = lambda a: pow(a, P - 2, P)

def nullspace(cols, nrows, mod):
    """basis of {x : sum_j x_j cols[j] = 0}"""
    m = len(cols)
    A = [[cols[j][i] for j in range(m)] for i in range(nrows)]
    piv, r = [], 0
    for c in range(m):
        t = next((i for i in range(r, nrows) if A[i][c]), None)
        if t is None:
            continue
        A[r], A[t] = A[t], A[r]
        iv = inv_p(A[r][c]) if mod else 1 / A[r][c]
        A[r] = [x * iv % P for x in A[r]] if mod else [x * iv for x in A[r]]
        for i in range(nrows):
            if i != r and A[i][c]:
                f = A[i][c]
                A[i] = [(x - f * y) % P if mod else x - f * y for x, y in zip(A[i], A[r])]
        piv.append(c); r += 1
    basis = []
    for c in sorted(set(range(m)) - set(piv)):
        v = [0] * m; v[c] = 1
        for i, q in enumerate(piv):
            v[q] = -A[i][c] % P if mod else -A[i][c]
        basis.append(v)
    return basis

def stresses(edges, pts, d, mod=True):
    """stress space of the d-cofactor matrix: row uv has c_d(p_u-p_v) at u, minus it at v"""
    n = len(pts); cols = []
    for u, v in edges:
        x, y = pts[u][0] - pts[v][0], pts[u][1] - pts[v][1]
        col = [0] * (d * n)
        for k in range(d):
            a = x ** (d - 1 - k) * y ** k
            a = a % P if mod else Fraction(a)
            col[d*u+k] = a; col[d*v+k] = (-a) % P if mod else -a
        cols.append(col)
    return nullspace(cols, d * n, mod)

def is_circuit(S):
    return len(S) == 1 and all(S[0])

def rpts(n, mod=True):
    B = P if mod else 10**6
    return [(random.randrange(B), random.randrange(B)) for _ in range(n)]

def cone(n, E):
    return E + [(i, n) for i in range(n)]

def check_pair(n, E, d, pts, mod=True):
    """pts has n+1 points, the last is the apex.  Returns (G circuit, cone circuit)."""
    S = stresses(E, pts[:n], d, mod)
    T = stresses(cone(n, E), pts, d + 1, mod)
    assert len(S) == len(T), ("stress dimension", n, E, d)
    a, b = is_circuit(S), is_circuit(T)
    if a and b:   # lifted stress: beta_e * Delta_e(o) proportional to alpha_e
        o = pts[n]; ratios = set()
        for k, (u, v) in enumerate(E):
            P1 = (pts[u][0]-o[0], pts[u][1]-o[1]); Q = (pts[v][0]-o[0], pts[v][1]-o[1])
            val = T[0][k] * (P1[0]*Q[1] - P1[1]*Q[0])
            ratios.add(val * inv_p(S[0][k]) % P if mod else val / S[0][k])
        assert len(ratios) == 1, ("ratio", n, E, d)
    return a, b

def support(E):
    V = sorted({x for e in E for x in e}); m = {x: i for i, x in enumerate(V)}
    return len(V), [(m[u], m[v]) for u, v in E]

def exhaustive():
    print("A. all labelled graphs without isolated vertices")
    for n in range(2, 7):
        all_e = list(itertools.combinations(range(n), 2))
        pts = rpts(n + 1)
        for d in (1, 2, 3, 4):
            graphs = circ = 0
            for mask in range(1, 1 << len(all_e)):
                E = [e for i, e in enumerate(all_e) if mask >> i & 1]
                if len({x for e in E for x in e}) < n:
                    continue
                a, b = check_pair(n, E, d, pts)
                assert a == b, ("COUNTEREXAMPLE", n, E, d)
                graphs += 1; circ += a
            print(f"  n={n} d={d} graphs={graphs} circuits={circ}")

def random_circuits():
    print("B. random larger circuits (extracted from a random dependent edge set)")
    for d in (2, 3, 4, 5):
        done = 0; maxn = maxe = high = dels = 0
        while done < 60:
            n = random.randrange(d + 2, 13 if d < 5 else 14)
            E = list(itertools.combinations(range(n), 2)); random.shuffle(E)
            pts = rpts(n)
            # minimal dependent subset by deletion
            if not stresses(E, pts, d):
                continue
            for e in E[:]:
                F = [f for f in E if f != e]
                if stresses(F, pts, d):
                    E = F
            m, F = support(E)
            q = rpts(m + 1)
            a, b = check_pair(m, F, d, q)
            assert a and b, ("COUNTEREXAMPLE", m, F, d)
            # independent check of minimality: every single deletion from the cone is independent
            C = cone(m, F)
            for i in range(len(C)):
                assert not stresses(C[:i] + C[i+1:], q, d + 1); dels += 1
            done += 1; maxn = max(maxn, m); maxe = max(maxe, len(F))
            deg = [sum(i in e for e in F) for i in range(m)]
            high += max(deg) >= d + 2
        print(f"  d={d} circuits={done} max_vertices={maxn} max_edges={maxe} "
              f"with_a_vertex_of_degree>=d+2: {high}  single deletions={dels}")

def rational():
    print("C. exact rational arithmetic: K_{d+2} cases")
    for d in (1, 2, 3, 4):
        E = list(itertools.combinations(range(d + 2), 2))
        a, b = check_pair(d + 2, E, d, rpts(d + 3, False), False)
        print(f"  K_{d+2} d={d}: {a} {b}")
        assert a and b

def controls():
    print("D. controls (each must be detected)")
    K4 = list(itertools.combinations(range(4), 2))
    pts = rpts(9)
    # 1: dependent but not a circuit: K4 plus a pendant edge
    E = K4 + [(3, 4)]
    a, b = check_pair(5, E, 2, pts[:5] + [pts[8]])
    print("  K4+pendant edge, d=2: G circuit", a, "cone circuit", b); assert not a and not b
    # 2: isolated vertex
    a = is_circuit(stresses(K4, pts[:5], 2)); b = is_circuit(stresses(cone(5, K4), pts[:6], 3))
    print("  K4 plus isolated vertex: E(G) circuit", a, "cone circuit", b); assert a and not b
    # 3: cone without raising d
    b = is_circuit(stresses(cone(4, K4), pts[:5], 2))
    print("  cone of K4 kept in C_2: circuit", b); assert not b
    # 4: degenerate apex on the line of an old edge breaks the rank identity or the support
    q = pts[:4]; o = tuple((2*q[1][k] - q[0][k]) % P for k in range(2))
    T = stresses(cone(4, K4), q + [o], 3)
    print("  apex collinear with edge 01: stress dim", len(T), "circuit", is_circuit(T)); assert not is_circuit(T)
    # 5: a wrong lift (alpha_e instead of alpha_e/Delta_e) is not a stress
    q = pts[:5]; al = stresses(K4, q[:4], 2)[0]; be = stresses(cone(4, K4), q, 3)[0]
    r = {be[k] * inv_p(al[k]) % P for k in range(6)}
    print("  beta_e/alpha_e constant over edges:", len(r) == 1); assert len(r) > 1

if __name__ == "__main__":
    random.seed(20261226)
    exhaustive(); random_circuits(); rational(); controls()
    print("ALL CHECKS PASSED")
