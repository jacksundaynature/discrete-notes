"""Rational tail enclosures using the exact carrier masses from sampling."""
from fractions import Fraction as Q
from math import comb, prod
from collections import Counter
from sampling import masses, cap

# Two-sided bounds from the atanh series and a geometric remainder.
terms = 32
lo = sum(Q(2, (2*j+1)*3**(2*j+1)) for j in range(terms))
hi = lo + Q(9, 4*(2*terms+1)*3**(2*terms+1))


def tail(n, m, label):
    # P(M >= m): time to drop below m is a sum of exponentials.
    # Invert the product of their transforms, allowing one double pole.
    if label != '2':
        p = {'A': Q(1, 4) if n == 1 else Q(7, 8),
             'B': Q(1, 8) if n <= 2 else Q(15, 16), '1': Q(1, 2)}[label]
        return sum(comb(n,i)*p**i*(1-p)**(n-i) for i in range(m,n+1)), Q(0)
    rates = [i*2**(n-i) for i in range(m, n+1)]
    base = slope = Q(0)
    for b, count in Counter(rates).items():
        other = [v-b for v in rates if v != b]
        weight = Q(prod(rates), prod(other)*2**b*b)
        if count == 2:
            base += weight * (Q(1,b) - sum(Q(1,x) for x in other))
            slope += weight
        else:
            assert count == 1
            base += weight
    return base, slope


def verify(label, lower, upper):
    leaves = features = Q(0)
    surviving = [Q(0), Q(0)]
    retained = [Q(0), Q(0)]
    for n in range(1, cap+1):
        weights = masses(n)
        leaves += Q(n, 2**n)
        features += sum(weights)
        for m in range(1, n+1):
            # First hit when sampling m uniformly ordered leaves.
            hit = sum(w*Q(comb(n-m, k-1), comb(n, k))
                      for k, w in enumerate(weights, 1))
            for j, c in enumerate(tail(n, m, label)):
                surviving[j] += c/2**n
                retained[j] += c*hit
    def bounds(pair):
        a, b = pair
        return sorted([a+b*lo, a+b*hi])
    s0, s1 = bounds(surviving)
    g0, g1 = bounds(retained)
    missing = 2-leaves
    assert missing == Q(14,4096)
    low = g0/(features+missing/2) - (s1+missing)/leaves
    high = (g1+missing/2)/features - s0/2
    assert lower == (low*10**6)//1 and upper == -((-high*10**6)//1)
    print(label, lower, upper)


if __name__ == '__main__':
    print('Full FD minus SR, enclosing endpoints in millionths')
    verify('1', 54812, 60781)
    verify('2', 46972, 52279)
    verify('A', -24000, -17351)
    verify('B', -46055, -40187)
