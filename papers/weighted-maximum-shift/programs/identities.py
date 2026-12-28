"""Supplementary checks. Each mutation must break the indicated comparison."""
from fractions import Fraction as Q
from math import comb, factorial


def moment(k, alpha):
    # Integrate the even polynomial weight directly for integer exponents.
    if k % 2:
        return Q(0)
    def raw(j):
        return sum(Q((-1)**i * comb(alpha, i), j+2*i+1)
                   for i in range(alpha+1))
    return raw(k)/raw(0)


def disk(i,j,a):
    # Radial beta moment times circular moment, powers 2i and 2j.
    k = i+j
    angular = Q(factorial(2*i)*factorial(2*j),
                4**k*factorial(i)*factorial(j)*factorial(k))
    radial = Q(1)
    for m in range(1,k+1):
        radial *= m/(a+Q(1,2)+m)
    return angular*radial


def rotation():
    count = failures = 0
    for a in range(5):
        for y,h in [(0,1),(Q(5,13),Q(12,13)),(Q(4,5),Q(3,5)),(1,0)]:
            for k in range(11):
                def rotated(exponent):
                    return sum(comb(2*k,2*j)*y**(2*k-2*j)*h**(2*j)*
                               disk(k-j,j,exponent) for j in range(k+1))
                assert rotated(a) == moment(2*k,a)
                failures += rotated(a+1) != moment(2*k,a)
                count += 1
    assert failures > 0
    print("disk moments",count,"wrong radial exponent rejected",failures)


def conditional_sign():
    # For sin(t)*cos(t)^k the signed average at x=1 must be h*y^k.
    endpoints = mixed = fair_errors = wrong_axis = 0
    for y,h in [(0,1),(Q(5,13),Q(12,13)),(Q(4,5),Q(3,5)),(1,0)]:
        for k in range(11):
            z, q = y, h
            if h:
                plus = (1+Q(q,h))/2
            else:
                plus = Q(1,2)
            value = (2*plus-1)*h*z**k
            assert value == h*y**k
            fair_errors += value != 0
            endpoints += 1
            # E[q z^k] for z=yX+hV and q=hX-yV. Odd moments vanish.
            for a in range(5):
                first = second = 0
                for j in range(k+1):
                    c = comb(k,j)*y**(k-j)*h**j
                    if (k-j+1) % 2 == 0 and j % 2 == 0:
                        first += c*h*disk((k-j+1)//2,j//2,a)
                    if (k-j) % 2 == 0 and j % 2 == 1:
                        second += c*y*disk((k-j)//2,(j+1)//2,a)
                assert first == second
                wrong_axis += first+second != 0
                mixed += 1
    assert fair_errors and wrong_axis
    print("endpoint values",endpoints,"fair sign rejected",fair_errors)
    print("mixed disk moments",mixed,"wrong reflection rejected",wrong_axis)


def projective():
    count = failures = 0
    for j in range(12,25):
        b = Q(j,24)
        for k in range(1,48):
            t = Q(k,48)
            d = b+(1-b)*t
            x = b*t/d
            rhs = x*(1-x)*b*b/d**2
            assert d**8*t*(1-t) <= rhs
            failures += d**7*t*(1-t) > rhs
            count += 1
            for n in [1,3,9,16]:
                # P(x)=1+x+...+x^n
                q = sum((b*t)**i*d**(n-i) for i in range(n+1))
                assert q == d**n*sum(x**i for i in range(n+1))
    assert failures > 0
    print("projective cells",count,"polynomial identities",4*count,
          "exponent seven rejected",failures)


def transfer():
    # J=x^m on [1,2], g=(x-1)^3(2-x)^3, phi(s)=s^k.
    def integral(e):
        return Q(2**(e+1)-1,e+1)
    count = failures = 0
    for m in range(2,6):
        for k in range(2,10):
            lhs = rhs = wrong = 0
            weighted = transferred = frozen = 0
            for i in range(4):
                for j in range(4):
                    c = comb(3,i)*comb(3,j)*(-1)**(3-i+j)*2**(3-j)
                    r = i+j
                    v = c*integral(m*(k-2)+r)
                    lhs += k*(k-1)*v
                    rhs += Q((r-m+1)*(r-2*m+1),m*m)*v
                    wrong += Q((r-m+1)*(r-2*m+1)+3*(m-1)*r,m*m)*v
                    # Multiply g by x/2 before transferring both derivatives.
                    u = c*integral(m*(k-2)+r+1)/2
                    weighted += k*(k-1)*u
                    transferred += Q((r-m+2)*(r-2*m+2),m*m)*u
                    frozen += Q((r-m+1)*(r-2*m+1),m*m)*u
            assert lhs == rhs
            assert weighted == transferred
            assert weighted != frozen
            failures += lhs != wrong
            count += 1
    assert failures == count
    print("transferred derivatives",count,"missing mixed term rejected",failures)
    print("weighted transfers",count,"frozen probability rejected",count)


if __name__ == "__main__":
    assert 2*28**2 < 40**2
    print("omitting the normalization rejected by squared comparison")
    rotation()
    conditional_sign()
    projective()
    transfer()
