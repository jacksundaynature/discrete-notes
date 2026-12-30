"""Direct quadrature on opposite semicircles with an exact combinatorial reference."""
from cmath import exp
from math import comb, fsum, hypot, log, pi


def arc(d, m, angles, sign):
    r = m/(d+hypot(d, m))
    base = (1+r)/(1-r)
    steps = 4096
    parts = []
    for j in range(steps):
        t = pi*((j+0.5)/steps-0.5)
        z = sign*r*exp(1j*t)
        v = sign**m*exp(-1j*m*t)*(1-r)/(1-z)
        for w in angles:
            v *= (1-z*z)/((1-z*w)*(1-z/w)*base)
        parts.append(v)
    return fsum(p.real for p in parts)/(2*steps)


def reference(d, m, b, c):
    # Product over three coordinate blocks. Quarter frequencies cancel on odd lengths.
    def shell(k, n):
        if n == 0:
            return 1
        return sum(2**j*comb(k, j)*comb(n-1, j-1) for j in range(1, min(k, n)+1))
    return sum((-1)**(i+j)*shell(b, i)*shell(c, j)*shell(d-b-c, k)
               for i in range(m+1) for j in range((m-i)//2+1)
               for k in range(m-i-2*j+1))


worst = 0
tests = 0
for d, m in ((3, 2), (6, 5), (12, 13), (16, 36), (32, 7)):
    n = reference(d, m, 0, 0)
    r = m/(d+hypot(d, m))
    den = (1-r)*n*r**m*((1-r)/(1+r))**d
    for b, c in ((0, 0), (0, 1), (1, 1), (d//2, 0), (d-1, 1), (d, 0)):
        roots = [1]*(d-b-c)+[-1]*b+[1j]*c
        pos = arc(d, m, roots, 1)
        neg = arc(d, m, roots, -1)
        correct = reference(d, m, b, c)/n
        worst = max(worst, abs((pos+neg)/den-correct))
        if b == d and m == 7 and abs(pos/den-correct) < 0.5:
            raise ArithmeticError("one-arc control escaped")
        tests += 1
if worst >= 1e-10:
    raise ArithmeticError("coefficient integral mismatch")
print("Contour vs support counts:", tests, "cases, both half-circles, 4096 midpoints each, error < 1e-10")
print("Rejected: positive half-circle alone at d=32, M=7, all half frequencies.")
# At phi=0 and shifted frequency, the exponent divided by the tilted mean tends to zero.
r = 1-1e-6
if -2*log((1-r)/(1+r))/(2*r/(1-r*r)) >= 0.0001:
    raise ArithmeticError("excessive exponential decay control escaped")
print("Rejected: parity decay exp(-0.0001*mean) at r=1-1e-6.")
