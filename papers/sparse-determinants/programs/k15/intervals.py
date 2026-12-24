"""Interval arithmetic with integers, and the check of a certificate for Section 5 of paper.md (written by Codex).

All acceptance decisions use integer arithmetic; decimals are for display.
"""
from dataclasses import dataclass
from fractions import Fraction
from decimal import Decimal, localcontext

BITS = 180
SCALE = 1 << BITS

def ceildiv(a, b):
    return -((-a) // b)

@dataclass(frozen=True)
class I:
    lo: int
    hi: int

    @staticmethod
    def of(x):
        if isinstance(x, I):
            return x
        x = Fraction(x)
        return I(x.numerator*SCALE//x.denominator,
                 ceildiv(x.numerator*SCALE, x.denominator))

    def __add__(self, other):
        other = I.of(other)
        return I(self.lo+other.lo, self.hi+other.hi)
    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-I.of(other))

    def __rsub__(self, other):
        return I.of(other) + (-self)

    def __mul__(self, other):
        other = I.of(other)
        v = [a*b for a in (self.lo,self.hi) for b in (other.lo,other.hi)]
        return I(min(v)//SCALE, ceildiv(max(v),SCALE))
    __rmul__ = __mul__

    def __truediv__(self, other):
        other = I.of(other)
        assert other.lo > 0 or other.hi < 0
        v = [Fraction(a*SCALE,b) for a in (self.lo,self.hi)
             for b in (other.lo,other.hi)]
        lower, upper = min(v), max(v)
        return I(lower.numerator//lower.denominator,
                 ceildiv(upper.numerator, upper.denominator))

    def positive_part(self):
        return I(max(0,self.lo),max(0,self.hi))

    def upper_decimal(self):
        with localcontext() as ctx:
            ctx.prec = 16
            return str(Decimal(self.hi)/Decimal(SCALE))

def series_log(y):
    """For 1 <= y <= 2, use 100 terms of 2*atanh((y-1)/(y+1))."""
    y = Fraction(y)
    assert 1 <= y <= 2
    z = I.of((y-1)/(y+1))
    z2 = z*z
    power = z
    total = I.of(0)
    for j in range(100):
        total += power / (2*j+1)
        power *= z2
    # Remainder <= 2*z^201/(201*(1-z^2)); power encloses z^201.
    remainder = 2*power/(201*(1-z2))
    return 2*total + I(0,remainder.hi)

LOG2 = series_log(2)

def logq(x):
    x = Fraction(x)
    assert x > 0
    exponent = 0
    while x < 1:
        x *= 2
        exponent -= 1
    while x >= 2:
        x /= 2
        exponent += 1
    return series_log(x) + exponent*LOG2

def check(data, c_shift=Fraction(0), s_shift=Fraction(0), minimum=2):
    k = data['k']
    q, N, R = k-1, k*k-k+1, 4*k+9
    s = I.of(Fraction(data['s'])+s_shift)
    tau = {int(r):Fraction(t) for r,t in data['tau'].items()}
    assert minimum in (2,3)
    assert set(tau) == set(range(minimum,R))
    assert tau[k] == k
    gamma = (Fraction(N,q)-logq(Fraction(k*k,q)))/(N*N)
    b = Fraction(1,q)+2*q*gamma
    a = logq(q)-1-q*q*gamma
    C = (logq(k)+Fraction(k*q,2)*logq(q))/N + c_shift
    assert gamma.lo > 0 and s.lo > 0
    induction = C-(k-1)*s
    assert induction.lo > 0, 'induction margin not positive'
    peeling_two = C-(k-3)*s-logq(2)
    if minimum==3:
        assert peeling_two.lo > 0, 'degree-two peeling margin not positive'
    base = a/2-C+k*s
    psi = {r:(logq(Fraction(r,k))+base+gamma*tau[r]*tau[r])/r
           for r in range(minimum,R)}
    def G(r,c):
        z = Fraction(k*k,r*c)
        return psi[r]+psi[c]+(b-2*gamma*(tau[r]+tau[c]))*z+gamma*z*z-2*s
    # Check the exceptional equality independently, rather than ignoring it.
    equal = G(k,k)
    assert equal.lo <= 0 <= equal.hi, 'G(k,k) does not enclose zero'
    assert equal.hi-equal.lo < 1 << 40, 'equality interval too wide'
    finite = []
    for r in range(minimum,R):
        for c in range(r,R):
            if (r,c) != (k,k):
                value = G(r,c)
                assert value.hi < 0, ('finite failure',k,r,c,value)
                finite.append((value.hi,r,c))
    # Convexity bounds B*z+gamma*z^2 by max(0,B*Z+gamma*Z^2).
    assert R >= 3*k
    U = (logq(Fraction(R,k))+base.positive_part())/R
    tails = []
    for c in range(minimum,R):
        Z = Fraction(k*k,R*c)
        value = U+psi[c]+((b-2*gamma*tau[c])*Z+gamma*Z*Z).positive_part()-2*s
        assert value.hi < 0, ('mixed tail failure',k,c,value)
        tails.append((value.hi,c))
    Z = Fraction(k*k,R*R)
    both = 2*U+(b*Z+gamma*Z*Z).positive_part()-2*s
    assert both.hi < 0, ('double tail failure',k,both)
    f = max(finite)
    t = max(tails)
    return {'k':k,'finite_pairs':len(finite),'finite_max_pair':f[1:],
            'finite_upper':I(f[0],f[0]).upper_decimal(),
            'mixed_tail_upper':I(t[0],t[0]).upper_decimal(),
            'mixed_tail_c':t[1], 'double_tail_upper':both.upper_decimal(),
            'induction_lower':I(induction.lo,induction.lo).upper_decimal(),
            'peeling_two_lower':I(peeling_two.lo,peeling_two.lo).upper_decimal()}
