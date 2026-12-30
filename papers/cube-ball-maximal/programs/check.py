"""Exact bounds for a periodic square test and a radial multiplier."""
from fractions import Fraction as F
from math import factorial, isqrt


def triangle(t):
    # Eight times the CDF of the difference of two uniform [0,2] variables.
    return max(t + 2, 0)**2 - 2 * max(t, 0)**2 + max(t - 2, 0)**2


def cube(fixed=False):
    n, l = 64, 9
    cells = range(-n//2, n//2)
    stop = range(-l, l)
    weights = [[F(0) for j in cells] for i in cells]
    for i in range(l):
        # Group all centers in the square shell by subtracting the inner square.
        r = 100 if fixed else 109 - 2*i
        def row(k):
            return [sum(triangle(r - 2*(shift*n + y - x))
                        - triangle(-r - 2*(shift*n + y - x))
                        for x in range(-k, k) for shift in (-1, 0, 1))
                    for y in cells]
        outer = row(i+1)
        inner = row(i)
        denominator = (2*l)**2 * (8*r)**2
        for u in range(n):
            for v in range(n):
                weights[u][v] += F(n*n * (outer[u]*outer[v] - inner[u]*inner[v]),
                                   denominator)
    assert sum(map(sum, weights)) == n*n
    values = [weights[u][v] for u, i in enumerate(cells)
              for v, j in enumerate(cells) if i not in stop or j not in stop]
    delta = F((2*l)**2, n*n)
    A = sum(values) / (n*n)
    B = sum(x*x for x in values) / (n*n)
    score = A*A + delta*B
    if fixed:
        assert score < F(101055, 100000)**2
        print("Control: fixed radius 50/64 fails the target.")
        return
    assert F("0.9658462") < A < F("0.9658463")
    assert F("1.1169666") < B < F("1.1169667")
    print("delta =", delta)
    print("A =", A)
    print("B =", B)
    print("A^2 + delta B =", score)
    assert score > F(101055, 100000)**2
    assert A - 1 + delta/2 > (1 + delta/(2*(1-delta))) / 200
    print("Square: strict L2 and all-p bounds pass.")


def root_up(q):
    scale = 10**10
    return isqrt(q.numerator * scale**2 // q.denominator) + 1


def ball(m):
    # Integrate upper chords in x = y^2, with weights 1,2,...,2,1.
    total = 0
    for i in range(2305):
        q = F(1)
        for j in range(1, m+1):
            q *= F(16*j*j, 16*j*j+i)
        den = 16*(m+1)**2
        factor = F(den, den+i)**((m+1)//2)
        total += (1 if i in (0, 2304) else 2) * root_up(q*(1+factor)**2)
    tail = F(factorial(m), (m-2)*12**(m-2))
    upper = (F(total, 128*10**10) + tail) / F(314, 100)
    print("m =", m, "weighted sum =", total, "upper =", upper)
    if m == 10:
        assert upper < F(2, 5)
        assert upper > F(369, 1000)
        print("Control: ten factors fail the tighter threshold.")
    elif m == 17:
        assert upper < F(369, 1000)
    else:
        assert upper < F(367, 1000)


if __name__ == "__main__":
    cube()
    cube(fixed=True)
    ball(10)
    assert F("0.01055") - F("0.369")/35 == F(1, 140000)
    assert F("0.369")/34 > F("0.01055")
    ball(17)
    ball(19)
