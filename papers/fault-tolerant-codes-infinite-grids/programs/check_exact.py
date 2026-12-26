import hashlib
import json
import math
import pathlib
import time
from collections import deque
from fractions import Fraction

ROOT = pathlib.Path(__file__).resolve().parent.parent
SURVEY = ROOT
CERTS = SURVEY / "certs"

POP16 = [bin(i).count("1") for i in range(1 << 16)]

def popcount(x):
    return POP16[x & 0xFFFF] + POP16[x >> 16]

# ---------------- Grid definitions ----------------

def neighbors(grid, v):
    x, y = v
    if grid == "SQ":
        return [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)]
    if grid == "TRI":
        return [(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1), (x + 1, y + 1), (x - 1, y - 1)]
    if grid == "K":
        return [(x + dx, y + dy) for dx in (-1, 0, 1) for dy in (-1, 0, 1) if dx or dy]
    if grid == "HEX":
        if (x + y) % 2 == 0:
            return [(x - 1, y), (x + 1, y), (x, y + 1)]
        else:
            return [(x - 1, y), (x + 1, y), (x, y - 1)]
    raise ValueError(grid)

def lattice_basis(grid):
    return [(2, 0), (1, 1)] if grid == "HEX" else [(1, 0), (0, 1)]

def orbit_reps(grid):
    return [(0, 0), (1, 0)] if grid == "HEX" else [(0, 0)]

def vertex_orbit(grid, v):
    return (v[0] + v[1]) % 2 if grid == "HEX" else 0

def in_lattice(grid, t):
    if grid == "HEX":
        return (t[0] - t[1]) % 2 == 0
    return True

def closed_ball(grid, v):
    return set(neighbors(grid, v)) | {v}

def report_support(grid, code, v):
    if v is None:
        return set()
    if code == "OLD":
        return set(neighbors(grid, v))
    return closed_ball(grid, v)

def report_val(grid, code, u, w):
    if u is None:
        return 0
    if code == "IC":
        return 1 if (w == u or w in neighbors(grid, u)) else 0
    if code == "OLD":
        return 1 if (w in neighbors(grid, u)) else 0
    if code == "LD":
        if w == u:
            return 2
        if w in neighbors(grid, u):
            return 1
        return 0
    raise ValueError(code)

def abc_sets(grid, code, u, v):
    supp = report_support(grid, code, u) | report_support(grid, code, v)
    A, B, C = [], [], []
    for w in sorted(supp):
        ru = report_val(grid, code, u, w)
        rv = report_val(grid, code, v, w)
        if ru != rv:
            if ru > 0 and rv > 0:
                C.append(w)
            elif ru > 0:
                A.append(w)
            else:
                B.append(w)
    return A, B, C

def is_confusable_abc(fault, a, b, c):
    if fault == "R":
        return (a + b + c) <= 1
    if fault == "E":
        return (a + b + c) <= 2
    if fault == "D":
        return (a + c <= 1) and (b + c <= 1)
    raise ValueError(fault)

def literal_confusable(fault, code, vec_u, vec_v):
    """Directly check whether u and v are confusable from the fault-model definition."""
    n = len(vec_u)
    assert len(vec_v) == n
    if fault == "R":
        if vec_u == vec_v:
            return True
        for i in range(n):
            if vec_u[:i] + vec_u[i+1:] == vec_v[:i] + vec_v[i+1:]:
                return True
        return False
    if fault == "D":
        # M_D(u) = {vec_u} union {vec_u with one coordinate replaced by 0}
        mu = {vec_u}
        for i in range(n):
            if vec_u[i] != 0:
                mu.add(vec_u[:i] + (0,) + vec_u[i+1:])
        mv = {vec_v}
        for i in range(n):
            if vec_v[i] != 0:
                mv.add(vec_v[:i] + (0,) + vec_v[i+1:])
        return bool(mu & mv)
    if fault == "E":
        alphabet = (0, 1, 2) if code == "LD" else (0, 1)
        mu = {vec_u}
        for i in range(n):
            for val in alphabet:
                mu.add(vec_u[:i] + (val,) + vec_u[i+1:])
        mv = {vec_v}
        for i in range(n):
            for val in alphabet:
                mv.add(vec_v[:i] + (val,) + vec_v[i+1:])
        return bool(mu & mv)
    raise ValueError(fault)

def bfs_ball(grid, start, radius):
    dist = {start: 0}
    q = deque([start])
    while q:
        u = q.popleft()
        if dist[u] == radius:
            continue
        for w in neighbors(grid, u):
            if w not in dist:
                dist[w] = dist[u] + 1
                q.append(w)
    return dist

# ---------------- Global automorphisms preserving W and Lambda ----------------

def find_window_symmetries(grid, W):
    Ws = set(W)
    xs = [w[0] for w in W]
    ys = [w[1] for w in W]
    minx, miny = min(xs), min(ys)
    t1, t2 = lattice_basis(grid)
    test_patch = [(x, y) for x in range(-3, 4) for y in range(-3, 4)]

    syms = []
    for a in (-1, 0, 1):
        for b in (-1, 0, 1):
            for c in (-1, 0, 1):
                for e in (-1, 0, 1):
                    if abs(a * e - b * c) != 1:
                        continue
                    # Check A(Lambda) == Lambda
                    im_t1 = (a * t1[0] + b * t1[1], c * t1[0] + e * t1[1])
                    im_t2 = (a * t2[0] + b * t2[1], c * t2[0] + e * t2[1])
                    if not (in_lattice(grid, im_t1) and in_lattice(grid, im_t2)):
                        continue
                    img = [(a * x + b * y, c * x + e * y) for x, y in W]
                    dx = minx - min(p[0] for p in img)
                    dy = miny - min(p[1] for p in img)
                    h = lambda v, a=a, b=b, c=c, e=e, dx=dx, dy=dy: (a * v[0] + b * v[1] + dx, c * v[0] + e * v[1] + dy)
                    if {h(w) for w in W} != Ws:
                        continue
                    # Check global graph automorphism on test_patch
                    ok = True
                    for v in test_patch:
                        if {h(z) for z in neighbors(grid, v)} != set(neighbors(grid, h(v))):
                            ok = False
                            break
                    if ok:
                        syms.append(((a, b, c, e, dx, dy), {w: h(w) for w in W}))
    return syms

# ---------------- Admissible pattern enumeration via DFS ----------------

def enumerate_admissible(grid, code, fault, W, check_dist=2, use_closed_for_old=True):
    """Enumerate all bitmasks on W satisfying all local constraints."""
    n = len(W)
    idx = {w: i for i, w in enumerate(W)}
    Ws = set(W)
    around = set(W)
    for w in W:
        around.update(neighbors(grid, w))
    if use_closed_for_old or code != "OLD":
        inside = sorted(z for z in around if closed_ball(grid, z) <= Ws)
    else:
        inside = sorted(z for z in around if set(neighbors(grid, z)) <= Ws)

    # Build pairwise constraints (A_bits, B_bits, C_bits) as bitmasks
    constraints = []
    seen = set()
    for i, u in enumerate([None] + inside):
        for v in inside[i:]:
            if u is not None:
                # check graph distance <= check_dist
                dmap = bfs_ball(grid, u, check_dist)
                if v not in dmap:
                    continue
            A, B, C = abc_sets(grid, code, u, v)
            am = sum(1 << idx[w] for w in A)
            bm = sum(1 << idx[w] for w in B)
            cm = sum(1 << idx[w] for w in C)
            # normalize symmetry between A and B
            key = (min(am, bm), max(am, bm), cm)
            if key not in seen:
                seen.add(key)
                constraints.append(key)

    # Attach each constraint to its highest bit index
    by_max_bit = [[] for _ in range(n)]
    const_zero = []
    for am, bm, cm in constraints:
        u = am | bm | cm
        if u == 0:
            const_zero.append((am, bm, cm))
        else:
            by_max_bit[u.bit_length() - 1].append((am, bm, cm))

    for am, bm, cm in const_zero:
        if is_confusable_abc(fault, 0, 0, 0):
            return inside, []

    # Precompute for partial pruning: at depth d (bits 0..d-1 assigned),
    # remaining bits are mask_rem = ((1 << n) - 1) ^ ((1 << d) - 1)
    # Better: attach each constraint to all bits? Just check constraints whose max bit == d,
    # AND for early pruning check constraints with high bit > d where even setting all remaining bits to 1 fails!
    all_rem_masks = [(((1 << n) - 1) ^ ((1 << (d + 1)) - 1)) for d in range(n)]

    # Fast iterative DFS over bit positions 0..n-1
    # Order bits to prune early? Keeping original order is already fast, let's check early pruning with full constraints
    # Actually let's reorder variables greedily by constraint degree to make DFS blazing fast, then map back!
    # Wait: even simpler, compute active constraints at each step in a greedy variable order.
    deg = [0] * n
    for am, bm, cm in constraints:
        u = am | bm | cm
        for b in range(n):
            if (u >> b) & 1:
                deg[b] += 1
    order = sorted(range(n), key=lambda b: (-deg[b], b))
    inv_order = [0] * n
    for pos, b in enumerate(order):
        inv_order[b] = pos

    def remap(mask):
        r = 0
        for b in range(n):
            if (mask >> b) & 1:
                r |= 1 << inv_order[b]
        return r

    rcons = [(remap(am), remap(bm), remap(cm)) for am, bm, cm in constraints]
    check_at = [[] for _ in range(n)]
    for am, bm, cm in rcons:
        u = am | bm | cm
        mb = u.bit_length() - 1
        check_at[mb].append((am, bm, cm))

    # Also collect "impossible even if all remaining bits are 1" constraints?
    # Actually let's test checking constraints at their max bit first, plus constraints with <= 1 unassigned bit?
    # Better: check any constraint whose remaining unassigned bits <= 2 at depth d.
    # For pure simplicity and speed: check_at[d] checks exact satisfaction when last bit is set;
    # plus early_at[d] checks upper-bound feasibility when (max_bit > d) and constraint has <= 2 bits left.
    early_at = [[] for _ in range(n)]
    for am, bm, cm in rcons:
        u = am | bm | cm
        bits = [b for b in range(n) if (u >> b) & 1]
        if len(bits) >= 3:
            # check feasibility at bits[-2] (1 bit remaining) and bits[-3] (2 bits remaining)
            early_at[bits[-2]].append((am, bm, cm))
            early_at[bits[-3]].append((am, bm, cm))

    rem_after = [(((1 << n) - 1) ^ ((1 << (d + 1)) - 1)) for d in range(n)]

    # Build lookup to convert from reordered bitmask back to original bitmask
    # Split into low/high halves for fast unmap
    half = n // 2
    lo_tbl = [0] * (1 << half)
    for m in range(1 << half):
        v = 0
        for p in range(half):
            if (m >> p) & 1:
                v |= 1 << order[p]
        lo_tbl[m] = v
    hi_len = n - half
    hi_tbl = [0] * (1 << hi_len)
    for m in range(1 << hi_len):
        v = 0
        for p in range(hi_len):
            if (m >> p) & 1:
                v |= 1 << order[half + p]
        hi_tbl[m] = v
    lo_mask = (1 << half) - 1

    res = []

    def dfs(d, mask):
        if d == n:
            res.append(lo_tbl[mask & lo_mask] | hi_tbl[mask >> half])
            return
        rem = rem_after[d]
        cat = check_at[d]
        eat = early_at[d]
        for bit in (0, 1):
            nm = mask | (bit << d)
            ok = True
            for am, bm, cm in cat:
                a = popcount(nm & am)
                b = popcount(nm & bm)
                c = popcount(nm & cm)
                if is_confusable_abc(fault, a, b, c):
                    ok = False
                    break
            if not ok:
                continue
            maxm = nm | rem
            for am, bm, cm in eat:
                a = popcount(maxm & am)
                b = popcount(maxm & bm)
                c = popcount(maxm & cm)
                if is_confusable_abc(fault, a, b, c):
                    ok = False
                    break
            if ok:
                dfs(d + 1, nm)

    dfs(0, 0)
    res.sort()
    return inside, res

# ---------------- Main audit & extraction ----------------


def check_grid_axioms():
    expected_deg = {"SQ": 4, "TRI": 6, "K": 8, "HEX": 3}
    for g, deg in expected_deg.items():
        t1, t2 = lattice_basis(g)
        for x in range(-4, 5):
            for y in range(-4, 5):
                v = (x, y)
                nbs = neighbors(g, v)
                assert len(nbs) == deg and len(set(nbs)) == deg
                for w in nbs:
                    assert v in neighbors(g, w)
                for t in (t1, t2):
                    vt = (v[0] + t[0], v[1] + t[1])
                    assert {(w[0] + t[0], w[1] + t[1]) for w in nbs} == set(neighbors(g, vt))
                if g == "HEX":
                    for w in nbs:
                        assert (v[0] + v[1]) % 2 != (w[0] + w[1]) % 2
        if g == "HEX":
            # check girth 6 by BFS from (0,0)
            dist = {(0, 0): 0}
            parent = {(0, 0): None}
            q = deque([(0, 0)])
            girth = 999
            while q:
                u = q.popleft()
                if dist[u] >= 4:
                    continue
                for w in neighbors("HEX", u):
                    if w not in dist:
                        dist[w] = dist[u] + 1
                        parent[w] = u
                        q.append(w)
                    elif parent[u] != w:
                        girth = min(girth, dist[u] + dist[w] + 1)
            assert girth == 6
    print("Grid axioms verified: SQ(deg 4), TRI(deg 6), K(deg 8), HEX(deg 3, bipartite, girth 6)")

def check_pairwise_theorem():
    count = 0
    for code in ("IC", "OLD", "LD"):
        for fault in ("R", "D", "E"):
            # Test canonical tuples with counts a, b in 0..3, c in 0..2 (0 for IC/OLD), plus matching 0,1,2
            c_range = range(3) if code == "LD" else range(1)
            for a in range(4):
                for b in range(4):
                    for c in c_range:
                        for match_val in ((0,), (1,), (0, 1, 2) if code == "LD" else (0, 1)):
                            a_vals = (1, 2) if code == "LD" else (1,)
                            for av in a_vals:
                                for bv in a_vals:
                                    u = (av,) * a + (0,) * b + (2,) * c + match_val
                                    v = (0,) * a + (bv,) * b + (1,) * c + match_val
                                    lit = literal_confusable(fault, code, u, v)
                                    alg = is_confusable_abc(fault, a, b, c)
                                    assert lit == alg, (code, fault, a, b, c, u, v, lit, alg)
                                    count += 1
    print(f"Pairwise theorem verified against literal observation-set intersection on {count} test vectors")

def check_all_certs():
    cert_paths = sorted(CERTS.glob("*.json"))
    assert len(cert_paths) == 10
    print("\n=== CERTIFICATES ===")
    for path in cert_paths:
        t0 = time.time()
        d = json.loads(path.read_text())
        g, p, f = d["grid"], d["code"], d["fault"]
        W = [tuple(w) for w in d["window"]]
        idx = {w: i for i, w in enumerate(W)}
        Ws = set(W)
        assert len(Ws) == len(W)

        inside, X = enumerate_admissible(g, p, f, W, check_dist=2, use_closed_for_old=True)
        # Also verify check_dist=3 gives identical admissible set
        inside3, X3 = enumerate_admissible(g, p, f, W, check_dist=3, use_closed_for_old=True)
        assert X == X3, f"dist2 vs dist3 mismatch on {path.name}"
        if p == "OLD":
            inside_open, X_open = enumerate_admissible(g, p, f, W, check_dist=2, use_closed_for_old=False)
            assert inside_open == inside and X_open == X

        # Brute-force cross-check for |W| <= 16
        if len(W) <= 16:
            X_bf = []
            # build pairs
            pairs = []
            for i, u in enumerate([None] + inside):
                for v in inside[i:]:
                    if u is not None and v not in bfs_ball(g, u, 2):
                        continue
                    A, B, C = abc_sets(g, p, u, v)
                    pairs.append((sum(1 << idx[w] for w in A), sum(1 << idx[w] for w in B), sum(1 << idx[w] for w in C)))
            for m in range(1 << len(W)):
                ok = True
                for am, bm, cm in pairs:
                    if is_confusable_abc(f, popcount(m & am), popcount(m & bm), popcount(m & cm)):
                        ok = False
                        break
                if ok:
                    X_bf.append(m)
            assert X_bf == X, f"Brute-force mismatch on {path.name}"

        syms = find_window_symmetries(g, W)
        D = d["denominator"]
        assert isinstance(D, int) and D > 0
        target = Fraction(d["target"])
        shifts = lattice_basis(g)
        assert [tuple(q["shift"]) for q in d["potentials"]] == shifts

        orbits = (0, 1) if g == "HEX" else (0,)
        groups = [[w for w in W if vertex_orbit(g, w) == k] for k in orbits]
        M = math.lcm(*[len(grp) for grp in groups])
        den = M * len(groups)
        Q = D * den * len(syms)

        # Precompute symmetry permutation bit-index maps
        sym_maps = [[idx[hmap[w]] for w in W] for _, hmap in syms]
        # Precompute potentials
        pots = []
        for q in d["potentials"]:
            t = tuple(q["shift"])
            L = [tuple(w) for w in q["cells"]]
            assert len(set(L)) == len(L)
            assert all(w in Ws and (w[0] + t[0], w[1] + t[1]) in Ws for w in L)
            li = [idx[w] for w in L]
            si = [idx[(w[0] + t[0], w[1] + t[1])] for w in L]
            vdict = {}
            for k_int, val in q["values"]:
                assert isinstance(k_int, int) and isinstance(val, int)
                assert 0 <= k_int < (1 << len(L))
                assert k_int not in vdict
                vdict[k_int] = val
            pots.append((t, L, li, si, vdict))

        # Orbit weights per vertex index
        w_weight = [0] * len(W)
        for grp in groups:
            wt = D * (M // len(grp))
            for w in grp:
                w_weight[idx[w]] = wt

        # Exact arbitrary-precision integer evaluation over all admissible patterns
        # Wait: evaluate per-pattern symmetrized reduced cost AND zero-potential baseline
        min_tot = None
        tight_patterns = []
        min_nopot = None
        nopot_viol = 0
        target_scaled = int(target * Q)
        assert target * Q == target_scaled

        # For speed, precompute per-symmetry mapped indices for potentials and detector weights!
        # Notice: Y has bit idx[h[w]] = bit idx[w] of X.
        # So bit j of Y is bit orig[j] of X where h[W[orig[j]]] = W[j], i.e. orig[idx[h[w]]] = idx[w].
        inv_sym_maps = []
        for sm in sym_maps:
            inv = [0] * len(W)
            for i, j in enumerate(sm):
                inv[j] = i
            inv_sym_maps.append(inv)

        # Notice: sum_h sum_w w_weight[idx[h[w]]] * bit(X, idx[w]) is linear in X!
        lin_coeff = [0] * len(W)
        for inv in inv_sym_maps:
            for j in range(len(W)):
                lin_coeff[inv[j]] += w_weight[j]

        # Precompute bit extraction tables for potentials under each symmetry!
        sym_pots = []
        for inv in inv_sym_maps:
            for t, L, li, si, vdict in pots:
                if not vdict:
                    continue
                li_orig = [inv[j] for j in li]
                si_orig = [inv[j] for j in si]
                sym_pots.append((li_orig, si_orig, vdict))

        # Helper to evaluate one pattern x
        def eval_x(x):
            tot = 0
            # linear part
            xm = x
            while xm:
                lb = xm & -xm
                tot += lin_coeff[lb.bit_length() - 1]
                xm ^= lb
            nopot = tot
            for li_orig, si_orig, vdict in sym_pots:
                r0 = 0
                for bit_pos, src in enumerate(li_orig):
                    if (x >> src) & 1:
                        r0 |= 1 << bit_pos
                r1 = 0
                for bit_pos, src in enumerate(si_orig):
                    if (x >> src) & 1:
                        r1 |= 1 << bit_pos
                v0 = vdict.get(r0, 0)
                v1 = vdict.get(r1, 0)
                if v0 != v1:
                    tot -= den * (v0 - v1)
            return tot, nopot

        for x in X:
            tot, nopot = eval_x(x)
            if min_tot is None or tot < min_tot:
                min_tot = tot
                tight_patterns = [x]
            elif tot == min_tot:
                tight_patterns.append(x)
            if min_nopot is None or nopot < min_nopot:
                min_nopot = nopot
            if nopot < target_scaled:
                nopot_viol += 1

        bound = Fraction(min_tot, Q)
        assert bound == target, f"Bound {bound} != target {target} on {path.name}"
        nopot_bound = Fraction(min_nopot, Q)

        # Negative control 1: perturb a single active coefficient in a potential by +1 or -1
        # Find a key that actually appears asymmetrically on tight_patterns[0]
        x0 = tight_patterns[0]
        ctrl_coeff_ok = False
        ctrl_coeff_desc = ""
        for pi, (t, L, li, si, vdict) in enumerate(pots):
            if not vdict:
                continue
            # count net appearances of each key across symmetries for x0
            net = {}
            for inv in inv_sym_maps:
                r0 = sum(((x0 >> inv[j]) & 1) << bp for bp, j in enumerate(li))
                r1 = sum(((x0 >> inv[j]) & 1) << bp for bp, j in enumerate(si))
                if r0 != r1:
                    if r0 in vdict:
                        net[r0] = net.get(r0, 0) + 1
                    if r1 in vdict:
                        net[r1] = net.get(r1, 0) - 1
            for k_act, mult in sorted(net.items()):
                if mult != 0:
                    delta = 1 if mult > 0 else -1
                    # changing vdict[k_act] by delta changes tot by -den * mult * delta < 0
                    new_bound = Fraction(min_tot - den * mult * delta, Q)
                    assert new_bound < target
                    ctrl_coeff_ok = True
                    ctrl_coeff_desc = f"pot[{pi}] key {k_act} ({vdict[k_act]}->{vdict[k_act]+delta}): bound={new_bound} < {target}"
                    break
            if ctrl_coeff_ok:
                break
        assert ctrl_coeff_ok

        # Negative control 2: explicit torus cancellation on a 9 x 11 torus of Lambda
        # Embed x0 at (0,0) on a 9x11 torus of Lambda
        T1, T2 = 9, 11
        t1, t2 = lattice_basis(g)
        torus_S = set()
        for bi, w in enumerate(W):
            if (x0 >> bi) & 1:
                # represent w = r + i*t1 + j*t2
                if g == "HEX":
                    r = (w[0] + w[1]) % 2
                    i = (w[0] - r - w[1]) // 2
                    j = w[1]
                else:
                    r = 0
                    i, j = w[0], w[1]
                torus_S.add((i % T1, j % T2, r))

        def in_torus_S(v):
            if g == "HEX":
                r = (v[0] + v[1]) % 2
                i = (v[0] - r - v[1]) // 2
                j = v[1]
            else:
                r = 0
                i, j = v[0], v[1]
            return 1 if (i % T1, j % T2, r) in torus_S else 0

        sum_tel = 0
        sum_half = 0
        sum_det = Fraction(0)
        for ti in range(T1):
            for tj in range(T2):
                tau = (ti * t1[0] + tj * t2[0], ti * t1[1] + tj * t2[1])
                for inv in inv_sym_maps:
                    # (h . x_tau)_z = 1_S(h^{-1}(z) + tau) = 1_S(W[inv[idx[z]]] + tau)
                    for grp in groups:
                        for w in grp:
                            sum_det += Fraction(in_torus_S((W[inv[idx[w]]][0] + tau[0], W[inv[idx[w]]][1] + tau[1])), len(grp) * len(groups) * len(syms))
                    for t, L, li, si, vdict in pots:
                        if not vdict:
                            continue
                        r0 = 0
                        for bp, j in enumerate(li):
                            u = W[inv[j]]
                            if in_torus_S((u[0] + tau[0], u[1] + tau[1])):
                                r0 |= 1 << bp
                        r1 = 0
                        for bp, j in enumerate(si):
                            u = W[inv[j]]
                            if in_torus_S((u[0] + tau[0], u[1] + tau[1])):
                                r1 |= 1 << bp
                        v0 = vdict.get(r0, 0)
                        v1 = vdict.get(r1, 0)
                        sum_tel += v0 - v1
                        sum_half += v0
        assert sum_tel == 0
        expected_det = Fraction(len(torus_S), len(groups))
        assert sum_det == expected_det
        assert sum_half != 0, f"sum_half unexpectedly 0 on {path.name}"

        pot_stats = [(len(L), len(vdict), max((abs(v) for v in vdict.values()), default=0)) for _, L, _, _, vdict in pots]
        elapsed = time.time() - t0
        print(f"{path.name}: {g} {p} {f} | |W|={len(W)} (orbits={[len(grp) for grp in groups]}), "
              f"interior={len(inside)}, adm={len(X)}, |H|={len(syms)}, D={D}, "
              f"pots={pot_stats}, target={target}, bound={bound}, tight={len(tight_patterns)}, "
              f"nopot={nopot_bound} (viol={nopot_viol}), sum_tel={sum_tel}, sum_half={sum_half}, "
              f"ctrl_coeff=[{ctrl_coeff_desc}]")
        print(f"   window={W}")
        print(f"   syms={[s[0] for s in syms]}")

# ---------------- Periodic sets ----------------

PERIODIC = [
    ("SQ", "IC", "D", (23, 1, 7, "10010011111111001001101"), "14/23"),
    ("TRI", "IC", "D", (3, 5, 1, "011010100011011"), "8/15"),
    ("HEX", "IC", "D", (1, 2, 0, "1110"), "3/4"),
    ("HEX", "LD", "D", (4, 2, 1, "1101101010110101"), "5/8"),
    ("SQ", "LD", "R", (4, 4, 2, "0100101101000101"), "7/16"),
    ("K", "LD", "D", (4, 2, 2, "00010110"), "3/8"),
    ("SQ", "OLD", "E", (4, 2, 1, "11111011"), "7/8"),
    ("K", "IC", "R", (3, 1, 1, "100"), "1/3"),
    ("HEX", "IC", "R", (9, 3, 3, "011100111010101110111100101111101001010111100100111101"), "17/27"),
]

def check_all_periodic():
    print("\n=== PERIODIC SETS ===")
    for g, p, f, (a, d, b, bits), target_str in PERIODIC:
        t1, t2 = lattice_basis(g)
        reps = orbit_reps(g)
        assert len(bits) == a * d * len(reps)
        p1 = (a * t1[0], a * t1[1])
        p2 = (b * t1[0] + d * t2[0], b * t1[1] + d * t2[1])

        def vertex_key(v):
            for ri, r in enumerate(reps):
                x, y = v[0] - r[0], v[1] - r[1]
                if g == "HEX":
                    if (x - y) % 2:
                        continue
                    i, j = (x - y) // 2, y
                else:
                    i, j = x, y
                q = j // d
                i -= q * b
                j -= q * d
                return (j * a + (i % a)) * len(reps) + ri
            raise AssertionError

        def make_inS(bitstr, deleted_single=None):
            def inS(v):
                if deleted_single is not None and v == deleted_single:
                    return False
                return bitstr[vertex_key(v)] == "1"
            return inS

        # Fundamental domain vertices and detector coordinates
        fund_verts = []
        det_coords = []
        for j in range(d):
            for i in range(a):
                for ri, r in enumerate(reps):
                    u = (r[0] + i * t1[0] + j * t2[0], r[1] + i * t1[1] + j * t2[1])
                    k = (j * a + i) * len(reps) + ri
                    assert vertex_key(u) == k
                    fund_verts.append((k, u))
                    if bits[k] == "1":
                        det_coords.append(u)

        # Verify strict periodicity on [-4, 4]^2
        inS = make_inS(bits)
        for x in range(-4, 5):
            for y in range(-4, 5):
                assert inS((x, y)) == inS((x + p1[0], y + p1[1]))
                assert inS((x, y)) == inS((x + p2[0], y + p2[1]))

        # Literal observation-set verification for all u in fundamental domain vs None and all v within graph distance 2 (and 3)
        def count_confusable(fn_inS, fault_mode, test_verts):
            bad = 0
            for u in test_verts:
                # check (None, u)
                supp = sorted(w for w in report_support(g, p, u) if fn_inS(w))
                vec0 = (0,) * len(supp)
                vecu = tuple(report_val(g, p, u, w) for w in supp)
                if literal_confusable(fault_mode, p, vec0, vecu):
                    bad += 1
                # check (u, v) for all v != u with d_G(u, v) <= 2
                b2 = bfs_ball(g, u, 2)
                for v in b2:
                    if v == u:
                        continue
                    supp_uv = sorted(w for w in (report_support(g, p, u) | report_support(g, p, v)) if fn_inS(w))
                    vu = tuple(report_val(g, p, u, w) for w in supp_uv)
                    vv = tuple(report_val(g, p, v, w) for w in supp_uv)
                    if literal_confusable(fault_mode, p, vu, vv):
                        bad += 1
            return bad

        test_u = [u for _, u in fund_verts]
        bad = count_confusable(inS, f, test_u)
        dens = Fraction(bits.count("1"), len(bits))
        assert bad == 0 and dens == Fraction(target_str)

        # Negative control A: deleting each single detector w* in fundamental domain (in the infinite grid, not periodically)
        single_del_fail = 0
        for w_del in det_coords:
            # test vertices within graph distance 3 of w_del
            near_u = list(bfs_ball(g, w_del, 3).keys())
            if count_confusable(make_inS(bits, deleted_single=w_del), f, near_u) > 0:
                single_del_fail += 1

        # Negative control B: deleting each detector orbit periodically
        orbit_del_fail = 0
        for k, u in fund_verts:
            if bits[k] == "1":
                b2 = bits[:k] + "0" + bits[k+1:]
                if count_confusable(make_inS(b2), f, test_u) > 0:
                    orbit_del_fail += 1

        # Negative control C: stronger fault model
        stronger = {"R": "D", "D": "E", "E": None}[f]
        stronger_bad = count_confusable(inS, stronger, test_u) if stronger else None

        print(f"{g} {p} {f}: p1={p1}, p2={p2}, index={a*d} (verts={len(bits)}), "
              f"dets={len(det_coords)}/{len(bits)}={dens}, bad={bad}, "
              f"single_del_fail={single_del_fail}/{len(det_coords)}, "
              f"orbit_del_fail={orbit_del_fail}/{len(det_coords)}, "
              f"stronger({stronger})_bad={stronger_bad}")
        print(f"   bits={bits}")
        print(f"   det_coords={det_coords}")

def check_literature_comparisons():
    print("\n=== LITERATURE COMPARISONS ===")
    checks = [
        ("DET:IC(SQ)", Fraction(10, 17), Fraction(14, 23), Fraction(11, 18)),
        ("DET:IC(TRI)", Fraction(30, 61), Fraction(8, 15), Fraction(8, 15)),
        ("DET:IC(HEX)", Fraction(12, 17), Fraction(3, 4), Fraction(3, 4)),
        ("DET:LD(HEX)", Fraction(3, 5), Fraction(5, 8), Fraction(5, 8)),
        ("DET:LD(K)", Fraction(3, 11), Fraction(3, 8), Fraction(3, 8)),
        ("DET:LD(K) conj", Fraction(15, 44), Fraction(3, 8), Fraction(3, 8)),
        ("RED:LD(SQ)", Fraction(2, 5), Fraction(7, 16), Fraction(7, 16)),
        ("ERR:OLD(SQ)", Fraction(6, 7), Fraction(7, 8), Fraction(7, 8)),
        ("RED:IC(K)", Fraction(3, 11), Fraction(1, 3), Fraction(1, 3)),
    ]
    for name, lo, val, hi in checks:
        assert lo < val <= hi
        print(f"  {name}: {lo} < {val} <= {hi} (exact: {float(lo):.6f} < {float(val):.6f} <= {float(hi):.6f})")
    assert Fraction(4, 7) < Fraction(28, 45) < Fraction(17, 27) < Fraction(2, 3)
    print(f"  RED:IC(HEX): 4/7 < 28/45 < 17/27 < 2/3 ({4/7:.6f} < {28/45:.6f} < {17/27:.6f} < {2/3:.6f})")
    assert Fraction(40, 99) < Fraction(35, 72) < Fraction(1, 2)
    print(f"  DET:IC(K): 40/99 < 35/72 < 1/2 ({40/99:.6f} < {35/72:.6f} < {1/2:.6f})")

if __name__ == "__main__":
    t_start = time.time()
    check_grid_axioms()
    check_pairwise_theorem()
    check_all_certs()
    check_all_periodic()
    check_literature_comparisons()
    print(f"\nALL INDEPENDENT CHECKS PASSED")
