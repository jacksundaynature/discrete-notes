"""Test the edge decomposition on step kernels with unequal type weights."""
from itertools import product
from math import expm1, fsum

mu = (0.2, 0.3, 0.5)
types = range(3)
pairs = [(i, j) for i in types for j in types]


def test(entries):
    a, b, c, d, e, h = entries
    W = ((a, b, c), (b, d, e), (c, e, h))
    f = [1.0]*3
    for _ in range(1000):
        t = [fsum(W[i][j]*mu[j]*f[j] for j in types) for i in types]
        new = [-expm1(-z) for z in t]
        if max(abs(x-y) for x,y in zip(f,new)) < 2e-15:
            break
        f = new
    else:
        raise ArithmeticError(entries)
    active = [i for i in types if f[i] > 1e-10]
    mass = fsum(mu[i]*mu[j]*W[i][j] for i,j in pairs if i in active and j in active)
    survival = fsum(mu[i]*f[i] for i in types)
    weight = cost = value = wrong = 0.
    for i,j in pairs:
        if i not in active or j not in active:
            continue
        p, q = f[i], f[j]
        x, y = t[i], t[j]
        edge = mu[i]*mu[j]*W[i][j]*p*q
        w = edge*(1/(p*x)+1/(q*y))/2
        weight += w
        cost += w*2*x*y/(p*x+q*y)
        value += w*p*q*(x+y)/(p*x+q*y)
        wrong += w*(p+q)/2
    assert abs(weight - sum(mu[i] for i in active)) < 1e-12
    assert abs(cost-mass) < 1e-12 and abs(value-survival) < 1e-12
    return abs(wrong-survival)


errors = [test(m) for m in product((0,8), repeat=6)]
assert max(errors) > 0.01
print(len(errors), "kernels passed, equal-side averaging rejected")
