"""The construction in the proof of Theorem 4, in floating point (numpy).
For random real X (d = 2, 4, 5, ..., 14) and for the cyclic permutation matrices it builds d orthogonal
matrices U_i = V^i B^T with (1/d) sum U_i X U_i^T = (tr X / d) I and prints whether the error is < 1e-11.
It also checks the solutions of (3) for 4 <= N <= 30, N != 5."""
import numpy as np
def zero_diag_basis(S):            # columns g_a, orthonormal, g_a^T S g_a = 0 (S symmetric, trace 0)
    d = len(S); B = np.eye(d)
    for _ in range(d - 1):
        q = np.einsum('ia,ij,ja->a', B, S, B); i, j = int(np.argmax(q)), int(np.argmin(q))
        if q[i] <= 1e-15: break
        # unit vector x = cos t b_i + sin t b_j with x^T S x = 0: root of c tan^2 + 2 b tan + a = 0
        a, b, c = q[i], B[:, i] @ S @ B[:, j], q[j]
        t = np.arctan((-b + np.sqrt(b * b - a * c)) / c); x, y = B[:, i].copy(), B[:, j].copy()
        B[:, i], B[:, j] = np.cos(t) * x + np.sin(t) * y, -np.sin(t) * x + np.cos(t) * y
    return B
def split4(S, K, W):               # W: d x 4 orthonormal, trace of W^T S W is 0 -> two isotropic trace-zero planes
    S4, K4 = W.T @ S @ W, W.T @ K @ W
    w, E = np.linalg.eigh(-K4 @ K4); f1 = E[:, -1]; k = np.sqrt(max(w[-1], 0))
    f2 = K4 @ f1 / k if k > 1e-12 else E[:, 0]
    Q = np.linalg.qr(np.column_stack([f1, f2, np.eye(4)]))[0][:, :4]; f = list(Q.T)
    al = f[0] @ S4 @ f[0] + f[2] @ S4 @ f[2]; be = f[1] @ S4 @ f[1] + f[3] @ S4 @ f[3]
    ga = f[0] @ S4 @ f[1] + f[2] @ S4 @ f[3]      # q(t) = al cos^2 + be sin^2 + 2 ga sin cos, al + be = 0
    t = np.arctan2(-al, ga) / 2                   # al cos 2t + ga sin 2t = 0
    c, s = np.cos(t), np.sin(t)
    P1 = np.column_stack([c * f[0] + s * f[1], c * f[2] + s * f[3]]); P2 = np.column_stack([-s * f[0] + c * f[1], -s * f[2] + c * f[3]])
    return W @ P1, W @ P2
def construct(X):
    d = len(X); S = (X + X.T) / 2; S = S - np.trace(S) / d * np.eye(d); K = (X - X.T) / 2
    G = zero_diag_basis(S); g = [G[:, a] for a in range(d)]; cols, blocks = [], []
    if d % 2: cols.append(g.pop()); blocks.append(('line', 0))
    planes = []
    if len(g) == 2: planes = [np.column_stack(g)]
    else:
        W = np.column_stack(g[:4]); g = g[4:]
        while True:
            P1, P2 = split4(S, K, W)
            if not g: planes += [P1, P2]; break
            planes.append(P1); W = np.column_stack([P2, g[0], g[1]]); g = g[2:]
    k = 1
    for m, P in enumerate(planes):
        if d % 2 == 0 and m == len(planes) - 1:    # split one plane into two lines: rotation numbers 0 and d/2
            P = P @ zero_diag_basis(P.T @ S @ P); cols += [P[:, 0], P[:, 1]]; blocks += [('line', 0), ('line', d // 2)]
        else: cols += [P[:, 0], P[:, 1]]; blocks.append(('plane', k)); k += 1
    B = np.column_stack(cols); U = []
    for i in range(d):
        V = np.zeros((d, d)); p = 0
        for typ, r in blocks:
            a = 2 * np.pi * r * i / d
            if typ == 'line': V[p, p] = round(np.cos(a)); p += 1
            else: V[p:p + 2, p:p + 2] = [[np.cos(a), -np.sin(a)], [np.sin(a), np.cos(a)]]; p += 2
        U.append(V @ B.T)
    return U
rng = np.random.default_rng(3)
for d in [2] + list(range(4, 15)):
    w = 0
    for X in [rng.normal(size=(d, d)) for _ in range(30)] + [np.roll(np.eye(d), 1, axis=0), np.ones((d, d)), rng.integers(-3, 4, size=(d, d)).astype(float)]:
        U = construct(X)
        w = max(w, np.linalg.norm(sum(u @ X @ u.T for u in U) / d - np.trace(X) / d * np.eye(d)), max(np.linalg.norm(u @ u.T - np.eye(d)) for u in U))
    print("d=%2d: 33 matrices, d orthogonal conjugates average to (tr X/d) I, error < 1e-11:" % d, bool(w < 1e-11))
    assert w < 1e-11

def tri(z): return [(np.sqrt(1 - z * z) * np.cos(a), np.sqrt(1 - z * z) * np.sin(a), z) for a in (0, 2 * np.pi / 3, 4 * np.pi / 3)]
des = {4: [(0, 0, 1)] + tri(-1 / 3), 6: tri(3 ** -.5) + tri(-3 ** -.5), 7: [(0, 0, 1)] + [p for z in np.roots([1, 1 / 3, -1 / 6]) for p in tri(z)], 9: tri(0) + tri(.5 ** .5) + tri(-.5 ** .5)}
P = np.roll(np.eye(3), 1, axis=0); s = np.ones(3) / 3 ** .5; worst = 0
for N in [4] + list(range(6, 31)):
    if N not in des: des[N] = des[N - 4] + des[4]
    p = np.array(des[N], float); T = 0
    for x in p:                                     # a rotation that maps s to x: product of two reflections
        m = np.cross(s, [0.3, -1.1, 0.7]); m /= np.linalg.norm(m); R = np.eye(3) - 2 * np.outer(m, m)
        y = x - s; R2 = np.eye(3) if np.linalg.norm(y) < 1e-12 else np.eye(3) - 2 * np.outer(y, y) / (y @ y)
        U = R2 @ R; assert np.linalg.norm(U @ s - x) < 1e-12; T = T + U @ P @ U.T
    worst = max(worst, np.linalg.norm(T), abs(len(p) - N))
print("cyclic permutation matrix d=3: N conjugates with sum 0 for N=4 and 6<=N<=30, error < 1e-11:", bool(worst < 1e-11))
assert worst < 1e-11
