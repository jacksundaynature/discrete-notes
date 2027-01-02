"""Theorem 2: (A) exact check of the numbers y_i, q_i; (B) the resisting oracle, run against several methods in floating point.
In (B) the vectors a_i are chosen during the run.  Afterwards the finished pair (f,g) is fixed, optimality of (x*,u*) is checked,
and every answer given during the run is compared with the proximal map of the finished function, computed in another way."""
import sys, math, numpy as np
from fractions import Fraction as F
def owner(first, i): return first if i % 2 else ('f' if first == 'g' else 'g')
def numbers(first, mu, b, K):
    B = [None]+[b+(i-1)*mu for i in range(1, K+1)]
    y = [None]+[mu*B[K]/(B[i]*B[i+1]) for i in range(1, K)]+[b/b]
    Y = [None]+[sum(y[i:]) for i in range(1, K+1)]+[0*b]
    q = [None]+[mu*Y[i] if owner(first, i) == 'g' else -mu*Y[i+1] for i in range(1, K+1)]
    return B, y, Y, q
def exact():
    c = 0
    for first in 'gf':
        for t in (F(21, 20), F(3, 2), F(5), F(40)):
            mu, b = (t-1/t)/2, ((t+1/t)/2 if first == 'g' else F(1))
            for K in range(1, 31):
                B, y, Y, q = numbers(first, mu, b, K); y_ = y+[F(0)]; q_ = q+[F(0)]
                assert all(Y[i] == B[K]/B[i] for i in range(1, K+1)) and all(v > 0 for v in y[1:])
                for i in range(1, K+1): assert q_[i]+q_[i+1] == (mu*(y_[i]+y_[i+1]) if owner(first, i) == 'g' else 0)
                assert sum(y[i]+q[i]**2/y[i] for i in range(1, K+1)) == B[K]**2; c += 1
    print('(A) relations and |x*|^2+|u*|^2 = B_K^2 verified exactly in', c, 'cases (K <= 30)')
# ---------------------------------------------------------------- methods: generators yielding (z, 'f' or 'g', gamma)
def new_method(first):
    def m(x0, u0, mu, K):
        b = math.sqrt(1+mu*mu) if first == 'g' else 1.; B = lambda k: b+(k-1)*mu
        sg = 1 if first == 'g' else -1; tau = B(2) if first == 'g' else 1.
        z = x0+sg*tau*u0; x = yield z, first, tau; s = (z-x)/tau
        if K == 1: return x
        for k in range(2, K+1):
            h = owner(first, k); tau = 1/B(k) if h == 'f' else 1/(B(k)-mu)
            z = x-sg*tau*u0 if k == 2 else x-tau*s
            x = yield z, h, tau; s = (z-x)/tau
        return x
    return m
def fdr(x0, u0, mu, K):
    N = K//2; eta = [2*N*mu/(1+4*k*N*mu*mu) for k in range(N+1)]; w = x0-eta[0]*u0; x = x0
    for k in range(N):
        v = 2*x-w; yy = yield v, 'g', eta[k]; r = eta[k+1]/eta[k]; w = (1+r)*yy-r*v
        x = yield w, 'f', eta[k+1]
    return x
def random_method(seed):
    def m(x0, u0, mu, K):
        rng = np.random.default_rng(seed); known = [x0, u0]; off = rng.normal(size=len(x0))*rng.integers(0, 2)
        for k in range(K):
            g = 10**rng.uniform(-1, 1); z = sum(rng.normal()*v for v in known)+off
            if rng.random() < .3: z = z+math.sin(float(known[-1] @ known[-1]))*rng.normal(size=len(x0))   # adaptive, not in the span
            c = math.sin(37*float(known[-1] @ known[-1]+known[-2] @ known[1]))           # depends on the answers
            p = yield z, 'fg'[int(c+rng.normal()*.5 > 0)], g*math.exp(c); known += [p, z]
        return sum(rng.normal()*v for v in known)
    return m
def run(method, oracle, x0, u0, mu, K):
    it = method(x0, u0, mu, K); calls = []
    try:
        z, h, g = next(it)
        while True: p = oracle(z, h, g); calls.append((z, h, g, p)); z, h, g = it.send(p)
    except StopIteration as st: return st.value, calls
def resist(method, x0, u0, mu, K, rng):
    d = len(x0); first = next(method(x0, u0, mu, K))[1]
    b = math.sqrt(1+mu*mu) if first == 'g' else 1.
    B, y, Y, q = numbers(first, mu, b, K); xi = np.array([0]+[math.sqrt(v) for v in y[1:]]); up = np.array([0]+[q[i]/xi[i] for i in range(1, K+1)])
    a = [None]; seen = []
    def fresh():
        M = np.array(seen+a[1:]).reshape(-1, d); v = rng.normal(size=d)
        if len(M):
            _, sv, V = np.linalg.svd(M, full_matrices=True); r = int((sv > 1e-10*max(1, sv[0])).sum()); assert r < d
            v = V[r:].T @ (V[r:] @ v)
        return v/np.linalg.norm(v)
    def oracle(z, h, g):                                  # answers with the revealed a_i only
        z = z-x0+(g*u0 if h == 'f' else -g*u0); seen.append(z.copy()); r = len(a)-1
        if (r == 0 and h != first) or (1 <= r <= K-1 and owner(first, r) == h): a.append(fresh())
        return x0+proj(z/(1+g*mu) if h == 'g' else z, h, a)
    def proj(z, h, a):
        z = z.copy(); m = len(a)-1; t = [0]+[float(a[i] @ z) for i in range(1, m+1)]
        if h != first and m >= 1: z = z+(xi[1]-t[1])*a[1]
        for i in range(1, K):
            if owner(first, i) != h or i > m: continue
            if i+1 > m: assert abs(t[i]) < 1e-9; continue
            c = (t[i]*xi[i]+t[i+1]*xi[i+1])/(xi[i]**2+xi[i+1]**2); z = z+(c*xi[i]-t[i])*a[i]+(c*xi[i+1]-t[i+1])*a[i+1]
        return z
    out, calls = run(method, oracle, x0, u0, mu, K); rev = len(a)-1; assert rev <= K-1
    seen.append(out-x0)
    while len(a)-1 < K: a.append(fresh())
    xs = sum(xi[i]*a[i] for i in range(1, K+1)); us = sum(up[i]*a[i] for i in range(1, K+1))
    def full(z, h, g):                                    # prox of the finished function, by constraints: independent of the run above
        z = z-x0+(g*u0 if h == 'f' else -g*u0); z = z/(1+g*mu) if h == 'g' else z
        C = []; c0 = []
        if h != first: C.append(a[1]); c0.append(xi[1])
        for i in range(1, K):
            if owner(first, i) == h: C.append(xi[i+1]*a[i]-xi[i]*a[i+1]); c0.append(0.)
        if C: C = np.array(C); z = z-np.linalg.pinv(C) @ (C @ z-np.array(c0))
        return x0+z
    for h, v in (('f', -us), ('g', us-mu*xs)):            # v must be normal to the domain of h at x*, and x* in the domain
        for g in (.3, 1, 7):
            zz = xs+x0+(g*(v+mu*xs)+g*u0 if h == 'g' else g*v-g*u0)
            assert np.linalg.norm(full(zz, h, g)-(x0+xs)) < 1e-7
    # every answer given during the run must be the answer of the finished function at the same point (error relative to the point)
    dev = max(np.linalg.norm(full(z, h, g)-p)/(1+np.linalg.norm(z)) for z, h, g, p in calls)
    D = xs @ xs+us @ us; return float((out-x0-xs) @ (out-x0-xs)/D*B[K]**2), dev, first
if __name__ == '__main__':
    exact(); rng = np.random.default_rng(5); worst = 0
    for mu in (.1, 1., 3.):
        for K in (2, 3, 4, 6, 8):
            x0, u0 = rng.normal(size=(2, 2*K+1)); line = []
            for name, m in (('new, g first', new_method('g')), ('new, f first', new_method('f')), ('FDR', fdr)):
                if name == 'FDR' and K % 2: continue
                r, dev, _ = resist(m, x0, u0, mu, K, rng); worst = max(worst, dev); assert r > 1-1e-7
                if name != 'FDR': assert abs(r-1) < 1e-6
                line.append('%s %.6f' % (name, r))
            print('(B) mu=%g K=%d  |x-x*|^2 B_K^2/D: ' % (mu, K), '; '.join(line))
    lo = 9; cnt = 0
    for seed in range(600):
        K = 1+seed % 7; mu = 10**rng.uniform(-1, .5); x0, u0 = rng.normal(size=(2, 2*K+1))
        r, dev, _ = resist(random_method(seed), x0, u0, mu, K, rng); lo = min(lo, r); cnt += 1; worst = max(worst, dev)
    assert lo > 1-1e-7
    print('(B)', cnt, 'random methods (also outside the span, adaptive, any order): smallest |x-x*|^2 B_K^2/D >= 1:', lo > 1-1e-7)
    assert worst < 1e-9, worst; print('(B) answers of the finished functions agree with those given during the runs (relative error below 1e-9)')
