"""Carrier subsets from consecutive depths, and survival by waiting times."""
from fractions import Fraction as Q
from collections import Counter
from math import comb, prod
from decimal import Decimal as D, getcontext

getcontext().prec = 90
cap = 12
half = Q(1, 2)


def masses(n):
    # Integrate products of gap maxima. Index by (span, degree).
    block = {(0, 0): Q(1)}
    moments = []
    for j in range(1, n + 1):
        moments.append(sum(c * (n - span) * half**(n - span)
                           * half**(d + 1) / (d + 1)
                           for (span, d), c in block.items()))
        nxt = Counter()
        for (span, d), c in block.items():
            for m in range(1, n - span):
                nxt[span + m, d + m] += c
                nxt[span + m, d + m + 1] -= c * Q(m, m + 1)
        block = nxt
    counts = [sum((-1)**(j-k) * comb(j, k) * moments[j-1]
                  for j in range(k, n + 1)) for k in range(1, n + 1)]
    assert min(counts) > 0 and moments[0] == n * half**(n+1)
    return counts


def decimal(x):
    return D(x.numerator) / D(x.denominator)


def survival_law(n, mode):
    if mode in ('A', 'B', '1'):
        p = {'A': Q(1, 4) if n == 1 else Q(7, 8),
             'B': Q(1, 8) if n <= 2 else Q(15, 16), '1': half}[mode]
        return [decimal(comb(n, m) * p**m * (1-p)**(n-m)) for m in range(n+1)]
    # Transform of the probability of m alive is a product of simple factors.
    # Only the last two rates can coincide here.
    g = Q(mode)
    probs = [D(0)] * (n+1)
    rates = []
    for m in range(n, 0, -1):
        numer = prod(rates)
        rates.append(m * g**(n-m))
        for b, multiplicity in Counter(rates).items():
            offsets = [v-b for v in rates if v != b]
            c = decimal(Q(numer, prod(offsets)))
            if multiplicity == 2:
                c *= D(2).ln() - decimal(sum(1/v for v in offsets))
            else:
                assert multiplicity == 1
            probs[m] += c * D(2)**(-decimal(b))
    probs[0] = 1 - sum(probs)
    return probs


def compare(mode):
    N = S = F = G = A = D(0)
    for n in range(1, cap+1):
        weights = masses(n)
        law = survival_law(n, mode)
        assert min(law) > 0 and abs(sum(law)-1) < D('1e-70')
        mean = sum(m*v for m, v in enumerate(law))
        N += D(n)/2**n
        S += mean/2**n
        for k, w in enumerate(weights, 1):
            F += decimal(w)
            A += decimal(w)*mean/n
            G += decimal(w)*sum(v*(1-D(comb(n-k, m))/comb(n, m))
                                for m, v in enumerate(law))
    sr, share, fd = S/N, A/F, G/F
    delta = D(14)/4096
    low = G/(F+delta/2) - (S+delta)/N
    high = (G+delta/2)/F - S/2
    if mode == '1':
        assert abs(sr-share) < D('1e-70') and low > 0
    if mode == '2':
        assert fd > share > sr and low > 0
    if mode == '1/2':
        assert share < sr
    if mode in ('A', 'B'):
        assert high < 0
    print(mode, *(format(x, '.10f') for x in (sr, share, fd, low, high)))


if __name__ == '__main__':
    print('n=1..12, k=1..n, m=0..n. Decimal evaluation, 90 digits.')
    print('model SR share FD gap_lower_estimate gap_upper_estimate')
    for label in ('1', '2', '1/2', 'A', 'B'):
        compare(label)
