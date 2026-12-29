"""Rebuild the reported endpoints as branching processes and test dual bounds."""
from decimal import Decimal as D, getcontext

getcontext().prec = 42
grid = [D('0.001') * D('1.01')**i for i in range(927)]
assert grid[-2] < 10 <= grid[-1]
prob = [1 - (-t).exp() for t in grid]
tol = D('1e-26')


def component(i, j):
    r, d = grid[i]/prob[j], grid[j]/prob[i]
    alpha, beta = d/(r+d), r/(r+d)
    x = y = D(1)
    for _ in range(500):
        x, y = 1-(-r*y).exp(), 1-(-d*x).exp()
        if max(abs(x-prob[i]), abs(y-prob[j])) < D('1e-35'):
            break
    else:
        raise ArithmeticError("survival iteration")
    return alpha*r + beta*d, alpha*x + beta*y


def majorizes(c, slope):
    if c < -tol or slope < 0:
        return False
    # Test (s-c)/b <= slope using the reciprocal cost.
    for i, t in enumerate(grid):
        k = (prob[i]-c)/t
        for j in range(i, len(grid)):
            if k*prob[j] + prob[i]*(prob[j]-c)/grid[j] > 2*slope + tol:
                return False
    return True


cases = [
    ('0.2', (462,871), (463,871), '0.0965145140'),
    ('0.5', (554,842), (555,842), '0.2308955967'),
    ('1', (626,807), (627,806), '0.4355365268'),
    ('2', (741,741), (741,742), '0.7968110151'),
]
for label, left, right, expected in cases:
    a = D(label)
    b, s = component(*left)
    d, w = component(*right)
    assert b < a < d
    slope = (w-s)/(d-b)
    c = s-b*slope
    assert majorizes(c, slope)
    assert abs(c+a*slope-D(expected)) < D('5e-11')
    assert not majorizes(c-D('0.000001'), slope)
    print(label, f"{c+a*slope:.10f}", "support passed, lowered line rejected")

lo, hi = D(1), D(2)
for _ in range(110):
    v = (lo+hi)/2
    if v.exp()+(-v).exp() < 2+2*v:
        lo = v
    else:
        hi = v
print(f"v* = {v:.9f}, a* = {v/(1-(-v).exp()):.9f}")
