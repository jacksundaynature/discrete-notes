"""Check both boundary lines by integer polynomial expansion before sampling."""
from math import comb


def values(a, t):
    # Entry p is U_{p-1}(t/2).
    v = [0, 1]
    for p in range(2, a+1):
        v.append(t*v[-1] - v[-2])
    return v


def basis(p):
    # Monomials of U_{p-1}(t/2) from its binomial formula.
    return [(p-1-2*k, (-1)**k * comb(p-1-k, k)) for k in range((p+1)//2)]


def expand(terms, a):
    poly = [[0]*a for _ in range(a)]
    for p, q, weight in terms:
        for i, x in basis(p):
            for j, y in basis(q):
                poly[i][j] += weight*x*y
    return poly


def check(a, X2, Y2):
    A, B = values(a, X2), values(a, Y2)
    triangle = expand(((p, q, A[p]*B[q]) for p in range(1, a)
                       for q in range(1, a+1-p)), a)
    # Divide H by sin(u) sin(v), then multiply by 2 delta in 2x, 2y.
    product = [[(Y2-X2)*triangle[i][j] for j in range(a)] for i in range(a)]
    for i in range(a-1):
        for j in range(a-1-i):
            product[i+1][j] += triangle[i][j]
            product[i][j+1] -= triangle[i][j]

    lines = []
    for p in range(1, a):
        q = a-p
        lines.append((p, q, A[p]*B[q+1] - A[p+1]*B[q]))
    for p in range(1, a+1):
        q = a+1-p
        lines.append((p, q, A[p-1]*B[q] - A[p]*B[q-1]))
    assert expand(lines, a) == product
    if (a, X2, Y2) == (4, 1, 2):
        assert lines[0] == (1, 3, 1)
        assert abs(A[0]*B[3] - A[1]*B[2]) == 2
        print("a=4, X=1/2, Y=1: doubled coefficient (1,3) = 1, wrong magnitude 2 rejected")


for a in range(4, 23, 2):
    for X2 in range(3):
        for Y2 in range(3):
            check(a, X2, Y2)
print("90 exact polynomial identities passed for both boundary lines")
