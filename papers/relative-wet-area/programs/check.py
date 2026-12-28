"""Independent finite checks over exact coefficients. Run with Python and SymPy."""
from sympy import (Symbol, symbols, Rational as Q, sin, cos, asin, pi, expand,
                   integrate, diff, solve, simplify, factorial, series, sqrt, I)


def check(actual, expected, label):
    if simplify(actual - expected) != 0:
        raise AssertionError((label, actual, expected))


def reject(actual, false_value, label):
    try:
        check(actual, false_value, label)
    except AssertionError:
        print("Rejected:", label)
        return
    raise AssertionError("Control passed: " + label)


# Use arc-length endpoints at parameters p*t^2 +/- t. Terms of order
# t^4 in their parameter midpoint cannot affect the depth through t^4.
t, s, p = symbols("t s p")
k, j, l = symbols("k j l", positive=True)
angle = k*s + j*s**2/2 + l*s**3/6
x = integrate(series(cos(angle), s, 0, 4).removeO(), (s, 0, s))
y = integrate(series(sin(angle), s, 0, 4).removeO(), (s, 0, s))
lo, hi = p*t**2-t, p*t**2+t
gap = expand(y.subs(s, hi) - y.subs(s, lo))
shift = solve(gap.coeff(t, 3), p)[0]
middle = expand((x.subs(s, hi) + x.subs(s, lo))/2).subs(p, shift)
half = expand((x.subs(s, hi) - x.subs(s, lo))/2).subs(p, shift)
depth = expand(y.subs(s, hi).subs(p, shift))
quartic = (l + 3*k**3)/24 - 5*j**2/(72*k)
check(middle.coeff(t, 2), -j/(6*k), "center")
check(depth.coeff(t, 4) - k*half.coeff(t, 3), quartic, "depth")
reject(depth.coeff(t, 4), quartic, "arc half-length used as chord half-length")
check(half.coeff(t, 3), -k**2/6, "chord")
print("Arc-length jets: center and fourth-order depth agree")

# Derive the absolute Jacobian integral for one parabolic arc via slopes.
a, r, w = symbols("a r w", positive=True)
jac = 2*integrate(integrate(k*(w-r), (w, r, a)), (r, -a, a))
segment = integrate(k*(a**2-r**2)/2, (r, -a, a))
check(jac, 4*segment, "ordered endpoints")
reject(jac, 2*segment, "one endpoint ordering only")

# Area via the Cartesian cross product on a perturbed support curve.
z = Symbol("z")
def C(n):
    return (z**n+z**(-n))/2

def S(n):
    return (z**n-z**(-n))/(2*I)

def angular(f):
    return I*z*diff(f,z)

def average(f):
    return expand(f).coeff(z,0)

h = 4 + C(2)/4 + S(3)/10
b = 2 + S(2) + C(3)/3
e = Symbol("e")
def area(f, tangent):
    X = f*C(1) - tangent*S(1)
    Y = f*S(1) + tangent*C(1)
    return average(X*angular(Y)-Y*angular(X))/2

lost = area(h,angular(h)) - area(h-e*b, angular(h-e*b))
variation = average((h+angular(angular(h)))*b)
check(lost, e*variation-e**2*area(b,angular(b)), "variation")
reject(lost, e*variation-e**2*area(b,0), "missing tangential motion")
print("Arc determinant and trigonometric area variation agree")

# Use the smaller disk's central half-angle as parameter. Work per 2*pi.
def jet(f, n):
    return series(f,t,0,n).removeO().expand()

alpha = jet(asin(sin(t)/2), 8)
small = jet(t-sin(2*t)/2, 8)
large = jet(4*(alpha-sin(2*alpha)/2), 8)
delta = small-large
dist = jet(2*cos(alpha)-cos(t), 6)
wet = jet((1-(2-dist)**2)/2, 6)
density = jet(2*large*dist/sin(t), 6)
y2 = jet(t**2*(3*delta/t**3).expand()**Q(2,3), 6)
wet4 = expand(wet-y2/4).coeff(t,4)
g4 = expand(density-2*y2/3).coeff(t,4)
check(y2.coeff(t,2),1,"leading scale")
check(y2.coeff(t,4),Q(1,60),"area parameter")
check(dist.coeff(t,4),Q(5,192),"center distance")
# Feed the two curvatures into the general angular coefficient formula.
gap = Q(1,2)
ec = quartic.subs({k:1,j:0,l:0}) - quartic.subs({k:Q(1,2),j:0,l:0})
check(ec/5 - gap**2/8, wet4, "general formula against circle segments")
dc = 2*(Q(2,3)*gap/2 + Q(8,5)*(Q(1,8)-2*ec))
check(dc, g4-Q(16,3)*wet4, "integrated correction against disk density")

check(jet(wet-y2/4+3*y2**2/320,6),0,"wet disk")
check(jet(density-2*y2/3+y2**2/60,6),0,"vertex disk")
check(g4-Q(16,3)*wet4,Q(1,30),"fourth correction")
reject(g4,Q(8,3)*wet4,"classical multiplier at fourth order")
print("Disks in y: W4 =", wet4, "G4 =", g4, "D4 =", g4-Q(16,3)*wet4)

# Equal disks: lens area from one circular segment on each side.
loss = jet(pi-2*(pi/2-asin(t/2)-t*sqrt(1-t**2/4)/2), 6)
disk_wet = pi*(2*t-t**2)
through_three = pi*(loss-loss**2/4+loss**3/96)
residual = jet(disk_wet-through_three, 5)
check(residual, -pi*t**4/12, "equal-disk residual in displacement")
reject(residual, 0, "zero fourth wet coefficient for equal disks")
fourth = -pi/192
check(jet(disk_wet-through_three-fourth*loss**4, 5), 0, "equal disks")
check(-2*pi*2/(24*2**5), fourth, "equal-disk curvature integral")
reject(loss.coeff(t,2), 1, "quadratic radial loss")
print("Equal disks: wet terms through degree four agree, W4 =", fourth)

# Beta transform for integral exponents, using a polynomial sum.
for n in range(2,14):
    for power in range(1,8):
        direct = Q(n*(n-1),2) * integrate(t**power*(1-t)**(n-2),(t,0,1))
        closed = factorial(power)*factorial(n)/(2*factorial(n+power-1))
        check(direct,closed,"beta")
reject(direct,closed/2,"extra pair factor")
print("Beta transform: n = 2..13, powers = 1..7")

# Scale comparisons on both sides of a corner, with delta = s0^(m+3).
for m in range(8,33):
    check(2*Q(m+3,3)+1+Q(m,3), m+3, "omitted strip")
    check(4*Q(m+3,3)-1-Q(m,3), m+3, "integrated error")
    check((m+3)-2+1,m+2,"corner projection at cutoff")
    check(Q(m+3,3)-1-Q(m,3),0,"scaled chord at cutoff")
reject(Q(22,3)-2-Q(8,3),0,"one extra inverse power of distance")
print("Corner exponent balances: m = 8..32")
