"""Checks for paper.md. Letters: sign + with probability a, - with b=1-a; excess geometric, ratio P (sign +), Q (sign -).
eta=a/b, Y=a(1-P)/(b(1-Q)), y=sqrt(Y), p=P/Y, q=Q*Y, t=PQ, g=y/(1-P)+1/(y(1-Q))."""
import itertools, math
from fractions import Fraction as F
import numpy as np
import sympy as sp


def eigenvector(P, Q, Y, shift=0, N=16):
    """Exact test of both components of H psi = g psi, n < N, without square roots: f = phi_+, k = y phi_-,
    phi_+ = h_n(p eta, t/eta), phi_- = (y/eta) h_n(q/eta, t eta). shift = 1: control with t^2/eta."""
    p, q, t = P / Y, Q * Y, P * Q
    eta = Y * (1 - Q) / (1 - P)

    def h(a, b):
        r = [F(1), a + b]
        for n in range(1, N + 1):
            r.append((a + b) * r[n] - a * b * (1 - t**n) * r[n - 1])
        return r
    f = h(p * eta, t**(1 + shift) / eta)
    k = [Y / eta * x for x in h(q / eta, t * eta)]
    G1 = (1 - t) * (1 / (1 - P) + 1 / (Y - q))
    G2 = (1 - t) * (Y / (1 - P) + 1 / (1 - Q))
    ok = True
    for n in range(N):
        x = (1 + p) * f[n] + f[n + 1] + (p * (1 - t**n) * f[n - 1] if n else 0) + (1 - t) * p**n * k[n] / Y
        z = (1 + q) * k[n] + k[n + 1] + (q * (1 - t**n) * k[n - 1] if n else 0) + (1 - t) * q**n * f[n] * Y
        ok &= x == G1 * f[n] and z == G2 * k[n]
    return ok


def parameters(a, P, Q):
    b = 1 - a
    Y = a * (1 - P) / (b * (1 - Q))
    y = math.sqrt(Y)
    return y, P / Y, Q * Y, P * Q, y / (1 - P) + 1 / (y * (1 - Q))


def matrices(a, P, Q, N):
    "H_0 and R, N basis vectors for each sign, and g"
    y, p, q, t, g = parameters(a, P, Q)
    n = np.arange(N)
    o = np.sqrt(1 - t**n[1:].astype(float))
    J = np.diag(o, 1) + np.diag(o, -1)
    I, Z, T = np.eye(N), np.zeros((N, N)), np.diag(t**(n / 2))
    X = lambda th: ((1 + th) * I + math.sqrt(th) * J) / (1 - t)
    return np.block([[y * X(p), Z], [Z, X(q) / y]]), np.block([[Z, T], [T, Z]]), g


def formula(a, P, Q):
    mu = a * (1 + P) / (1 - P) - (1 - a) * (1 + Q) / (1 - Q)
    rho = (1 + mu) / 2
    return mu, rho, 2 * rho * (1 - rho) * (1 - P) * (1 - Q) / (1 + P * Q)


def top(a, P, Q, N):
    "largest and second eigenvalue, density and share of + from the eigenvector"
    A, R, g = matrices(a, P, Q, N)
    w, V = np.linalg.eigh(A + R)
    z = V[:, -1]
    d = np.diag(R[:N, N:])
    return w[-1], w[-2], 2 * float(np.sum(z[:N] * d * z[N:])) / w[-1], float(np.sum(z[:N]**2)), g


def final(u):
    "final word by the rule (1.1) itself"
    u = np.array(u)
    while np.abs(u).max() > 1:
        s = np.sign(u)
        u = u + np.roll(s, -1) - s
    return u


def direct(l, a, P, Q, K):
    "E[ch; |sigma|<l]/l over all start words with excess sum <= K, and the probability of the others"
    b, tot, seen = 1 - a, 0., 0.
    for s in itertools.product((1, -1), repeat=l):
        for k in range(K + 1):
            for c in itertools.combinations(range(k + l - 1), l - 1):
                c = (-1,) + c + (k + l - 1,)
                e = [c[i + 1] - c[i] - 1 for i in range(l)]
                pr = 1.
                for x, m in zip(s, e):
                    pr *= a * (1 - P) * P**m if x > 0 else b * (1 - Q) * Q**m
                seen += pr
                u = [x * (1 + 2 * m) for x, m in zip(s, e)]
                if abs(sum(u)) < l:
                    f = final(u)
                    tot += pr * float(np.sum(f != np.roll(f, 1)))
    return tot / l, 1 - seen


def trace(l, a, P, Q, N=60):
    "g^(-l) tr(R H^(l-1))"
    A, R, g = matrices(a, P, Q, N)
    H, M = A + R, R
    for _ in range(l - 1):
        M = np.einsum('ij,jk->ik', M, H)
    return float(np.trace(M)) / g**l


if __name__ == '__main__':
    trip = [((1, 5), (2, 5), (4, 3)), ((1, 5), (2, 5), (1, 1)), ((3, 10), (3, 10), (1, 1)), ((1, 7), (3, 5), (5, 2)), ((2, 3), (1, 4), (1, 2))]
    print('1 eigenvector, exact, n<16, five triples (P,Q,Y):', [eigenvector(F(*x), F(*y), F(*z)) for x, y, z in trip],
          ' control:', eigenvector(F(1, 5), F(2, 5), F(4, 3), 1))
    P, Q, e = sp.symbols('P Q eta', positive=True)
    Y, t = e * (1 - P) / (1 - Q), P * Q
    kp, km = P * e**2 / Y, Q * Y / e**2
    a = e / (1 + e)
    b = 1 - a
    mu = a * (1 + P) / (1 - P) - b * (1 + Q) / (1 - Q)
    Np, Nm, S = 1 / (1 - kp), Y / e**2 / (1 - km), sp.sqrt(Y) / e / (1 + t)
    g = sp.sqrt(Y) / (1 - P) + 1 / (sp.sqrt(Y) * (1 - Q))
    D = (1 - mu**2) * (1 - P) * (1 - Q) / 2
    zero = lambda x: sp.simplify(x) == 0
    print('2 symbolic: Lemma 2(i)', zero(1 - kp - (1 - mu) * (1 - Q) / (2 * b)), zero(1 - km - (1 + mu) * (1 - P) / (2 * a)),
          ' share', zero(Np / (Np + Nm) - (1 + mu) / 2), ' (4.2)', zero(2 * S / (g * (Np + Nm)) - D / (1 + t)),
          ' control with 1-PQ', zero(2 * S / (g * (Np + Nm)) - D / (1 - t)))

    def mehler(a, b, c, d, s, t, N=400):
        f, k = [1., a + b], [1., c + d]
        for n in range(1, N):
            f.append((a + b) * f[n] - a * b * (1 - t**n) * f[n - 1])
            k.append((c + d) * k[n] - c * d * (1 - t**n) * k[n - 1])
        q, tot = 1., 0.
        for n in range(N):
            tot += f[n] * k[n] * s**n / q
            q *= 1 - t**(n + 1)
        inf = lambda x: math.prod(1 - x * t**i for i in range(300))
        return tot, inf(a * b * c * d * s * s) / (inf(a * c * s) * inf(a * d * s) * inf(b * c * s) * inf(b * d * s))
    print('3 Lemma 3, both sides:', ['%.10f %.10f' % mehler(*x) for x in ((.3, .2, .5, .1, 1.1, .3), (.5, .4, .3, .6, 1., .1))])
    print('4 largest eigenvalue, 400 basis vectors for each sign:')
    for x in ((.5, .3, .3), (4 / 7, .2, .4), (3 / 7, .2, .4), (.6, .1, .2), (.3, .5, .3), (.7, .05, .6), (.35, .6, .2)):
        mu, rho, D = formula(*x)
        l1, l2, d, s, g = top(*x, 400)
        print('  a %.4f P %.2f Q %.2f mu %+.4f |g-top|<1e-12 %s second/g %.4f D %.9f formula %.9f share %.9f rho %.9f'
              % (*x, mu, abs(g - l1) < 1e-12, l2 / g, d, D, s, rho))
    print('  a=3/7, P=1/5, Q=2/5: D = 923/7938 = %.12f' % (923 / 7938))
    for N in (40, 80, 160, 320):
        l1, _, d, _, g = top(3 / 7, .2, .4, N)
        print('  N %3d top %.10f (g %.10f) D %.10f' % (N, l1, g, d))
    print('5 finite length: rule (all start words with excess sum <= K) [probability left out], trace, D')
    for l, x, K in ((3, (.6, .1, .2), 9), (4, (.4, .15, .1), 7), (5, (.55, .1, .1), 6)):
        d, r = direct(l, *x, K)
        c = trace(l, *x)
        print('  l=%d %s rule %.8f [%.1e] trace %.8f D %.8f  0<=trace-rule<=left out: %s' % (l, x, d, r, c, formula(*x)[2], -1e-12 <= c - d <= r))
    print('6 random cyclic words by the rule, l=3000, 40 words each: mean of ch/l, standard error, D, z; control 1-PQ')
    rg = np.random.default_rng(7)
    for x in ((.5, .3, .3), (4 / 7, .2, .4), (.6, .1, .2), (.45, .4, .2), (.3, .5, .3)):
        a, P, Q = x
        o = []
        for _ in range(40):
            s = np.where(rg.random(3000) < a, 1, -1)
            u = s * (2 * np.where(s > 0, rg.geometric(1 - P, 3000), rg.geometric(1 - Q, 3000)) - 1)
            if abs(u.sum()) < 3000:
                f = final(u)
                o.append(np.mean(f != np.roll(f, 1)))
        D, m, se = formula(*x)[2], np.mean(o), np.std(o, ddof=1) / len(o)**.5
        print('  a %.3f P %.2f Q %.2f words %d mean %.5f se %.5f D %.5f z %+.1f control z %+.1f'
              % (a, P, Q, len(o), m, se, D, (m - D) / se, (m - D * (1 + P * Q) / (1 - P * Q)) / se))
