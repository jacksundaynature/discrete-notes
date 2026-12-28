"""Exact checks of scalar inequalities. All inputs are rational."""
from fractions import Fraction as F

if not __debug__:
    raise SystemExit("Enable assertions")


def atan_bounds(n):
    partial = sum(F((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(6))
    return partial, partial + F(1, 13*n**13)


def log_lower(x):
    u = (x-1)/(x+1)
    return 2*sum(u**(2*i+1)/(2*i+1) for i in range(4))


a, b = atan_bounds(5)
u, v = atan_bounds(239)
pi = F("3.14")
assert pi < 16*a-4*v < 16*b-4*u < F("3.142")
X, Y = F("1.62"), F("2.5")
assert log_lower(X) > F(".48")
assert log_lower(Y) > F(".9")

H = F(".228")
assert pi/2-(1+H)/pi > F("1.17")
assert (1+H)/pi < F(".4")
assert F("3.142")+H*F("1.572") < F("3.51")
assert 2*F("1.17") > F("1.572")
assert (F("3.51")/pi)**2 < F("1.25")
print("Zero shifts, phase remainders, pi and logarithms passed")

# Bound d and Q independently on each interval, without monotonicity tests.
for i in range(228):
    h0, h1 = F(i, 1000), F(i+1, 1000)
    d0, d1 = 3+2*h0, 3+2*h1
    low = pi + F("1.17")*h0
    high = F("3.142")+F("1.572")*h1
    assert (d0*(d0+2)-high**2)/24 > F(".21")
    assert (d1*(d1+2)-low**2)/24 < F(".31")
    assert d1/low < F("1.015")
    assert 2*d0/high**2 > F(".56")

d = 3+2*H
assert d/(d+2) < F(".635")
assert d/12*F(8, 9) < F(".26")
assert 24*F(".31")/(35*F(".74")) < F(".29")
assert 24*F(".21")/((d+2)*(d+4)) > F(".123")
assert 8*F(".21")/((d+2)*(d+4)) > F(".04")
A, w, K = F(".59"), F(".70"), F(".29")
assert F("1.015")/F("1.723") < A
assert F("1.015")/F("1.34") < F(".76")
assert F(".137") > F(".2")*F(".635")
assert F(".56")/F("1.925") > K
assert 2*A/pi < F(".38")
assert F(".38")*F("1.25")/(1-F("1.25")/4) < F(".70")
print("Weight bounds passed on 228 closed parameter intervals and by beta estimates")

T, C = F("3.51"), F("1.52")
assert T*(X-1)+C/X < pi
assert T*(Y-1)+C/Y < 2*pi
assert A*A/(2*w) < F(".25")
assert 2*F("1.572")-F("1.17") < 2
assert F(".07")*(2*(Y-1)+F(".6")) < log_lower(X)-F(".2")
assert (A/X)**2 < F(".98")*F(".14")
assert 2*C/Y+F(".5")/(Y*F(".7")) < pi/2
assert F(".25")/Y**2 < F(".07")
print("Both negative-error ranges passed, including the amplitude cost")

assert F(".25")/Y**2*F(11, 7) < F(".1")
assert 2*(F("1.17")-F(".4")/(Y-1)) > F("1.572")
assert F("3.142")**2 < 10
assert (w-K)*F(".4") > 2*K*F(".2")
assert Y*F(".9")*K*F(".3")*pi > F(".61")
assert F(".7")/F("1.572") > F(".44")
assert 4*F(".61")*F(".44") > (A+F(".44"))**2
print("Positive-error mode count and final minimum passed")

cos_d = F(24, 25)
cos_2d = 2*cos_d**2-1
assert 1+min(0, cos_2d) < 2*cos_d**2
assert (F(".60")/F("1.60"))**2 > F(".98")*F(".14")
z = (X-1)/(X+1)
log_upper = log_lower(X) + 2*z**9/(9*(1-z*z))
assert F(".07")*F("3.6") > log_upper-F(".24")
print("Rejected clipped cosine, perturbed quadratic and reduced log allowance")
