"""Exact boundary contact checks using the real half-angle coordinate."""
from fractions import Fraction
from math import comb, gcd, isqrt, lcm, prod


def coefficients(m, d, u):
    # a = 1/d. Clear the common denominators of the binomial formula.
    common = prod(d*j + 2 for j in range(m+1))
    factors = [prod(d*(k+j) + 2 for j in range(m+1)) for k in range(m+1)]
    scale = lcm(*factors)
    r = [(-1)**k * comb(m,k) * common * (scale // f)
         for k, f in enumerate(factors)]
    divisor = gcd(*r)
    if u == 0:
        return [(v//divisor, 0) for v in r]
    return [(d*(v//divisor), (d*k+1)*(v//divisor)) for k,v in enumerate(r)]


def disk(c):
    # Round each tail modulus up to an integer.
    tail = sum(isqrt(x*x+y*y-1)+1 for x,y in c[1:] if x or y)
    return c[-1] != (0,0) and tail*tail < sum(x*x for x in c[0])


def transform(c):
    # (1-it)^m P((1+it)/(1-it)), in ascending powers of t.
    m = len(c)-1
    real, imag = [0]*(m+1), [0]*(m+1)
    for k,(x,y) in enumerate(c):
        for j in range(m-k+1):
            for h in range(k+1):
                s = (-1)**h * comb(m-k,j) * comb(k,h)
                v,w = [(x,y),(-y,x),(-x,-y),(y,-x)][(j+h)%4]
                real[j+h] += s*v
                imag[j+h] += s*w
    return real, imag


def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for j,x in enumerate(a):
        for k,y in enumerate(b):
            c[j+k] += x*y
    return c


def combine(a,b,sign):
    assert len(a) == len(b)
    return [x+sign*y for x,y in zip(a,b)]


def deriv(a):
    return [k*a[k] for k in range(1,len(a))]


def order(a):
    return next((j for j,v in enumerate(a) if v), None)


def squarefree(f,p):
    # A degree-preserving reduction with constant gcd proves squarefreeness.
    def trim(a):
        while a and not a[-1]:
            a.pop()
        return a

    a = trim([x % p for x in f])
    if len(a) != len(f):
        return False
    b = trim([x % p for x in deriv(a)])
    while b:
        inv = pow(b[-1], -1, p)
        while len(a) >= len(b):
            q = a[-1]*inv % p
            offset = len(a)-len(b)
            for j,x in enumerate(b):
                a[offset+j] = (a[offset+j]-q*x) % p
            trim(a)
        a,b = b,a
    return len(a) == 1


def inspect(c):
    if not disk(c):
        return 'disk'
    m = len(c)-1
    a,b = transform(c)
    v = mul([1,0,1], combine(mul(a,deriv(b)),mul(b,deriv(a)),-1))
    w = combine(mul(a,a),mul(b,b),1)
    assert v[-1] == 0 and w[0] and w[-1]
    v.pop()
    h = combine(mul(deriv(v),w),mul(v,deriv(w)),-1)
    if not any(h):
        return 'constant'
    assert h[-1] == 0
    h.pop()
    infinity = order(h[::-1])
    j = order(h)
    assert infinity <= 1 and j >= 2
    rest = h[j:len(h)-infinity]
    assert any(squarefree(rest,p) for p in [1000000007,1000000009,998244353])
    return j+2, Fraction(v[0],w[0])


def check(m,d,u):
    c = coefficients(m,d,u)
    n = 2*m+1-u
    actual = inspect(c)
    assert actual == (n, m+Fraction(2,d)), (m,d,u,actual)
    assert actual[0] != 2*m+u
    assert inspect(c[::-1]) == 'disk'
    # Disturb the constant term while retaining strict dominance.
    x,y = c[-1]
    changed = c[:-1]+[(x+1,y)]
    assert disk(changed)
    a,b = transform(changed)
    assert a[0]*b[1]-b[0]*a[1] != actual[1]*(a[0]**2+b[0]**2)
    return c


for degree in range(2,25):
    for parity in [0,1]:
        check(degree,2**(degree+3),parity)
print("46 family cases, degrees 2..24: exact slope, order and global checks passed")
cubics = [[(1716,429),(-572,-715),(156,351),(-20,-65)],
          [(429,0),(-143,0),(39,0),(-5,0)]]
for u in [1,0]:
    c = check(3,4,u)
    assert c == cubics[1-u]
    print("N =",7-u,"slope = 7/2, coefficients =",c)
assert inspect([(1,0),(0,0),(0,0)]) == 'disk'
assert not squarefree([1,-2,1],1000000007)
print("48 swapped orders, 48 reversals and 48 perturbed slopes rejected")
print("Zero constant and repeated-root controls rejected")
