"""The same construction with continuous coefficients and delays (Section 5), integrated by Euler's method.
Everything is computed from a_j and h_j alone, including the windows."""
import numpy as np
def build(M, n, N, dt):
    bump = lambda m: (lambda L: np.minimum(1, np.minimum(np.linspace(0, L, L+1)*dt/.1, np.linspace(L, 0, L+1)*dt/.1)))(int(round((m+.1)/dt)))
    R = int(round(.2/dt)); seq = []                       # rest stages of length 0.2
    T = 0; st = []
    for j in range(n):
        b = bump(N if j == 0 else M); T += R; st.append((j, T, b)); T += len(b); T += R
    a = np.zeros((n, T)); h = np.tile(np.arange(T, dtype=float), (n, 1))
    for j, s, b in st:
        e = s+len(b); a[j, s:e] = b
        lo = s if j == 0 else 0
        h[j, s-R:s] = np.linspace(s-R, lo, R)             # move h_j back while a_j=0
        if j == 0:
            m = np.concatenate([[0], np.cumsum(b)*dt])[:-1]
            h[j, s:e] = s+np.interp(np.maximum(m-M, 0), m, np.arange(len(b)))
        else: h[j, s:e] = 0
        h[j, e:e+R] = np.linspace(h[j, e-1], e+R, R)
        h[j] = np.minimum(h[j], np.arange(T))
    return a, h
def run(M, n, N, dt=5e-4, cycles=3):
    a, h = build(M, n, N, dt); T = a.shape[1]
    A = np.concatenate([np.zeros((n, 1)), np.cumsum(a, 1)*dt], 1)
    w = np.array([A[j, :T]-np.interp(h[j], np.arange(T+1), A[j]) for j in range(n)])
    jump = max(np.abs(np.diff(a, axis=1)).max()/dt, np.abs(np.diff(h, axis=1)).max())
    x = np.zeros(T*cycles+1); x[0] = 1
    for i in range(T*cycles):
        c, r = divmod(i, T); s = 0.
        for j in range(n):
            if a[j, r] > 0:
                p = h[j, r]; q = int(p); s += a[j, r]*(x[c*T+q]*(1-(p-q))+(p-q)*x[c*T+min(q+1, r)])
        x[i+1] = x[i]-dt*s
    print("n=%d M=%.4f  max window sum %.4f  Lipschitz const of a,h %.1f  x(kT): %s" %
          (n, M, w.sum(0).max(), jump, " ".join("%.4f" % x[c*T] for c in range(cycles+1))))
if __name__ == "__main__":
    import sys; sys.path.insert(0, __file__.rsplit('/', 1)[0] if '/' in __file__ else '.')
    from constants import first_zero
    for n, M in ((2, .76), (2, .80), (3, .50)): run(M, n, float(first_zero(M))+M)
    run(.35, 4, 7.)
