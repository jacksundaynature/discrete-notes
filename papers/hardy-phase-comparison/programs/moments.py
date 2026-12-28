"""Exact residues for a rotated disk automorphism, and Taylor checks."""
from sympy import I, Matrix, Rational, Symbol, cancel, diff, factorial, hessian, simplify, symbols

z = Symbol("z")
J = I*(1-2*z)/(2-z)
a = J.subs(z, 0)
h = 1+z*J/2
h_star = h.subs(z, 1/z).conjugate().subs({z.conjugate(): z})


def mean(expr):
    # The only possible poles of expr/z inside are 0 and 1/2.
    # Determine their multiplicities by polynomial division.
    numerator, denominator = cancel(expr/z).as_numer_denom()
    answer = 0
    for root in (0, Rational(1, 2)):
        reduced = denominator.as_poly(z)
        factor = (z-root).as_poly(z)
        order = 0
        while reduced.eval(root) == 0:
            reduced = reduced.exquo(factor)
            order += 1
        if order:
            analytic = numerator/reduced.as_expr()
            answer += diff(analytic, z, order-1).subs(z, root)/factorial(order-1)
    return cancel(answer)


assert __debug__
assert cancel(J * J.conjugate().subs(z.conjugate(), 1/z)-1) == 0
for s in (-6, -4, -3, 1, 2, 4, 8):
    p = 2+Rational(2, s)
    assert p > 1
    g = z*h**s
    density = g*h*h_star
    assert mean(density) == a.conjugate()/2
    assert mean(J*density) == Rational(1, 2)
    assert mean(density) != a/2
    assert mean(density/J) != Rational(1, 2)
    print("p =", p, "moments", mean(density), mean(J*density))

# Direct fourth powers for the same rational J and a fixed phase.
def fourth(K, scale):
    residual = cancel(1-K*(1+scale*z*h))
    star = residual.conjugate().subs(z.conjugate(), 1/z)
    return mean((residual*star)**2)


for scale in (1, 776):
    difference = fourth(I, scale)-fourth(J, scale)
    print("complex example R =", scale, "gap at i =", difference)
    if scale == 776:
        assert difference >= Rational(scale**3, 2)
    else:
        assert difference < 0

# Evaluate the Hessian on independent radial and tangential vectors.

x, y, exponent = symbols("x y p", positive=True)
r2 = x*x+y*y
matrix = hessian(r2**(exponent/2), (x, y))
for vector, factor in [(Matrix([x, y]), exponent-1), (Matrix([-y, x]), 1)]:
    predicted = exponent*r2**(exponent/2-1)*factor*vector
    assert (matrix*vector-predicted).applyfunc(simplify) == Matrix([0, 0])
    assert (matrix*vector+predicted).applyfunc(simplify) != Matrix([0, 0])
print("Hessian eigenvectors checked. Reversed signs rejected.")
