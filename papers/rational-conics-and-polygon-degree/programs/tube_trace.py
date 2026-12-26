"""Claim 2, numerical sanity check of the construction (floating point; not a proof).

For the L-shaped polygon, guard g, target t: build F_eps = E1*E2*C - eps*H of degree 6
(two thin ellipses, one circle) and follow the real zero set from g.  We report whether one of the two
directions reaches t while staying in the polygon with the gradient bounded away from 0.
usage: python3 tube_trace.py
"""
import math

POLY = [(0, 0), (2, 0), (2, 1), (1, 1), (1, 2), (0, 2)]


def inside(p, tol=1e-9):
    x, y = p
    # L = [0,2]x[0,1] U [0,1]x[0,2]
    return (-tol <= x <= 2 + tol and -tol <= y <= 1 + tol) or (-tol <= x <= 1 + tol and -tol <= y <= 2 + tol)


def dist_outside(p):
    x, y = p
    d1 = math.hypot(max(0, -x, x - 2), max(0, -y, y - 1))
    d2 = math.hypot(max(0, -x, x - 1), max(0, -y, y - 2))
    return min(d1, d2)


class Ellipse:
    def __init__(s, A, B, v, eta):
        s.A, s.w, s.v, s.eta = A, (B[0] - A[0], B[1] - A[1]), v, eta
        s.det = s.w[0] * v[1] - s.w[1] * v[0]
    def coords(s, z):
        dx, dy = z[0] - s.A[0], z[1] - s.A[1]
        return ((dx * s.v[1] - dy * s.v[0]) / s.det, (s.w[0] * dy - s.w[1] * dx) / s.det)   # (s,u)
    def val(s, z):
        a, u = s.coords(z); return u * u - s.eta ** 2 * a * (1 - a)
    def grad(s, z):
        a, u = s.coords(z)
        da = (s.v[1] / s.det, -s.v[0] / s.det); du = (-s.w[1] / s.det, s.w[0] / s.det)
        f1 = -s.eta ** 2 * (1 - 2 * a); f2 = 2 * u
        return (f1 * da[0] + f2 * du[0], f1 * da[1] + f2 * du[1])


class Circle:
    def __init__(s, c, rho): s.c, s.rho = c, rho
    def val(s, z): return (z[0] - s.c[0]) ** 2 + (z[1] - s.c[1]) ** 2 - s.rho ** 2
    def grad(s, z): return (2 * (z[0] - s.c[0]), 2 * (z[1] - s.c[1]))


def make_F(g, t, factors, eps):
    def F(z):
        vals = [f.val(z) for f in factors]
        prod = 1.0
        for v in vals: prod *= v
        H = ((z[0] - g[0]) ** 2 + (z[1] - g[1]) ** 2) * ((z[0] - t[0]) ** 2 + (z[1] - t[1]) ** 2)
        gx = gy = 0.0
        for i, f in enumerate(factors):
            other = 1.0
            for j, v in enumerate(vals):
                if j != i: other *= v
            gr = f.grad(z); gx += other * gr[0]; gy += other * gr[1]
        d1 = 2 * (z[0] - g[0]) * ((z[0] - t[0]) ** 2 + (z[1] - t[1]) ** 2) + ((z[0] - g[0]) ** 2 + (z[1] - g[1]) ** 2) * 2 * (z[0] - t[0])
        d2 = 2 * (z[1] - g[1]) * ((z[0] - t[0]) ** 2 + (z[1] - t[1]) ** 2) + ((z[0] - g[0]) ** 2 + (z[1] - g[1]) ** 2) * 2 * (z[1] - t[1])
        return prod - eps * H, (gx - eps * d1, gy - eps * d2)
    return F


def trace(F, g, t, sign, h=2e-4, maxsteps=400000):
    z = g; f, gr = F(z); n = math.hypot(*gr)
    T = (-gr[1] / n * sign, gr[0] / n * sign)
    mingrad = n; maxout = 0.0; ang_max = 0.0
    for k in range(maxsteps):
        z1 = (z[0] + h * T[0], z[1] + h * T[1])
        for _ in range(6):
            f, gr = F(z1); n2 = gr[0] ** 2 + gr[1] ** 2
            if n2 == 0: return dict(reached=False, why="zero gradient", steps=k)
            z1 = (z1[0] - f * gr[0] / n2, z1[1] - f * gr[1] / n2)
        f, gr = F(z1); n = math.hypot(*gr)
        Tn = (-gr[1] / n * sign, gr[0] / n * sign)
        if Tn[0] * T[0] + Tn[1] * T[1] < 0: Tn = (-Tn[0], -Tn[1]); sign = -sign
        ang_max = max(ang_max, math.acos(max(-1, min(1, Tn[0] * T[0] + Tn[1] * T[1]))))
        T = Tn; z = z1
        mingrad = min(mingrad, n)
        if math.hypot(z[0] - t[0], z[1] - t[1]) > 4 * h: maxout = max(maxout, dist_outside(z))
        if math.hypot(z[0] - t[0], z[1] - t[1]) < 1.5 * h:
            return dict(reached=True, steps=k, maxout=maxout, mingrad=mingrad, maxturn=ang_max)
        if math.hypot(z[0] - g[0], z[1] - g[1]) < 0.5 * h and k > 100:
            return dict(reached=False, why="closed loop without t", steps=k, maxout=maxout)
    return dict(reached=False, why="too long", steps=maxsteps, maxout=maxout)


def build(g, t, b, tau, rho, eta, eps, with_circle=True):
    def unit(p, q): d = math.hypot(q[0] - p[0], q[1] - p[1]); return ((q[0] - p[0]) / d, (q[1] - p[1]) / d)
    u1 = unit(b, g); B1 = (b[0] + tau * u1[0], b[1] + tau * u1[1])
    u2 = unit(b, t); A2 = (b[0] + tau * u2[0], b[1] + tau * u2[1])
    w1 = unit(g, B1); v1 = (-w1[1], w1[0])
    w2 = unit(A2, t); perp = (-w2[1], w2[0])
    cands = []
    for sgn in (1, -1):
        th = 0.35
        v = (-w2[0] * math.cos(th) + sgn * perp[0] * math.sin(th), -w2[1] * math.cos(th) + sgn * perp[1] * math.sin(th))   # toward A2 from t, rotated
        cands.append(v)
    v2 = next((v for v in cands if inside((t[0] + 1e-3 * v[0], t[1] + 1e-3 * v[1]), 0)), cands[0])
    # the + side of ellipse 2 is the side of v2; orient so that coordinate u>0 is the side of v2
    facs = [Ellipse(g, B1, v1, eta), Ellipse(A2, t, v2, eta)] + ([Circle(b, rho)] if with_circle else [])
    return make_F(g, t, facs, eps)


def run(name, g, t, b, eps, rho=0.15, tau=0.08, eta=0.1, with_circle=True):
    F = build(g, t, b, tau, rho, eta, eps, with_circle)
    res = [trace(F, g, t, s) for s in (1, -1)]
    good = [r for r in res if r["reached"] and r["maxout"] < 1e-9]
    print(f"{name:34s} eps={eps:g}: " + " | ".join(
        ("reached t, steps=%d, outside<=%.1e, min|grad|=%.2e" % (r["steps"], r["maxout"], r["mingrad"])) if r["reached"]
        else ("no: %s (steps %d)" % (r["why"], r["steps"])) for r in res)
        + ("   => SIGHT ARC INSIDE P" if good else "   => no arc inside P"))
    return bool(good)


s2 = math.sqrt(2)
g = (1.5, 0.5); b = (0.5, 0.5)
T1 = (1.5 - 2 * s2 / 3, 0.5 + s2)
ok = []
ok.append(run("interior target (Q(sqrt2) point)", g, T1, b, 1e-6))
ok.append(run("target = vertex (0,2)", g, (0.0, 2.0), b, 1e-6, eta=0.05))
ok.append(run("target = boundary point (0.3,2)", g, (0.3, 2.0), b, 1e-6, eta=0.03))
ok.append(run("target = vertex (1,2)", g, (1.0, 2.0), (0.6, 0.5), 1e-6, eta=0.03))
print("controls (these must fail):")
c1 = run("no circle (degree 4)", g, T1, b, 1e-6, with_circle=False)
c1b = run("no circle (degree 4), smaller eps", g, T1, b, 1e-10, with_circle=False)
c2 = run("eps too large", g, T1, b, 10.0)
c3 = run("eps negative sign", g, T1, b, -1e-6)
print("all constructions found:", all(ok), "; no-circle control fails for small eps:", not c1b,
      "; large-eps and wrong-sign controls fail:", not (c2 or c3))
