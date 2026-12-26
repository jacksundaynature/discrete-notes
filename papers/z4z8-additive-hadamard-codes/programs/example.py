"""The length-16 example, checked from the definitions, with controls."""
from itertools import product
from collections import Counter
from common import *

def code(mat_q, mat_o):
    """Rows: (0,1,2,3 | 1,3) of order 8 and (1,1,1,1 | 2,2) of order 4."""
    r8 = mat_q[0] + mat_o[0]
    r4 = mat_q[1] + mat_o[1]
    C = set()
    for x, y in product(range(8), range(8)):
        C.add(tuple((x * a + y * b) % m for a, b, m in zip(r8, r4, [4] * 4 + [8] * 2)))
    return C

def binary(C):
    return [to_int(sum((gray(2, v) for v in c[:4]), []) + sum((gray(3, v) for v in c[4:]), [])) for c in C]

def report(name, C):
    mods = [4] * 4 + [8] * 2
    closed = all(tuple((a + b) % m for a, b, m in zip(u, v, mods)) in C for u in C for v in C)
    B = binary(C)
    d = Counter(bin(a ^ b).count("1") for a in B for b in B)
    print(name, "additive", closed, "size", len(C), "binary words", len(set(B)), "length 16",
          "distances", sorted(d.items()), "Hadamard", is_hadamard(B, 16),
          "rank", span_rank(B), "kernel", kernel_dim(B))

report("example", code([[0, 1, 2, 3], [1, 1, 1, 1]], [[1, 3], [2, 2]]))
report("control (one octary entry 3->2)", code([[0, 1, 2, 3], [1, 1, 1, 1]], [[1, 2], [2, 2]]))
report("control (one quaternary entry 3->2)", code([[0, 1, 2, 2], [1, 1, 1, 1]], [[1, 3], [2, 2]]))
# the Gray map is distance preserving for the weight used in the proof
for s in range(1, 7):
    m = 1 << s
    bad = 0
    for u in range(m):
        for v in range(m):
            d = sum(a != b for a, b in zip(gray(s, u), gray(s, v)))
            x = (u - v) % m
            w = 0 if x == 0 else (m // 2 if x == m // 2 else m // 4)
            bad += d != w
    print("s", s, "Gray distance = w(u-v) failures:", bad)
