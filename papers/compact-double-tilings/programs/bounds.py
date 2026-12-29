"""Rational enclosures. All endpoints are fractions, including decimal input."""
from fractions import Fraction as Q
from math import isqrt


def root(x):
    scale = 10**24
    k = isqrt(x * scale**2 // 1)
    assert Q(k, scale)**2 <= x < Q(k + 1, scale)**2
    return Q(k, scale), Q(k + 1, scale)


def atan_bounds(n):
    terms = [Q((-1)**j, (2*j+1)*n**(2*j+1)) for j in range(21)]
    return sum(terms[:-1]), sum(terms)


def sign(bounds):
    lo, hi = bounds
    if lo > 0:
        return '+'
    if hi < 0:
        return '-'
    raise ValueError("unresolved sign")


a, b = atan_bounds(5)
c, d = atan_bounds(239)
pi_lo, pi_hi = 16*a - 4*d, 16*b - 4*c
assert Q('3.14159265358979323846') < pi_lo < pi_hi < Q('3.14159265358979323847')
s, S = root(Q(3))
h, H = root(root(Q(12))[0])[0], root(root(Q(12))[1])[1]
m, M = root(2*(pi_lo-S))[0], root(2*(pi_hi-s))[1]
n, N = 2*root(pi_lo/3+1-S)[0], 2*root(pi_hi/3+1-s)[1]
assert m > N and H < 2
assert S < Q('1.733') and pi_lo > Q('3.14') and pi_hi < Q('3.142')
assert 2*(6-pi_hi)*Q('1.35') > 4*S*Q('.93')
assert (3+2*s)*root(2/S)[0] > 6


def differences(x):
    u, U = root(x)
    v, V = root(1-x)
    j, J = h*(u+v), H*(U+V)
    i, I = h+m*u, H+M*U
    k, K = 2+n*u, 2+N*U
    length_lo = root(2*(1+5*x)/S)[0]
    length_hi = root(2*(1+5*x)/s)[1]
    rlo = root((1-x)/(6-pi_lo))[0]
    rhi = root((1-x)/(6-pi_hi))[1]
    flower_lo = ((3+2*s)*length_lo - 2*(6-pi_lo)*rhi + 5*h*v)/6
    flower_hi = ((3+2*S)*length_hi - 2*(6-pi_hi)*rlo + 5*H*V)/6
    return {
        "I3-I4": (i-K, I-k),
        "I4-I6": (k-2*H/root(Q(2))[0], K-2*h/root(Q(2))[1]),
        "J-I3": (j-I, J-i),
        "J-I4": (j-K, J-k),
        "F-I4": (flower_lo-K, flower_hi-k),
    }


def bracket(name, left, right, expected):
    actual = ''.join(sign(differences(Q(x))[name]) for x in (left, right))
    if actual != expected:
        raise ValueError((name, left, right, actual, expected))
    print(name, left, right, actual)


bracket("I3-I4", ".0622546382", ".0622546383", "-+")
bracket("I4-I6", ".3170040106", ".3170040107", "-+")
bracket("J-I3", ".0376069367", ".0376069368", "+-")
bracket("J-I4", ".1045385439", ".1045385440", "-+")
bracket("J-I4", ".1708941372", ".1708941373", "+-")
bracket("F-I4", ".0724326047", ".0724326048", "+-")
bracket("F-I4", ".1050777790", ".1050777791", "-+")
for name, lower, upper in [("F-I4", "-.000024746", "-.000024745"),
                           ("J-I4", ".000041246", ".000041247")]:
    lo, hi = differences(Q("0.1048"))[name]
    assert Q(lower) < lo <= hi < Q(upper)
    print(lower, "<", name, "at 0.1048 <", upper)

try:
    bracket("F-I4", ".10508", ".10509", "-+")
except ValueError as error:
    assert error.args[0][3] == "++"
    print("Rejected false upper-root bracket (both signs positive)")
else:
    raise AssertionError("bad bracket passed")
try:
    sign((Q(-1), Q(1)))
except ValueError:
    print("Rejected interval straddling zero")
else:
    raise AssertionError("ambiguous sign passed")
