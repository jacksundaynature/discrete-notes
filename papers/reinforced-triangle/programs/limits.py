"""Taylor coefficients from the arrival and edge fractions, in symbolic parameters."""
from sympy import Rational, diff, exp, factor, symbols

x, a, b, t, rho = symbols("x a b t rho")
half = Rational(1, 2)
y, z = (1-x)*t, (1-x)*(1-t)
p1 = (1-x)*half + a
p2 = (1-y)*half - (1-t)*a + b
p3 = 1-p1-p2
# Arrival at vertex 1 is the complement of the two other departures
# that cross edge 1, with all departures from vertex 1 excluded.
flux = x*p2/(x+z) + x*p3/(x+y)
X = (1-rho)*x + rho*flux
Y = (1-rho)*y + rho*(t*p1 + y*p3/(x+y))
A = 1-p1-flux - (1-X)*half
T = Y/(1-X)
B = (1-t)*p1 + x*p3/(x+y) - (1-Y)*half + (1-T)*A
k, h = 2*rho**2, 4-2*rho
lam = rho*(1/(1-t)-1/t)/(1+rho/2)
zero = {a: 0, b: 0}


def at_face(expr):
    return factor(expr.subs(x, 0))


def ratios(correction):
    # The common factor x is removed before evaluation at the face.
    edge_ratio = at_face(factor(X/x))
    shift = -rho*(at_face(A)-a) + correction.subs(t, at_face(T))*at_face(B) - correction*b
    return edge_ratio * exp(shift)


ratio = ratios(lam)
assert at_face(A) == -a
assert factor(at_face(T)-t+rho*b) == 0
assert factor(at_face(B)+rho*b*(half+a)) == 0
assert factor(diff(ratio, b).subs(zero)) == 0
assert factor(diff(ratios(-lam), b).subs(zero).subs(t, Rational(1, 3))) != 0
assert factor(ratio.subs(zero)-1) == 0
assert factor(diff(ratio, a).subs(zero)) == 0
edge_loss = factor(-diff(ratio, a, 2).subs(zero)/2)
mass_loss = factor(-diff(A**2, x).subs({x: 0, b: 0})/a**2)
assert factor(edge_loss-k) == 0
assert factor(mass_loss-h) == 0
print("Face dynamics and cancellation verified. Reversed b correction rejected at t=1/3.")
print("Loss coefficients (edge, squared imbalance):", edge_loss, mass_loss)
for mu in range(2, 102):
    value = 1-Rational(1, mu)
    limits = (1/mass_loss.subs(rho, value), 1/edge_loss.subs(rho, value))
    assert limits == (Rational(mu, 2*(mu+1)), Rational(mu**2, 2*(mu-1)**2))
    assert limits != limits[::-1]
    if mu == 2:
        print("Mean 2: nx and na^2 required by the balance equations:", *limits)
print("Swapped limits rejected for all 100 integer means from 2 to 101.")
