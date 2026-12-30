"""Compare a transformed ODE in Taylor series with factorial moment identities."""
from decimal import Decimal as D, getcontext
from math import comb, factorial

getcontext().prec = 75
cut = 24
tolerance = D('1e-54')


def advance(y, j, elapsed, corrupt):
    # In logarithmic time, y_i = x_i / u has a constant forcing at i=j.
    terms = y.copy()
    result = y.copy()
    for order in range(1, 101):
        new = [D(0)] * (cut+2)
        for i in range(1, j+1):
            rhs = (i+1)*terms[i+1] - (i-1)*terms[i]
            if i == j and order == 1:
                rhs -= D(1) if corrupt else D(1)/j
            new[i] = rhs * elapsed / order
            result[i] += new[i]
        terms = new
    assert abs(result[j]) < tolerance, "terminal mass"
    assert min(result[1:j]) >= -tolerance if j > 1 else True
    result[j] = D(0)
    return result


def phases(d, corrupt=False):
    y = [(-d).exp()*d**i/factorial(i) for i in range(cut+2)]
    y[-1] = D(0)
    u, budget = D(1), D(0)
    record = {}
    for j in range(cut, 0, -1):
        elapsed = (1+j*(j-1)*y[j]).ln()/(j-1) if j > 1 else y[1]
        y = advance(y, j, elapsed, corrupt)
        v = u*(-elapsed).exp()
        budget += (u-v)/j
        record[j] = (v, budget)
        u = v
    return record


def moments(d):
    u, budget = D(1), D(0)
    record = {}
    for j in range(cut, 0, -1):
        moment = sum(D(comb(h,j))*d**h/factorial(h) for h in range(j,cut+1)) * (-d).exp()
        if j == 1:
            v = (-moment).exp()
        else:
            for h, (end, _) in record.items():
                start = record[h+1][0] if h < cut else D(1)
                moment -= D(comb(h,j))*(end**(1-j)-start**(1-j))/(h*(j-1))
            v = (u**(1-j)+j*(j-1)*moment)**(-D(1)/(j-1))
        assert 0 < v <= u
        budget += (u-v)/j
        record[j] = (v, budget)
        u = v
    return record


for degree in (1, 2, 3):
    a = phases(D(degree))
    b = moments(D(degree))
    for j in a:
        assert all(abs(x-y) < tolerance for x, y in zip(a[j], b[j]))
    for j in (3, 2, 1):
        v, t = a[j]
        print(f"d={degree} j={j} covered={1-v:.12f} budget={t:.12f}")
    if degree == 1:
        assert a[2][1] < D('.3') < a[1][1]
        print(f"coverage at 0.3 = {1-a[2][0]+D('.3')-a[2][1]:.12f}")
try:
    phases(D(1), True)
except AssertionError as exc:
    assert str(exc) == 'terminal mass'
    print("rejected missing divisor at gain 24")
else:
    raise RuntimeError("control survived")
