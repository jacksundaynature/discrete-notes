"""Exact Taylor enclosures for a model with B(t,w)=1+w+t and a=1."""
from fractions import Fraction as Q
from math import factorial


def integrated(k, n):
    # Coefficient of x^n in the scaled integral with exp(-x(k-m)t),
    # with the sign (-1)^n omitted. Integrate each log monomial first.
    total = Q(0)
    for shift, power in [(0, 0), (1, 0), (0, 1)]:
        d = n + power + 1
        # Sum (k-m)^n 2^(m-shift) / d^(m-shift+1) by Horner.
        value = 0
        for i in range(k - shift, -1, -1):
            value = 2 * value + (k - shift - i)**n * d**(k - shift - i)
        total += Q(value, d**(k - shift + 1))
    return total / factorial(n)


def enclose(k):
    # Alternating Taylor polynomials at odd and even degrees bound exp(-x)
    # for every x >= 0. All the integrating weights here are nonnegative.
    total = Q(0)
    kernel = Q(0)
    for n in range(4*k + 1):
        total += (-1)**n * integrated(k, n)
        if n >= 2:
            kernel += Q((-k)**n, (n-1)*factorial(n))
        if n == 4*k-1:
            low, low_kernel = total, kernel
    assert 0 < total-low < Q(1, 1000)
    assert 0 < kernel-low_kernel < Q(1, 1000)
    # D=2, U=1, E=1. The unshifted sum and first loss are exact.
    assert integrated(k, 0) == 3*2**k - 2 + Q(k+1, 2)
    assert integrated(k, 1) == Q(k*k, 2) + k - 2 + 2*Q(2, 3)**k
    # The scaled model lies below its mass term. Floors are certified here.
    deficit = 3*2**k - total
    assert deficit > 0 and int(deficit) == int(3*2**k-low)
    # Check the aggregate remainder against the common-argument integral.
    base = 3*2**k - 2 + Q(k+1, 2) - Q(k*k, 2)
    # Integral of min(kt,1)*(2+4 log(1/t)+1) dt/t, log k <= bit_length(k).
    h = k.bit_length()
    bound = 7 + 7*h + 2*h*h
    assert 0 < base + 2*low_kernel - total
    assert base + 2*kernel - low < bound
    assert base - 2*low_kernel < low
    print(k, int(deficit), 4*k)


print("k floor(3*2^k - scaled_model) upper_degree")
for index in (8, 16, 32, 64, 128):
    enclose(index)
print("All 5 reversed remainder signs rejected.")
