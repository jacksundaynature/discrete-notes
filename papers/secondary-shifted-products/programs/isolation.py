"""Check both separating operators by exact Taylor jets at z=0."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import factorial


def at_zero(poly, exponent, roots):
    # Apply the polynomial in d/dz with these roots to poly(z)*exp(exponent*z).
    coeff = [1]
    for root in roots:
        coeff = [a - root*b for a, b in zip([0] + coeff, coeff + [0])]
    return sum(c*factorial(k)*sum(p*Q(exponent**(k-j), factorial(k-j))
                                  for j, p in enumerate(poly[:k+1]))
               for k, c in enumerate(coeff))


def amplitude(radicals):
    # At x=1 each factor is (a*z-1)/a^3.
    v = [Q(1)]
    for a in radicals:
        v = [Q(w*a-u, a**3) for u, w in zip(v+[0], [0]+v)]
    return v


def check_isolation(T, target, other, zero):
    # Each zero-group polynomial has degree exactly len(zero)-1.
    zero_order = len(zero)
    roots = [T]*T + [0]*zero_order + [2*T]*(T+1)
    expected = factorial(T)*target[-1]*T**zero_order*(-T)**(T+1)
    assert at_zero(target, T, roots) == expected
    assert at_zero(other, 2*T, roots) == at_zero(zero, 0, roots) == 0
    assert at_zero(zero, 0, roots[:T]+roots[T+1:]) != 0
    assert at_zero(other, 2*T, roots[:-1]) != 0


assert amplitude([3]) == [Q(-1, 27), Q(1, 9)]
for T in range(1, 6):
    rows = list(combinations_with_replacement(range(-3, 4), T))
    moments = {tuple(sum(j**k for j in row) for k in range(1, T+1)) for row in rows}
    assert len(rows) == len(moments)
    print("length", T, "distinct moment vectors", len(rows))
    # At x=1 the radicals 1,2,3 arise from shifts 0,3,8.
    target = amplitude([2]*T)
    other = amplitude([3]*T)
    base = amplitude([1]*T)
    check_isolation(T, target, other, base)
    for r in (0, 1, 4):
        # Zero row minus (z-1)^T C_r(z), with sample C_r=2+z+...+z^r.
        zero = [0]*(T+r+1)
        for j in range(r+1):
            for k, value in enumerate(base):
                zero[j+k] -= value
        check_isolation(T, target, other, zero)

# Regression: multiplying a competing amplitude by z can defeat two derivatives.
obsolete = [1]*2 + [0]*4 + [2]*2
residue = at_zero([0]+amplitude([3]), 2, obsolete)
assert residue == Q(32, 9)
a, b = (-1, 2, 2), (0, 0, 3)
assert [sum(s**j for s in a) == sum(s**j for s in b) for j in (1, 2, 3)] == [True, True, False]
print("First isolation and second isolation for r=0,1,4 passed. Shortened annihilators failed.")
print("Residual at zero with the extra z factor:", residue)
print("First two power sums failed to distinguish the control triples.")
