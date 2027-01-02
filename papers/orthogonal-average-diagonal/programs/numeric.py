"""Floating-point experiments (numpy). Evidence only, no proof depends on them.
Least squares for sum_i U_i X U_i^T = N D, U_i orthogonal, by Levenberg-Marquardt from random starts."""
import sys, numpy as np
def best(X, D, N, starts, rng, its=300, tol=1e-11):
    d = len(X); I = np.eye(d); pr = [(a, b) for a in range(d) for b in range(a)]; out = np.inf
    G = np.zeros((len(pr), d, d))
    for k, (a, b) in enumerate(pr): G[k, a, b] = 1; G[k, b, a] = -1
    for _ in range(starts):
        U = np.array([np.linalg.qr(rng.normal(size=(d, d)))[0] for _ in range(N)]); mu = 1.0
        f = lambda U: (U @ X @ U.transpose(0, 2, 1)).mean(0) - D
        R = f(U); r = np.linalg.norm(R)
        for _ in range(its):
            Y = U @ X @ U.transpose(0, 2, 1)
            J = np.concatenate([(np.einsum('kab,bc->kac', G, y) - np.einsum('ab,kbc->kac', y, G)).reshape(len(pr), -1) for y in Y]).T / N
            ok = False
            A = J @ J.T
            for _ in range(12):
                s = -J.T @ np.linalg.solve(A + max(mu, 1e-13) * np.eye(d * d), R.ravel())
                s = s.reshape(N, -1); K = np.einsum('nk,kab->nab', s, G) / 2
                V = np.linalg.solve(I - K, I + K) @ U; R2 = f(V); r2 = np.linalg.norm(R2)
                if r2 < r: ok = True; break
                mu = max(mu, 1e-14) * 4
            if not ok: break
            gain = r - r2; U, R, r = V, R2, r2; mu *= .2
            if r < tol or gain < 1e-10 * r: break
        out = min(out, r)
        if out < tol: break
    return out
def main(part):
    rng = np.random.default_rng(5)
    if part == "star":   # matrix of Theorem 1
        for d, Ns in ((3, (3, 4)), (4, (4,)), (5, (5, 8))):
            X = np.diag(np.arange(1., d + 1)) + np.triu(np.ones((d, d)), 1) - np.tril(np.ones((d, d)), -1)
            for N in Ns: print("X* d=%d N=%d best residual %.1e" % (d, N, best(X, np.diag(np.diag(X)), N, 20, rng)), flush=True)
    if part == "cyclic":
        for d in (3, 4, 5, 6, 7):
            X = np.roll(np.eye(d), 1, axis=0)
            for N in ((3, 4, 5, 6, 7) if d == 3 else (d,)): print("cyclic d=%d N=%d best residual %.1e" % (d, N, best(X, 0 * X, N, 20, rng)), flush=True)
    if part == "sym":
        for d in (3, 5, 6, 7):
            o = []
            for _ in range(6): X = rng.normal(size=(d, d)); X = X + X.T; o.append(best(X, np.diag(np.diag(X)), d, 20, rng))
            print("random symmetric d=N=%d worst of 6: %.1e" % (d, max(o)), flush=True)
    if part == "random":
        for d in (3, 5, 6):
            o = []
            for _ in range(20): X = rng.normal(size=(d, d)); o.append(best(X, np.diag(np.diag(X)), d, 12, rng))
            print("random Gaussian X, d=N=%d: solved %d of 20; other residuals" % (d, sum(x < 1e-9 for x in o)), " ".join("%.1e" % x for x in sorted(o) if x >= 1e-9), flush=True)
main(sys.argv[1])
