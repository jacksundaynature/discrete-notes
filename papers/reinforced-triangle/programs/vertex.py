"""Check the relabelled vertex map and its two cancellations symbolically."""
from sympy import Rational, diff, factor, symbols, expand, log

s, R, L, d, rho, u = symbols("s R L d rho u")
r = rho/2
c = 1-r
alpha = rho/8
beta = alpha*c/4
half = Rational(1, 2)
x = 1-s
y, z = s*(half+R), s*(half-R)
H = half+L
# B and C follow by solving normalization and the signed difference.
B = (1-H*s-(1-z)*d)/(2-s)
C = B+d
Y = y*(1-rho+rho*(H+C))
Z = z*(1-rho+rho*(H+B))
G = factor((Y+Z)/s)
J = factor((Z-Y)/(2*s))
K = factor((y*C+z*B)/s-G/2)
D = (x*C+z*H)/(1-Y) - (x*B+y*H)/(1-Z)
w = H + (half+R)*C + (half-R)*B - 1
assert factor(G-1-rho*w) == 0
assert factor(K-c*R*d+r*L+c*s*w/(2*x)) == 0
assert factor(J+(1+rho*L)*R+rho*d/4-rho*s*R*w/(2*x)) == 0
assert factor(D.subs(s, 0)-d) == 0
# Recover the next difference a second way using the scaled densities.
def arrival_density(main, small):
    zeta = small/(x+small)
    return (main+zeta*(H-main))/(1+rho*(B+C-1+zeta*(H-main)))

assert factor(D-arrival_density(C,z)+arrival_density(B,y)) == 0
print("Three scaled vertex coordinates verified from the unscaled fractions.")

# Two unflipped steps. Under the flip the log odds change sign.
bump = log(1+rho*(H+C-1))-log(1+rho*(H+B-1))
assert factor(diff(bump, L).subs({s: 0, d: 0})) == 0
assert factor(diff(bump, L, d).subs({s: 0, d: 0, L: 0})+rho**2) == 0
print("Mixed log-odds derivative verified.")
base = {R: 0, L: 0, d: 0, s: 0}
slope = factor(diff(D, s).subs({s: 0}))
assert factor(slope.subs(base)) == 0
assert factor(diff(slope, d).subs(base)+c/2) == 0
assert factor(diff(slope, L).subs(base)) == 0
assert factor(diff(slope, R).subs(base)) == 0

# Weights 1 for R,d and 2 for s,L. At degree <=3 the formula for
# G times the next corrected coordinate uses only the indicated jets.
B0, C0, E0 = symbols("B0 C0 E0")
g2 = rho*(L+R*d)
k2 = c*R*d-r*L
poly = (-rho*L*R + alpha*(g2*d-s*c*d/2) +
        B0*(k2+L)*d + 2*C0*d**3 + 2*E0*s*d)
f = symbols("f")
defect = expand(poly.subs(R, f-alpha*d)-g2.subs(R, f-alpha*d)*(-f)
                -rho*d*f**2+2*rho*alpha*d**2*f)
sol = {B0: -2*alpha*rho/c, C0: -alpha**2*rho/2, E0: beta}
assert factor(defect.subs(sol)) == 0
for key in sol:
    assert factor(defect.subs({**sol, key: 0})) != 0
print("Cubic cancellation verified. Each of three dropped corrections rejected.")
for m in range(2, 42):
    for i in range(1, 11):
        val = 1-Rational(1,m)
        gap = Rational(i,10)
        def increment(H0):
            return (1 + val*(H0-half+gap/2))/(1 + val*(H0-half-gap/2))
        assert increment(0) > increment(1) > 1
print("Strict odds ordering passed for 400 pairs. Reversed ordering rejected.")
