"""Construction of the theorem for Z2...Z_{2^s}: all characters nontrivial on h, one per cyclic group."""
from itertools import product
from common import *

def columns(ex, h, pick=0):
    """ex: exponents e_i of G = prod Z_{2^{e_i}}; h: involution. Returns list of (s, coeffs)."""
    s = max(ex)
    M = 1 << s
    seen, cols = set(), []
    for chi in product(*[range(1 << e) for e in ex]):   # chi(g) = sum chi_i g_i / 2^{e_i}
        full = tuple((c << (s - e)) % M for c, e in zip(chi, ex))   # in Z_M
        if sum(a * b for a, b in zip(full, h)) % M != M // 2 or full in seen:
            continue
        order = 1
        while any((order * a) % M for a in full):
            order *= 2
        j = order.bit_length() - 1
        gens = [tuple((u * a) % M for a in full) for u in range(1, order, 2)]
        seen.update(gens)
        g = gens[pick % len(gens)]
        cols.append((j, tuple((a >> (s - j)) for a in g)))
    return cols

def involutions(ex):
    for h in product(*[(0, 1 << (e - 1)) for e in ex]):
        if any(h):
            yield h, min(e - 1 for e, x in zip(ex, h) if x)

def predicted(ex, e):
    s = max(ex)
    M = [1 << sum(min(x, j) for x in ex) for j in range(s + 1)]
    half = lambda j: M[j] // 2 if j > e else 0
    return tuple((half(j) - half(j - 1)) // (1 << (j - 1)) for j in range(1, s + 1))

def check(ex, h):
    cols = columns(ex, h)
    B = [to_int(word(g, cols)) for g in elements([1 << x for x in ex])]
    N = sum(1 << (s - 1) for s, _ in cols)
    return cols, B, N

if __name__ == "__main__":
    groups = [(3, 2), (3, 2, 1), (3, 3, 2), (3, 2, 2), (3, 2, 1, 1), (3, 1), (3, 1, 1), (2, 1), (2, 2), (3, 3),
              (4, 2), (4, 3, 2), (4, 1), (5, 3), (3, 3, 1), (4, 4)]
    n = bad = 0
    for ex in groups:
        done = set()
        for h, e in involutions(ex):
            if e in done:
                continue
            done.add(e)
            cols, B, N = check(ex, h)
            al = tuple(sum(1 for s, _ in cols if s == j) for j in range(1, max(ex) + 1))
            ok = is_hadamard(B, N) and al == predicted(ex, e) and 2 * N == len(B)
            n += 1
            bad += not ok
            extra = "" if N > 256 else " rank %d kernel %d" % (span_rank(B), kernel_dim(B))
            print("G", [1 << x for x in ex], "height", e, "N", N, "alpha", al, "ok", ok, extra, flush=True)
    print("instances", n, "failures", bad)
    # control: h of order 4 instead of an involution, and one column dropped/doubled
    cols, B, N = check((3, 2), (0, 2))
    for name, cc in [("column doubled in place of another", cols[:-1] + [cols[-2]]),
                     ("column zeroed", cols[:-1] + [(cols[-1][0], (0, 0))])]:
        B2 = [to_int(word(g, cc)) for g in elements([8, 4])]
        print("control", name, "Hadamard:", is_hadamard(B2, N))
