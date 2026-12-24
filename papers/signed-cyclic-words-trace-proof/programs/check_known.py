"""Sections 5, 7.4 and 10: agreement with known formulas. needs sympy
(V)  D h(s) = (s h(s/r)-h(s r)/s)/(s-1/s), r=t^(1/2), on the continuous q-Hermite polynomials H_n (q=t): D H_n = r^-n H_n;
     P_n^c at alpha(y), beta(y) is (-sqrt(u theta_c))^n H_n at the points s and s/r, y=s sqrt(u/p).
(O)  B(Q_n Q_k) = 0 for k<n and prod (1-t^i)^2 for k=n.   (H) B H_n = h_n (Lemma 10.4 of AMR-2026-067)
(M)  the moment formula for Al-Salam-Chihara polynomials in arXiv:0912.1279 with q=t, a1 a2=t, a1+a2=z against B(eta^N)
(R)  its factor R_n = h_n    (I) eta^N = sum C(N,n) H_n
(X)  u=1: (1-t)X_cc = E+theta_c D, T_+T_- = diag(t^n), D=1+B, E=1+A, D E-t E D=(1-t)(D+E)"""
from sympy import (symbols, Integer, Poly, binomial, cancel, expand, prod)
from check_perm import Dop

r, s, v, a, b, c = symbols('r s v a b c', nonzero=True)
t, x, z, a1 = symbols('t x z a1')

# (V)
def hermite(tt, N):
    H = [Integer(1), v + 1 / v]
    for n in range(1, N):
        H.append(expand((v + 1 / v) * H[n] - (1 - tt**n) * H[n - 1]))
    return H


H = hermite(r**2, 7)
D = lambda f: cancel((s * f.subs(v, s / r) - f.subs(v, s * r) / s) / (s - 1 / s))
print('(V) D H_n', [cancel(D(f) - r**-n * f.subs(v, s)) == 0 for n, f in enumerate(H)],
      'control', [cancel(D(f) - r**-(n + 1) * f.subs(v, s)) == 0 for n, f in enumerate(H)])
p, q, u = a**2, b**2, c**2
tt = p * q


def P(th, N):
    L = [Integer(1), (1 - tt) * z - 1 - th]
    for n in range(1, N):
        L.append(expand(((1 - tt) * z - 1 - th) * L[n] - u * th * (1 - tt**n) * L[n - 1]))
    return L


y = s * c / a
H = hermite(tt, 5)
al, be = (1 + p - p * y - u / y) / (1 - tt), (1 + q - y - q * u / y) / (1 - tt)
print('(V) P_n', all(cancel(f.subs(z, al) - (-a * c)**n * H[n].subs(v, s)) == 0 for n, f in enumerate(P(p, 5))),
      all(cancel(f.subs(z, be) - (-b * c)**n * H[n].subs(v, s / (a * b))) == 0 for n, f in enumerate(P(q, 5))))

# the map B
Beta = lambda d: expand(sum((1 - t)**(2 * m) * sum(k * t**e for e, k in Dop(m, d).items()) * z**(d - 2 * m) for m in range(d // 2 + 1)))
Bmon = [Beta(d) for d in range(10)]
B = lambda f: expand(sum(k * Bmon[d] for (d,), k in Poly(expand(f), x).terms()))
Q, H, h = [Integer(1), x - z], [Integer(1), x], [Integer(1), z]
for n in range(1, 9):
    Q.append(expand((x - t**n * z) * Q[n] - (1 - t**n)**2 * Q[n - 1]))
    H.append(expand(x * H[n] - (1 - t**n) * H[n - 1]))
    h.append(expand(z * h[n] - t * (1 - t**n) * h[n - 1]))
print('(O)', all(expand(B(Q[n] * Q[k]) - (prod([(1 - t**i)**2 for i in range(1, n + 1)]) if n == k else 0)) == 0 for n in range(5) for k in range(n + 1)))
print('(H)', all(expand(B(H[n]) - h[n]) == 0 for n in range(10)), 'control B H_n = H_n', [expand(B(H[n]) - H[n].subs(x, z)) == 0 for n in range(5)])


def fac(n):
    return prod([1 - t**i for i in range(1, n + 1)]) if n else Integer(1)


qb = lambda n, k: expand(cancel(fac(n) / (fac(k) * fac(n - k)))) if 0 <= k <= n else Integer(0)
bi = lambda n, k: binomial(n, k) if 0 <= k <= n else 0


def C(N, n, shift=1):
    g = (N - n) // 2
    return expand(sum((-1)**j * t**(j * (j + shift) // 2) * qb(n + j, j) * (bi(N, g - j) - bi(N, g - j - 1)) for j in range(g + 1)))


ns = lambda N: range(N % 2, N + 1, 2)
print('(R)', all(cancel(sum(qb(n, k) * a1**k * (t / a1)**(n - k) for k in range(n + 1)) - h[n].subs(z, a1 + t / a1)) == 0 for n in range(10)))
print('(I)', all(expand(sum(C(N, n) * H[n] for n in ns(N)) - x**N) == 0 for N in range(10)))
print('(M)', all(expand(sum(C(N, n) * h[n] for n in ns(N)) - Bmon[N]) == 0 for N in range(10)),
      'control: equal for N =', [N for N in range(10) if expand(sum(C(N, n, -1) * h[n] for n in ns(N)) - Bmon[N]) == 0])

# (X), as matrices on eps_0..eps_9, compared where no cut-off is felt
from sympy import Matrix, diag, eye
K = 10
p, q = symbols('p q')
t = p * q
A = Matrix(K, K, lambda i, j: 1 if i == j + 1 else 0)
Bm = Matrix(K, K, lambda i, j: 1 - t**j if j == i + 1 else 0)
T = lambda w: diag(*[w**n for n in range(K)])
DD, EE = eye(K) + Bm, eye(K) + A
zero = lambda X: all(expand(e) == 0 for e in X[:, :K - 2])
X = lambda th, w: (1 + th) * eye(K) + A + w * th * Bm
print('(X)', zero(DD * EE - t * EE * DD - (1 - t) * (DD + EE)), zero(X(p, 1) - EE - p * DD), zero(T(p) * T(q) - T(t)), 'control u=2', zero(X(p, 2) - EE - p * DD))
