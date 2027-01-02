"""The planar problem of Section 3: J = min lim_r int_{B_r}|grad W|^2 - 4 pi mean_{dB_r} W + 2 pi log r,
W(0)=0, W_xy <= 1.  W bilinear on a grid of the square [-M,M]^2, W = log|X| + c at the boundary nodes (c free), log|X|+c outside.
For W equal to log|X|+c on the whole boundary the limit is int_{square}|grad W|^2 - 2 pi log(2M) + 4 G - 4 pi c, G = Catalan's constant.  gamma = -J/(2 pi).
Between the boundary nodes W is linear, so the result is an approximation with an error O(1/n^2), not a bound.
Usage: planar.py M n [n ...]"""
import sys, math, numpy as np, scipy.sparse as sp, clarabel
from enclosure import grid, orbits, qp
CAT = 0.915965594177219015
def solve(M, n):
    t = 2*M*grid(n, .5*min(1, 1.3/M)); N = 2*n; d = np.diff(t); m = N+1
    K1 = sp.lil_matrix((m, m)); M1 = sp.lil_matrix((m, m))
    for i in range(N):
        for a, b, k, w in ((0,0,1,2),(0,1,-1,1),(1,0,-1,1),(1,1,1,2)):
            K1[i+a, i+b] += k/d[i]; M1[i+a, i+b] += w*d[i]/6
    K = (sp.kron(K1, M1)+sp.kron(M1, K1)).tocsr()
    D = sp.diags([-np.ones(N), np.ones(N)], [0, 1], (N, m)); B = sp.kron(D, D).tocsr()
    I, J = np.divmod(np.arange(m*m), m)
    R, u = orbits(np.minimum.reduce([I*m+J, J*m+I, (N-J)*m+N-I, (N-I)*m+N-J]))
    i, j = np.divmod(u, m); inner = (i > 0) & (j > 0) & (i < N) & (j < N)
    X, Y = np.meshgrid(t, t, indexing='ij'); bd = (np.abs(X) == M) | (np.abs(Y) == M)
    g = np.zeros((m, m)); g[bd] = .5*np.log(X[bd]**2+Y[bd]**2); g = g.ravel(); one = bd.ravel().astype(float)
    Z = sp.hstack([R[:, np.flatnonzero(inner)], sp.csr_matrix(one).T]).tocsr()      # W = Z x + g
    P = Z.T@K@Z; q = 2*(Z.T@(K@g)); q[-1] -= 4*math.pi; G = B@Z; area = np.outer(d, d).ravel()
    I, J = np.divmod(np.arange(N*N), N); keep = np.flatnonzero((I <= J) & (I+J <= N-1)); c0 = Z[(N//2)*m+N//2]
    x, st = qp(2*P, q, sp.vstack([c0, G[keep]]), np.concatenate([[0.], (area-B@g)[keep]]),
               [clarabel.ZeroConeT(1), clarabel.NonnegativeConeT(len(keep))])
    W = Z@x+g; val = W@(K@W)-2*math.pi*math.log(2*M)+4*CAT-4*math.pi*x[-1]
    dens = ((B@W)/area).reshape(N, N)
    a = (t[1:]+t[:-1])/2; act = np.argwhere(dens > 1-1e-6); ext = max(max(abs(a[i]), abs(a[j])) for i, j in act)
    return -val/(2*math.pi), x[-1], ext, st, t, W.reshape(m, m), dens
if __name__ == '__main__':
    M = float(sys.argv[1])
    ns = list(map(int, sys.argv[2:])); g = []
    for n in ns:
        ga, c, ext, st, *_ = solve(M, n)
        print(f'M {M:g}  cells per side {2*n:4d}  gamma {ga:.5f}  c {c:.5f}  contact set within max-norm {ext:.3f}  {st}', flush=True)
        g.append(ga)
    if len(ns) > 1:
        a, b = ns[-2:]; print(f'M {M:g}  extrapolated with an error term const/n^2: gamma {(b*b*g[-1]-a*a*g[-2])/(b*b-a*a):.4f}')
