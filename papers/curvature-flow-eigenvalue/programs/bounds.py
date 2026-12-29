"""Exact arithmetic checks on the two sufficient inequalities."""
from fractions import Fraction as Q


def require(condition):
    if not condition:
        raise ValueError("check failed")


def inverse_margin(n, length):
    # Lower bound after multiplication by m * epsilon * L^3.
    m = n - 1
    eps = Q(1, length**6)
    gain = Q(2 * length, n * 2**m)
    loss = 12 * 16 * 4 + 32 * eps * length**5
    return gain - loss


def inward_margin(n, length, a):
    # Divide by n-2 and use pi < 22/7.
    m = n - 1
    gain = (1 - (2*m + 1)*a/(2 - a)) / n
    return gain - (4 + Q(22, 7) * m / (m - 1)) / length


for n in range(2, 129):
    length = 1024 * n * 2**(n - 1)
    require(inverse_margin(n, length) > 1279)
    require(inverse_margin(n, length // 4) < 0)
    if n >= 3:
        length = 32 * n
        require(inward_margin(n, length, Q(1, length**2)) > Q(1, 2*n))
        require(inward_margin(n, length, Q(1)) < 0)

print("IMCF: n=2..128, scaled lower bound > 1279 (127 cases)")
print("MCF: n=3..128, lower bound > (n-2)/(2n) (126 cases)")
print("Rejected by the same tests: quarter lengths (127), quadratic profiles (126)")
