"""Exact check (rational arithmetic) of the identities behind Theorem 1.
All vectors are linear combinations of x0, x*, u0, u*, s_1, ..., s_K (s_k = subgradient found in call k).
The iterates are formed from the definition of the method; the identity
   D - |B_k X_k + H_k|^2 = I_1 + 4 sum_{j=2}^{k-1} B_j <X_j,H_j>,   |B_k X_k + H_k|^2 = B_k^2|X_k|^2 + 2 B_k<X_k,H_k> + |H_k|^2
is then compared as an identity of quadratic forms."""
from fractions import Fraction as F
def run(first, mu, b, K):
    n = 4 + K
    def unit(i): return [F(int(i == j)) for j in range(n)]
    def lin(*t): return [sum(c*v[i] for c, v in t) for i in range(n)]
    def form(*t):  # sum c * <v,w> as a symmetric matrix
        return [[sum(c*(v[i]*w[j]+v[j]*w[i])/2 for c, v, w in t) for j in range(n)] for i in range(n)]
    x0, xs, u0, us = (unit(i) for i in range(4)); s = [None]+[unit(4+i) for i in range(K)]
    B = lambda k: b+(k-1)*mu
    fn = lambda k: first if k % 2 else ('f' if first == 'g' else 'g')
    x = [x0]
    for k in range(1, K+1):
        if k == 1: tau = B(2) if first == 'g' else F(1); z = lin((1, x0), (tau if first == 'g' else -tau, u0))
        else:
            tau = 1/B(k) if fn(k) == 'f' else 1/(B(k)-mu)
            z = lin((1, x[1]), (-tau if first == 'g' else tau, u0)) if k == 2 else lin((1, x[k-1]), (-tau, s[k-1]))
        assert tau > 0
        x.append(lin((1, z), (-tau, s[k])))           # x_k = prox_{tau h}(z)  <=>  z - x_k = tau s_k
    X = [lin((1, v), (-1, xs)) for v in x]
    G = [None]+[lin((1, s[k]), (1 if fn(k) == 'f' else -1, us)) for k in range(1, K+1)]
    H = [None]+[G[k] if fn(k) == 'f' else lin((1, G[k]), (-mu, X[k])) for k in range(1, K+1)]
    e, d = X[0], lin((1, u0), (-1, us))
    w = lin((1, G[1]), (-1, d)) if first == 'g' else lin((1, G[1]), (1, d))
    beta = b+mu if first == 'g' else F(1)
    I1 = [(2*beta, X[1], H[1]), (beta*beta, w, w)]
    for k in range(2, K+1):
        W = lin((B(k), X[k]), (1, H[k]))
        left = form((1, e, e), (1, d, d), (-1, W, W))
        right = form(*I1, *[(4*B(j), X[j], H[j]) for j in range(2, k)])
        assert left == right, (first, mu, k)
K = 12; cnt = 0
for t in (F(11, 10), F(3, 2), F(2), F(7, 3), F(9)):       # mu=(t-1/t)/2 makes sqrt(1+mu^2)=(t+1/t)/2 rational
    mu, b = (t-1/t)/2, (t+1/t)/2; assert b*b == 1+mu*mu
    run('g', mu, b, K); cnt += 1
for mu in (F(1, 20), F(1, 3), F(1), F(5, 2), F(10)): run('f', mu, F(1), K); cnt += 1
print('identity of Theorem 1 verified exactly for', cnt, 'methods and all 2 <= k <=', K)
