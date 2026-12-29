"""Rational checks of the coefficient estimates and endpoint comparisons."""
from fractions import Fraction as Q
from math import factorial
from sys import argv

def root(square):
    coeff = [Q(1)]
    for n in range(1, len(square)):
        cross = sum(coeff[i] * coeff[n-i] for i in range(1, n))
        coeff.append(Q(square[n] - cross, 2))
    return coeff

def product(a, b):
    c = [Q(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            c[i+j] += ai * bj
    return c

N = 16
a = root([1] + [2*n+1 for n in range(1, N)])
b = root([1, 1] + [0]*(N-2))
A = [v*v for v in a]
L = [v*v for v in b]
B = [0]*N
for m in range(N):
    for j in range(-N, N+1):
        k = m*(m+1) + j*j
        if k < N:
            B[k] += 1
if 'multiplicity' in argv:
    B[1] -= 1
BL = product(B, L)
G = [A[n]-BL[n] for n in range(N)]
dA = [n*A[n] for n in range(1, N)]
dB = [n*B[n] for n in range(1, N)]
D = [Q(0)] + [v-w for v,w in zip(product(dA,B), product(A,dB))][:N-1]
assert G[:3] == [0, 0, Q(3,8)], 'comparison at the circle'
assert D[1] == Q(1,4)
X = Q(9,20)
for name, coeff, shift, majorant, limit in [
        ('D', D, 1, Q(9,8)*16*17*18, Q(1,4)),
        ('G', G, 2, Q(4,3)*17, Q(3,8))]:
    bounds = {i: -(1000*c // 1) for i,c in enumerate(coeff[:N]) if c<0}
    print(name, 'negative indices and ceilings in thousandths', bounds)
    loss = sum(Q(v,1000)*X**(i-shift) for i,v in bounds.items())
    tail = majorant*X**(16-shift) / (1-Q(11,20))
    print(name, 'finite loss, tail, total (rounded)', *(format(float(z),'.8f')
                                                         for z in (loss,tail,loss+tail)))
    assert loss < (Q(151,1000) if name == "D" else Q(273,1000))
    assert loss+tail < limit

# Recover C from the equation B*C^2=A, using delta = r-1.
# Clear (2+delta)^4 and discard powers above degree four.
def clear(v):
    return [16*v[0], 32*v[0], 24*v[0]+4*v[1], 8*v[0]+4*v[1], sum(v[:3])]
lhs, rhs = clear(B), clear(A)
c = [Q(1)]
for n in range(1,5):
    residual = rhs[n] - product(lhs,product(c,c))[n]
    c.append(residual/(2*lhs[0]))
print('center coefficients', *c)
expected = Q(7,200) if 'printed' in argv else Q(9,256)
assert c == [1,0,Q(1,32),-Q(1,32),expected], 'quartic coefficient'
u = Q(2,5)
assert 1 + u*u/6/(1-u*u/20) < Q(103,100)
assert sum((2*u)**k/factorial(k) for k in range(5)) > 1/X
assert (1+u*u/16)**2*(1+Q(7,20)*u*u) < 1+u*u/2
gap = 1+u*u/16-Q(8,25)*u-Q(11,14)-Q(11,56)*X-X*X/56
print('endpoint lower bound', gap)
assert gap == Q(479,112000)
