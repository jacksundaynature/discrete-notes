"""Endpoint certificates. All inequalities use integers or fractions."""
from fractions import Fraction as Q
from math import factorial
import sys

n = 128
p, q = Q('0.3678794'), Q('0.3678795')
c = Q('.84')
v = q*(1-q)
b = p*(2*c-p)
mode = sys.argv[1:] or ['normal']


def ex(x):
    # Enclose exp(x) by the degree-20 sum and a geometric tail.
    assert 0 <= x < 22
    term = total = Q(1)
    for j in range(1, 21):
        term *= Q(x, j)
        total += term
    return total, total + term*x/21/(1-Q(x, 22))


lo, hi = ex(1)
assert p*hi < 1 < q*lo
assert v < Q('.23255') and b > Q('.4827')
assert 100*n*n < factorial(20)/10**10
z = Q(3, 10)
assert 24**2*z**23 < 1
assert Q(8,15)**8 < z**3
small4 = Q(32,3)**4 * Q(8,15)**127 / z**46
assert small4 < Q('.024')**4
print('Small witnesses below 0.024')

assert Q(n*n, (n-8)*(n-9)) < Q('1.17')
assert Q(2*n, n-10) < Q('2.2')
assert Q(n,n-7) < Q('1.06')
for d in range(2,5):
    a = 2*d-1
    neg = Q('1.06')*(Q('1.17')*d/2 +
          (Q('1.17')*(4*d*d+(d-1)**2)+Q(d*d,4))/3)
    pos = Q('1.06')*(Q(a,2) +
          (Q('2.2')*d*d+a*(a-d)+Q('1.17')*d*(a-1))/3)
    assert max(neg,pos) < Q(9*d*d,4)
    print('Integrated bounds', d, neg, pos)

assert Q(n-1,n)*(2-Q(7,n))*(1-Q('4.4')/n)-Q('4.68')/(n-1) > Q('1.81')
assert Q('1.19')/(1-Q(3,n-1)) < Q('1.23')
assert Q(n,n-1) < Q('1.1')
assert Q(n,n-1)**2*(2*Q('1.23')+Q('1.23')**2/(n-1)) < Q('2.6')
assert Q('.4')-Q('1.06')*Q('3.37')/3 > -1


def upper(d, error, overlap):
    D = d*(d-1)//2
    assert error < n*D
    x = Q(d,2)*(1+Q(5*d-4,4*n))
    extra = (ex(x)[1]-1)*Q(n,n-1) if overlap else 0
    return p**d*(-D+Q(2*error+D*D,2*n)+extra)


inc = upper(2,2,False)
opp = upper(2,18,True)
tri = -(2+Q(243,4*n))*q**3
four = upper(4,144,True)
# Round outwards for display.
print('Upper bounds (incident, opposite, negative triple, four) in millionths',
      [1+int(x*10**6//1) for x in (inc,opp,-tri,four)])
assert inc < -Q('.1326') and tri > -Q('.1234') and four < Q('.0401')
limit = Q('.122') if mode==['pair'] else Q('.1231')
if opp >= limit:
    sys.exit('Opposite pair certificate fails at 0.122')

assert 1-4*c+2*c*c+2*b > 0
assert v*v+2*(c-p)**2*v < Q('.158')
assert v-Q('.1326') < Q('.1')
assert Q('.1326')*(2*(c-p)**2+(1-2*c)**2/n) < Q('.158')
B = -2*(c*c+Q('.4827'))*Q('.1326')+2*c*c*limit+4*c*Q('.1234')+Q('.0401')
assert B>0
cost = Q('.158')+B+Q('.1')*(2*(c-p)**2+(1-2*c)**2/n)+Q(1,10**9)
assert cost < Q('.517')
x=Q(3,16)
assert x*(b-x*c*c)+(x*c*c-v)/n > Q('.0649')
assert b/2-c*c/4 > Q('.0649') and b/2>v
gap=Q('.064') if mode==['gap'] else Q('.0649')
failure=Q('.024')+Q('.517')/n/gap**2
if failure>=Q('.983'):
    sys.exit('Failure certificate fails at 0.064')
print('Cost and failure upper bounds in millionths', 1+cost*10**6//1, 1+failure*10**6//1)
assert 32*(64+Q(1,3)) < 2080
print('Freedman denominator verified')
