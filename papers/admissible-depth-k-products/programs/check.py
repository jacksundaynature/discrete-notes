"""Exact small cases for deletion, CRT, entropy and the log-budget correction."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, gcd, prod


def check(x, y):
    if x != y:
        raise ValueError((x, y))


def reject(x, y, label):
    try:
        check(x, y)
    except ValueError:
        print("rejected", label, x, "!=", y)
        return
    raise RuntimeError("bad control passed")


def prime(n):
    return n > 1 and all(n % j for j in range(2, n))


def delete_larger(primes):
    edges = [(p, q) for p, q in combinations(primes, 2) if q % p == 1]
    removed = {q for _, q in edges}
    return edges, [p for p in primes if p not in removed]


band = [n for n in range(5, 44) if prime(n)]
edges, keep = delete_larger(band)
print("edges", edges)
print("survivors", keep)
for subset_size in range(len(keep) + 1):
    for subset in combinations(keep, subset_size):
        check(gcd(prod(subset), prod(p-1 for p in subset)), 1)
triples = sorted(prod(t) for t in combinations(keep, 3) if prod(t) <= 810)
print("triples up to 810", triples)
bins = [[p for p in keep if a <= p < b] for a, b in [(5, 16), (16, 20)]]
choices = sorted(prod(t)*p for t in combinations(bins[0], 2) for p in bins[1])
print("two plus one", choices)
check(len(choices), 6)
check(max(choices) <= 1920, True)
reject(sum(n <= 810 for n in choices), 6, "smaller budget")
_, lower = delete_larger([p for p in band if p < 16])
_, upper = delete_larger([p for p in band if p >= 16])
print("separate survivors", lower, upper)
check((5 in lower, 31 in upper), (True, True))
reject(gcd(5*31, 4*30), 1, "separate bins miss a conflict")

E = (3, 5, 7, 11, 13)
W = prod(E)
units = [j for j in range(W) if gcd(j, W) == 1]
for m in (2, 4, 6, 10):
    direct = sum(gcd(m*j+1, W) == 1 for j in units)
    local = prod(p-1 if m % p == 0 else p-2 for p in E)
    check(direct, local)
    print("m, units, allowed", m, len(units), direct)
    if m == 6:
        reject(direct, prod(p-2 for p in E), "sieving a divisor of m")

# Exponentiate log integrals after clearing the denominators in the weights.
# For a step of height h over [u,v], the log moment plus mass
# contributes h*(v log v - u log u).
def moments(steps, scale):
    mass, cost, entropy = F(0), F(1), F(1)
    for u, v, h in steps:
        mass += (v-u)*h
        left, right = scale*h*u, scale*h*v
        check((left.denominator, right.denominator), (1, 1))
        cost *= v**int(right) / u**int(left)
        a, b = scale*(v-u)*h, scale*(v-u)*(1-h)
        check((a.denominator, b.denominator), (1, 1))
        entropy /= h**int(a) * (1-h)**int(b)
    return mass, cost, entropy


steps = [(F(1), F(2), F(1, 2)), (F(2), F(3), F(1, 4))]
mass, cost, entropy = moments(steps, 4)
scaled = [(u/mass, v/mass, h) for u, v, h in steps]
result = moments(scaled, 3)
check(result, (1, cost/mass**3, entropy))
print("mass before", mass, "after", result[0], "cost", result[1], "entropy", result[2])
reject(cost, result[1], "missing change of scale")
for r in range(1, 41):
    count = comb(4*r, 2*r)*comb(4*r, r)
    check(count <= entropy**r <= (4*r+1)**2 * count, True)
print("binomial bounds confirmed for r = 1 through 40")
