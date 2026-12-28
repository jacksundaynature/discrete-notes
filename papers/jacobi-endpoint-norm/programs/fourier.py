"""Integrate even powers as Laurent polynomials, omitting the common pi."""
from math import comb


def multiply(f, g):
    result = {}
    for j, a in f.items():
        for k, b in g.items():
            result[j+k] = result.get(j+k, 0) + a*b
    return result


def power(f, exponent):
    result = {0: 1}
    for _ in range(exponent):
        result = multiply(result, f)
    return result


def check(f, n, k):
    # f represents 2^n P(cos theta). Use 2(1-x) to keep integers.
    weight = {-1: -1, 0: 2, 1: -1}
    variation = multiply(power(f, 2*k-1), power(weight, k))
    if any(variation.get(j, 0) for j in range(-n+1, n)):
        return False
    shifted = multiply(variation, f)[0]
    target = multiply(power(f, 2*k), power(weight, k-1))[0]
    assert shifted == comb(2*k, k)
    assert (2*k-1)*2*target == (2*k*n+k)*shifted
    assert (2*k-1)*2*target != (2*k*n+k+1)*shifted
    return True


for k in range(1, 6):
    for n in range(1, 21):
        kernel = dict.fromkeys(range(-n, n+1), 1)
        assert check(kernel, n, k)
        kernel[0] += 1
        assert not check(kernel, n, k)
    print(f"p={2*k}  degrees 1..20  moments, both integrals and constant passed")
    print("  20 changed constant terms and 20 changed ratios rejected")
