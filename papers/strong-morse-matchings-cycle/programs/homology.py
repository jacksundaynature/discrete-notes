"""Homology of the complexes, compared with the theorems."""
import sys
from common import *
N = int(sys.argv[1]) if len(sys.argv) > 1 else 11
ok = True
def check(c):
    global ok
    ok &= bool(c); return "ok" if c else "FAIL"
def show(d): return " + ".join(f"{d[k]}*S^{k}" for k in sorted(d)) or "point"
print("1. definition by all n! vertex orders = definition by orientations = words")
for n in range(4, 9):
    a = sm_all_orders(n); b = sm(n)
    full = (1 << n) - 1
    c = {f for f in words(n) if (f & full and f >> n) or two_adjacent(full & ~(f | f >> n), n)}
    print(f"   n={n}: {len(b)-1} nonempty faces, {check(a == b == c)}")
print("2. SM(C_n), reduced homology mod 2 and mod 3")
for n in range(4, N + 1):
    F = sm(n); full = (1 << n) - 1
    c = {f for f in words(n) if (f & full and f >> n) or two_adjacent(full & ~(f | f >> n), n)}
    b2, b3 = betti(F, 2), betti(F, 3)
    want = add(block_A(n), block_K(n), block_K(n))
    if n == 5: want = {1: 1}
    print(f"   n={n}: {len(F)-1} faces, {show(b2)}, {check(F == c and b2 == b3 == want)}"
          + ("  (exception n=5)" if n == 5 else ""), flush=True)
print("3. SM_pure(C_n)")
for n in range(6, N + 1):
    F = sm_pure(n); b2, b3 = betti(F, 2), betti(F, 3)
    print(f"   n={n}: {show(b2)}, {check(b2 == b3 == add({2: 1}, block_K(n), block_K(n)))}", flush=True)
print("4. the pieces: X_n, the nondominating sets D_n, K_n")
for n in range(4, N + 1):
    x, d, k = betti(words(n), 3), betti(nondominating(n), 3), betti(K(n), 3)
    print(f"   n={n}: X_n {show(x)}; D_n {show(d)}; K_n {show(k)}; "
          + check(x == block_A(n) and d == {a - 1: m for a, m in x.items()} and k == block_K(n)), flush=True)
print("5. subsets of Z/n without r consecutive elements, 2r <= n <= 13")
for r in range(2, 7):
    for n in range(2 * r, 14):
        k, j = divmod(n, r + 1)
        want = {(r - 1) * k - 1: r} if j == 0 else {(r - 1) * k + j - 2: 1}
        if betti(no_run(n, r), 3) != want: print("   FAIL", n, r); ok = False
print("   done")
print("homology:", "ALL OK" if ok else "FAILED")
sys.exit(not ok)
