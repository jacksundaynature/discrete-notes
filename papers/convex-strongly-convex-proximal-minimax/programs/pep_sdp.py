"""Optional (needs cvxpy): worst case of fixed methods over all (f,g), computed as a semidefinite program with the full
interpolation conditions for convex functions.  Independent of the proofs; numerical."""
import numpy as np, cvxpy as cp, math
def owner(first, i): return first if i % 2 else ('f' if first == 'g' else 'g')
def value(seq, mu):
    """seq(unit vectors x0,u0,s) -> list of (z, h, gamma), built with coefficient vectors; x*=u*=0 as origin (e=x0-x*, d=u0-u*)"""
    K, pts, kinds = seq; n = 2+K; G = cp.Variable((n, n), PSD=True); h = cp.Variable(K); cons = [G[0, 0]+G[1, 1] == 1]
    Z = np.zeros(n); I = np.eye(n)
    for c, m in (('f', 0.), ('g', mu)):
        P = [(pts[i], I[2+i], h[i]) for i in range(K) if kinds[i] == c]+[(Z, Z, 0)]
        for a in range(len(P)):
            for b in range(len(P)):
                if a != b:
                    xi, si, hi = P[a]; xj, sj, hj = P[b]; v = xj-xi
                    cons.append(hj-hi >= si @ G @ v+m/2*(v @ G @ v))
    p = cp.Problem(cp.Maximize(pts[-1] @ G @ pts[-1]), cons); p.solve(solver='CLARABEL', tol_gap_abs=1e-10, tol_gap_rel=1e-10, tol_feas=1e-10); return p.value
# in shifted variables G_k (= r+u* or s-u*), the relations of the methods keep their form
def new(first, mu, K):
    n = 2+K; I = np.eye(n); b = math.sqrt(1+mu*mu) if first == 'g' else 1.; B = lambda k: b+(k-1)*mu; sg = 1 if first == 'g' else -1
    tau = B(2) if first == 'g' else 1.; x = [I[0]+sg*tau*I[1]-tau*I[2]]; kinds = [first]
    for k in range(2, K+1):
        h = owner(first, k); tau = 1/B(k) if h == 'f' else 1/(B(k)-mu)
        x.append((x[0]-sg*tau*I[1] if k == 2 else x[-1]-tau*I[k])-tau*I[1+k]); kinds.append(h)
    return K, x, kinds
def fdr(mu, N):
    K = 2*N; I = np.eye(2+K); eta = [2*N*mu/(1+4*k*N*mu*mu) for k in range(N+1)]; x = [I[0]+eta[0]*I[1]-eta[0]*I[2]]
    for k in range(2, K+1): x.append(x[-1]-eta[k//2]*(I[k]+I[1+k]))
    return K, x, ['g', 'f']*N
mx = 0
for mu in (.1, .5, 2.):
    for K in (2, 3, 4, 6, 8):
        r = [value(new(c, mu, K), mu)*((math.sqrt(1+mu*mu) if c == 'g' else 1)+(K-1)*mu)**2 for c in 'gf']
        if K % 2 == 0: r.append(value(fdr(mu, K//2), mu)*(1+K*K*mu*mu))
        mx = max(mx, max(abs(v-1) for v in r)); print('mu=%g K=%d value/bound:' % (mu, K), ' '.join('%.5f' % v for v in r))
assert mx < 1e-4; print('SDP values equal the proved worst cases (new g first, new f first, FDR)')
