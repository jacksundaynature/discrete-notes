"""Independent power-basis energy test and direct trigonometric row checks."""
from fractions import Fraction as F
from math import comb, factorial, sin, cos, pi


def coefficients(i, j):
    result = [F(0)]*31
    for k in range(i+1):
        for l in range(j+1):
            t = F((-16)**(k+l)*comb(i, k)*comb(j, l),
                  comb(7, k)*comb(7, l)*factorial(2*k+1)*factorial(2*l+1))
            for h in range(2*l+2):
                result[2*k+1+h] += t*(-1)**h*comb(2*l+1, h)
    return result


def square_integral(v):
    return sum(x*y/(i+j+1) for i, x in enumerate(v) for j, y in enumerate(v))


for i in range(8):
    for j in range(i+1):
        v, w = coefficients(i, j), coefficients(j, i)
        for sign in (1, -1):
            c = F(max(0, 35-4*(i+j)), 35) if sign == 1 else F(0)
            u = [(x+sign*y)/2 for x, y in zip(v, w)]
            u[1] -= c
            u[2] += c
            d = [k*x for k, x in enumerate(u)][1:]
            assert 4*(square_integral(d)+16*square_integral(u)) <= (1-c)**2
print("72 power-basis energy comparisons passed (up to exchange)")

for a in range(4, 23, 2):
    b = a+1
    tests = failures = 0
    for i in range(1, a):
        u = pi*i/a
        for j in range(1, b):
            v = pi*j/b
            for s, r in [(0, 0), (1.25, 2.75), (4, 0)]:
                A = [sin(p*s/a)/sin(s/a) if s else p for p in range(a+1)]
                B = [sin(p*r/a)/sin(r/a) if r else p for p in range(a+1)]
                exact = sum(A[p]*B[q]*sin(p*u)*sin(q*v)
                            for p in range(1, a) for q in range(1, a+1-p))
                lhs = 2*(cos(s/a)-cos(u))*exact
                rhs = bad = 0
                for p in range(1, a+1):
                    z = (-1)**(j+1)*B[b-p]*sin(p*v)
                    rhs += z*(A[p]*sin((p-1)*u)-A[p-1]*sin(p*u))
                    bad += z*(-1)**i*(A[p]*sin(p*u)-A[p-1]*sin((p-1)*u))
                assert abs(lhs-rhs) < 1e-8
                failures += abs(lhs-bad) > 1e-5
                tests += 1
    assert failures > 0
    print("a", a, "row tests", tests, "incorrect row mismatches", failures)
