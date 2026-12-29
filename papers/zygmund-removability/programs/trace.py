"""Check the weighted integration by parts on polynomial data over [-1,1]."""
from fractions import Fraction as Q
from math import comb, factorial


def moment(k):
    return Q(2, k+1) if k % 2 == 0 else Q(0)


def falling(n, k):
    return 0 if k > n else factorial(n)//factorial(n-k)


def terms(n, parity, m):
    # Real or imaginary part of (y+i*s)^n, and smoothed y^m.
    # The smoothing kernel is 15(1-v^2)^2/16 on [-1,1].
    for a in range(parity, n+1, 2):
        for b in range(0, m+1, 2):
            signed = comb(n,a)*(-1)**(a//2)
            weight = Q(15,16)*(moment(b)-2*moment(b+2)+moment(b+4))
            yield signed*comb(m,b)*weight, a, n-a, b, m-b


def trial(n, parity, m):
    # All products before s differentiation have degree n+m-1 in (s,y).
    # Store T(s) by powers of s and test both sides of T'' coefficientwise.
    coeff = [Q(0)]*(n+m+1)
    rhs = [Q(0)]*(n+m+1)
    for scale, a, u, b, v in terms(n, parity, m):
        if v:
            k = u+v-1
            psi = moment(k)-2*moment(k+2)+moment(k+4)
            coeff[a+b] += scale*v*psi
        # Integral of y^j against the cutoff or its derivative.
        def integral(j, derivative=False):
            if j < 0:
                return Q(0)
            if derivative:
                return 4*(moment(j+3)-moment(j+1))
            return moment(j)-2*moment(j+2)+moment(j+4)
        # One integration by parts on the harmonic term and one on P_ssy.
        rhs[a+b] += scale*(
            u*v*integral(u+v-2, True) + u*falling(v,2)*integral(u+v-3))
        if a+b < 2:
            continue
        rhs[a+b-2] += scale*(
            2*a*b*v*integral(u+v-1)
            - falling(b,2)*(u*integral(u+v-1)+integral(u+v,True)))
    lhs = [i*(i-1)*t for i,t in enumerate(coeff) if i >= 2]
    if lhs + [0, 0] != rhs:
        raise ValueError("second derivative mismatch")
    s = Q(1,5)
    base = sum((1-i)*t*s**i for i,t in enumerate(coeff))
    remainder = sum(t*s**(i+2)/(i+2) for i,t in enumerate(rhs))
    if base+remainder != coeff[0]:
        raise ValueError("Taylor identity mismatch")
    return base, remainder, coeff[0]


tested = active = 0
for n in range(1,13):
    for parity in (0,1):
        for m in range(1,13):
            base, rest, trace = trial(n,parity,m)
            tested += 1
            active += bool(rest)
print("Polynomial pairs:", tested, "nonzero remainders:", active)
base, rest, trace = trial(2,0,1)
if base-rest == trace:
    raise ValueError("sign control failed")
print("Rejected: reversed integral remainder")
