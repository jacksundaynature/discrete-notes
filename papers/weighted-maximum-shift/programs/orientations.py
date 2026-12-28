"""Integer enclosures for the two probability measures in degree one."""
from math import isqrt

M = 1024
S = 1 << 32


def ceildiv(a, b):
    return -(-a // b)


def root_bounds(a, b, k):
    # Enclose S*(a/b)^(k/8). Three integer roots give the exact floor.
    z = (a**k * S**8) // b**k
    lo = isqrt(isqrt(isqrt(z)))
    return lo, lo + 1


def cell(i, cosine):
    # x=cos(t), t=2 atan(s), s in [i/M,(i+1)/M].
    a, b = i, i+1
    r, t = M*M+a*a, M*M+b*b
    if cosine:
        lo, hi = M*M-b*b, M*M-a*a
    else:
        lo, hi = 2*M*a, 2*M*b
    # Squared trig factor times 2/(1+s^2). Omit the common cell width.
    return 2*S*M*M*lo**2 // t**3, ceildiv(2*S*M*M*hi**2, r**3)


def lower_value(i, j, sign, k):
    # 1-lambda*(1-sign*x) decreases in lambda, increases in sign*x.
    m = i + (sign == 1)
    r = M*M + m*m
    low = M*r - (j+1)*(r-sign*(M*M-m*m))
    if low > 0:
        return root_bounds(low, M*r, k)[0]
    m = i + (sign == -1)
    r = M*M + m*m
    high = M*r - j*(r-sign*(M*M-m*m))
    return root_bounds(max(0, -high), M*r, k)[0]


def minimum_lower(cosine, k):
    weights = [cell(i, cosine) for i in range(M)]
    mass = 2*S*sum(high for low, high in weights)
    scores = []
    for j in range(M):
        total = 0
        for i, (low, high) in enumerate(weights):
            total += low*(lower_value(i,j,1,k)+lower_value(i,j,-1,k))
        scores.append(total)
    return min(scores), mass


def compare(k, l, threshold):
    a,b = minimum_lower(True,k)
    c,d = fixed(False,l,3,4)
    print("powers", k, l, "lower floor", a*10**6//b, "upper ceiling",ceildiv(c*10**6,d))
    assert a**8 * 100**k > b**8 * threshold**k
    assert c**8 * 100**l < d**8 * threshold**l


def fixed(cosine,k,num,den):
    total = mass = 0
    for i in range(M):
        low, high = cell(i,cosine)
        mass += 2*S*low
        for sign in (-1,1):
            def f(m):
                r = M*M+m*m
                return abs((den-num)*r+num*sign*(M*M-m*m)), den*r
            total += high*max(root_bounds(*f(m),k)[1] for m in [i,i+1])
    return total, mass


if __name__ == "__main__":
    compare(4,5,34)
    compare(5,8,38)
    a,b = minimum_lower(False,1)
    c,d = fixed(True,1,1,2)
    print("reversal at 1/8: even lower floor",a*10**6//b,"rotated upper ceiling",ceildiv(c*10**6,d))
    assert a*d > b*c
    print("negative control: extending the shift to 1/8 fails")
