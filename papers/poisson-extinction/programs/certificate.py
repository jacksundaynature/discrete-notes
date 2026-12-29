"""Exact positivity on (0,3] by Newton interpolation and a variable change."""
from fractions import Fraction as Q
from math import comb, factorial


def barriers(t, slope):
    T = sum(t**j / factorial(j) for j in range(7))
    L = Q(1, 4) + slope*t + t*t/36
    Z = (t-L)*T + L
    first = (2*(T-1-t)*(T-L)*(60*T*T + 6*Z*Z)
             - (T-1)*Z*(60*T*T + Z*Z))
    second = ((T-1-t-t*t/2)*(T-L)*(1+t/2)*T
              - (T-1-t)*(L*L*t*T + t*L*(T-L)*(1+t/2)))
    return first, second


def coefficients(index, order, degree, slope):
    # Interpolate P before removing its zero at the origin.
    top = order + degree
    samples = [barriers(Q(k), slope)[index] for k in range(top+1)]
    poly = [Q(0)] * (top+1)
    basis = [Q(1)]
    for k in range(top+1):
        for j, value in enumerate(basis):
            poly[j] += samples[0] * value
        samples = [b-a for a, b in zip(samples, samples[1:])]
        basis = [(a-k*b)/(k+1) for a, b in zip([Q(0)]+basis, basis+[Q(0)])]
    if any(poly[:order]) or not poly[-1]:
        raise ArithmeticError("unexpected order or degree")
    # Horner evaluation of (1+x)^degree * (P/t^order)(3x/(1+x)).
    out = [poly[-1]]
    for j in range(1, degree+1):
        out = [Q(0)] + [3*v for v in out]
        for k in range(j+1):
            out[k] += comb(j, k) * poly[top-j]
    return out


def require_positive(values):
    if min(values) <= 0:
        raise ValueError("nonpositive coefficient")


for index, order, degree, bad in [(0, 4, 26, Q(13, 100)), (1, 4, 15, Q(1, 4))]:
    result = coefficients(index, order, degree, Q(7, 50))
    require_positive(result)
    print("Polynomial", index+1, "order", order, "degree after division", degree)
    print("Transformed coefficients, constant first:")
    print(" ".join(map(str, result)))
    control = coefficients(index, order, degree, bad)
    if control[0] >= 0:
        raise ArithmeticError("control lacks a negative leading term")
    try:
        require_positive(control)
    except ValueError:
        print("Rejected slope", bad, "constant", control[0])
    else:
        raise ArithmeticError("control passed")
