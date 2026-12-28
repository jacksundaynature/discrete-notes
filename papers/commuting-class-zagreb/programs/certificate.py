"""Exact expansion in the ordinary monomial basis over the integers."""
from sympy import ZZ
from sympy.polys.rings import ring

P, u, t, a, b, h, k, v, w = ring("u,t,a,b,h,k,v,w", ZZ)


def moments(m, z, ratio, variance):
    n = m + (m + z)*ratio
    N = n + z
    s = n * (m**2 + variance)
    r = n * (m**3 + (m + 2) * variance)
    S = s + 2*z*n*m + n*z**2 + z*N**2
    T = r + 2*z*s + z**2*n*m + 2*z*N*n*(m+z) + z**2*N**2
    return N, z, n*m + 2*n*z + z**2, S, T


left = moments(1+a, 1+h, t+u, v)
right = moments(1+b, 1+k, t, w)
N, Z, L, S, T = [i*j for i, j in zip(left, right)]
n = N-Z
A = N**2-L
B = N**3-2*N*L+S
C = N**2*L-2*N*S+T
F = n*C + (n*(n-2)+A)*B - 2*(n-1)*A**2


def certify(f):
    if min(f.values()) <= 0 or f.coeff(u**2) != 32 or f.coeff(t**2) != 32:
        raise ValueError("invalid coefficients")


certify(F)
print("terms, sum, minimum, [u^2], [t^2]")
print(len(F), sum(F.values()), min(F.values()), F.coeff(u**2), F.coeff(t**2))
print("degrees", *F.degrees())
try:
    certify(F - 33*u**2)
except ValueError:
    if (F - 33*u**2).coeff(u**2) != -1:
        raise
    print("Negative coefficient rejected")
else:
    raise AssertionError("accepted a negative coefficient")
