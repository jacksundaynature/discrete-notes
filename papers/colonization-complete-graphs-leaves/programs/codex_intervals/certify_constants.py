"""Rational certificates using positive logarithm series and Machin's identity."""
from fractions import Fraction as F
from decimal import Decimal, localcontext


class I:
    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = self.lo if hi is None else F(hi)
        assert self.lo <= self.hi

    def __add__(self, other):
        other = iv(other)
        return I(self.lo+other.lo, self.hi+other.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-iv(other))

    def __rsub__(self, other):
        return iv(other) + (-self)

    def __mul__(self, other):
        other = iv(other)
        vals = [a*b for a in (self.lo,self.hi) for b in (other.lo,other.hi)]
        return I(min(vals), max(vals))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = iv(other)
        assert other.lo > 0
        return self * I(1/other.hi, 1/other.lo)


def iv(x):
    return x if isinstance(x, I) else I(x)


def log_basic(r, terms=60):
    """For 1 <= r <= 2, use 2 atanh((r-1)/(r+1))."""
    assert 1 <= r <= 2
    z = (r-1)/(r+1)
    z2 = z*z
    power = z
    lower = F()
    for k in range(terms):
        lower += 2*power/(2*k+1)
        power *= z2
    tail = 2*power/((2*terms+1)*(1-z2))
    return I(lower, lower+tail)


LN2 = log_basic(F(2))


def ln(r):
    r = iv(r)
    def point(t):
        n = 0
        while t > 2:
            t /= 2
            n += 1
        while t < 1:
            t *= 2
            n -= 1
        return log_basic(t)+n*LN2
    return I(point(r.lo).lo, point(r.hi).hi)


def atan_inv(q, terms=45):
    lower = sum((F((-1)**k, (2*k+1)*q**(2*k+1)) for k in range(terms)), F())
    next_term = F((-1)**terms, (2*terms+1)*q**(2*terms+1))
    return I(min(lower, lower+next_term), max(lower, lower+next_term))


PI = 16*atan_inv(5)-4*atan_inv(239)
E1, E0 = F(481,10000), F(724,10000)
h = F(79,100)+ln(F(21,100))/2
kap = lambda M: ln(F(4*M+1,4*M))/2
s = lambda M: ln(F((2*M+1)**2,M*(3*M+2)))/2-M*kap(M)
checks = {}


def check(name, val):
    val = iv(val)
    assert val.lo > 0, name
    # Preserve the tiny positive margins used to certify the pi enclosure.
    low = F(val.lo.numerator*10**24//val.lo.denominator, 10**24)
    assert 0 < low <= val.lo
    checks[name] = low
    with localcontext() as ctx:
        ctx.prec = 20
        print(name, '>', Decimal(low.numerator)/Decimal(low.denominator))


check('pi enclosure lower', PI-I(F(314159265358979,10**14)))
check('pi enclosure upper', F(314159265358980,10**14)-PI)
check('E0', E0-(ln(PI)/2-F(1,2)))
check('E1', I(E1)-(F(1,8)-F(1,13)))
check('0.947', F(947,1000)-(ln(2*PI)/2+F(1,36)))
check('kappa(1)', F(1116,10000)-ln(F(5,4))/2)
check('h(.21) > .0096', h-F(96,10000))
check('h(.5) > h(.21)', F(1,2)+ln(F(1,2))/2-h)
check('s infinity > .0188', ln(F(4,3))/2-F(1,8)-F(188,10000))
for M, threshold in ((2,F(1053,10000)),(3,F(775,10000)),(4,F(632,10000))):
    check('s(%d) printed bound' % M, s(M)-threshold)
for M in (2,3):
    check('I M=%d' % M, s(M)-E1-F(1,6*(3*M+2)))
check('I M=4 exact 1/6', I(F(188,10000)+F(1,30)-E1*F(3,4)-F(1,84)))
check('I M=4 conservative .1666', I(F(188,10000)+F(1666,50000)-E1*F(3,4)-F(1,84)))
check('I monotone envelope M=4', I(F(188,10000)-(F(1443,10000)+F(1,18))/4+F(1,30)))
check('II k=0', ln(F(4,3))/2-E0-F(1,36))
for M in (2,3,4):
    check('II M=%d using .0096' % M, s(M)+M*F(96,10000)-E0-F(1,12*(M+1)))
check('II M=5 using .0096', I(F(188,10000)+F(1,36)+5*F(96,10000)-E1-F(1,72)))
check('III', F(1,2)-ln(F(3,2))/2-E1-F(1,36))
check('IV yprime >= 1', I(F(4735,10000)-F(21,100)-E1-F(1,36)))
check('Lemma16.4 B', F(5265,10000)-ln(2)/2-F(1116,10000))
check('Lemma16.4 A', 2*F(79,100)-ln(3)/2-kap(2)-F(4735,10000))
check('IV k=1', 2-ln(6*PI)/2-kap(2)-F(1,36))
assert 2*F(4735,10000) == F(947,1000)
print('exact balance: 2*.4735 = .947')
print('all', len(checks), 'rational interval checks passed')
