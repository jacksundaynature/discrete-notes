"""Integer and rational certificates for the Schur inequalities."""
from fractions import Fraction as F
from math import prod


def multiply(p, c, d):
    out = [0] * (len(p) + 1)
    for i, v in enumerate(p):
        out[i] += c * v
        out[i+1] += d * v
    return out


def series(j):
    term = F(1)
    total = 0
    for n in range(400):
        total += term
        term *= F((6+j+n)*(6+n)*(12+2*n)*(13+2*n),
                  (12+n)*(1+n)*(13+j+2*n)*(14+j+2*n))
        if n >= 40:
            term *= F(8*n+1, 8*n)
    # Polynomial inequality for the tail, in n-400.
    left, right = [1], [1]
    for c, d in [(200,4),(0,8),(12,1),(1,1),(13+j,2),(14+j,2)]:
        left = multiply(left, c+400*d, d)
    for c, d in [(207,4),(1,8),(6+j,1),(6,1),(12,2),(13,2)]:
        right = multiply(right, c+400*d, d)
    diff = [x-y for x,y in zip(left,right)]
    print('series', j, 'coefficients', diff)
    assert min(diff) >= 0 and total + F(4*451,3)*term < (610 if j == 0 else 650)


def ratio(x, y, b, cap):
    # Upper bound B(x,b)/B(y,b) using an integer tail parameter.
    assert min(x,y,b) > 0 and (x == y or b <= cap if x <= y else b >= cap)
    q = F(1)
    for i in range(48):
        q *= (y+i)*(x+b+i)/((x+i)*(y+b+i))
    for i in range(cap):
        q *= (y+48+i)/(x+48+i)
    return q


def row(m, l, r, j):
    q = ratio(2*m-(2*m-1)*r+j, m+j, 2*m*r-m, m)
    w = (1-l)*prod((i+1)/(l+i) for i in range(m-1))
    value = mass = 0
    for n in range(32):
        t = w/(m-1+l+n)
        value += t*q
        mass += t
        q *= (2*m-(2*m-1)*l+j+n)/(m+l+j+n)
        w *= (r+n)/(n+1)
    return value + max(0, 1-mass)*q


def diagonal(l, r):
    return 610*(1-l)*ratio(12-11*r, 1, 11*r+1, 10)/(11*r+1)


def check(m, l, r, high, depth=0):
    upper = row(m,l,r,0)
    if high:
        assert m == 6
        upper += diagonal(l,r)
    if upper < 1+high and (not high or
            (row(m,l,r,1) < F(7,10) and row(m,l,r,2) < F(7,10)
             and row(m,l,r,3) < F(4,5))):
        return 1, depth
    assert depth < 16, (l,r,upper)
    mid = (l+r)/2
    a,b = check(m,l,mid,high,depth+1)
    c,d = check(m,mid,r,high,depth+1)
    return a+c,max(b,d)


for j in [0,1]:
    series(j)
for m in range(2,6):
    l = F(m,2*m-1)
    print('m',m,l,1,'leaves, maximum depth',check(m,l,F(1),False))
for l,r,high in [(F(6,11),F(7,8),False),(F(7,8),F(1),True)]:
    print('m',6,l,r,'leaves, maximum depth',check(6,l,r,high))

# Lower bound from two terms at a = 19/20, with the tail ratio at least 1.
a = F(19,20)
e = 12-11*a
q = prod((6+i)*(6+a+i)/((e+i)*(12*a+i)) for i in range(480))
x = 1-a
w = 120*x*(1-2*x*x)/prod(a+i for i in range(5))
lower = q*w*(1/(5+a)+a*e/(6+a)**2)
assert lower > F(11,10)
print('control: unmodified row zero exceeds 11/10')
