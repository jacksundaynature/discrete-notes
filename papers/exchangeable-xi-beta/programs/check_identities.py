"""Small checks of formulas used in the text (numpy only)."""
import math, numpy as np
rng = np.random.default_rng(1)
# (1) xi(C) + xi(C^T) = 6 int |grad H|^2 for random checkerboard copulas (exact integration of bilinear functions)
worst = 0
for _ in range(50):
    n = int(rng.integers(2, 9)); D = rng.random((n, n))**3+1e-3
    for _ in range(3000): D /= D.sum(1, keepdims=True); D /= D.sum(0, keepdims=True)
    D /= n; C = np.zeros((n+1, n+1)); C[1:, 1:] = D.cumsum(0).cumsum(1)
    def xi(C):
        a = np.diff(C, axis=0)*n                 # dC/du on cell rows, linear in v
        return 6*((a[:, 1:]**2+a[:, 1:]*a[:, :-1]+a[:, :-1]**2)/3).sum()/n**2-2
    t = np.arange(n+1)/n; H = C-np.outer(t, t)
    def e(H):
        a = np.diff(H, axis=0)*n; return ((a[:, 1:]**2+a[:, 1:]*a[:, :-1]+a[:, :-1]**2)/3).sum()/n**2
    worst = max(worst, abs(xi(C)+xi(C.T)-6*(e(H)+e(H.T))))
print('(1) xi(C)+xi(C^T) = 6 int|grad H|^2: ', 'ok' if worst < 1e-9 else worst)
B = np.array([[.5, 0], [0, .5]]); C = np.zeros((3, 3)); C[1:, 1:] = B.cumsum(0).cumsum(1); n = 2
a = np.diff(C, axis=0)*n; x1 = 6*((a[:, 1:]**2+a[:, 1:]*a[:, :-1]+a[:, :-1]**2)/3).sum()/n**2-2
print('(2) block copula, beta = 1: xi =', round(x1, 12))
# (3) W0 = log(1+4r^2)/2: largest density and limit of F_r
x = np.linspace(-3, 3, 1201); X, Y = np.meshgrid(x, x); d = -32*X*Y/(1+4*(X*X+Y*Y))**2
T = 4e12; F = math.pi*(math.log1p(T)-1+1/(1+T))-2*math.pi*math.log1p(T)+math.pi*math.log(T/4)
r = np.linspace(0, 50, 2000001); f = 2*math.pi*r*(4*r/(1+4*r*r))**2; num = ((f[1:]+f[:-1])/2).sum()*(r[1]-r[0]); T2 = 4*50**2
print('(3) W0: max density', round(float(d.max()), 6), ' energy formula', 'ok' if abs(num-math.pi*(math.log1p(T2)-1+1/(1+T2))) < 1e-6 else 'BAD',
      ' limit of F_r + pi(1+2 log 2) =', round(F+math.pi*(1+2*math.log(2)), 6)+0.)
# (4) conformal radius of the unit square at its centre: Green's function by images against 4 sqrt(pi)/Gamma(1/4)^2
# 2 pi G = log(1/r) + log R + O(r^4); odd reflections give charges (-1)^(i+j) at (i,j)
s = 0.
N = 2000; I = np.arange(-N, N+1); w = np.ones(2*N+1); w[0] = w[-1] = .5     # halved ends speed up the convergence
for i in I:
    q = i*i+I*I.astype(float); q[q == 0] = 1; s += w[i+N]*((-1.)**(i+I)*w*(-.5*np.log(q))).sum()
print('(4) log R:', round(s, 6), round(math.log(4*math.sqrt(math.pi)/math.gamma(.25)**2), 6))
