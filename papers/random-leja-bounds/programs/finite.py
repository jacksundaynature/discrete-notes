"""Finite checks over rational numbers. All controls are expected to disagree."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import prod


def reject(name, wrong, true):
    if wrong == true:
        raise AssertionError(name)
    print("rejected:", name)


def kernel(weights):
    count = len(weights)
    matrix = []
    for x, a in enumerate(weights):
        row = [min(Q(1), b/a) / count for b in weights]
        row[x] += 1 - sum(row)
        matrix.append(row)
    return matrix


def advance(law, matrix):
    return [sum(p*q for p, q in zip(law, column)) for column in zip(*matrix)]


def chains():
    # Exhaust the four-state proposal model on a rational grid of weights.
    trials = 0
    for w in product([Q(1, 8), Q(1, 4), Q(1, 2), Q(1)], repeat=4):
        transition = kernel(w)
        stationary = [x/sum(w) for x in w]
        assert advance(stationary, transition) == stationary
        assert all(q >= y/4 for row in transition for q, y in zip(row, w))
        law = [Q(1, 4)] * 4
        for k in range(1, 6):
            law = advance(law, transition)
            distance = sum(abs(p-q) for p, q in zip(law, stationary))/2
            assert distance <= (1-sum(w)/4)**k
            for a in [Q(1, 4), Q(1, 2)]:
                b = Q(3, 4)
                low = sum(p for p, y in zip(law, w) if y < a)
                miss = Q(sum(y < b for y in w), 4)**(k+1)
                assert low <= miss + k*a/b
            trials += 1
    print("four-state MH laws checked:", trials)
    weights = [Q(1, 4), Q(1)]
    reject("uniform is invariant", advance([Q(1, 2)]*2, kernel(weights)), [Q(1, 2)]*2)


def radii():
    # Given start x < s, a final radius below s requires a proposal below s.
    # For x >= s, integrate acceptance over proposals in [0,s].
    for k in range(1, 7):
        s = Q(1, 2**k)
        cells = 2048
        step = (1-s)/cells
        low = s*s + step*sum(s*s/(2*(s+i*step)) for i in range(1, cells+1))
        high = low + step*(s/2-s*s/2)
        log2 = 2*sum(Q(1, (2*i+1)*3**(2*i+1)) for i in range(24))
        candidate = s*s*(1+k*log2/2)
        assert low < candidate < high
        assert s*s < low
    print("one-transition radius enclosures: s = 2^(-k), k = 1..6")
    reject("replace one MH transition by an exact draw", low < s*s < high, True)


def pair_distances():
    def vand(xs):
        return prod(abs(x-y) for x,y in combinations(xs,2))

    count = 0
    for n in range(2,9):
        for a,b in combinations(range(n),2):
            for h in (Q(-1,100),Q(1,100)):
                x = [Q(i, 10) for i in range(n)]
                x[b] = x[a]+h
                others = [x[i] for i in range(n) if i not in (a,b)]
                incident = prod(abs(x[a]-y)*abs(x[b]-y) for y in others)
                assert vand(x) == abs(h)*incident*vand(others)
                if n >= 3:
                    assert vand(x) != abs(h)*incident*vand(x[:b]+x[b+1:])
                count += 1
    print("exact distance decompositions:",count)


def collision():
    # Split the integral of the absolute quadratic at both roots.
    def normalizer(y):
        def primitive(u):
            return u**3/3 - y*u**2/2
        points = sorted([Q(-1), Q(0), y, Q(1)])
        return sum(abs(primitive(u)-primitive(v)) for u, v in zip(points, points[1:]))

    for k in range(-64, 65):
        y = Q(k, 64)
        assert normalizer(y) == (2+abs(y)**3)/3

    def series(count, extra_power=0):
        # A surplus distance multiplies the integrand by y on [0,1].
        first = 7 if extra_power == 0 else Q(17, 4)
        return first + 6*sum(
            Q((-1)**k, 2**k) * sum(Q(c, 3*k+i+extra_power)
                                    for i, c in enumerate((1, 2, 1), 1))
            for k in range(count)
        )

    low, high = series(80), series(81)
    assert 0 < high-low < Q(1, 10**23)
    print("C3 bracket, scaled by 10^18:", int(low*10**18), int(high*10**18)+1)
    wrong_low, wrong_high = series(80, 1), series(81, 1)
    assert 11 < wrong_low < wrong_high < 12 < low
    print("extra-distance bracket, scaled by 10^18:",
          int(wrong_low*10**18), int(wrong_high*10**18)+1)
    reject("freeze I2 at the triple collision", low < 21 < high, True)
    # On a two-point antisymmetric pair the two large terms add in modulus.
    y = Q(1, 128)
    values = [(1-x/y, x/y) for x in (-1, 1)]
    M = max(abs(v) for row in values for v in row)
    L = max(sum(map(abs, row)) for row in values)
    assert (M, L) == (129, 257)
    reject("equal leading cardinal and Lebesgue amplitudes", M, L)


def mesh():
    # Two components. With tiny right mass, a linear test fails on all-left draws.
    fail = Q(99, 100)**10
    assert fail > Q(9, 10)
    # exp(5) > 1+5+25/2
    assert fail > 2/(1+5+Q(25, 2))
    reject("two-ball miss bound", fail <= 2/(1+5+Q(25, 2)), True)
    # Check the worst end of each dyadic block with A_n = n^4.
    for m in range(16, 121):
        h = m//2
        n = 2**(m+1)-1
        assert 6*m*2**h < 2**m-1
        assert sum_cubes(n) < 2**(4*m+4)
        tail = Q(32, 15)*Q(1, 16**(h+1)*4**(4*(h+1)))
        target = Q(1, (n-1)**2*n**4)
        assert tail/4 < target
        if m % 2:
            assert tail/2 > target
    print("mesh block inequalities: m = 16..120")
    print("unscaled tail bound with divisor 2 fails at every odd block end tested")
    reject("use all m signs in the pigeonhole count", 6*16*2**16 < 2**16-1, True)


def sum_cubes(n):
    return (n*(n+1)//2)**2


def comparison():
    # Raise the weighted geometric mean inequality to the integer power a+b.
    checks = 0
    for a in range(1, 21):
        for b in range(1, 21):
            for k in range(6*b+1):
                v = Q(k, 5)
                assert (1+v/a)**a * abs(1-v/b)**b <= 1
                checks += 1
    print("two-state geometric comparisons:", checks)
    reject("retain both states up to twice the positive coordinate",
           (1+2)**1 * abs(1-2)**1 <= 1, True)


if __name__ == "__main__":
    chains()
    radii()
    pair_distances()
    collision()
    mesh()
    comparison()
