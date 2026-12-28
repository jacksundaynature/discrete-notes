"""Exact tests in the variables U=z^2, B=zz', I=integral of cos(2s)/z."""
from sympy import symbols, diff, cancel, sqrt, Rational, atan

U, a = symbols("U a", positive=True)
B, I, v, x = symbols("B I v x", real=True)
# Symbols serve as indeterminates. B and x can have either sign.
C = Rational(1, 4) - a*a
H = B/U
Z = sqrt(U)
P = U*(1-U) - C
V = 2*(U+C/U)
Y = (U-Rational(1, 2))/a


def D(f):
    return (2*B*diff(f, U) + (1-2*U)*diff(f, B) + Y/Z*diff(f, I)
            + v*diff(f, x) - (H*v+2*x)*diff(f, v))


def residual(f, m):
    return D(D(f)) + H*D(f) + (V-m*m)*f/U


def reduce_on_profile(f):
    # Split off the square root by substituting U=r^2 with r positive.
    r = symbols("r", positive=True)
    numerator = cancel(f.subs(U, r*r)).as_numer_denom()[0]
    return numerator.as_poly(B).rem((B*B-P.subs(U, r*r)).as_poly(B)).as_expr()


def check(label, good, bad):
    if reduce_on_profile(good) != 0 or reduce_on_profile(bad) == 0:
        raise ArithmeticError(label)
    print(label, "OK, mutation rejected")


d = B/Z
# Independent even solution by reduction of order from z'.
e = Y - d*I
check("conservation", D(B*B-P), D(B*B+P))
check("potential", V-2+2*d*d, V-2-2*d*d)
check("even radial solution", residual(e, 0), residual(Y+d*I, 0))
check("odd radial solution", residual(d, 0), residual(d, 1))
check("fundamental pair", Z*(e*D(d)-d*D(e))+2*a,
      Z*(e*D(d)+d*D(e))+2*a)
check("odd trace", D(d)-H*d-(2*C/U-1)/Z, D(d)+H*d-(2*C/U-1)/Z)
check("rotation", residual(v, 1), residual(v, 2))
check("rotation trace", (D(v)-H*v).subs(x,-H*v), (D(v)+H*v).subs(x,-H*v))
check("energy flux", D(Z*v*D(v))-Z*D(v)**2-(1-V)*v*v/Z,
      D(Z*v*D(v))-Z*D(v)**2-(4-V)*v*v/Z)
p, q = symbols("p q", positive=True)
b = (1-p*p)/(1+p*p)
c = p/(1+p*p)
for sign in (-1, 1):
    primitive = diff(atan(q*p**sign), q)
    density = 2*c/((1+sign*b)+(1-sign*b)*q*q)
    assert cancel(primitive-density) == 0
    assert cancel(primitive+density) != 0
print("Both angle primitives OK, sign mutations rejected")

# With b=sin(t), the derivative in t is the b-derivative times cos(t).
r = symbols("r", positive=True)
derivative = diff(atan((1+r)/(1-r)), r)
assert cancel(derivative - 1/(1+r*r)) == 0
assert cancel(derivative - 1/(1-r*r)) != 0
assert cancel((1-b*b)/2 - 2*c*c) == 0
assert cancel((1+b*b)/2 - 2*c*c) != 0
print("Angle derivative and odd defect threshold OK, mutations rejected")
