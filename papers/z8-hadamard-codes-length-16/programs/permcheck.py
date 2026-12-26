"""The mixed example of Theorem 1 is permutation equivalent to a pure Z8 code (rows (1,1,3,3),(0,2,4,2))."""
from itertools import product
from common import *
mixed = set()
for x, y in product(range(8), range(4)):
    c = (y % 4, (x + y) % 4, (2 * x + y) % 4, (3 * x + y) % 4, (x + 2 * y) % 8, (3 * x + 2 * y) % 8)
    bits = []
    for v in c[:4]: bits += gray(2, v)
    for v in c[4:]: bits += gray(3, v)
    mixed.add(tuple(bits))
perm = [1, 3, 12, 10, 2, 4, 11, 9, 5, 6, 7, 8, 16, 15, 14, 13]   # one-based
rows = ((1, 1, 3, 3), (0, 2, 4, 2))
pure = set()
for x, y in product(range(8), range(8)):
    bits = []
    for a, b in zip(*rows):
        bits += gray(3, (a * x + b * y) % 8)
    pure.add(tuple(bits))
img = {tuple(b[p - 1] for p in perm) for b in pure}
print("pure rows", rows, "size", len(pure), "image under the permutation equals the mixed code:", img == mixed)
B = [to_int(b) for b in pure]
print("rank and kernel dimension of the pure code:", span_rank(B), kernel_dim(B))
# control: a different permutation (swap two entries) must fail
p2 = list(perm); p2[0], p2[1] = p2[1], p2[0]
print("control (two positions swapped) equals the mixed code:", {tuple(b[p - 1] for p in p2) for b in pure} == mixed)
