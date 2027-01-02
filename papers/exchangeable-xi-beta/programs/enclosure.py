"""Two-sided numerical bounds for x(beta), the least xi of an exchangeable copula with Blomqvist beta = beta.

Upper bound: C = uv + H, H bilinear on the cells of a grid, symmetric, 0 on the boundary, H(1/2,1/2) = beta/4,
  increments of H over cells >= -area.  This is a copula and xi = 3*int |grad H|^2 exactly.
Lower bound (weak duality, Section 7 of the report): for lam >= 0, mu and a field s with
  div s = -(lam_xy + mu*delta_centre):   int |grad H|^2 >= 2*mu*h - 2*int lam - int |s|^2   for every admissible H.
  Here lam is bilinear on cells, continuous in each of the four quadrants, 0 in the quadrants xy > 0;
  s is a lowest order Raviart-Thomas field.  After the solver we repair lam >= 0 and the equation for s and
  evaluate the bound again, so that it does not rest on the solver's accuracy (but on double precision arithmetic).
Usage: enclosure.py n beta [beta ...]   (n = cells in half a side)
"""
import sys, math, numpy as np, scipy.sparse as sp, scipy.sparse.linalg as sla, clarabel

def grid(n, r):
    """symmetric graded grid on [-1/2,1/2]; about half of the cells within distance r of 0"""
    a = math.asinh(.5/r); t = r*np.sinh(a*np.arange(n+1)/n); t[-1] = .5
    return np.concatenate([-t[:0:-1], t])

def qp(P, q, A, b, cones):
    s = clarabel.DefaultSettings(); s.verbose = False; s.tol_gap_abs = s.tol_gap_rel = s.tol_feas = 1e-11
    s.max_threads = 1
    S = clarabel.DefaultSolver(sp.triu(P).tocsc(), q, A.tocsc(), b, cones, s).solve()
    return np.array(S.x), str(S.status)

def orbits(labels):
    """labels: integer array (orbit representative); returns matrix full = R*reduced"""
    u, inv = np.unique(labels, return_inverse=True)
    return sp.csr_matrix((np.ones(len(inv)), (np.arange(len(inv)), inv)), (len(inv), len(u))), u

def primal(t, h):
    N = len(t)-1; d = np.diff(t); m = N+1
    K1 = sp.lil_matrix((m, m)); M1 = sp.lil_matrix((m, m))
    for i in range(N):
        for a, b, k, w in ((0,0,1,2),(0,1,-1,1),(1,0,-1,1),(1,1,1,2)):
            K1[i+a, i+b] += k/d[i]; M1[i+a, i+b] += w*d[i]/6
    K = (sp.kron(K1, M1)+sp.kron(M1, K1)).tocsr()
    D = sp.diags([-np.ones(N), np.ones(N)], [0, 1], (N, m)); B = sp.kron(D, D).tocsr()
    I, J = np.divmod(np.arange(m*m), m)
    rep = np.minimum.reduce([I*m+J, J*m+I, (N-J)*m+N-I, (N-I)*m+N-J])
    R, u = orbits(rep); i, j = np.divmod(u, m); free = (i > 0) & (j > 0) & (i < N) & (j < N)
    R = R[:, np.flatnonzero(free)]
    P = (R.T@K@R); G = B@R; area = np.outer(d, d).ravel()
    I, J = np.divmod(np.arange(N*N), N)
    keep = np.flatnonzero((I <= J) & (I+J <= N-1))
    c = R[(N//2)*m+N//2]
    A = sp.vstack([c, -G[keep]]); b = np.concatenate([[h], area[keep]])
    x, st = qp(2*P, np.zeros(P.shape[0]), A, b, [clarabel.ZeroConeT(1), clarabel.NonnegativeConeT(len(keep))])
    H = R@x; H *= h/H[(N//2)*m+N//2]
    viol = max(0, float(np.max(-(B@H)/area))-1)      # relative violation of the density constraint
    H2 = H/(1+viol)                                   # admissible with the value h/(1+viol)
    return float(H2@(K@H2)), viol, H.reshape(m, m), st

def dual(t, h):
    """unknowns: lam at nodes of the quadrant x<=0<=y (symmetric under (x,y)->(-y,-x)), fluxes."""
    N = len(t)-1; n = N//2; d = np.diff(t); m = n+1
    # quadrants: 2 = {x<0<y}, 1 = {x>0, y>0}; 4 and 3 follow by rotation.  Work with Q = quadrants 2 and 1 only.
    # quadrant 1 is symmetric under (x,y)->(y,x), quadrant 2 under (x,y)->(-y,-x).
    e = d[n:]                                         # cell sizes from the centre outwards
    # coordinates a=|x|, b=|y| in each quadrant, both growing from the centre, same grid.
    ar = np.outer(e, e)
    nl = m*m; lid = lambda a, b: np.minimum(a, b)*m+np.maximum(a, b)
    # field in quadrant q: p(a-edge index i, cell j) = component in direction of growing |x|; the component
    # along growing |y| at (cell i, edge j) is p(j,i) by the symmetry of the quadrant.
    nf = m*n; f = lambda q, i, j: nl+q*nf+i*n+j
    rows, cols, vals, rhs = [], [], [], []; r = 0
    def add(c, v):
        cols.append(c); vals.append(v); rows.append(r)
    for q in (0, 1):                                  # q=0: quadrant 2, q=1: quadrant 1
        for i in range(n):
            for j in range(i+1):
                # flux out of cell (i,j) + int lam_xy = 0;  in quadrant 2 lam_xy = -lam_ab
                add(f(q, i+1, j), e[j]); add(f(q, i, j), -e[j]); add(f(q, j+1, i), e[i]); add(f(q, j, i), -e[i])
                if q == 0:
                    for a, b, s in ((1,1,1),(0,0,1),(0,1,-1),(1,0,-1)): add(lid(i+a, j+b), -s)
                r += 1
    for j in range(n):
        # line x=0, y>0: s_x(0+) - s_x(0-) = -(d/dy)(lam(0+)-lam(0-)) = +d/dy lam(0-);  s_x(0-) = -p_2
        add(f(1, 0, j), 1.); add(f(0, 0, j), 1.)
        add(lid(0, j+1), -1/e[j]); add(lid(0, j), 1/e[j]); r += 1
    nv = nl+2*nf
    A = sp.csr_matrix((vals, (rows, cols)), (r, nv))
    # energy: two copies of each quadrant, two equal components -> factor 4 * sum area*(a^2+ab+b^2)/3
    Mx = sp.lil_matrix((m, m))
    for i in range(n):
        for a in (0, 1):
            for b in (0, 1): Mx[i+a, i+b] += e[i]*(1/3 if a == b else 1/6)
    Pf = 4*sp.kron(Mx, sp.diags(e)); P = sp.block_diag([sp.csr_matrix((nl, nl)), Pf, Pf]).tocsr()
    w = np.zeros(m); w[:-1] += e/2; w[1:] += e/2
    q = np.zeros(nv); W = np.outer(w, w)
    for a in range(m):
        for b in range(m): q[lid(a, b)] += 2*2*W[a, b]   # 2*int lam, lam on two quadrants
    q[lid(0, 0)] -= 2*h*2                                # mu = lam_2(0)+lam_4(0) = 2*lam(0,0)
    used = np.zeros(nv, bool); used[nl:] = True
    for a in range(m):
        for b in range(a, m): used[a*m+b] = True
    U = np.flatnonzero(used); k = (m*(m+1))//2
    G = -sp.eye(k, len(U)).tocsr()
    x, st = qp(2*P[U][:, U], q[U], sp.vstack([A[:, U], G]), np.zeros(r+k), [clarabel.ZeroConeT(r), clarabel.NonnegativeConeT(k)])
    z = np.zeros(nv); z[U] = x; z[:nl] = np.maximum(z[:nl], 0)
    res = A@z; AF = A[:, nl:].tocsr(); PF = sp.block_diag([Pf, Pf]).tocsr()   # repair the equation by a field of least norm
    y = sla.lsqr(AF, res, atol=1e-15, btol=1e-15, iter_lim=20000)[0]; z[nl:] -= y
    return float(-(z@(P@z))-q@z), float(np.abs(A@z).max()), z[:nl].reshape(m, m), st

R0 = 4*math.sqrt(math.pi)/math.gamma(.25)**2
def gam(x, h):
    L = 2*math.pi*h*h/(x/3); return L-.5*math.log(L/h)-math.log(R0)

if __name__ == '__main__':
    n = int(sys.argv[1]); print(f'cells per side {2*n}, conformal radius {R0:.6f}')
    print('  beta      lower bound    upper bound   ub/beta^2   G from ub  G from lb   viol   resid')
    for b in map(float, sys.argv[2:]):
        h = b/4; t = grid(n, min(.5, 1.3*math.sqrt(h/3.5)))
        E, v, H, s1 = primal(t, h); h1 = h/(1+v)
        D, res, lam, s2 = dual(t, h)
        print(f'{b:8.5f} {3*D:14.7e} {3*E:14.7e} {3*E/b**2:9.5f} {gam(3*E,h):10.5f} {gam(3*D,h):10.5f}  {v:.0e} {res:.0e} {s1} {s2}', flush=True)
