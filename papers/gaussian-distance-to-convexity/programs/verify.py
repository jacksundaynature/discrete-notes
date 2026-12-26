"""Checks for the report on Question 5 of arXiv:2511.11498 (needs mpmath). Numerics, not a proof."""
import random
from mpmath import mp, mpf, quad, sqrt, pi, npdf, inf, exp

mp.dps = 50

def h(t):
    if t <= 0: return mpf(0)
    if t >= 1: return t - mpf(1)/2
    return t**3 - t**4/2

def f(x, R): return -h(x - R) + h(x - R - 2)
def q(t): return 6*t*(1 - t) if 0 < t < 1 else mpf(0)

print("Part 1: the family f_R")
print("R, E[nu], lower=sqrt(phi(R+2)/24), upper=||f-g|| with g=h(.-R-2), lower/E[nu], proved ratio bound, upper^2/E[nu]")
for R in [1, 2, 4, 6, 8, 10, 15, 20, 30]:
    R = mpf(R)
    # phi(R+t) = phi(R) exp(-R t - t^2/2): factor out phi(R), so that the integrands are of order one
    w = lambda t: exp(-R*t - t*t/2)
    Enu = npdf(R)*quad(lambda t: q(t)*w(t), [0, 1/R, 1])
    low = sqrt(npdf(R + 2)/24)
    up = sqrt(npdf(R)*quad(lambda t: h(t)**2*w(t), [0, 1/R, 1, 2, 10, inf]))   # f_R - g = -h(x-R)
    bound = (2*pi)**0.25/sqrt(24)*exp(R**2/4 - R - 1)
    assert Enu <= npdf(R) and low <= up and low/Enu >= bound
    print(int(R), *[mp.nstr(v, 6) for v in (Enu, low, up, low/Enu, bound, up**2/Enu)])

# exact midpoint defect on a rational grid (Python fractions)
from fractions import Fraction as F
def hq(t):
    if t <= 0: return F(0)
    if t >= 1: return t - F(1, 2)
    return t**3 - t**4/F(2)
worst = min(-hq(t) - (-hq(t-1)+hq(t-3) - hq(t+1)+hq(t-1))/2
            for t in (F(k, 997) for k in range(998)))
print("minimum midpoint defect on t=k/997:", worst)
assert worst == F(1, 4)

print("Part 2: the one-dimensional inequalities on random piecewise data")
# f' is piecewise linear with values in [-L, L]; f(0)=0.  All integrals by the trapezoidal rule.
import math
N, X = 40000, 10.0
dx = X/N
phi = [math.exp(-(k*dx)**2/2)/math.sqrt(2*math.pi) for k in range(N+1)]
def integ(v): return dx*(sum(v) - (v[0] + v[-1])/2)

def trial(rng, L, weight=1.0):
    """weight=1: the construction of Proposition 2.  weight<1: deliberately broken (control)."""
    res = {"bad": 0, "E1": 0.0, "E2": 0.0, "Enu": 0.0, "Enu2": 0.0}
    for side in (1, -1):               # x = side*y, y >= 0
        if side == 1: d0 = rng.uniform(-L, L)
        knots = sorted({0.0, X, *[rng.uniform(0, 5) for _ in range(rng.randint(2, 30))]})
        vals = [d0] + [rng.uniform(-L, L) for _ in knots[1:]]
        d = []; j = 0
        for k in range(N+1):
            y = k*dx
            while j < len(knots)-2 and y > knots[j+1]: j += 1
            w = (y - knots[j])/(knots[j+1] - knots[j])
            d.append(vals[j] + w*(vals[j+1] - vals[j]))     # f'(side*y)
        nu = [0.0]*(N+1); A = 0.0; diff = 0.0; last = d0; prev = 0.0; e = [0.0]*(N+1)
        for k in range(1, N+1):
            step = side*(d[k] - d[k-1])                     # increment of f' in the x direction
            A += max(-step, 0.0); nu[k] = max(-step, 0.0)/dx
            gp = min(L, max(-L, d[k] + side*weight*A))             # g'(side*y) = clip(f' + int_0^x nu)
            cur = side*(gp - d[k])                          # derivative in y of g-f
            if side*(gp - last) < -1e-12: res["bad"] += 1       # g' must be nondecreasing in x
            last = gp
            diff += (cur + prev)*dx/2; prev = cur
            e[k] = abs(diff)
        res["E1"] += integ([e[k]*phi[k] for k in range(N+1)])
        res["E2"] += integ([e[k]**2*phi[k] for k in range(N+1)])
        res["Enu"] += integ([nu[k]*phi[k] for k in range(N+1)])
        res["Enu2"] += integ([nu[k]**2*phi[k] for k in range(N+1)])
    return res

rng = random.Random(779)
mx = [0.0, 0.0, 0.0]
for it in range(150):
    L = rng.choice([0.1, 1.0, 5.0])
    r = trial(rng, L)
    assert r["bad"] == 0
    a = r["E1"]/r["Enu"]; b = r["E2"]/r["Enu2"]; c = r["E2"]/(math.sqrt(2*math.pi)*L*r["Enu"])
    mx = [max(mx[0], a), max(mx[1], b), max(mx[2], c)]
print("150 trials; largest E|f-g|/E[nu], E(f-g)^2/E[nu^2], E(f-g)^2/(sqrt(2 pi) L E[nu]):", mx)
assert max(mx) <= 1.0005
bad = trial(random.Random(1), 1.0, weight=0.5)["bad"]
print("control (only half of nu added): number of convexity violations detected:", bad)
assert bad > 0
