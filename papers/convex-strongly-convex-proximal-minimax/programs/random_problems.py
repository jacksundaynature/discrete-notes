"""Tests (floating point): the bounds of Theorem 1 and the tightness of FDR's bound.
(A) random monotone inclusions 0 in Ax+Bx with A, B affine or normal cones of subspaces; (B) the example of Proposition 5."""
import numpy as np, math
from check_lower import new_method, fdr, run
rng = np.random.default_rng(11)
def rand_op(d, mu):
    """x -> Mx + N_V(x), M = mu I + P + skew, V a random subspace; returns (M, basis of V)"""
    R = rng.normal(size=(d, d))*10**rng.uniform(-1.5, 1); S = rng.normal(size=(d, d))*10**rng.uniform(-1.5, 1)*rng.integers(0, 2)
    M = mu*np.eye(d)+(R @ R.T)*rng.integers(0, 2)+S-S.T
    V = np.linalg.qr(rng.normal(size=(d, d)))[0][:, :rng.integers(1, d+1)]; return M, V
worst = {'new, g first': 0., 'new, f first': 0., 'FDR': 0.}
for t in range(4000):
    d = int(rng.integers(1, 5)); mu = 10**rng.uniform(-1.5, .7); ops = {'f': rand_op(d, 0.), 'g': rand_op(d, mu)}
    xs = np.zeros(d)                                      # solution x*=0 after a shift; u* = b_g in B(0), -u* in A(0)
    us = rng.normal(size=d)*rng.integers(0, 2)
    shift = {'f': -us, 'g': us}                           # operator: Mx + N_V(x) + shift
    def oracle(z, h, g):
        M, V = ops[h]; w = V.T @ (z-g*shift[h]); return V @ np.linalg.solve(np.eye(V.shape[1])+g*V.T @ M @ V, w)
    x0, u0 = rng.normal(size=(2, d)); D = x0 @ x0+(u0-us) @ (u0-us); K = 2*int(rng.integers(1, 5))
    for name, m, b in (('new, g first', new_method('g'), math.sqrt(1+mu*mu)+(K-1)*mu), ('new, f first', new_method('f'), 1+(K-1)*mu), ('FDR', fdr, math.sqrt(1+K*K*mu*mu))):
        x, _ = run(m, oracle, x0, u0, mu, K); worst[name] = max(worst[name], float(x @ x)*b*b/D)
assert max(worst.values()) <= 1+1e-9
print('(A) 4000 random inclusions: |x_K-x*|^2 <= bound for all three methods')
m = 0
for mu in (.05, .7, 2.):
    for N in (1, 2, 5, 20):
        eta = 2*N*mu; x0 = np.array([1/eta]); u0 = np.array([1.])
        x, _ = run(fdr, lambda z, h, g: z if h == 'f' else 0*z, x0, u0, mu, 2*N)
        m = max(m, abs(float(x @ x)*(1+4*N*N*mu*mu)/float(x0 @ x0+u0 @ u0)-1))
assert m < 1e-9; print('(B) f=0, g=indicator of {0}: FDR attains 1/(1+4N^2mu^2) for N=1,2,5,20')
