"""Check local composition by reversion, with indeterminate exponent."""
from sympy import symbols, prod, factorial, expand, cancel, Poly

m, b, w = symbols("m b w")
s = 1 - (m-1)*b
C = (m-1)*(m-2)*b + 2*(m+1)

def coeff(power, n):
    return prod(power-j for j in range(n)) / factorial(n)

def check(value):
    if cancel(value) != 0:
        raise ValueError("nonzero residual: " + str(value))

# Solve 2H(1+u)=w^2 successively. At degree d, the new term enters twice.
H = {j: -coeff(-m, j-1)/(j*m) for j in range(2, 6)}
u = w
for d in range(3, 6):
    residual = sum(2*H[j]*Poly(u**j, w).nth(d) for j in range(2, d+1))
    u -= cancel(residual/2)*w**(d-1)

# Expand the entire numerator of (1+b)^2 F, including the linear term.
def prey(n):
    return int(n in (0, 1)) + b*coeff(1-m, n)

jet = [(1+b)*prey(0)] + [expand((1+b)*prey(j)-s*prey(j-1)) for j in range(1,6)]
check(jet[1])
def compose(d):
    return sum(jet[j]*Poly(u**j, w).nth(d) for j in range(1,d+1))

third = compose(3)
fifth = compose(5)
check(third + s*C/6)
check(fifth - (m+1)*(2*m-1)*s*((m-1)*(m-2)*b-6*m+2)/720)
star = -2*(m+1)/((m-1)*(m-2))
check(fifth.subs(b,star) + (s*m*(m+1)*(2*m-1)/90).subs(b,star))
print("symbolic reversion: linear, cubic, quintic and exceptional specialization OK")
for name, wrong in [("reversed cubic", third-s*C/6),
                    ("zero exceptional quintic", fifth.subs(b,star)),
                    ("even potential", H[3])]:
    try:
        check(wrong)
    except ValueError:
        print("rejected:", name)
    else:
        raise RuntimeError("missed control: "+name)
