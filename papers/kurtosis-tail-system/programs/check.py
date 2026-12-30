"""Exact checks from the moment equations and the original quartic."""
from sympy import Matrix, Poly, Rational, diff, factor, resultant, symbols, together

x, b, c, t, v, r = symbols("x b c t v r")
relation = 2*c**2 - 2*b*c - (b+t)**2
shape = (x*x-c*c)**2 + 2*b*(c-b)*(x+c)**2
tail = (x-b)**2*(x-t)*(x+2*b+t)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def identity(expr):
    num = together(expr).as_numer_denom()[0]
    require(Poly(num, c).rem(Poly(relation, c)).is_zero, "polynomial remainder")


nodes = [-c, t, b]
weights = Matrix([[a**j for a in nodes] for j in range(3)]).inv() * Matrix([1, 0, 1])
mom4 = factor(sum(w*a**4 for w, a in zip(weights, nodes)))
identity(shape - shape.subs(x, b) - tail)
identity(shape.subs(x, b) + tail.subs(x, -c))
identity(mom4 - (b*b+b*t+t*t+c*(1+b*t)*(c-b-t)))
identity(diff(mom4, b)*(2*c-b) + diff(mom4, c)*(b+c+t)
         - ((2*b+t)*(2*c-b) + (b+c+t)*(1+b*t)*(c-b-t)
            + c*t*(2*c-b)*(c-b-t) + c*(1+b*t)*(2*b+t-c)))
for y in [b, t]:
    require(factor((mom4-y*y+1-1/y**2).subs(c, 1/y)) == 0, "endpoint")
print("Symbolic checks passed for quartics, normalization, moment, derivative and endpoints")


def verify(data, strict=True):
    T, K, B, C, H, L, W = data
    require(0 < T < B < C and H >= 0 and L > 0, "order or sign")
    require(min(W) >= 0 and (not strict or min(W) > 0), "weights")
    for j, target in [(0, 1), (1, 0), (2, 1), (4, K)]:
        require(sum(w*a**j for w, a in zip(W, [-C, T, B])) == target, f"moment {j}")
    q = Poly(L*((x**2-C**2)**2+H*(x+C)**2), x)
    require(q.eval(T) == q.eval(B) == 1 and q.diff().eval(B) == 0, "contact")
    require(q - Poly(1, x) == Poly(L*(x-B)**2*(x-T)*(x+2*B+T), x), "tail")
    require(q.nth(0)+q.nth(2)+L*K == W[1]+W[2], "gap")


def instance(R, C):
    # R = (B+T)/C. Compute all masses by a linear solve.
    B = C*(1-R**2/2)
    T = R*C-B
    A = [-C, T, B]
    W = tuple(Matrix([[z**i for z in A] for i in range(3)]).LUsolve(Matrix([1, 0, 1])))
    K = sum(w*z**4 for w, z in zip(W, A))
    H = 2*B*(C-B)
    L = 1/((B**2-C**2)**2+H*(B+C)**2)
    return T, K, B, C, H, L, W


def reject(data, reason, strict=True):
    try:
        verify(data, strict)
    except ValueError as error:
        require(str(error) == reason, "unexpected rejection")
        return
    raise RuntimeError("bad witness accepted")


count = 0
for i in range(74, 100):
    verify(instance(Rational(i, 100), Rational(10, 7)))
    count += 1
print(count, "strict rational witnesses checked, R = 0.74 to 0.99 in steps of 0.01")
R = Rational(4, 5)
for a, index in [(1-R**2/2, 1), (R+R**2/2-1, 2)]:
    data = instance(R, a**Rational(-1, 2))
    require(data[-1][index] == 0, "boundary")
    verify(data, False)
    reject(data, "weights")
print("Both boundary witnesses passed weak checks and failed strict checks")

good = instance(R, Rational(3, 2))
verify(good)
for i, why in [(1, "moment 4"), (4, "contact"), (5, "contact")]:
    bad = list(good)
    bad[i] += Rational(1, 10**12)
    reject(bad, why)
for C in (Rational(6, 5), Rational(3)):
    bad = instance(R, C)
    reject(bad, "weights", False)
    require(0 < bad[0] < bad[2] < bad[3], "unexpected order")
    require((bad[-1][1] < 0) if C < 2 else (bad[-1][2] < 0), "wrong negative mass")
print("Rejected three perturbations and two signed laws")

# Eliminate the ratio after solving the contact relation rationally.
T = Rational(1, 2)
C = T/(r+r**2/2-1)
B = r*C-T
subs = {b:B, c:C, t:T}
for K, digits in [(Rational(3, 2), 667242152), (2, 726255879), (3, 789626515)]:
    p = together(mom4.subs(subs)-K).as_numer_denom()[0]
    g = together((v-1+weights[0].subs(subs))).as_numer_denom()[0]
    poly = Poly(resultant(p, g, r), v).primitive()[1]
    require(poly.degree() == 6 and poly.is_irreducible, "degree or factorization")
    if poly.LC() < 0:
        poly = -poly
    # Bracket the feasible root directly in the support ratio.
    lo, hi = Rational(4, 5), Rational(99, 100)
    P = Poly(p, r)
    require(P.eval(lo)*P.eval(hi) < 0, "bracket")
    for _ in range(130):
        mid = (lo+hi)/2
        if P.eval(lo)*P.eval(mid) < 0:
            hi = mid
        else:
            lo = mid
    require(P.eval(lo)*P.eval(hi) < 0, "lost sign change")
    # On this interval C decreases, and B = C*r - T decreases too.
    cl, ch = C.subs(r, hi), C.subs(r, lo)
    bl, bh = B.subs(r, hi), B.subs(r, lo)
    require(T < bl and bl*cl > 1 and ch*T < 1, "support")
    low = 1-(1+T*bh)/((cl+T)*(cl+bl))
    high = 1-(1+T*bl)/((ch+T)*(ch+bh))
    require((digits-Rational(1,2))/10**9 < low < high < (digits+Rational(1,2))/10**9, "rounding")
    require(poly.count_roots(low, high) == 1, "isolation")
    print(f"t=1/2 kappa={K} V={digits/10**9:.9f} irreducible coefficients {poly.all_coeffs()}")
