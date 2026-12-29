"""Jacobi continued fraction, complex samples and the boundary-pole example."""
import mpmath as m
from fractions import Fraction

# Exact check at the left vertex, including a false linear coefficient.
axis = Fraction(5, 4)
image = -axis + (axis**2-1)/4
distance = (abs(image-1)+abs(image+1))/2
if distance != Fraction(71, 64) or distance >= axis-(axis-1)/4:
    raise ValueError("vertex control")
print("Left vertex:", distance, "rejected", axis-(axis-1)/4)

m.mp.dps = 105
one = m.mpf(1)
b = 1/m.sqrt(20)
rho = b + m.sqrt(1+b*b)


def gauss(z, n, jacobi):
    # Orthonormal three-term recurrence, evaluated from the last row.
    a, c = (-one/2, 3*one/2) if jacobi else (m.mpf(0), m.mpf(0))
    s = a+c
    tail = 0
    for k in reversed(range(n)):
        d = 2*k+s
        diag = (c*c-a*a)/(d*(d+2)) if d else 0
        off2 = 4*k*(k+a)*(k+c)*(k+s)/(d*d*(d*d-1)) if k else 0
        tail = (off2 if k else (3*m.pi/2 if jacobi else 2))/(z-diag-tail)
    return tail


def check(value, target, tol):
    if abs(value-target) > tol:
        raise ValueError("discrepancy")


def reject(value, target, tol):
    try:
        check(value, target, tol)
    except ValueError:
        return
    raise RuntimeError("control accepted")


for n in [1, 3, 6, 12, 24, 48]:
    # Direct integral on the imaginary axis for the original test function.
    err = 2*b*m.atan(1/b) + b*gauss(1j*b, n, False).imag
    ratio = (-1)**n*err*rho**(2*n+1)/(2*m.pi*b)
    check(ratio, 1, 1/m.mpf(n))
    reject(-ratio, 1, one)
    peak = 0
    deviation = 0
    for j in range(64):
        u = 2*m.exp(2j*m.pi*j/64)
        z = (u+1/u)/2
        exact = m.pi*((1+z)**2*2/(u-1/u)-z-2)
        scaled = (exact-gauss(z,n,True))*u**(2*n+1)/m.pi
        shape = (1+1/u)**3/(1-1/u)
        peak = max(peak, abs(scaled))
        deviation = max(deviation, abs(scaled/shape-1))
    check(deviation, 0, 4*one/n)
    reject(peak, 1, one)
    print(n, m.nstr(ratio, 12), m.nstr(peak, 12), m.nstr(deviation, 6))
print("Rejected sign reversal and unit Jacobi peak for each n.")
