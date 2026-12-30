"""Second computation by interval overlaps and decreasing left sums."""
from fractions import Fraction as F
from math import factorial, isqrt, lcm


def square():
    # Units of 1/256. Subdivide the center cell at its midpoint.
    def count(a, b, radius):
        length = 0
        for center in [4*a+1, 4*a+3]:
            for start in [4*b-256, 4*b, 4*b+256]:
                length += max(0, min(start+4, center+radius)
                              - max(start, center-radius))
        return length

    radii = [2*(109-2*j) for j in range(9)]
    base = lcm(*(4*r for r in radii))
    probabilities = [[0]*32 for _ in range(32)]
    for a in range(9):
        for b in range(9):
            radius = radii[max(a,b)]
            def row(i):
                return [(count(i,j,radius)+count(i,-1-j,radius)) *
                        (base//(4*radius)) for j in range(32)]
            u, v = row(a), row(b)
            assert sum(u) == sum(v) == base
            for i in range(32):
                for j in range(32):
                    probabilities[i][j] += u[i]*v[j]
    denom = 81 * base**2
    assert sum(map(sum, probabilities)) == denom
    outside = [val for i, row in enumerate(probabilities)
               for j, val in enumerate(row) if max(i,j) >= 9]
    A = F(sum(outside), denom)
    B = F(1024*sum(t*t for t in outside), denom**2)
    print("A =", A)
    print("B =", B)
    delta = F(81, 1024)
    assert A*A+delta*B > F(101055, 100000)**2
    assert A - 1 + delta/2 > (1 + delta/(2*(1-delta))) / 200


def left_sum():
    # Upper rectangles in x. Round each product square root by integer comparison.
    m, scale, steps = 17, 10**9, 512
    factors = [steps*j*j for j in range(1, m+1)]
    numerator = factorial(m)**2 * steps**m * scale**2
    bottom = steps*(m+1)**2
    total = 0
    for i in range(144*steps):
        den = 1
        for k in factors:
            den *= k+i
        k = isqrt(numerator//den)
        assert k*k*den <= numerator < (k+1)**2*den
        # Round the second summand up separately to avoid large denominators.
        total += k+1 + ((k+1)*bottom**9)//(bottom+i)**9 + 1
    tail = F(factorial(m), (m-2)*12**(m-2))
    C = (F(total, 4*steps*scale)+tail) * F(50,157)
    print("Left rectangle upper bound =", C)
    assert C < F(369,1000)


if __name__ == "__main__":
    square()
    left_sum()
