"""Shared definitions, written from arXiv:2610.00142v2, Section 1 (Carlet Gray map)."""
from itertools import product

def gray(s, u):
    """phi_s(u) = u_{s-1}(1..1) + (u_0..u_{s-2}) Y_{s-1}; columns of Y in ascending binary order."""
    top = (u >> (s - 1)) & 1
    return [(top + sum(((u >> i) & 1) * ((y >> i) & 1) for i in range(s - 1))) % 2
            for y in range(2 ** (s - 1))]

def elements(mods):
    return list(product(*[range(m) for m in mods]))

def word(g, cols):
    """cols: list of (s, coeffs); the coordinate is sum coeffs[i]*g[i] * (2^s / mod_i) already folded in coeffs."""
    out = []
    for s, c in cols:
        out += gray(s, sum(a * b for a, b in zip(c, g)) % (1 << s))
    return out

def to_int(bits):
    n = 0
    for b in bits:
        n = 2 * n + b
    return n

def span_rank(vecs):
    basis = {}
    for v in vecs:
        while v:
            p = v.bit_length() - 1
            if p in basis:
                v ^= basis[p]
            else:
                basis[p] = v
                break
    return len(basis)

def kernel_dim(vecs):
    S = set(vecs)
    K = [u for u in S if all((u ^ v) in S for v in S)]  # 0 in C, so kernel is inside C
    return len(K).bit_length() - 1

def is_hadamard(vecs, N):
    if len(set(vecs)) != 2 * N:
        return False
    L = list(set(vecs))
    return min(bin(a ^ b).count("1") for i, a in enumerate(L) for b in L[i + 1:]) == N // 2
