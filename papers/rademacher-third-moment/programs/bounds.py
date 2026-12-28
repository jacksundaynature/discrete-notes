"""Rebuild the scalar comparisons using fractions and polynomial products."""

from fractions import Fraction as R
from math import isqrt, comb


def root(k):
    base = 10**12
    j = isqrt(k*base*base)
    return R(j, base), R(j+1, base)


def atan_bounds(k):
    terms = [R((-1)**j, (2*j+1)*k**(2*j+1)) for j in range(12)]
    return sum(terms), sum(terms[:-1])


pi_low, pi_high = [4*(a+b) for a, b in zip(atan_bounds(2), atan_bounds(3))]
assert R('3.14159') < pi_low < pi_high < R('3.14160')
assert R('1.595')**2*pi_high < 8 < R('1.5958')**2*pi_low
lo2, hi2 = root(2)
lo3, hi3 = root(3)
assert R('.174') < 5*lo3-6*hi2 < 5*hi3-6*lo2 < R('.175')
assert root(5)[0] > R('2.23606')
print('pi, mu, c and sqrt(5) bounds verified')


def multiply(*polys):
    result = [1]
    for p in polys:
        out = [0]*(len(result)+len(p)-1)
        for i, x in enumerate(result):
            for j, y in enumerate(p):
                out[i+j] += x*y
        result = out
    return result


def comparison(k):
    # u=t/(1+t), v=t/(1+3t), P=1-u/4+k*u^2/20.
    def numerator(j):
        return [20, 40*j-5, 20*j*j-5*j+k]
    a, b = numerator(1), numerator(3)
    first = multiply([1, 2], [1, 2], a, a, [1, 3], [1, 3], [1, 3])
    second = multiply([1, 1], [1, 1], [1, 1], [1, 1], [1, 1], b, b)
    return [x-y for x, y in zip(first, second)]


for k in [0, 1]:
    p = comparison(k)
    assert p[:3] == [0]*3
    assert all((2*k-1)*x > 0 for x in p[3:])
    print(f"comparison k={k}, ascending from degree 3: {p[3:]}")
assert comparison(R(5, 8))[-1] < 0
print("Control rejected: upper quadratic coefficient 1/32 at u=1.")

mu, c = R('1.5958'), R('.175')
assert mu/20 < R('.080') and R('1.595')/4-c > R('.223')
assert 25*(27*R('2.23606')/40-19*mu/20) > -R('.167')
assert mu*R('.1125')*28/27 < R('.187')
for n, loss in [(4, 0), (5, R('.167')), (7, R('.187'))]:
    margin = (R('.223')-R('.080')*R('4.3')/n)*R(5, 3)-loss-R('.080')
    assert margin > 0
    print(f"lower Q endpoint, n >= {n} within its case: {margin}")
assert -R('.187')-R('.080')+12*(R('.223')-R('.080')*R(7,4)) > 0

# Clear the denominators in the odd increment bound.
poly = multiply([797, R(797,4)], [1,-1])
rhs = multiply([4,-2], [187,-12])
diff = [4*(a-b) for a,b in zip(poly,rhs)]
assert diff == [196,-703,-893] and 196*25-703*5-893 > 0
assert mu + c/4 < R('1.65')
assert 1/R('1.02')**2 < R('.97') and R(3,4)*R('1.02') < R('.8')
assert R('.174')*R('.98') > R('.17')
assert R('.012')*R('.955') - R('.49')*R(3,8)**4 > 0
print("deletion and increment bounds verified")

assert R('1.595')/2 * R(15,16) > R('.747')
assert R('1.5')*R('.747')*R(7,6) > 4*c/R('.79')
assert R('1.5')*R('.797')*R(3,4) > 4*c/R('.95')
d = R(320,363)
v = R(11,8)
assert d*v*v == R(5,3)
assert R('.75')*R('.797') > 2*c
def margin_at_end(bound):
    return R('1.5')*R('.797')*(1-d/2)-bound*(4*v-(1-d/10)*v*v)

assert margin_at_end(c) > 0
assert margin_at_end(R('.18')) < 0
print("odd stationary endpoint:", margin_at_end(c))
print("Control rejected: stationary estimate with upper bound 0.18.")

# Flat moments from the binomial law, using only integers.
for n in range(1, 401):
    first = sum(comb(n,j)*abs(n-2*j) for j in range(n+1))
    third = sum(comb(n,j)*abs(n-2*j)**3 for j in range(n+1))
    assert third == (2*n-n%2)*first
    if n >= 5 and n%2:
        assert (third*root(n)[0]/(n*n*2**n)
                - previous - c/(n*(n-1))) * n*n > R('.012')
    previous = third*root(n)[1]/(n*n*2**n)
print("binomial moments n=1..400 and odd increments n=5,7,...,399 verified")
