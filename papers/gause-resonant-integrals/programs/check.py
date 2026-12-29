"""Independent rational first-integral jets in linear eigen-coordinates."""
from fractions import Fraction as Q
from math import gcd, comb
import sympy as s


def failure(terms, p, q, steps):
    # Each tuple denotes f*x^i*y^j d/dx + g*x^i*y^j d/dy (nonlinear part).
    # Scatter each known term of the integral into all higher equations.
    end = (steps+1)*(p+q)
    residual = {}
    for n in range(p+q, end+1):
        for i in range(n+1):
            j = n-i
            value = residual.pop((i, j), 0)
            weight = i*q-j*p
            if weight == 0:
                if value:
                    return i//p-1
                coef = int(i == p)
            else:
                coef = -Q(value*q, weight)
            if not coef:
                continue
            for r, d, f, g in terms:
                if r+d+n-1 > end:
                    continue
                for key, amount in [((i+r-1, j+d), i*f), ((i+r, j+d-1), j*g)]:
                    if amount:
                        residual[key] = residual.get(key, 0)+amount*coef
    return 0


def origin(m, p, q, B, D, steps):
    a = Q(p, q)
    return failure([(2, 0, -1, 0), (m+1, 0, B, 0), (m+2, 0, -B, 0),
                    (m, 1, -1, a*D)], p, q, steps)


def origin_grid():
    counts = [0]*4
    for m in range(1, 7):
        ell = m-1
        for B, D in [(1, 0), (1, 1), (2, -1), (2, 2)]:
            h = 1 if m >= 3 else (2 if B != D else 3) if m == 2 else (2 if B == 1 else 1)
            for n in range(1, 7):
                for p in range(1, ell*n):
                    if gcd(p, n) == 1:
                        assert origin(m, p, n, B, D, 2) == 0
                        counts[0] += 1
                d = gcd(n, h)
                assert origin(m, (ell*n+h)//d, n//d, B, D, d) == d
                counts[d] += 1
            if ell:
                for N in range(ell, 2*ell+1):
                    if m >= 3 or N == ell:
                        assert origin(m, N, 1, B, D, 1) == 1
                        counts[1] += 1
    print("origin counts by failure step (0 means passes two):", counts)
    assert origin(1, 1, 1, 1, 0, 1) == 0
    assert origin(1, 1, 1, 1, 0, 2) == 2
    print("origin m=1, B=1, D=0, a=1 fails only at step two")


def riccati():
    for p in range(1, 8):
        for q in range(1, 9):
            if gcd(p, q) != 1:
                continue
            c = Q(q, p+q)
            terms = [(2, 0, 1, 0), (1, 1, -2*c, 0), (0, 2, c*c, 0)]
            assert failure(terms, p, q, 2) == int(p == 1)
    print("constant response: coprime 1 <= p <= 7, 1 <= q <= 8, two steps")


def coexistence(m, b, h):
    # t=1+X+Y and v/v0=1-X+Y, K=-v0/m.
    v0 = (1-h)*(1+b)
    terms = []
    for i in range(2, 7):
        F = (int(i == 1)-h*int(i == 2)
             + b*((-1)**i*comb(m+i-2, i)-h*(-1)**(i-1)*comb(m+i-3, i-1)))/v0
        W = Q((-1)**i*comb(m+i-1, i), m)
        prev = Q((-1)**(i-1)*comb(m+i-2, i-1), m)
        for j in range(i+1):
            f = F*comb(i, j)
            g = W*comb(i, j)+prev*(comb(i-1, j)-comb(i-1, j-1) if j else 1)
            terms.append((i-j, j, (f-g)/2, (f+g)/2))
    return failure(terms, 1, 1, 2)


def interior_grid():
    for m in range(1, 17):
        b = Q(1, 2*m)
        h = (1-(m-1)*b)/(2-(m-2)*b)
        assert coexistence(m, b, h) == 1
        if m >= 3 and m != 5:
            b = Q(-2*(m+1), (m-1)*(m-2))
            h = Q(3*(m-1), 4*(m-2))
            assert coexistence(m, b, h) == 2
    print("interior m=1..16: 16 first failures and 13 second failures")


def boundary():
    # Directly expand the cleared m=1 field at x=e, with v=-y/2.
    # After division by -2 the diagonal coordinate is x/e-1-v/2.
    x, y, u, v = s.symbols("x y u v")
    for e in [1, -1]:
        for z, step in [(0, 1), (Q(1, 2), 2), (-1, 0)]:
            gamma = 2*z
            c = 2+2*gamma if e == 1 else -2
            P = x*(1-x*x-y)
            Qy = y*((c-gamma)*x-gamma)
            change = {x: e*(1+u+v/2), y: -2*v}
            du = s.Poly((-P/(2*e)-Qy/8).subs(change)-u, u, v)
            dv = s.Poly((Qy/4).subs(change)+v, u, v)
            terms = [(i, j, Q(du.coeff_monomial((i,j))), Q(dv.coeff_monomial((i,j))))
                     for i, j in set(du.monoms()+dv.monoms())]
            assert failure(terms, 1, 1, 3) == step
    # Third obstruction at the cleared pole x=1, m=5, k=1/3.
    change = {x: 1+u+v/2, y: -10*v}
    P5 = x*(1-3*x)*(x**5-1)-x**5*y
    Q5 = 5*y*(1+x**5)
    du = s.Poly((-P5/10-Q5/200).subs(change)-u, u, v)
    dv = s.Poly((Q5/100).subs(change)+v, u, v)
    terms = [(i, j, Q(du.coeff_monomial((i,j))), Q(dv.coeff_monomial((i,j))))
             for i, j in sorted(set(du.monoms()+dv.monoms()))]
    assert failure(terms, 1, 1, 3) == 3
    H = s.exp(-y)*(1+y/x**2)
    derivative = lambda f: s.factor(P*f.diff(x)+2*y*f.diff(y))
    assert derivative(H) == 0 and derivative(H+1/x) != 0
    print("both boundary branches: failures 1, 2 and pass through 3")
    print("pole at m=5: first failure at degree eight")
    print("exceptional derivative 0, perturbed derivative", derivative(H+1/x))


origin_grid()
riccati()
interior_grid()
boundary()
